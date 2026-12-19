Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10281.1797657094957952512
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f+RI2xNi;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2dca7d39so4417543eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657094; x=1798261894; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XaVgs8HhmZ8/7SpT1yXy7TSF/8hJsp4w/wE/Wef5GHQ=;
        b=f+RI2xNiQlslJqVbY5gKfMjIJrUkQQWN3H3bqmgC0eBWL0Ppqu4Eg9O9d/6g1kVrrX
         pub64+iFhaW51lzOSOcQMmTn7mF5R1wXHzjJPJcamTPRDmKP6rwauicVB7N6JzlsWm3K
         tzQVXz7dLrfGZVB3+fLJmNyAknPbz5axr8/9Jxk128ZGBcKXFeuH49PApo/F0AbljIlm
         Y+JShZPHfMkQ5qa83EBrRPrrDHYd47NacdVxBMik3K6bSKx5rXCzVFk0MJfjtTL+F0dl
         Cv5y8JsA9L0/yccOqrDzTvksE0r59otEK2pAV3TCKl4mgZm/o2FbewXaNF4JK4Gmf5ju
         mFOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657094; x=1798261894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XaVgs8HhmZ8/7SpT1yXy7TSF/8hJsp4w/wE/Wef5GHQ=;
        b=Yyr7RIcVcTI9L+x1By1TXBNk0bWNGqBsczfYN+fTt17sI5Ip9x8kPnq8E6C2H7PciT
         8eRhZeIkJIYo1bCpwXWwQW8ehcwoMLEFi4FwLY9KNGBStj6F1ru95ElPO55IaV59fLsY
         FtGC4zf7obF5FbhNJBYTWPiSL7UxEjhT89SDswQnoLAatw9OSidHFMCyUM8ZVgJiZUMA
         YOF6HG49FMTV6VekRM8DX5qYv50vrtK1/a3BoP+Z9K5g+XVMHtlV1bmAx/hf6mTaHlUd
         UgN52OO2dYN8t93wXbYr5NBQacpFPAjfyo0+rvDaMAcaqCfMCgEoZ/+1InQrIt4nTJZ6
         Iv7Q==
X-Gm-Message-State: AB4q+uFmAJMzJnRBCqqp0av9tnSOLjCtiUiVxtMgvk8Kbis82z1k4m3f
	kSdZuHL6HdCAOyYPI2+pKLqrNzrdFLNpYSvMlU7eDol30hvX46+dGfxZvC4+SwyBlSw=
X-Gm-Gg: AZFdTZexWgHX4Pd5zsixWNDpl2uZQ4wolLANiQCx/1HWpLVpbZtr6hnqTCwMtu8JHNV
	z5EQMX2Wwr2IVQv71gIlEnQXDn+RzycLZbuZbqhZ9MADgtM+Ba8vdz7JNVGopkerldwq7AQVEdm
	4uzFxTwFbR8DcwGs1/K9QWzchD2joiSq3YzyND45P3gdH3tbVHofbgZjs97klOrPvs+4iNfo17C
	426KhtN23VXYBCJbWCpxRY87b+ApN9Vn0bIWZ+zbUezHO7aHERt5DG1u0uIku+2nDsLDXTldKw+
	lbhWvf6b2of0ztWiV3IL30usH3kGpmfdvRmndBH60Tx4o2f9h9OBUQ06R49zaRDwHDNN7ubGUHM
	VVwPHYqIT/v0LK7PenXLZQQgi0iHhwAYuZAwyWGeAcZLFEGDf5uDD10Lh5pHovLfIsLudIvwr/Y
	HYZlnk8plTqpODinopaQ8r12OoeZGmUbMg5NDhINvVC4AKKHvzkvdSjvymgKZhKQ7C+CEIdWTyw
	+lCK4WPT/FMeivBOfWIbz2LHatC8Z6VSFuQBxflppi7/+b0+LArDUx1AbDh6MUXXIDw1+UeGV90
	PuHFcG7cS2W6jwPlUJh+WWOs1dxT8FlhXopeYCtF+/3xGofM5o/0h+Ad/IXtEXR9gE3x8+1CFpj
	Lkt5C6PGKhIu1WterXca2x+X1n2eHyo8cDyB/hCkgkwCBmY8nAG808VoEZH32ivKDYS1CBvVRZc
	m+BdwzR1uP2rySNiqGa8hV0MfWtLCT2ekidfmrLx4CgVRBqw51YwzpNjt5Yvv40193NHlIBz6/W
	IU87zvn8T6d2EXmozz++0neItqWLBEdpDK/CL8Ml0Cixp5UeF7aGeYa8eLHIgq2y0s/dDjRjm9B
	FzAxXHbpy4d49q29rIzg1zxXXw==
X-Received: by 2002:a05:7022:b1a1:20b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1c1c1fd8681mr449193c88.7.1797657094161;
        Fri, 18 Dec 2026 21:11:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 03/12] libgpiod: fix a race in the edge-event tests
Date: Fri, 18 Dec 2026 21:11:20 -0800
Message-ID: <20261219051129.75099-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134657
Content-Type: text/plain; charset="utf-8"

The get_edge_event_index_out_of_bounds test fails intermittently in
ptest runs on loaded QEMU guests (seen on qemux86-64 with glibc and
musl):

  tests-edge-event.c:721:...: assertion failed (ret == 3): (2 == 3)
  not ok 30 /gpiod/edge-event/get_edge_event_index_out_of_bounds

It toggles one gpio-sim line three times with 500us sleeps and reads
the events without waiting for them. irq_sim merges changes of a line
that happen before its interrupt thread runs, and the events are queued
asynchronously, so a single read may see only two of them. This is the
same race already fixed for the reading_more_events_than_the_queue_
contains_doesnt_block test by 0002.

Generate one edge on each of three lines and read until all three
events have arrived, waiting for one to be pending before each read.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-wait-for-all-events-in-the-index-ou.patch | 103 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 2 files changed, 104 insertions(+)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
new file mode 100644
index 0000000000..5013cf9997
--- /dev/null
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch
@@ -0,0 +1,103 @@
+From 9e799790a87a3faafa2348e2c8415ffe2b6434fe Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Thu, 17 Dec 2026 11:31:37 -0800
+Subject: [PATCH] tests: edge-event: wait for all events in the index
+ out of bounds test
+
+The test toggles one simulated line three times with a 500us sleep after
+each toggle and then expects a single read of up to three events to
+return all of them. On a slow or loaded machine (e.g. a QEMU guest
+running the test suite) this fails:
+
+  tests-edge-event.c:721:...: assertion failed (ret == 3): (2 == 3)
+
+This is the same pair of races as in the test reading more events than
+the queue contains. gpio-sim raises the line interrupts through irq_sim,
+so two changes of the same line that happen before the interrupt is
+handled are delivered as one interrupt and one edge is lost. And the
+events are queued asynchronously, so the last ones may not be there yet
+when the read happens.
+
+Generate one edge on each of three lines instead of three edges on one
+line, and read until all three events have arrived, waiting for an event
+to be pending before each read. The test is only about retrieving an
+event with an index beyond the number of events in the buffer, which
+index 5 still is.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/tests-edge-event.c | 42 ++++++++++++++++++++++++++--------------
+ 1 file changed, 28 insertions(+), 14 deletions(-)
+
+diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
+index 6c7ce20..9841892 100644
+--- a/tests/tests-edge-event.c
++++ b/tests/tests-edge-event.c
+@@ -678,7 +678,8 @@ GPIOD_TEST_CASE(null_buffer)
+ 
+ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
+ {
+-	static const guint offset = 2;
++	static const guint offsets[] = { 0, 1, 2 };
++	static const gint num_events = G_N_ELEMENTS(offsets);
+ 
+ 	g_autoptr(GPIOSimChip) sim = g_gpiosim_chip_new("num-lines", 8, NULL);
+ 	g_autoptr(struct_gpiod_chip) chip = NULL;
+@@ -687,7 +688,8 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
+ 	g_autoptr(struct_gpiod_line_request) request = NULL;
+ 	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
+ 	struct gpiod_edge_event *event;
+-	gint ret;
++	gint ret, total = 0;
++	guint i;
+ 
+ 	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
+ 	settings = gpiod_test_create_line_settings_or_fail();
+@@ -697,21 +699,33 @@ GPIOD_TEST_CASE(get_edge_event_index_out_of_bounds)
+ 	gpiod_line_settings_set_direction(settings, GPIOD_LINE_DIRECTION_INPUT);
+ 	gpiod_line_settings_set_edge_detection(settings, GPIOD_LINE_EDGE_BOTH);
+ 
+-	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, &offset, 1,
+-							 settings);
++	gpiod_test_line_config_add_line_settings_or_fail(line_cfg, offsets,
++							 num_events, settings);
+ 
+ 	request = gpiod_test_chip_request_lines_or_fail(chip, NULL, line_cfg);
+ 
+-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
+-	g_usleep(500);
+-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_DOWN);
+-	g_usleep(500);
+-	g_gpiosim_chip_set_pull(sim, 2, G_GPIOSIM_PULL_UP);
+-	g_usleep(500);
+-
+-	ret = gpiod_line_request_read_edge_events(request, buffer, 3);
+-	g_assert_cmpint(ret, ==, 3);
+-	gpiod_test_return_if_failed();
++	/*
++	 * Generate one edge per line and read until all of them have arrived:
++	 * the simulator merges changes of the same line that happen before its
++	 * interrupt is handled and the events are queued asynchronously, so on
++	 * a slow machine a single read may return fewer events than expected.
++	 */
++	for (i = 0; i < G_N_ELEMENTS(offsets); i++)
++		g_gpiosim_chip_set_pull(sim, offsets[i], G_GPIOSIM_PULL_UP);
++
++	while (total < num_events) {
++		ret = gpiod_line_request_wait_edge_events(request,
++							  1000000000);
++		g_assert_cmpint(ret, ==, 1);
++		gpiod_test_return_if_failed();
++
++		ret = gpiod_line_request_read_edge_events(request, buffer,
++							  num_events - total);
++		g_assert_cmpint(ret, >, 0);
++		gpiod_test_return_if_failed();
++
++		total += ret;
++	}
+ 
+ 	event = gpiod_edge_event_buffer_get_event(buffer, 5);
+ 	g_assert_null(event);
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index f83dc15eb1..23fa90f416 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -28,6 +28,7 @@ SRC_URI += " \
     file://0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch \
     file://0002-tests-edge-event-fix-races-when-reading-more-events-.patch \
     file://0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch \
+    file://0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch \
 "
 
 SRC_URI[sha256sum] = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b"
