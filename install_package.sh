#usr/bin/
sudo apt install nano git wget unzip zip apksigner gradle openjdk-17-jdk

#!sudo apt update
#!sudo apt install -y openjdk-17-jdk unzip wget

mkdir -p app/src/main/java/com/example/
mkdir -p app/src/main/res/values
mkdir -p $HOME/Android/cmdline-tools

cd $HOME/Android/cmdline-tools
wget https://dl.google.com/android/repository/commandlinetools-linux-10406996_latest.zip
unzip commandlinetools-linux-*.zip
mv cmdline-tools latest
mv latest $HOME/Android/cmdline-tools/

export ANDROID_SDK_ROOT=$HOME/Android
export PATH=$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/build-tools:$PATH

wget https://services.gradle.org/distributions/gradle-8.5-bin.zip                    
unzip gradle-8.5-bin.zip
export PATH=$PWD/gradle-8.5/bin:$PATH
$PATH:$ANDROID_SDK_ROOT/emulator

source ~/.bashrc
sdkmanager --list
sdkmanager --licenses
gradle assembleDebug  

sdkmanager "emulator"
sdkmanager "system-images;android-33;google_apis;x86_64"
avdmanager create avd -n my_emulator -k "system-images;android-33;google_apis;x86_64"

sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
