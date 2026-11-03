/*
  export JAVA_HOME=/c/java/binaries/jdk/aarch64/2026-10/windows-jdk25u/jdk-25.0.5.0.2+1
  export JAVA_HOME=/d/java/binaries/jdk/x64/2026-10/windows-jdk25u/jdk-25.0.5.0.2+1
  $JAVA_HOME/bin/javac GetTempPath2.java
  $JAVA_HOME/bin/java GetTempPath2
 */

/*
set JAVA_HOME_11=D:/java/binaries/jdk/x64/2026-10/windows-jdk11u/jdk-11.0.33+10
set JAVA_HOME_17=D:/java/binaries/jdk/x64/2026-10/windows-jdk17u/jdk-17.0.21.0.2+1
set JAVA_HOME_21=D:/java/binaries/jdk/x64/2026-10/windows-jdk21u/jdk-21.0.13.0.2+1
set JAVA_HOME_25=D:/java/binaries/jdk/x64/2026-10/windows-jdk25u/jdk-25.0.5.0.2+1
set JAVA_HOME=%JAVA_HOME_11%
%JAVA_HOME%/bin/javac GetTempPath2.java
%JAVA_HOME%/bin/java GetTempPath2
 */

/*
Download pstools from https://learn.microsoft.com/en-us/sysinternals/downloads/pstools
psexec -s -i cmd.exe
*/

public class GetTempPath2 {
    public static void main (String[] args) {  
         System.out.println("java.io.tmpdir: " + System.getProperty("java.io.tmpdir"));
    }
}
