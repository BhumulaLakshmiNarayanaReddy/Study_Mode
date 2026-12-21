allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Enforce Java 17 for all subprojects to avoid "source value 8 is obsolete" warnings
subprojects {
    if (plugins.hasPlugin("com.android.library") || plugins.hasPlugin("com.android.application")) {
        tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>().configureEach {
            compilerOptions {
                jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
            }
        }
        tasks.withType<org.gradle.api.tasks.compile.JavaCompile>().configureEach {
            options.release = 17
        }
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
