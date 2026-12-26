Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39001.1798270079202833204
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:27:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wolQ4bqp;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso8305520eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270078; x=1798874878; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P0Hh+z5LgWtnMjD0NhoOeQ5j9X9PRYysp3UYzO+J6Zk=;
        b=wolQ4bqpD0GLxNraK6F4W/Kwtu+NPwdILmli9hnp0W4w0rMChxRkliBAsAvLeqgQfm
         6aMN3xRQdfSnXq9ZCP8c67lB8s/db2pGw9UVkgR8bf+kxB5Nm4mdyG8D9EbEE8PQn4vV
         TsQujQDIESag9JlkgbOfELHgBUYryNjiIOvgh7A+lrhwl7u9r6M7KlP2PnDaBYTHxDen
         kH3MvJOOQW0EzOmWzpr/iEdeErna+w5P+DBwTSj2r/3o0+2uwQGHc4lT8X7TJB8XWuN8
         zjIyfkDcPTggjYWwhMS2I9vQXNRPgpFanlf+b0slaAxQpS5Ex7enAa9TuWDxPm+S2J4t
         zdfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270078; x=1798874878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P0Hh+z5LgWtnMjD0NhoOeQ5j9X9PRYysp3UYzO+J6Zk=;
        b=XyPCDsdFZ1d39us8mAPYe06g3geOGiDgY9Nw6V2a+zXEWG9/Vn1PNAt2lxn6NI20An
         fdiQiKH3Ck7Nn+ZGc24vviOhv/U7OSSTm85Z35e8NhkRtnPpjEMD8xp9fzdsP4EQski4
         P4KtZdSiBtyCKUpwbi1Bgqk2cgtYQsKerkjB2nLIQ/e3Smbv7yVdVRNC1G5/isLOicli
         /PZ7e+vHlFXcBA717oRhgnQ58NJBnnHKxHOGZfzvt5gBG6pCTUmt0/POovYhAsQDy6AG
         ho9Uz+gPQtC2ntyRklK2IKM9X9WdW6TybUzdfwht7aAigT4E+3W06pzXqK7DG2PaDkRv
         ldYg==
X-Gm-Message-State: AB4q+uH80Lv8rVsaui7ahUQXQLcmcnF4TK+vfXQUE1Vw2xWgho1QqUNt
	a6i9z9EV7Mcvy3sog69Vj3KR7hIPmkFvmxl4oAcqdAQwATwaWWVL6sVT8EEnV2LVvbM=
X-Gm-Gg: AZFdTZdM1ki1loMloHzKKsUYltxueUTxOOBLMeTWyzLiIOuJ3zgXKQiir+QsD8D7lcA
	TXoguOcI0MBT6TwrF4tO6X7TUYS8AH6C1MZYW5W8gUfufbBl6vJ1zx9zCqcE1G7EdPztbbh+oyb
	gjUV3N/M6++Qp73DLUQR1w2cpOY2QcisC1k3y8FKDh9dWg6HcJ33BQ4bopco6KQ8+eN5eKo5X32
	Qz50G46hA6mEEorRa8r1ueCZxcfh1qSKl1J03mKjVpMmh3McvcMD6nernP0lwZ+vCasEYTMw1NE
	q1zTPsQGvyhPWo7Gf042WCBL9gtnjAPPfLn6FyCn8MscZgKPsAoeT44SOOQYiInS8Ul+fFmFsYF
	q09Vl3Nr1GkfZ5e28SpNV4+2k7mZajtpgVMwKgfiFT5a+zN6BnQ57m5JkepuFEeC2C4O3FjHPPM
	ZtH2PhGXELZGEXX7Vc4uMBy2qTypMS3oL0eDkRKzY5dCEu2egKemRmqS7Cni9lMfniizAg1AORK
	0TbAbB11ZEMu/lTHckCtiH0Kpj7gzG8Yya9kV2IGBGvtpCjcidq0Mzm0xLrIbA6p0+LemOKRznm
	hLNkY0wx/TQTQ6dtZVT3l7pHukEp19S2g05uw2iKhiq6uFqs08vQuze9OojmLOE2QuHnOw+APar
	wLDjulF+jzJy6SwWTyvWsol+nusNrdhsrW03kMc9x1xrC1XgqHvhfvC6EOc1yDmeFI5C0k5/sR0
	2o1su4O8rNmiAkJEf6QfLpqAg3tRgV0G+wo7dmnzpCroV/6hFd7503jrQMyHLFdaa9/Mo9QLmXk
	w/RoPbKG1qUhVDUnA/aRX9FtyadBzeao0Yfr7h6J61E+0frulEHOCd57u70zfiAIqII6y9n5hUq
	TpqGM1Qj6e/LBp617bo2tQqI6A==
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr19798337eec.12.1798270078429;
        Fri, 25 Dec 2026 23:27:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm22058866eec.27.2026.12.25.23.27.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:27:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/2] libgpiod: Fix edge-event ptests failing under load
Date: Fri, 25 Dec 2026 23:27:54 -0800
Message-ID: <20261226072755.648024-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072755.648024-1-khem.raj@oss.qualcomm.com>
References: <20261226072755.648024-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135055
Content-Type: text/plain; charset="utf-8"

glib/edge-event/read_both_events fails now and then on busy builders with
"timeout while waiting for edge events". The test pulls the line up and
1 ms later down again. The kernel derives the event type from the line
level in the interrupt thread, so when that thread runs late the rising
edge is reported as a falling one. Pull the line down only after the
rising edge event was read, in the C and C++ tests too.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-wait-for-the-rising-event-before-th.patch | 215 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 2 files changed, 216 insertions(+)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch
new file mode 100644
index 0000000000..d27755edce
--- /dev/null
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0005-tests-edge-event-wait-for-the-rising-event-before-th.patch
@@ -0,0 +1,215 @@
+From ae8e6fb752201bc8e138de2f53158e74d22089cb Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 25 Dec 2026 13:43:56 -0800
+Subject: [PATCH] tests: edge-event: wait for the rising event before the
+ falling edge
+
+The tests reading both edges of a line pull it up and, 1 ms later (30 ms
+in the C++ tests), down again, whether or not the first event was read.
+On a loaded QEMU guest the GLib test failed now and then:
+
+  timeout while waiting for edge events
+
+With both edges enabled the kernel takes the timestamp in the hard
+interrupt handler, but derives the event type from the line level it reads
+in the interrupt thread (edge_irq_thread()). If the thread only runs once
+the line is low again, the rising edge is reported as a falling one. The
+GLib test then never sees a rising edge event and the C and C++ tests find
+a falling edge event first.
+
+Pull the line down only after the rising edge event was read. Keep using a
+thread in the C tests as they check that waiting for and reading an event
+blocks until it arrives.
+
+Upstream-Status: Pending
+
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ bindings/cxx/tests/tests-edge-event.cpp | 12 +++++--
+ bindings/glib/tests/tests-edge-event.c  | 34 ++++++++-----------
+ tests/tests-edge-event.c                | 43 ++++++++++++++++++++++---
+ 3 files changed, 61 insertions(+), 28 deletions(-)
+
+diff --git a/bindings/cxx/tests/tests-edge-event.cpp b/bindings/cxx/tests/tests-edge-event.cpp
+index db387be..961da63 100644
+--- a/bindings/cxx/tests/tests-edge-event.cpp
++++ b/bindings/cxx/tests/tests-edge-event.cpp
+@@ -111,7 +111,13 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
+ 
+ 		::std::uint64_t ts_rising, ts_falling;
+ 
+-		::std::thread thread(trigger_falling_and_rising_edge, ::std::ref(sim), 2);
++		/*
++		 * With both edges enabled the kernel derives the event type
++		 * from the line level read in the interrupt thread. Only pull
++		 * the line down once the rising edge event was read or it may
++		 * be reported as a falling edge.
++		 */
++		sim.set_pull(2, pull::PULL_UP);
+ 
+ 		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+ 		REQUIRE(request.read_edge_events(buffer, 1) == 1);
+@@ -121,6 +127,8 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
+ 		REQUIRE(event.line_offset() == 2);
+ 		ts_rising = event.timestamp_ns();
+ 
++		sim.set_pull(2, pull::PULL_DOWN);
++
+ 		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+ 		REQUIRE(request.read_edge_events(buffer, 1) == 1);
+ 		REQUIRE(buffer.num_events() == 1);
+@@ -131,8 +139,6 @@ TEST_CASE("waiting for and reading edge events works", "[edge-event]")
+ 
+ 		REQUIRE_FALSE(request.wait_edge_events(::std::chrono::milliseconds(100)));
+ 
+-		thread.join();
+-
+ 		REQUIRE(ts_falling > ts_rising);
+ 	}
+ 
+diff --git a/bindings/glib/tests/tests-edge-event.c b/bindings/glib/tests/tests-edge-event.c
+index 27b976d..92a0d3d 100644
+--- a/bindings/glib/tests/tests-edge-event.c
++++ b/bindings/glib/tests/tests-edge-event.c
+@@ -10,21 +10,6 @@
+ 
+ #define GPIOD_TEST_GROUP "glib/edge-event"
+ 
+-static gpointer falling_and_rising_edge_events(gpointer data)
+-{
+-	GPIOSimChip *sim = data;
+-
+-	g_usleep(1000);
+-
+-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
+-
+-	g_usleep(1000);
+-
+-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
+-
+-	return NULL;
+-}
+-
+ typedef struct {
+ 	gboolean rising;
+ 	gboolean falling;
+@@ -76,7 +61,6 @@ GPIOD_TEST_CASE(read_both_events)
+ 	g_autoptr(GpiodglibLineConfig) config = NULL;
+ 	g_autoptr(GpiodglibLineRequest) request = NULL;
+ 	g_autoptr(GArray) offsets = NULL;
+-	g_autoptr(GThread) thread = NULL;
+ 	EdgeEventCallbackData cb_data = { };
+ 	guint timeout_id;
+ 
+@@ -97,15 +81,23 @@ GPIOD_TEST_CASE(read_both_events)
+ 			 G_CALLBACK(on_edge_event), &cb_data);
+ 	timeout_id = g_timeout_add_seconds(5, on_timeout, &cb_data);
+ 
+-	thread = g_thread_new("rising-falling-edge-events",
+-			      falling_and_rising_edge_events, sim);
+-	g_thread_ref(thread);
++	/*
++	 * With both edges enabled the kernel derives the event type from the
++	 * line level read in the interrupt thread. Only pull the line down once
++	 * the rising edge event was read or it may be reported as a falling
++	 * edge.
++	 */
++	g_gpiosim_chip_set_pull(sim, offset, G_GPIOSIM_PULL_UP);
+ 
+-	while (!cb_data.failed && (!cb_data.falling || !cb_data.rising))
++	while (!cb_data.failed && !cb_data.rising)
++		g_main_context_iteration(NULL, TRUE);
++
++	g_gpiosim_chip_set_pull(sim, offset, G_GPIOSIM_PULL_DOWN);
++
++	while (!cb_data.failed && !cb_data.falling)
+ 		g_main_context_iteration(NULL, TRUE);
+ 
+ 	g_source_remove(timeout_id);
+-	g_thread_join(thread);
+ 
+ 	g_assert_cmpuint(cb_data.falling_ts, >, cb_data.rising_ts);
+ 	g_assert_cmpuint(cb_data.falling_offset, ==, offset);
+diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
+index f1221e2..965444c 100644
+--- a/tests/tests-edge-event.c
++++ b/tests/tests-edge-event.c
+@@ -97,6 +97,33 @@ static gpointer falling_and_rising_edge_events(gpointer data)
+ 	return NULL;
+ }
+ 
++static gpointer rising_edge_event(gpointer data)
++{
++	GPIOSimChip *sim = data;
++
++	g_usleep(1000);
++
++	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
++
++	return NULL;
++}
++
++static gpointer falling_edge_event(gpointer data)
++{
++	GPIOSimChip *sim = data;
++
++	g_usleep(1000);
++
++	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
++
++	return NULL;
++}
++
++/*
++ * With both edges enabled the kernel derives the event type from the line
++ * level read in the interrupt thread. Only pull the line down once the rising
++ * edge event was read or it may be reported as a falling edge.
++ */
+ GPIOD_TEST_CASE(read_both_events)
+ {
+ 	static const guint offset = 2;
+@@ -125,8 +152,7 @@ GPIOD_TEST_CASE(read_both_events)
+ 
+ 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
+ 
+-	thread = g_thread_new("request-release",
+-			      falling_and_rising_edge_events, sim);
++	thread = g_thread_new("rising-edge", rising_edge_event, sim);
+ 	g_thread_ref(thread);
+ 
+ 	/* First event. */
+@@ -151,6 +177,11 @@ GPIOD_TEST_CASE(read_both_events)
+ 
+ 	/* Second event. */
+ 
++	g_thread_join(thread);
++	g_thread_unref(thread);
++	thread = g_thread_new("falling-edge", falling_edge_event, sim);
++	g_thread_ref(thread);
++
+ 	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
+ 	g_assert_cmpint(ret, >, 0);
+ 	gpiod_test_join_thread_and_return_if_failed(thread);
+@@ -394,8 +425,7 @@ GPIOD_TEST_CASE(read_both_events_blocking)
+ 
+ 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
+ 
+-	thread = g_thread_new("request-release",
+-			      falling_and_rising_edge_events, sim);
++	thread = g_thread_new("rising-edge", rising_edge_event, sim);
+ 	g_thread_ref(thread);
+ 
+ 	/* First event. */
+@@ -415,6 +445,11 @@ GPIOD_TEST_CASE(read_both_events_blocking)
+ 
+ 	/* Second event. */
+ 
++	g_thread_join(thread);
++	g_thread_unref(thread);
++	thread = g_thread_new("falling-edge", falling_edge_event, sim);
++	g_thread_ref(thread);
++
+ 	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
+ 	g_assert_cmpint(ret, ==, 1);
+ 	gpiod_test_join_thread_and_return_if_failed(thread);
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index 1e5398fe58..5783363d6f 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -29,6 +29,7 @@ SRC_URI += " \
     file://0002-tests-edge-event-fix-races-when-reading-more-events-.patch \
     file://0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch \
     file://0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch \
+    file://0005-tests-edge-event-wait-for-the-rising-event-before-th.patch \
 "
 
 SRC_URI[sha256sum] = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b"
