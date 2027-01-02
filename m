Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12289.1798908069594136840
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=US0yHDC6;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1eb80cc42f7so12086c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908069; x=1799512869; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WTd7g/cyfBaqNx5avdv3VmUrXqaY6ZWTQgHAIk32OW0=;
        b=US0yHDC6TPtOfcDKB6vMwCMenEfqfrgYgIqUA1KOWdZEUEIRzi2p7QAW4a4CLTvAbt
         kCMEE5MAuDG/5kC6OQVHfPV8umYhe59JbWKtNV9UgoEuCVKufEGrGzwWAijcQotoouJW
         n1WCIndc8/FMVvmWmadzV90Ngq9nQLfdhZVWyDOKZYtVDLKDoopxZDybHkols90lftt9
         95nvvWuut0BJy5uwtmIVF12WDLO2OcvKZo8aUls8kvfi9QrfVsJp8yqlj57cnhM3xinf
         MvNH6fdA5Sal5P1MXtrjfK4HY1QfSE9zkdlNnG5Is03kC4lZnzpkZB3hVdFPEemVOvZI
         +2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908069; x=1799512869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WTd7g/cyfBaqNx5avdv3VmUrXqaY6ZWTQgHAIk32OW0=;
        b=UO9S4kApVJc+v/T6tq+A8eYvXEdao0dRNCDuS5oOvcPK4HbBAmtC+uR/vYFsLFIWkB
         lsTWURM6QuDry/Fx57+3w6kfZtn58XuKaqFQlEUhdplRNFygyCS4C3hWMr9EjrJNtgj0
         xcX0vwUaJdRLrrsE3PKaP75LfJ1oQ5oNbgaNVcUsXcX7YCz+58qU3fSu9/Fo03t5Mp5S
         Cp83DT4OsutEdSPHc3vggD8Ct7wPM63lftQK2b6U4/5H8nr+8RrlmTgeeNadyHxWBn1R
         Ku5Q8kdmCc+rUvWg0q/wcFJoVmvms25OKD5EiARxaCnMy//NZG+Hm8zTNk03dfcHef1Z
         d6XA==
X-Gm-Message-State: AB4q+uFsVkl90h/biV7ROnM5h98eQUt2om8jdFhYydlvggh5IJ+a6XFd
	POZHlgS73WW4rjiW8AgyAWcQH+JYcr+NKl4XLqH53LJRgvA6vSdUIeLU/CYNRtIO/Go=
X-Gm-Gg: AZFdTZePns5x+HGuFUHJs6lKgJqP2Z6aoMVp1NGNaD1FXtLgIwaBREG3fsL0Ei5skFa
	hggTGC5rZT5xWbwS2XX93u3qZkdYU8JVOJYztsF+hnMMKPIoBvVB8n41HB4fvFyDuCkEGSfGHvC
	/G/e1L9ObXudTXLpSMzqY0zngHgSLAM0cdvZFOCCR2Qy2mrki0/JVxgHLfObBuAzTa0AyZFrE80
	CHZoIxrDufH5NgueKUjO6A2pDus+roGXurRMyHTBYVP8AJP/mh38V1EPp/BLy72wY52ccm9KTGi
	AD2KH1eEILSCXvorIUyeNV44iXXSGMFbAOsjTZVRwXdkGsQLRgW39scTnUY+BEa/nnrwN0EUbMi
	raieR4DIJJMywW1sxJMPzuPvyn926MJnuI9iJ5g0DW8ZT3g/a3zCiPZt7+9/YyUdbQgmV3pC58d
	BumUZY8JAZjfDHcGdLAZYSwMpa7i3cc/oDHnK12fTFUbHOqw/ZggrNl9FerO4Mk4O8JT/mY3XSf
	PT2QOD2clIIrAhVqhC8/w5lELkJJxFzmY7kvLkIcg+0Bqnc/lFG+ct2jDvdkOeyOGu0fuqLvSai
	spMpDJ+H0z2WFDXpaE3QRPx3qw45mrAi5Xcq0CV5PUfPbNe/PjPNn3bYYYkA3oClDmkXg0rpKj6
	2a61ErvRNQ2e0z/KgeZcNWKuRq0a2wiyBzwuNmnjkQCiZxtL9tUt8vXeNRhnKu03relqHXH5ons
	4bOxa9h9G6cYOxHmLGFxPCr0zN9jHVecLqY7izSsYLo1u8B4vY/p8wiXOTCQ4g2W8/Gj/wYArNZ
	/ywva2T3m3cAnWNdvbC2547UxctJd0dNx6J8RKMFUIIgpeJ12EZFFMH8z4uMe3k5vv+hs5e0q5U
	TZdtd2qyO68PotCAWBRZGJQ2mA==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:f62f:962c with SMTP id a92af1059eb24-1c9b60cecafmr32072763c88.5.1798908068922;
        Sat, 02 Jan 2027 08:41:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm124952039c88.14.2027.01.02.08.41.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/2] kernel-selftest: Skip cgroup:test_cpu in virtual machines
Date: Sat,  2 Jan 2027 08:41:05 -0800
Message-ID: <20270102164105.3684864-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164105.3684864-1-khem.raj@oss.qualcomm.com>
References: <20270102164105.3684864-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135278
Content-Type: text/plain; charset="utf-8"

test_cpu checks that the CPU usage of its processes matches the elapsed
time within 1%. In a virtual machine that depends on how busy the host
is: with two busy loops per CPU on the host, a process which should have
used 2 seconds of CPU time only got 0.7 seconds, and test_cpucg_stats
and test_cpucg_nice fail. This made the ptest fail in CI whenever other
builds used all of the host's CPUs.

Skip it when the CPU reports a hypervisor, and keep running it on real
hardware.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest/run-ptest              | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
index 7e752f8c82..9176ba8c95 100755
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
@@ -28,6 +28,13 @@ SKIP="-S ftrace:ftracetest-ktap -S filesystems:file_stressor \
       -S seccomp:seccomp_benchmark \
       -S cgroup:test_memcontrol -S cgroup:test_kmem"
 
+# cgroup:test_cpu expects the CPU usage of its processes to match the elapsed
+# time within 1%. In a virtual machine that depends on how busy the host is,
+# so only run it on real hardware.
+if grep -q '^flags.* hypervisor' /proc/cpuinfo; then
+    SKIP="$SKIP -S cgroup:test_cpu"
+fi
+
 # sysmap_is_sealed can't tell at runtime whether the kernel seals the system
 # mappings, so skip it when the running kernel's config says it doesn't.
 if [ -r /proc/config.gz ] && \
