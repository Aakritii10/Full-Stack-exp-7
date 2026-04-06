# Windows Setup (JDK 17) — Experiment 7

Your terminal currently shows `java` not found. Install **JDK 17** and ensure it is available in PowerShell.

## Option A (recommended): Install with winget (Temurin JDK 17)
1. Open PowerShell as a normal user (Admin not required).
2. Install:

```powershell
winget install --id EclipseAdoptium.Temurin.17.JDK
```

3. Close and reopen PowerShell.
4. Verify:

```powershell
java -version
```

> Note: VS Code integrated terminals inherit environment variables from the VS Code process.
> If `java` still isn’t found after installing, **restart VS Code** (or sign out/in) and try again.

## Option B: Manual install
- Install any JDK 17 (e.g., Eclipse Temurin 17 or Oracle JDK 17).
- Set environment variables:
  - `JAVA_HOME` = your JDK folder (example: `C:\Program Files\Eclipse Adoptium\jdk-17...`)
  - Add `%JAVA_HOME%\bin` to your `PATH`
- Open a new PowerShell and verify `java -version`.

## Run the project
From the project root:

```powershell
./mvnw.cmd test
./mvnw.cmd spring-boot:run
```

## Optional: set JAVA_HOME + PATH (persistent)
If you installed Temurin 17 via winget, the JDK is typically here:

`C:\Program Files\Eclipse Adoptium\jdk-17.0.18.8-hotspot`

You can persist it for your Windows user with:

```powershell
$jdk='C:\Program Files\Eclipse Adoptium\jdk-17.0.18.8-hotspot'
[Environment]::SetEnvironmentVariable('JAVA_HOME',$jdk,'User')
$userPath=[Environment]::GetEnvironmentVariable('Path','User')
if (-not $userPath) { $userPath='' }
if ($userPath -notmatch [regex]::Escape($jdk+'\\bin')) {
  [Environment]::SetEnvironmentVariable('Path', ($userPath.TrimEnd(';') + ';' + $jdk + '\\bin'), 'User')
}
```

After that, restart VS Code (or sign out/in) so new terminals can see the updated PATH.

Then use Postman to send requests and save screenshots in the `screenshots/` folder.
