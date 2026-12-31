Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30120.1798694630601132017
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nJAnC3IW;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so10473275c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694630; x=1799299430; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IcPPJcSxFPHG8+Ha6jSfIoLQRvsrRub3HoWAKvWGB3s=;
        b=nJAnC3IWLCxppvy3ogZJqu555zlOJ/vlaFvGWG3xGOwOR6hvxKScs/ANvAP9+vaA2N
         nItN+LuBlQUt4g2/2hMZOHzdnmsJznifjBAoXRAaTZjEtVbdohYDJ++C6U5zY4oFTiu7
         pwhunPLZXtFEPlu66OQWafKZrQcB8WGe6yP+csn3vK6cYtr96CPpNmraVduX/yQ50mDh
         ykE4CSczA3Vw7THT8HgmDlVILdoIDmP6rEJ+ROAhMPPZQ1esCjrH0hMwGgXJc9kAUyEn
         nXOpAdemaG2mHyTkZyOvPAJGGvYhCDk0J5b9DM4P5C2oaL2473N4aZ7szEz/56MN7iLI
         Ssnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694630; x=1799299430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IcPPJcSxFPHG8+Ha6jSfIoLQRvsrRub3HoWAKvWGB3s=;
        b=Dd/xvivnRdw6XyAgH+GGvM+MgMuz5vYZ/u+4mFpagEkNAnY5hO6NI0piasvIW/vNAb
         F6cwTSITv3cF2mcrcbBma/lC35QPPn/Lkw4E2ZJFdVUSVWZZzb/yh4L7t2BCJkwy9IEP
         nnUq0sVGaxzYK/eJWdajiH2ZAr3J4U7Q5vECCprHSMhQEi3S98dq5iD2PY6/ybkqTVXj
         tKdbHgKDo4mzvEjHoRtb/J3q7ArM0Ki4ruUYlTtsZZLjc02TrQ49snXEeKxMFHysRjTo
         3vHSns+qTvWc3S3R3fXwfdHbD//vma0tC3Q5K6+2WjnF9YX2gR6vgVpd0/9URu4hefX5
         xbeg==
X-Gm-Message-State: AB4q+uE48KpMXikasEguZcmHdXcBzbMnp1RHUTsD7soKEYD5UmsjGlNe
	Bv/Fae0RvC1++2qaVccILKcoj/u+RRJXLexPjPz7inCW5ZWOw5wGqX5+ixt6J7hszLc=
X-Gm-Gg: AZFdTZeyFKhYwIHABDD8cBvd4wkaIqucpZn8x+LZDXfLXlDNPeshUvkIjC65bHxMMId
	Og38Rm14kmsTJWxjMoZICwhY+MmEOzEhh/U8OT2g2IVux31kfZU6SsGT3BL+uuSpvK9ln7SRcmY
	np0ta7qa53/0TUgoXsp3TNekg4ocYafOjt0OgEnJ4ns1MjEWtXWJF0e/XAVgTXQz1LiHq71GuGt
	A7UHUYVOP0vgonEtC9G4zKtfe5yw1tGlhqpXc0WvzvsDf74a/TKLLc3jHj5nkZurr5Z5XRS6qI6
	q+C67p428ocO77817l66XoWRKDESqyau49S1+RfDkUicwdspqGGTPyYFk+GDRzUiYkFpjlDY46n
	29u1LR0dJUgz5Yx+XatJxLc31uQo2iJmh0tcIhhWoVKZSD5V8ik1YUvlI4A+Sb10DCQGu/2Tcf+
	MSB51ZAu8on1H/OmATRTxwVo23Qx8vIDNnQgm7BzJHB6Rs8Sh0dqYtJt7cYz7eX42/CxqrQv4Dr
	rV7omO3SIZD2nDMBhCUUUDZ/ER56jrhyllJiW+aUMbitNu1bfEPCNDB24Tdm3LeZK8Ug4OR/4Jq
	eD+A7a7KZvEYJ6G6M4THivmDDTtlnU3YNnGCBswXNt/yf+x1b7jkDw4Y7mmkcNN6ad0M3rst6gh
	JDdqWTJMIoILyYTjYEpDLYxK0GfLKr4WEMiWbxkqd0ULXGU7O9MiwC34iGb13h5PuhcHV+GDu10
	SjvC6vW9YcrFUY1cqIO9MHM7Jt0w+q85EBKeobSZFix72xOZdOaMwAPGwEfLk5jMYTOkeDr82k1
	lSjXQz3vqeMG3lY/ztCGsSVxdRNRUc/7ahndP5nj4TEN4xe5rJIpxpQ0aMvo8MG5sQN4bp/j+T0
	g03+jQqmRnviWvp8u2CfVTebNA==
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr42288347eec.30.1798694629683;
        Wed, 30 Dec 2026 21:23:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm66857791eec.27.2026.12.30.21.23.48
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/2] libgpiod: Refresh the edge-event test patches
Date: Wed, 30 Dec 2026 21:23:45 -0800
Message-ID: <20261231052346.1581252-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231052346.1581252-1-khem.raj@oss.qualcomm.com>
References: <20261231052346.1581252-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135188
Content-Type: text/plain; charset="utf-8"

Use the versions prepared for upstream, which add Fixes tags and use
num_events in the loop of the index out of bounds test. The gpiocli
monitor test fix is applied upstream, so mark it as a backport.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...s-wait-for-each-event-in-the-gpiocli.patch |  2 +-
 ...-don-t-depend-on-event-order-in-the-.patch |  9 +++--
 ...-wait-for-all-events-in-the-index-ou.patch | 39 +++++++++----------
 ...-wait-for-the-rising-event-before-th.patch | 13 ++++---
 ...ts-don-t-expect-all-edge-events-in-o.patch |  7 ++--
 5 files changed, 37 insertions(+), 33 deletions(-)

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch
index 394a73baf5..fded2b63fa 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch
@@ -30,7 +30,7 @@ makes the test verify that the change of line bar, which is not
 monitored, is ignored.
 
 Fixes: a5ab76da1e0a ("dbus: add the D-Bus daemon, command-line client and tests")
-Upstream-Status: Submitted [https://lore.kernel.org/linux-gpio/20261125234308.4052324-1-raj.khem@gmail.com/]
+Upstream-Status: Backport [https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/commit/?id=b1071a55288d595a80709204a73932eb19a0a400]
 AI-Generated: Uses Claude Code
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch
index ff8de5c322..980d22d22b 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch
@@ -1,6 +1,6 @@
-From 866ac7455329ac08bf570f76909a326f0dbba450 Mon Sep 17 00:00:00 2001
+From b8f1b7b0e2625ae6b5bc0e3a2870303e69989963 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Sat, 12 Dec 2026 06:13:05 -0800
+Date: Tue, 29 Dec 2026 14:33:21 -0800
 Subject: [PATCH] tests: edge-event: don't depend on event order in the seqno
  tests
 
@@ -22,7 +22,10 @@ Match the two events by offset instead of by arrival order, and keep
 checking that offset 2 got global seqno 1, offset 3 got 2, and that both
 have line seqno 1.
 
-Upstream-Status: Pending
+Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
+Fixes: e090088c21b7 ("bindings: add GLib bindings")
+Upstream-Status: Submitted [https://lore.kernel.org/linux-gpio/20261229224531.3780706-2-khem.raj@oss.qualcomm.com/]
+AI-Generated: Claude Code, Opus 5.6
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  bindings/glib/tests/tests-edge-event.c | 66 ++++++++++++-----------
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
index 5013cf9997..9b91b077d1 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
@@ -1,8 +1,8 @@
-From 9e799790a87a3faafa2348e2c8415ffe2b6434fe Mon Sep 17 00:00:00 2001
+From 3d1c0202f1bcd98a01c358f0175209200fbd6515 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Thu, 17 Dec 2026 11:31:37 -0800
-Subject: [PATCH] tests: edge-event: wait for all events in the index
- out of bounds test
+Date: Tue, 29 Dec 2026 14:33:21 -0800
+Subject: [PATCH] tests: edge-event: wait for all events in the index out of
+ bounds test
 
 The test toggles one simulated line three times with a 500us sleep after
 each toggle and then expects a single read of up to three events to
@@ -24,18 +24,19 @@ to be pending before each read. The test is only about retrieving an
 event with an index beyond the number of events in the buffer, which
 index 5 still is.
 
-Upstream-Status: Pending
-AI-Generated: Uses Claude Code
+Fixes: 8bf7b0c46f01 ("tests: add a test case for incorrect retrieving of edge events from buffer")
+Upstream-Status: Submitted [https://lore.kernel.org/linux-gpio/20261229224531.3780706-3-khem.raj@oss.qualcomm.com/]
+AI-Generated: Claude Code, Opus 5.6
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
- tests/tests-edge-event.c | 42 ++++++++++++++++++++++++++--------------
- 1 file changed, 28 insertions(+), 14 deletions(-)
+ tests/tests-edge-event.c | 39 ++++++++++++++++++++++++++-------------
+ 1 file changed, 26 insertions(+), 13 deletions(-)
 
 diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
-index 6c7ce20..9841892 100644
+index 4ad12c0..d84c9bc 100644
 --- a/tests/tests-edge-event.c
 +++ b/tests/tests-edge-event.c
-@@ -678,7 +678,8 @@ GPIOD_TEST_CASE(null_buffer)
+@@ -675,7 +675,8 @@ GPIOD_TEST_CASE(null_buffer)
  
  GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
  {
@@ -45,17 +46,16 @@ index 6c7ce20..9841892 100644
  
  	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
  	g_autoptr(struct_gpiod_chip) chip = NULL;
-@@ -687,7 +688,8 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
+@@ -684,7 +685,7 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
  	g_autoptr(struct_gpiod_line_request) request = NULL;
  	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
  	struct gpiod_edge_event *event;
 -	gint ret;
-+	gint ret, total = 0;
-+	guint i;
++	gint ret, total = 0, i;
  
  	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
  	settings = gpiod_test_create_line_settings_or_fail();
-@@ -697,21 +699,33 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
+@@ -694,21 +695,33 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
  	gpiod_line_settings_set_direction(settings, GPIOD_LINE_DIRECTION_INPUT);
  	gpiod_line_settings_set_edge_detection(settings, GPIOD_LINE_EDGE_BOTH);
  
@@ -72,19 +72,18 @@ index 6c7ce20..9841892 100644
 -	g_usleep(500);
 -	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
 -	g_usleep(500);
--
--	ret = gpiod_line_request_read_edge_events(request, buffer, 3);
--	g_assert_cmpint(ret, ==, 3);
--	gpiod_test_return_if_failed();
 +	/*
 +	 * Generate one edge per line and read until all of them have arrived:
 +	 * the simulator merges changes of the same line that happen before its
 +	 * interrupt is handled and the events are queued asynchronously, so on
 +	 * a slow machine a single read may return fewer events than expected.
 +	 */
-+	for (i = 0; i < G_N_ELEMENTS(offsets); i++)
++	for (i = 0; i < num_events; i++)
 +		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
-+
+ 
+-	ret = gpiod_line_request_read_edge_events(request, buffer, 3);
+-	g_assert_cmpint(ret, ==, 3);
+-	gpiod_test_return_if_failed();
 +	while (total < num_events) {
 +		ret = gpiod_line_request_wait_edge_events(request,
 +							  1000000000);
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch
index d27755edce..cca4b8e9c8 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch
@@ -1,6 +1,6 @@
-From ae8e6fb752201bc8e138de2f53158e74d22089cb Mon Sep 17 00:00:00 2001
+From c57898d2fd2489936b3bb4c09a9de0d1f83c681a Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Fri, 25 Dec 2026 13:43:56 -0800
+Date: Tue, 29 Dec 2026 14:33:21 -0800
 Subject: [PATCH] tests: edge-event: wait for the rising event before the
  falling edge
 
@@ -21,9 +21,10 @@ Pull the line down only after the rising edge event was read. Keep using a
 thread in the C tests as they check that waiting for and reading an event
 blocks until it arrives.
 
-Upstream-Status: Pending
-
-AI-Generated: Uses Claude Code
+Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
+Fixes: e090088c21b7 ("bindings: add GLib bindings")
+Upstream-Status: Submitted [https://lore.kernel.org/linux-gpio/20261229224531.3780706-4-khem.raj@oss.qualcomm.com/]
+AI-Generated: Claude Code, Opus 5.6
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  bindings/cxx/tests/tests-edge-event.cpp | 12 +++++--
@@ -132,7 +133,7 @@ index 27b976d..92a0d3d 100644
  	g_assert_cmpuint(cb_data.falling_ts, >, cb_data.rising_ts);
  	g_assert_cmpuint(cb_data.falling_offset, ==, offset);
 diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
-index f1221e2..965444c 100644
+index d84c9bc..e711395 100644
 --- a/tests/tests-edge-event.c
 +++ b/tests/tests-edge-event.c
 @@ -97,6 +97,33 @@ static gpointer falling_and_rising_edge_events(gpointer data)
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
index 108a465d6a..e062311df4 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
@@ -1,6 +1,6 @@
-From 7ab9f90531d48a8efe3f6c901da7470dfb7585a8 Mon Sep 17 00:00:00 2001
+From 32c9d9160277d2ea53f83117477ddcc7220349eb Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Sun, 27 Dec 2026 21:18:02 -0800
+Date: Tue, 29 Dec 2026 14:33:21 -0800
 Subject: [PATCH] bindings: cxx: tests: don't expect all edge events in one
  read
 
@@ -21,7 +21,8 @@ all of them have arrived. Don't depend on the order of events of different
 lines. The second test is only about moving the buffer, so compare with
 the number of events that was read.
 
-Upstream-Status: Pending
+Fixes: b7ba732e6a93 ("treewide: libgpiod v2 implementation")
+Upstream-Status: Submitted [https://lore.kernel.org/linux-gpio/20261229224531.3780706-5-khem.raj@oss.qualcomm.com/]
 AI-Generated: Claude Code, Opus 5.6
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
