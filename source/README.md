# Multimedia libraries · FFmpeg 8.1.4

This package includes replaceable FFmpeg libraries under the GNU Lesser General Public License, version 2.1 or later. The license and upstream licensing notes are in ../notices/ffmpeg. The archive is the unmodified FFmpeg release. The accompanying changes.diff corrects the handling of a complete short animated JPEG XL packet buffered during header parsing. The modified file is libavformat/jpegxl_anim_dec.c. Apply the patch before building. The compiler wrapper in build-ff.sh supplies a relative search path for shared library dependencies. The "-lgpl" build suffix separates this set from default system names.

## Build on Linux

Use a clean directory with GCC, GNU make, patch, NASM, pkg-config, xz, development headers and shared libraries for zlib, dav1d, JPEG XL and librsvg, including their development dependencies. Reference build on Ubuntu 26.10 x86-64. The following commands run from this directory. Extraction and patching create a separate source tree next to work. Build outputs go under work.

```sh
sha256sum -c SOURCE.sha256
tar -xf ffmpeg-8.1.4.tar.xz
patch -d ffmpeg-8.1.4 -p1 < changes.diff
mkdir work
cd work
sh ../build-ff.sh "$PWD/../ffmpeg-8.1.4" 4
```

The build uses pkg-config for the shared dependencies. The reference build used isolated system headers and shared-library flags. Equivalent system development packages provide these through the usual include and pkg-config paths. See configuration.txt for the complete FFmpeg options. The source signature is provided separately. Check the signer fingerprint against [the release instructions](https://ffmpeg.org/download.html).

## Replace a library

Use a copy of the package. Replace a file under lib with your own compatible shared library using the same filename and ABI. Replacing all five together is recommended when updating versions. The executables look in ../lib relative to bin and each library looks beside itself. There is no signature enforcement for replacements. The original checksums identify the shipped files only. They will differ after replacement. The five built libraries are under work/output/usr/lib. Copy each versioned shared object to the matching name under lib, retaining the major SONAME expected by the loader. For example, the libavformat-lgpl.so.62 file must contain the actual library, not a dangling symbolic link.

From the package root on Linux x86-64, run these checks on the three programs. Confirm the five libav and libsw entries resolve to your replacement directory. Keep the host driver and system dependencies available.

~~~sh
for app in binarius-core binarius-serve binarius-perplexity
do
    /lib64/ld-linux-x86-64.so.2 --list "./bin/$app"
    "./bin/$app" --help
done
~~~

Users may modify the work for their own use and reverse engineer it to debug those modifications as provided by section 6 of the LGPL. Restrictions on the proprietary components do not override those rights. Third-party components retain their respective licenses.

