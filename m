Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25720.1798440302380885128
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AZiIxyXl;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so6099379eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440302; x=1799045102; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oYBQ7st3TbHFq29c2rCduvB77WRNfuFzhFHagV/rCdE=;
        b=AZiIxyXlWHNoDTQmIZ6KPt0e/RxuMyT+tBN5KI01hQv8pzgepWNIWnVGFN3WlqZ/BX
         HBFPfabUn4FcNakEHL5erjj3F1RaQBFhO1+I8AMUJltQihnDIHFy3EoJKg9r7Vg63K+y
         eJ3RCqf4ZrJw6pRuZkvFXPcG5OgGfb/eTROYniHM3+nQRlhkjVcv4JOugwm5W97QH/Y6
         IOjYVRVhLBsioaRZFMrF7v5k0bxPTW/C7cW/a1yIUvZJXihABWWTtbQRCx1r8s42u+/z
         gKtJepwbEesZU7mAohQTjD+4yJiIdZXXp8w+g3QA67mNL5fCV97uTWmYeJvoKMh1PHuw
         v2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440302; x=1799045102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oYBQ7st3TbHFq29c2rCduvB77WRNfuFzhFHagV/rCdE=;
        b=OALzqd5CXMhbG+MhH0dOjft+rhCcG/Uxm5ci84/qTn2vxTha/JpkIcg6NZwEHXwwM7
         zruggAWtyQd6ruAttVQVpxU1SD1F1+cWVkCuWd1n/xOfiiALXzZqgX8SCXIzS9rW2sjz
         KJh6CcRuNzv/DBRdKl67vgagW+5iygN/ZNCgFd3vPrFtpdglBvxk3DxmouVAOKf5y6Bs
         FWLPuljIpUFQesQeBfAPqUfusCIPfm6oepOGYJAs/TWHcUgxcrA7uIEZX9E6q90KQjMf
         Il/8iQPGWBmi/6URyZkLkAVrq/4fJDYmWq6rDOzVgEjfFCYUHuEjqZZ1aU9hh7E0fYlk
         E0AQ==
X-Gm-Message-State: AB4q+uGyTXrOCF3EdS89DU4rRLuSuUCI0febhAsIYwNUFU7eOSI+lhG6
	W6pY5nOfy5NTP2w8h8QNAPS/tjCZV9EsqUHpu+ahZMLUaL2zDlfeDI4Its38uKHgat4=
X-Gm-Gg: AZFdTZeJr0S+Sn3yYvu5pLfKSvx5tFUr+ZU71tAcdWcc2SBr6zjes0rYMU08ZoLpxH6
	QvRlB3ziuB109ky8qn1bMFCxucjWVtA8HU7oHVw+nC+o2RRRNW0kul5j6vWugLtgDjkAGkxl6h/
	OD7ZtPNMlXweGygA1V+1Onv+1Jqy/8zoFK8V1BN1MnWkYpe9WME04UecTLnq1lhMn2jYIhWh/La
	nkGsS8KZLQB5Z7vMTuPGTrcsafwpMfTt7sXeyZeX2SvPMX2dvjWlsayOZQTCQPbHDDn4E8nv/9e
	J9njqnrSugnnU+c5dBFoTIsddOuQAtsY0zHQiLttaeX/YSA7MKIqYcbNgrE5G84MyakBU6zgs5F
	+vnSEJOvzlwwsb4WuHQJMKUn+6Up2VGXzDI/3BQ4+KIEb3u+CjHD0a9uLi3cSdQ6GOYnB8q/mxN
	yJJtU/v8tx//gN+hT+Tn9jj4J4RaisFVYzhAgCBSN5SZjYOe26cBPfJX+grZHMcdhAjLTIMPht/
	rcsBgJFRqM5tJ9amn4LuDSMN21FgiP7jcoB/CVmAvdEeaUnWnWgtiC8TCLcM7urJnmkDrN6yHG+
	DYmacnhjaI63tHBogkXXMoNPthu5o7wQG8C5TB5W2yCuRMo1ShW9qXesCzanT8JVkXPiKCdM9Ld
	uonUA8yrQUxyVhQGWYt1v5BmZUtfpq0X2utuRz9AJrtHmqj1kX16j8uG2KHb+9mi2LNeIJwZRS7
	sMMKWjG/SZx6ozVRvEUZwcKSUQSdNnYSydbTwvck2g4Bs9FACVtSyygeE9ID0TY91xLJjZkX9k8
	7OQkSOln5sFjyyohZiXrBeneddYlB1yHmQhjLYjCiIJxAeIBEFQjEmVrp6Ke6vuD4DDegkTr4fw
	Xm6sjClXSokAcabaHQM0s+v4Bw==
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38b27a91a5cmr30421119eec.32.1798440301629;
        Sun, 27 Dec 2026 22:45:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 12/19] kernel-selftest: skip seccomp_benchmark
Date: Sun, 27 Dec 2026 22:44:41 -0800
Message-ID: <20261228064448.1120267-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135103
Content-Type: text/plain; charset="utf-8"

It compares averaged syscall timings that are only nanoseconds apart,
and fails when two estimates differ by more than 10%. That margin is too
small for timings on this scale: in a run that failed, the per-filter
cost was estimated as 22 ns and as 25 ns, which misses the limit by less
than 1 ns. The test's own source calls it noisy.

It failed in two CI rounds in a row on qemux86-64, once with the host
99% idle, while most rounds pass. It checks speed and not behaviour, so
skip it.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-kernel/kernel-selftest/kernel-selftest/run-ptest  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
index 99bf3f50a7..b64d003ba1 100755
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/run-ptest
@@ -17,11 +17,15 @@
 # landlock:fs_bench only reports timings, and walking its 10000 nested
 # directories takes about 90 seconds in qemu, twice the default timeout.
 #
+# seccomp:seccomp_benchmark compares syscall timings that differ by a few
+# nanoseconds, and now and then misses its 10% limit even on an idle host.
+#
 # cgroup:test_memcontrol triggers the OOM killer on purpose, and testimage
 # fails the run whenever dmesg has "Killed process". cgroup:test_kmem fails
 # intermittently under memory pressure in the test VM. Skip both.
 SKIP="-S ftrace:ftracetest-ktap -S filesystems:file_stressor \
       -S ptrace:vmaccess -S tty:tty_tiocsti_test -S landlock:fs_bench \
+      -S seccomp:seccomp_benchmark \
       -S cgroup:test_memcontrol -S cgroup:test_kmem"
 
 # sysmap_is_sealed can't tell at runtime whether the kernel seals the system
