package org.videolan.libvlc.util;

import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import androidx.core.view.MotionEventCompat;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes.dex */
public class VLCUtil {
    private static final int ELF_HEADER_SIZE = 52;
    private static final int EM_386 = 3;
    private static final int EM_AARCH64 = 183;
    private static final int EM_ARM = 40;
    private static final int EM_MIPS = 8;
    private static final int EM_X86_64 = 62;
    private static final int SECTION_HEADER_SIZE = 40;
    private static final int SHT_ARM_ATTRIBUTES = 1879048195;
    public static final String TAG = "VLC/LibVLC/Util";
    private static final String URI_AUTHORIZED_CHARS = "'()*";
    private static String errorMsg = null;
    private static boolean isCompatible = false;
    private static MachineSpecs machineSpecs = null;
    private static final String[] CPU_archs = {"*Pre-v4", "*v4", "*v4T", "v5T", "v5TE", "v5TEJ", "v6", "v6KZ", "v6T2", "v6K", "v7", "*v6-M", "*v6S-M", "*v7E-M", "*v8"};

    public static class MachineSpecs {
        public float bogoMIPS;
        public float frequency;
        public boolean hasArmV6;
        public boolean hasArmV7;
        public boolean hasFpu;
        public boolean hasMips;
        public boolean hasNeon;
        public boolean hasX86;
        public boolean is64bits;
        public int processors;
    }

    public static String getErrorMsg() {
        return errorMsg;
    }

    public static String[] getABIList21() {
        String[] abis = Build.SUPPORTED_ABIS;
        if (abis == null || abis.length == 0) {
            return getABIList();
        }
        return abis;
    }

    public static String[] getABIList() {
        String[] abis = {Build.CPU_ABI, Build.CPU_ABI2};
        return abis;
    }

    /* JADX WARN: Removed duplicated region for block: B:155:0x0287  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x028c  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x0310  */
    /* JADX WARN: Removed duplicated region for block: B:201:0x0333 A[Catch: all -> 0x0343, NumberFormatException -> 0x034a, IOException -> 0x0350, TRY_LEAVE, TryCatch #20 {IOException -> 0x0350, NumberFormatException -> 0x034a, all -> 0x0343, blocks: (B:199:0x0325, B:201:0x0333), top: B:254:0x0325 }] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x011f A[PHI: r0
      0x011f: PHI (r0v7 'elf' org.videolan.libvlc.util.VLCUtil$ElfData) = (r0v6 'elf' org.videolan.libvlc.util.VLCUtil$ElfData), (r0v139 'elf' org.videolan.libvlc.util.VLCUtil$ElfData) binds: [B:27:0x0078, B:29:0x0080] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean hasCompatibleCPU(android.content.Context r27) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1072
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.videolan.libvlc.util.VLCUtil.hasCompatibleCPU(android.content.Context):boolean");
    }

    public static MachineSpecs getMachineSpecs() {
        return machineSpecs;
    }

    private static class ElfData {
        String att_arch;
        boolean att_fpu;
        int e_machine;
        int e_shnum;
        int e_shoff;
        boolean is64bits;
        ByteOrder order;
        int sh_offset;
        int sh_size;

        private ElfData() {
        }
    }

    private static File searchLibrary(ApplicationInfo applicationInfo) {
        String[] libraryPaths;
        if ((applicationInfo.flags & 1) != 0) {
            String property = System.getProperty("java.library.path");
            libraryPaths = property.split(":");
        } else {
            libraryPaths = new String[]{applicationInfo.nativeLibraryDir};
        }
        if (libraryPaths[0] == null) {
            Log.e(TAG, "can't find library path");
            return null;
        }
        for (String libraryPath : libraryPaths) {
            File lib = new File(libraryPath, "libvlcjni.so");
            if (lib.exists() && lib.canRead()) {
                return lib;
            }
        }
        Log.e(TAG, "WARNING: Can't find shared library");
        return null;
    }

    private static ElfData readLib(File file) {
        RandomAccessFile in = null;
        try {
            in = new RandomAccessFile(file, "r");
            ElfData elf = new ElfData();
            if (!readHeader(in, elf)) {
                return null;
            }
            switch (elf.e_machine) {
                case 3:
                case 8:
                case EM_X86_64 /* 62 */:
                case EM_AARCH64 /* 183 */:
                    return elf;
                case MotionEventCompat.AXIS_GENERIC_9 /* 40 */:
                    in.close();
                    in = new RandomAccessFile(file, "r");
                    if (!readSection(in, elf)) {
                        return null;
                    }
                    in.close();
                    in = new RandomAccessFile(file, "r");
                    if (readArmAttributes(in, elf)) {
                        return elf;
                    }
                    return null;
                default:
                    return null;
            }
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        } finally {
            close(in);
        }
        close(in);
    }

    private static boolean readHeader(RandomAccessFile in, ElfData elf) throws IOException {
        ByteOrder byteOrder;
        byte[] bytes = new byte[ELF_HEADER_SIZE];
        in.readFully(bytes);
        if (bytes[0] != 127 || bytes[1] != 69 || bytes[2] != 76 || bytes[3] != 70 || (bytes[4] != 1 && bytes[4] != 2)) {
            Log.e(TAG, "ELF header invalid");
            return false;
        }
        elf.is64bits = bytes[4] == 2;
        if (bytes[5] == 1) {
            byteOrder = ByteOrder.LITTLE_ENDIAN;
        } else {
            byteOrder = ByteOrder.BIG_ENDIAN;
        }
        elf.order = byteOrder;
        ByteBuffer buffer = ByteBuffer.wrap(bytes);
        buffer.order(elf.order);
        elf.e_machine = buffer.getShort(18);
        elf.e_shoff = buffer.getInt(32);
        elf.e_shnum = buffer.getShort(48);
        return true;
    }

    private static boolean readSection(RandomAccessFile in, ElfData elf) throws IOException {
        byte[] bytes = new byte[40];
        in.seek(elf.e_shoff);
        for (int i = 0; i < elf.e_shnum; i++) {
            in.readFully(bytes);
            ByteBuffer buffer = ByteBuffer.wrap(bytes);
            buffer.order(elf.order);
            int sh_type = buffer.getInt(4);
            if (sh_type == SHT_ARM_ATTRIBUTES) {
                elf.sh_offset = buffer.getInt(16);
                elf.sh_size = buffer.getInt(20);
                return true;
            }
        }
        return false;
    }

    private static boolean readArmAttributes(RandomAccessFile in, ElfData elf) throws IOException {
        byte[] bytes = new byte[elf.sh_size];
        in.seek(elf.sh_offset);
        in.readFully(bytes);
        ByteBuffer buffer = ByteBuffer.wrap(bytes);
        buffer.order(elf.order);
        if (buffer.get() != 65) {
            return false;
        }
        while (true) {
            if (buffer.remaining() <= 0) {
                break;
            }
            int start_section = buffer.position();
            int length = buffer.getInt();
            String vendor = getString(buffer);
            if (vendor.equals("aeabi")) {
                while (buffer.position() < start_section + length) {
                    int start = buffer.position();
                    int tag = buffer.get();
                    int size = buffer.getInt();
                    if (tag != 1) {
                        buffer.position(start + size);
                    } else {
                        while (buffer.position() < start + size) {
                            int tag2 = getUleb128(buffer);
                            if (tag2 == 6) {
                                int arch = getUleb128(buffer);
                                elf.att_arch = CPU_archs[arch];
                            } else if (tag2 == 27) {
                                getUleb128(buffer);
                                elf.att_fpu = true;
                            } else {
                                int tag3 = tag2 % 128;
                                if (tag3 == 4 || tag3 == 5 || tag3 == 32 || (tag3 > 32 && (tag3 & 1) != 0)) {
                                    getString(buffer);
                                } else {
                                    getUleb128(buffer);
                                }
                            }
                        }
                    }
                }
            }
        }
        return true;
    }

    private static String getString(ByteBuffer buffer) {
        char c;
        StringBuilder sb = new StringBuilder(buffer.limit());
        while (buffer.remaining() > 0 && (c = (char) buffer.get()) != 0) {
            sb.append(c);
        }
        return sb.toString();
    }

    private static int getUleb128(ByteBuffer buffer) {
        int c;
        int ret = 0;
        do {
            c = buffer.get();
            ret = (ret << 7) | (c & 127);
        } while ((c & 128) > 0);
        return ret;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x003e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static android.net.Uri UriFromMrl(java.lang.String r8) {
        /*
            if (r8 != 0) goto L4
            r0 = 0
            return r0
        L4:
            char[] r0 = r8.toCharArray()
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            int r2 = r0.length
            r3 = 2
            int r2 = r2 * r3
            r1.<init>(r2)
            r2 = 0
        L11:
            int r4 = r0.length
            if (r2 >= r4) goto L44
            char r4 = r0[r2]
            r5 = 37
            if (r4 != r5) goto L3e
            int r5 = r0.length
            int r5 = r5 - r2
            r6 = 3
            if (r5 < r6) goto L3e
            java.lang.String r5 = new java.lang.String     // Catch: java.lang.NumberFormatException -> L3d
            int r6 = r2 + 1
            r5.<init>(r0, r6, r3)     // Catch: java.lang.NumberFormatException -> L3d
            r6 = 16
            int r5 = java.lang.Integer.parseInt(r5, r6)     // Catch: java.lang.NumberFormatException -> L3d
            java.lang.String r6 = "'()*"
            int r6 = r6.indexOf(r5)     // Catch: java.lang.NumberFormatException -> L3d
            r7 = -1
            if (r6 == r7) goto L3c
            char r6 = (char) r5     // Catch: java.lang.NumberFormatException -> L3d
            r1.append(r6)     // Catch: java.lang.NumberFormatException -> L3d
            int r2 = r2 + 2
            goto L41
        L3c:
            goto L3e
        L3d:
            r5 = move-exception
        L3e:
            r1.append(r4)
        L41:
            int r2 = r2 + 1
            goto L11
        L44:
            java.lang.String r2 = r1.toString()
            android.net.Uri r2 = android.net.Uri.parse(r2)
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: org.videolan.libvlc.util.VLCUtil.UriFromMrl(java.lang.String):android.net.Uri");
    }

    public static String encodeVLCUri(Uri uri) {
        return encodeVLCString(uri.toString());
    }

    public static String encodeVLCString(String mrl) {
        char[] array = mrl.toCharArray();
        StringBuilder sb = new StringBuilder(array.length * 2);
        for (char c : array) {
            if (URI_AUTHORIZED_CHARS.indexOf(c) != -1) {
                sb.append("%").append(Integer.toHexString(c));
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    private static void close(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException e) {
            }
        }
    }
}
