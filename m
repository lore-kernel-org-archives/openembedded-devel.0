Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25719.1798440301442064761
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LnTfPKrz;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso9379766eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440301; x=1799045101; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7WGPSj5CWO1jWZZE76S0ZN/MFKmlTyBbA4x1ZumaxU=;
        b=LnTfPKrzZ3oult/v1hWtNV29yPNiZEICBM2vp51wqkXvtS7Jbxgsl5+D4VcrJCj3o8
         /VYvVDmk6wwxgPG/mf/8k/wYJW4NSuye6Rvacsb1CPhom6iF1TOZryPqzJ6YQq8f22Uv
         yTAICP2sJjEzT74e3i16KjR764SI+ALDMOqITIHkOYULJIoG82TFzL3MBo8kZ+p7RJ9E
         0IWLT10c7n8nwCabvUm3cSWUZJAD85cv0kh6IODh9ImXfOIioGFKMb/xsinSY0gHqg39
         RJ40UrHa8Yx4yV7EEk5JFFCjuhuwXCH8ELbiRWsXmkHMjul7JRLv+wypvYD31V+YLSF7
         MeWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440301; x=1799045101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X7WGPSj5CWO1jWZZE76S0ZN/MFKmlTyBbA4x1ZumaxU=;
        b=ArR97iBYJwzV2NKTkHeXU1kZ198e5R6E+yuxDraIARSvG95AvNPWdLi8s4agyln0r6
         ajUN5WvMrDRU662wXoKdPbRgZ8UYvrSB64lZ3GIK5Oib98VTaEC2CI+pa+maOYuHkDfW
         h721UYT1M2nDP/J3jQwk2hZd+9jVMYJw7u45gQ1KEOj1i+Ib1PfOW4TFvCTZYCDdwrt5
         MqIuoBkbMdiaGdZg0/MUeUVkKi+tUnNFdpKG8G0Nw542HMSNbjWATIpmD0m+4Q0/9MGZ
         QJsZ5pnzgONuCsB7mSE1GaopI3fy9evPA/g8F234qijwfLuljkmqLFig9hIvqc7w//Ac
         QuKA==
X-Gm-Message-State: AB4q+uGE2k2wXz03bcbKNlyCJlsjOT3XcVw0LdN6RHCghm8ddGycZeZ+
	XCJ91YRCpgvRq9aLICVrvmXev6vpbHHFmKn4R4QOyf6ugOZ211OSzVVuAerSJQ19opI=
X-Gm-Gg: AZFdTZftVd/UZi1gM63jI+OIaFGlwNSstMLIjLGg8/1XjGcdsCH/HGqichPgIfyO2yZ
	5m77sByC7KeDj67SiSsuikxHH0NlQJwW2nWCDP8Ty4JfAk0fz1suT0Cu/z4Icn3mM0zSPmaaCvX
	S02pVruV+lcQteTpp6R2AOKLC6Hddzp9i7ONF7nXfpmBXZp0HX+WsDrtSeCBFv3z8SymzaN9pTr
	I79YSJjTo/04Ygf2b++dvXMb+eo3nxHq3Rr7IQckV+PYX4C+qP9nnyiO7orLcm1TGRTBus2/VvK
	Zo03qaCb6XixTQW3CdmPprGjADUjZdvwZPp3KAEMvqg0/AaWwEr8h3KfesBL9gqkgDLqF10TpDA
	e2JyLbA8FpkxCFwV0ynpkZ31Z+LMM9MKyrqD/EroQvHwxWTLUOqmOERweg7uv1EorHFlbD5NBPl
	6oPtSEKJjXVcJpL3SBk2FG5yrDKMz0/xxu7b5ChBR1Fd6rK4RkSry/JmbVYeGmO3WmI3D5djop+
	kP3ergDv9MFFh2uUX76MN+wISR1wHruO90+tz1NSEiZq8wndjUyKHjqAsjb8KRuO0QYJSco/wNp
	ft8xEL3jGfFwQ9asfNREoeleYTDAIFwE0yqEA9FnAXL1wGB66BpUY/CkXJqHg5VyvzVCemd9u3N
	ZDXSfScHFaNIaMOPZCzapJ6JI0eeJjdQwJ+8Q6PjnStwXyqEhv5JfFyjb1fPCMHYmLqDbhwwHBm
	VnZaolnumRhRqKcvJgOykA6guQMQqV4sANemzlSKJrxz64NhDuWzxMN+e8Xl2bjEe2e7N9mgIDJ
	d/M6fJk6NRthuhDlOKNFaqZhe8aocau1q33CH9Zv1yzJ4MyINufOG2HIDTqfp/xdiz5msYU8ijR
	dxzavo4/rIkBqMx6o+UT2SaQefrfxF/nC5KTp/tOUK31/UQ=
X-Received: by 2002:a05:7301:1983:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-38b27833b89mr29829786eec.22.1798440300747;
        Sun, 27 Dec 2026 22:45:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 11/19] kernel-selftest: print the output of failing tests
Date: Sun, 27 Dec 2026 22:44:40 -0800
Message-ID: <20261228064448.1120267-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135102
Content-Type: text/plain; charset="utf-8"

run_kselftest.sh -s writes the output of the tests only to output.log
inside the VM, so the ptest log shows that a test failed but not why.
seccomp:seccomp_benchmark fails now and then in CI, and the timings it
measured are lost each time.

When a test fails, print its part of output.log to the ptest log.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest/run-ptest       | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
index 3c4b4993c1..99bf3f50a7 100755
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
@@ -107,6 +107,8 @@ fi
 # Turn the runner's per-test TAP lines ("ok 3 selftests: cgroup: test_core",
 # "not ok 4 ... # exit=1", "ok 5 ... # SKIP") into PASS:/FAIL:/SKIP: lines
 # that ptest log parsers understand, keeping the original output too.
+# With -s the output of the tests only goes to output.log, where the Nth
+# "timeout set to" line starts test N: print that part when a test fails.
 /usr/kernel-selftest/run_kselftest.sh -s $SKIP 2>&1 | awk '
 { print; fflush() }
 /^(not )?ok [0-9]+ selftests: / {
@@ -120,5 +122,16 @@ fi
     sub(/ *#.*$/, "", name)
     sub(/: /, ":", name)
     print res ": " name
+    if (res == "FAIL") {
+        log_file = "/usr/kernel-selftest/output.log"
+        n = 0
+        while ((getline line < log_file) > 0) {
+            if (line ~ /^# timeout set to /)
+                n++
+            if (n == $3)
+                print line
+        }
+        close(log_file)
+    }
     fflush()
 }'
