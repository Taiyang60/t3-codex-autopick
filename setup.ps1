param([switch]$Remove,[string]$AppDir)
$ErrorActionPreference='Stop'
if(!$AppDir){$AppDir=(Read-Host '请粘贴 T3 Code (Beta).exe 所在目录或 exe 完整路径').Trim().Trim('"')}
if($AppDir -like '*.exe'){$AppDir=Split-Path -LiteralPath $AppDir}
$AppDir=(Resolve-Path -LiteralPath $AppDir).Path
$exe=Join-Path $AppDir 'T3 Code (Beta).exe'
if(!(Test-Path -LiteralPath $exe -PathType Leaf)){throw '没找到 T3 Code (Beta).exe'}
if(Get-Process -Name 'T3 Code (Beta)' -ErrorAction SilentlyContinue | Where-Object {$_.Path -eq $exe}){throw '请完全退出目标 T3 Code 后再试。'}
$file=Join-Path $AppDir 'resources\server.asar'
$backup="$file.before-autopick"
$delta=Join-Path $PSScriptRoot 'changes.gz'
function Get-PackageHash($path){(Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash}
$orig='0E80EF3AA000B12C590302031052BEC4CEBF37B5CA3E835B38D498786A148B3C'
$patched='717722359CCA2AD3F79E9F7986D352EC877435B4035EE4E28936F761EFF4F2DE'
$current=Get-PackageHash $file
if($Remove){
 if($current -eq $orig){Write-Host '已是原版。';return}
 if($current -ne $patched -or (Get-PackageHash $backup) -ne $orig){throw '程序或备份不匹配，已停止。'}
 $discard="$file.$([guid]::NewGuid()).undo"
 [IO.File]::Replace($backup,$file,$discard)
 if((Get-PackageHash $file) -ne $orig){throw '还原校验失败，已保留副本。'}
 Remove-Item -LiteralPath $discard
 Write-Host '已还原原版。';return
}
if($current -eq $patched){Write-Host '已安装。';return}
if($current -ne $orig){throw '仅支持匹配的 Windows x64 0.1.17 原版，未修改程序。'}
if(Test-Path -LiteralPath $backup){throw '已有备份，未覆盖。'}
if((Get-PackageHash $delta) -ne '353AB4F39242C7FEE6E94D1E477816911145129986194824A6CB062E52EAD134'){throw '补丁校验失败。'}
Add-Type -TypeDefinition @"
using System;
using System.IO;
using System.IO.Compression;
public static class AutoPickDelta {
 public static void Apply(string source,string diff,string output) {
  byte[] original=File.ReadAllBytes(source);
  using(var input=File.OpenRead(diff))
  using(var gz=new GZipStream(input,CompressionMode.Decompress))
  using(var reader=new BinaryReader(gz))
  using(var file=new FileStream(output,FileMode.CreateNew,FileAccess.Write)) {
   for(;;) {
    int n=reader.ReadInt32();
    if(n==0)break;
    if(file.Position+Math.Abs((long)n)>265567945L)throw new InvalidDataException();
    if(n>0)file.Write(original,reader.ReadInt32(),n);
    else {byte[] bytes=reader.ReadBytes(-n);if(bytes.Length!=-n)throw new EndOfStreamException();file.Write(bytes,0,bytes.Length);}
   }
  }
 }
}
"@
$temp="$file.$([guid]::NewGuid()).tmp"
try {
 [AutoPickDelta]::Apply($file,$delta,$temp)
 if((Get-PackageHash $temp) -ne $patched -or (Get-PackageHash $file) -ne $orig){throw '安装前校验未通过。'}
 [IO.File]::Replace($temp,$file,$backup)
 if((Get-PackageHash $file) -ne $patched){throw '安装后校验失败，已保留原版备份。'}
 Write-Host '已安装。启动后在设置中搜索 Codex 自动选号，按需开启。'
} finally {if(Test-Path -LiteralPath $temp){Remove-Item -LiteralPath $temp}}
