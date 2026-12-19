Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16024.1797691860339928066
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 06:51:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aosFTvbk;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5043902eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 06:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691860; x=1798296660; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K60/TrkAaY6Ums8FvbSsqsJc8GDqOhQixyvu5CRDkC0=;
        b=aosFTvbk6yWPNkTH36IM4eOru25lsKIL4XNClmnSqMli5Wn6cWRgZQTdpC5C4+nYym
         A2zdryA3v187MxVFEZP2lN8dlzuf3WMEJim8l+UY7KI1s29XtqS1Shm5n+YowI9q4mWI
         df2U2V9dgdLDyUniCCvOD8UgKBhoDVEVXf8k8vAbC9gfCbhWYIRrKrnnxuyNyF/YVYWj
         pNlvGghA3u3rL+XaHJuIdOwOgsx7MlVJs7IPz5A6OIBQv3Fc83iNdUgc1W3v30fJ+oRD
         MkCJXsBMRv5oOdeVf4JTCBUGC/6h3whrW8606QnbErJrEVY9pGwwBxwmCU4VQGHChrnt
         Jq5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691860; x=1798296660;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K60/TrkAaY6Ums8FvbSsqsJc8GDqOhQixyvu5CRDkC0=;
        b=AvjEUtqSxH0pH8K6oDht+vQJx7c2+56r0oQRsFGnEfw7c67K+IYWyVEo0Z6QjyZ1ML
         3eEjtCi6FrswosbGefKRTKQrI720HX5Q98i5dBqLqnKIPqKwUbovNZt4z9VQP0HcS3iy
         OmY7VUIR6izyD6CF9fVrWt4aB269m9pu5pbUK77LAKD9NMW9p7h3rqdrj9p0tJkHYI7q
         aRiW7WV0fAFRaJ/AMiky851lfNgBoHAhlxrWGpqKayS6BPT1BJWmVSsr9+MzzgKT/FdO
         w8Ucoobq6T0g7Hqm3W5lkebSTs1Y/TKSNUep0WMEFcFgyN465N09RXlRc5BLQbLn+Gvi
         zTdg==
X-Gm-Message-State: AB4q+uFehKGw5e8jgpveicCZdox81tu+QjCsPavmO539HXocCVQzNIhd
	OVzsJ472a5wN1+kvELY/3mZ4R6qRzo/DdXG5VtuEoYYWE01uVs57qx8bBStIeX5UEIY=
X-Gm-Gg: AZFdTZfqB7tBUEl3a2oCC/NZ8duIKhxQ5s76z/GgQwUNZR7XdOrciITxrnXcbEOuEyv
	Ec5vSwMfA20+cfG7JUuHt4nTAGu5TAJ9EJFe0IjHMR6FjdnP2jFodgSENK/5fXP8KoMsrhwjm2M
	1g4P8/jsMD8wifgmpRYR8nm3fdgikAoi+Tk+FJdXfxqP09J5NaQdqmhBpH10yqV6XevSqvep+kI
	Hhb3GTofjc/J24d2aZsCsGLVqu1sYFhvbdp5q3fWsp/ozXBnLia1XkHzLyE4fM1I9rBDRKxkHBH
	IJxSjPpkbCmud8NkzBjCJFV21zGOsUrb5C4cf54bazmCJy1AfZ94LDobwzYkgFxz2wGEIAAKtXI
	FkXdzJI0W7kRxlJINUWAat+RRv/jUAZiA1zF1IP4YCxkDSKPvR9AmnXSYeGJdgi3g94n/ptKVf0
	KfEZo29WRIvTSDf5+49H0BAWuukk6VzI14dhGLxlPWzcBlTXR7OhM2hYcRDXJuGq0AHFuO675as
	Ok8BcdlR52xzuzE1wG0sxdO7/H7/ztILytvpppCO14+NGY6YEV/nEDmvaxcF5pdkWr6HxOgBgfp
	md1cH3w+M+pt9J7wsLZP64ThiGKclyukgWzWGrRN6wm9TIXUbQ9uBCcleXymvpgMqKuRExHDt0F
	mJdy+Y6yXG7oRiyt5MxGFykmL0spJS8yIAauqGLtG917SOtLvsOmYjkh/M+B4qJ+mDy0eec/Ymf
	p0YiJYohVxA3OcNHMpGO5cuGa+rNOWrMJGXU7qZOQJUw5NyU0HyngvhJs9VDyh7qutWuLuL/NxA
	GuthMDtzZOYgIyBQy0TKW+76hbGFfB+99mv/U3m1LKDQ35UlN9W52XSFU6e9lqoythrK1i+IzJz
	GFVSdIof8T9jbWP/ljas0bfdwCzbBOZ6mS9bq7RVuoR6Cj0=
X-Received: by 2002:a05:7300:7247:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38aa854bd2dmr324024eec.9.1797691859281;
        Sat, 19 Dec 2026 06:50:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm6841810eec.3.2026.12.19.06.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:50:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH] kernel-selftest: wait for the frozen state in test_freezer
Date: Sat, 19 Dec 2026 06:50:56 -0800
Message-ID: <20261219145056.197866-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 14:51:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134703
Content-Type: text/plain; charset="utf-8"

cgroup test_freezer fails nearly every round on a loaded CI host
(intelvm, load average 27-45). The wait helpers wake up on the first
inotify event from cgroup.events, which can be an older "populated 1"
notification, and then see "frozen 0". test_cgfreezer_ptrace also
checks the state before the tracee has entered the frozen state.

Add a selftest patch that drains the events until the expected state
shows up, and gives the ptrace case up to a second to settle. In a
loaded 4-vCPU guest this took test_freezer from 15 failures in 20 runs
to 2 (both in test_cgfreezer_ptrace).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest.bb        |   1 +
 ...-wait-for-the-frozen-state-in-test_f.patch | 153 ++++++++++++++++++
 2 files changed, 154 insertions(+)
 create mode 100644 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index a5c80b1a23..46c2ad72e5 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -46,6 +46,7 @@ SRC_URI += "file://run-ptest \
             file://0001-selftests-net-udpgro_fwd-don-t-hang-when-the-iperf3-.patch \
             file://0001-selftests-net-udpgro_fwd-skip-the-UDP-tunnel-tests-w.patch \
             file://0001-selftests-net-icmp-skip-without-tcpdump.patch \
+            file://0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch \
             ${@bb.utils.contains('PACKAGECONFIG', 'mm', '${MM_PATCH}', '', d)} \
             "
 
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch
new file mode 100644
index 0000000000..0acb87de4e
--- /dev/null
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch
@@ -0,0 +1,153 @@
+From 43430c7f97861f2f9e7b060b8712f537cb695f71 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 16 Dec 2026 05:04:46 -0800
+Subject: [PATCH] selftests/cgroup: wait for the frozen state in
+ test_freezer
+
+cg_freeze_wait() and cg_enter_and_wait_for_frozen() wake up on the first
+inotify event on cgroup.events and then check "frozen". kernfs sends the
+notifications from a workqueue, so the first event can be an older one:
+the "populated 1" from the task that was just moved into the cgroup.
+On a loaded host this happens often, and the test sees "frozen 0":
+
+  Cgroup /sys/fs/cgroup/cg_test_stopped isn't frozen
+  not ok 8 test_cgfreezer_stopped
+
+Neither helper reads the event, so poll() keeps returning at once and
+the retry loop in cg_enter_and_wait_for_frozen() can't wait for the
+next one.
+
+Add cg_wait_for_frozen(), which consumes each event and checks the state
+until it is the expected one, and use it in both helpers.
+
+test_cgfreezer_ptrace also checks "frozen 1" right after waitpid()
+returns for PTRACE_INTERRUPT. ptrace_stop() wakes up the tracer before
+the tracee calls cgroup_enter_frozen(), so the cgroup can still be
+unfrozen for a moment. Give it up to a second to settle.
+
+In a 4-vCPU KVM guest on a host with all CPUs busy, test_freezer failed
+15 of 20 runs (ptrace, stopped, vfork, tree, time_migrate). Draining the
+event fixed all but test_cgfreezer_ptrace, which failed 2 of 20 at its
+post-waitpid check.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tools/testing/selftests/cgroup/test_freezer.c | 68 ++++++++++++++-----
+ 1 file changed, 51 insertions(+), 17 deletions(-)
+
+diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
+index f28bb02..79fa4a7 100644
+--- a/tools/testing/selftests/cgroup/test_freezer.c
++++ b/tools/testing/selftests/cgroup/test_freezer.c
+@@ -44,6 +44,53 @@ static int cg_check_frozen(const char *cgroup, bool frozen)
+ 	return 0;
+ }
+ 
++/*
++ * Wait for cgroup.events to report the given frozen state. Any change of
++ * cgroup.events wakes up the inotify fd, and kernfs sends the notifications
++ * from a workqueue, so the event can be an older one, e.g. "populated 1"
++ * from the task that just entered the cgroup. Consume each event and check
++ * the state until it is the expected one.
++ */
++static int cg_wait_for_frozen(const char *cgroup, int fd, bool frozen)
++{
++	const char *state = frozen ? "frozen 1" : "frozen 0";
++	char buf[4096];
++	int attempts;
++
++	for (attempts = 0; attempts < 10; attempts++) {
++		if (cg_wait_for(fd))
++			return -1;
++
++		/* Consume the event, or poll() keeps returning at once */
++		if (read(fd, buf, sizeof(buf)) < 0)
++			return -1;
++
++		if (!cg_read_strstr(cgroup, "cgroup.events", state))
++			return 0;
++	}
++
++	return cg_check_frozen(cgroup, frozen);
++}
++
++/*
++ * Check that the cgroup is frozen, giving its tasks some time to re-enter
++ * the frozen state: a task leaves it briefly when it is woken up for a
++ * ptrace stop, and ptrace_stop() wakes up the tracer before the task
++ * enters the frozen state again.
++ */
++static int cg_check_frozen_settled(const char *cgroup)
++{
++	int attempts;
++
++	for (attempts = 0; attempts < 100; attempts++) {
++		if (!cg_read_strstr(cgroup, "cgroup.events", "frozen 1"))
++			return 0;
++		usleep(10000);
++	}
++
++	return cg_check_frozen(cgroup, true);
++}
++
+ /*
+  * Freeze the given cgroup.
+  */
+@@ -60,7 +107,6 @@ static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
+ 					bool frozen)
+ {
+ 	int fd, ret = -1;
+-	int attempts;
+ 
+ 	fd = cg_prepare_for_wait(cgroup);
+ 	if (fd < 0)
+@@ -70,15 +116,7 @@ static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
+ 	if (ret)
+ 		goto out;
+ 
+-	for (attempts = 0; attempts < 10; attempts++) {
+-		ret = cg_wait_for(fd);
+-		if (ret)
+-			break;
+-
+-		ret = cg_check_frozen(cgroup, frozen);
+-		if (ret)
+-			continue;
+-	}
++	ret = cg_wait_for_frozen(cgroup, fd, frozen);
+ 
+ out:
+ 	close(fd);
+@@ -104,11 +142,7 @@ static int cg_freeze_wait(const char *cgroup, bool freeze)
+ 		goto out;
+ 	}
+ 
+-	ret = cg_wait_for(fd);
+-	if (ret)
+-		goto out;
+-
+-	ret = cg_check_frozen(cgroup, freeze);
++	ret = cg_wait_for_frozen(cgroup, fd, freeze);
+ out:
+ 	close(fd);
+ 	return ret;
+@@ -616,7 +650,7 @@ static int test_cgfreezer_ptrace(const char *root)
+ 	 * Cgroup has to remain frozen, however the test task
+ 	 * is in traced state.
+ 	 */
+-	if (cg_check_frozen(cgroup, true))
++	if (cg_check_frozen_settled(cgroup))
+ 		goto cleanup;
+ 
+ 	if (ptrace(PTRACE_GETSIGINFO, pid, NULL, &siginfo))
+@@ -625,7 +659,7 @@ static int test_cgfreezer_ptrace(const char *root)
+ 	if (ptrace(PTRACE_DETACH, pid, NULL, NULL))
+ 		goto cleanup;
+ 
+-	if (cg_check_frozen(cgroup, true))
++	if (cg_check_frozen_settled(cgroup))
+ 		goto cleanup;
+ 
+ 	ret = KSFT_PASS;
