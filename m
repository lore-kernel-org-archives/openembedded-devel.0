Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12347.1798908068903411868
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GhtyG0X+;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso9037551c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908068; x=1799512868; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60VS6tBD7tIgq4RpA5Zblia6AITD3OLxGWRGzz+f9QI=;
        b=GhtyG0X+7Dly/IGJZqw9lHmMw7olsb1ccxxgbBbLvWYStc//TiADMt/Y0FcoRDHQpI
         5QH3jHte0B5H4JikHUJ1nLf7h+aT5DT/lugX8Ak0VKGLDmN40bF430dwKWc2VPtJE+Qy
         KTpAuJaGIXLmSrfLHvztWOsEjQrTc1CLGPYyNBazN/w5Mc4N0+e4KW/TjJYHA9Y3PEda
         780SCi9vKAHxEzMLVj2Y19KzarKqY9DP8EtgaQI/S643cPd7+kuAxVbfXJkVtOzvPo1+
         W/HT7qi0al0b05H27dBCgx9A21OeQJps8M/Mxl4yvYgL7l41fU3G92irhnvb4ufott3n
         N6uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908068; x=1799512868;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60VS6tBD7tIgq4RpA5Zblia6AITD3OLxGWRGzz+f9QI=;
        b=LUMd9ufY2VPlpSSF9QdtcjD6qqZgdyl253Kja2TQTqvS+sF0rQNfTGzRs55BHLbOgw
         +gPQ+Me01Nvacq3yAx6bKQc1Z5KCnnthMcfsJviNaj7QWuH25anbSgjL0NoCQf5Bh73v
         hZaMUQVS6o1c/phX7+Ukf+8vh9ec3uwMtNeyErM1mCVRvKMy23/AAN5tJC1ItdPWng5y
         lDYpCFX3yEHuAGLwCthTfjhcNlCQFdK+6/d3eRigxolq2vybAA7QdsjinepEExUd+C5E
         cJGa1zT+YjgtFe1ZA9Km0i3DAFIcHPbRUr5BxrtmKwqX67ZOAGTYBoEM+xjbt7g1VOQz
         GNxQ==
X-Gm-Message-State: AB4q+uE9efSNwauJLFb5Ruc65xBspBmO3LL2ZskM4korUEerfsAoW5zc
	J4DlbaUAV2nxfO0jxx/94NVAHwojfLl1w9IwX1J/D28B5ZwZrOQrWg88dMFbLkzQs6o=
X-Gm-Gg: AZFdTZfMfxbxT8UHO8u4EJakVoknLEjjXn27UO/vNZM2Uf0nfDDVFPvwpyrZe+PCaHQ
	bCWxBcu8JJpAm17kTuPrE0sRMSzBwir8ogew/LSNeAPvoL9VOGqC9CwJKQv4vEL0QQaxIaui7sC
	aZSLuFIccD8hbpaCTMBc4VgNCca9AfGOwE3TQjeZAzO+QLgNK8PXMgaS7Iwww0A1etPb8aJkFBt
	6BbXIu72xal47uiBewkWjAss5dOpvCd4m6OMh9jLRtaipNEkyzfDvGJG9aPZ9v2U/q++3M22/Rx
	26CDBoSDQqSuRKSSl9HkRW5SyqUyPiHKIgm89sPXXxWkxmVJgUDAc7p5rtOZqhBQZhNCqQvqdlu
	z2SW9f4L4UXyZLk5QtKXeDFEFjIIUIXtnGZhMhJWcAwHndldaQoKOVSpeJYlET+mIrI8C9KIDkF
	p15UPjYGq5CrZ4z/i9EkBRXrACDRTesA1HKs1CJegHgRNF+RdQ2RNPquDCDgEiQc+D+bJknonNW
	fPMHOknwKEeZ7zPnzXnkrSCD96zW4KgWpmICngTmrVwiZPtGlz3J9w5AfbtEf5tpM3Tt9zhQYnk
	qdZTRA8zvtcuRwH0xR1rN3iGOqrbVXgPvZgzhsxUJqAOsgokQayNNfVR1248FrlbvfurGYEnGiN
	BKr26+dhs1xIFbGtV5azrGnd4ajJqonBZXsrtexFE2LSvYJ3LJwwHn3sMG57FBcNnnurJCT3Z5L
	4pXvRM5HvgjXdW9IhVlcXQEIydDzpUM2+bmPIOgklFNin/2SsFJnba5hczbKwZ/eE/2QTKYz07i
	HCOaG7WysobQbHf1zfl8fopg6bqk41KPPev/Ts+BLc90mb/fptzR4nM+12UuLSUvTP09pghZqd2
	H8/Nl8lga6OVtcKgnpB8w7Hh6w==
X-Received: by 2002:a05:701b:4243:20b0:1c4:c124:eaac with SMTP id a92af1059eb24-1c9bc60f089mr39785889c88.15.1798908068073;
        Sat, 02 Jan 2027 08:41:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm124952039c88.14.2027.01.02.08.41.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/2] kernel-selftest: Raise the time limits of the cgroup and coredump tests
Date: Sat,  2 Jan 2027 08:41:04 -0800
Message-ID: <20270102164105.3684864-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164105.3684864-1-khem.raj@oss.qualcomm.com>
References: <20270102164105.3684864-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135277
Content-Type: text/plain; charset="utf-8"

The kselftest runner stops a test after 45 seconds unless the collection
has a settings file with another limit.

cgroup:test_cpu takes 44 seconds on an idle machine. Backport the
120 second limit from Linux 7.4.

coredump:coredump_socket_test and coredump:coredump_socket_protocol_test
take 3 and 8 seconds on an idle machine, but ran into the limit in CI
when the build host was busy. In a VM which competes with 16 busy loops
per CPU they need 49 and 181 seconds and pass. Raise their limit to 300
seconds.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest.bb        |  6 ++-
 ...-add-settings-file-with-a-longer-tim.patch | 48 +++++++++++++++++++
 ...mp-add-settings-file-with-a-longer-t.patch | 40 ++++++++++++++++
 3 files changed, 92 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch
 create mode 100644 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-coredump-add-settings-file-with-a-longer-t.patch

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index 41196f667c..a19d608e12 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -44,16 +44,18 @@ SRC_URI += "file://run-ptest \
             file://0001-selftests-net-udpgro_fwd-skip-the-UDP-tunnel-tests-w.patch \
             file://0001-selftests-net-icmp-skip-without-tcpdump.patch \
             file://0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch \
+            file://0001-selftests-coredump-add-settings-file-with-a-longer-t.patch \
             ${@bb.utils.contains('PACKAGECONFIG', 'mm', '${MM_PATCH}', '', d)} \
             ${@' '.join('file://%s;apply=no' % p for p in d.getVar('KERNEL_SELFTEST_BACKPORTS').split())} \
             "
 
-# Fixes merged in Linux 7.4 and tagged for stable. The sources come from the
-# kernel being built, so apply_backports skips those it already has.
+# Fixes merged in Linux 7.4, most of them tagged for stable. The sources come
+# from the kernel being built, so apply_backports skips those it already has.
 KERNEL_SELFTEST_BACKPORTS = "\
     0001-selftests-core-fix-unshare_test-with-large-fs.nr_ope.patch \
     0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch \
     0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch \
+    0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch \
 "
 
 # now we just test bpf and mm (formerly known as vm)
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch
new file mode 100644
index 0000000000..d5f14c690a
--- /dev/null
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-add-settings-file-with-a-longer-tim.patch
@@ -0,0 +1,48 @@
+From a6d4aee572e81144d6f0867a9c1af3020869d406 Mon Sep 17 00:00:00 2001
+From: Vishal Chourasia <vishalc@linux.ibm.com>
+Date: Tue, 29 Sep 2026 01:30:34 +0530
+Subject: [PATCH] selftests/cgroup: add settings file with a longer timeout
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The cgroup selftests lack a settings file, causing the kselftest runner
+to apply its default 45s timeout. The test_cpu binary now exceeds this
+limit, resulting in timeout failures that prevent the final test cases
+from reporting results:
+
+  not ok 2 selftests: cgroup: test_cpu # TIMEOUT 45 seconds
+
+Test execution times:
+|Test                  | Duration             |
+|----------------------|--------------------  |
+|cpu.weight (×4)       | ~10s each            |
+|test_cpucg_stats      |  2s CPU time         |
+|test_cpucg_nice       |  2s CPU time         |
+|test_cpucg_max        |  1000/HZ seconds     |
+|test_cpucg_max_nested |  1000/HZ seconds     |
+
+Total runtime: ~46s at HZ=1000, ~64s at HZ=100
+
+When executed independently, all nine test cases complete
+successfully (46.2s on a ppc64le HZ=1000 guest).
+
+Introduce a settings file that increases the timeout to 120 seconds,
+providing sufficient margin above the HZ=100 worst-case scenario.
+
+Upstream-Status: Backport [https://git.kernel.org/torvalds/c/a6d4aee572e8]
+Signed-off-by: Vishal Chourasia <vishalc@linux.ibm.com>
+Signed-off-by: Tejun Heo <tj@kernel.org>
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tools/testing/selftests/cgroup/settings | 1 +
+ 1 file changed, 1 insertion(+)
+ create mode 100644 tools/testing/selftests/cgroup/settings
+
+diff --git a/tools/testing/selftests/cgroup/settings b/tools/testing/selftests/cgroup/settings
+new file mode 100644
+index 00000000000000..6091b45d226baf
+--- /dev/null
++++ b/tools/testing/selftests/cgroup/settings
+@@ -0,0 +1 @@
++timeout=120
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-coredump-add-settings-file-with-a-longer-t.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-coredump-add-settings-file-with-a-longer-t.patch
new file mode 100644
index 0000000000..517b609baf
--- /dev/null
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-coredump-add-settings-file-with-a-longer-t.patch
@@ -0,0 +1,40 @@
+From f9c33dcc61846c2ced8f888f113d16aa71fca277 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 1 Jan 2027 13:31:24 -0800
+Subject: [PATCH] selftests/coredump: add settings file with a longer timeout
+
+The coredump selftests have no settings file, so the kselftest runner
+stops each of them after its default of 45 seconds. That is plenty on an
+idle machine, but coredump_socket_test and coredump_socket_protocol_test
+stream the core of a process with 128 threads several times, and are
+stopped while they still make progress when CPU time is scarce:
+
+  not ok 1 selftests: coredump: coredump_socket_protocol_test # TIMEOUT 45 seconds
+
+Run times in a 4 CPU x86_64 KVM guest, with busy loops on the host
+competing for the same CPUs:
+
+  busy loops per CPU    socket_test    socket_protocol_test
+                   0             3s                      8s
+                   2             9s                     31s
+                   8            28s                    102s
+                  16            49s                    181s
+
+All test cases pass when they are given enough time. Raise the timeout
+to 300 seconds.
+
+Upstream-Status: Submitted [https://lore.kernel.org/linux-kselftest/20270102010536.3919683-1-khem.raj@oss.qualcomm.com/]
+Assisted-by: Claude:claude-opus-5-6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tools/testing/selftests/coredump/settings | 1 +
+ 1 file changed, 1 insertion(+)
+ create mode 100644 tools/testing/selftests/coredump/settings
+
+diff --git a/tools/testing/selftests/coredump/settings b/tools/testing/selftests/coredump/settings
+new file mode 100644
+index 0000000..694d707
+--- /dev/null
++++ b/tools/testing/selftests/coredump/settings
+@@ -0,0 +1 @@
++timeout=300
