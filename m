Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49604.1797142138676504140
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nRi2HTvq;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so2953869eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142138; x=1797746938; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSSkXNTspAGdmIXMTWuIQDXIIQGO4uO6pXx6OQ3Ch8M=;
        b=nRi2HTvqlq9gb/cFTsJ5F6U6r+RPIHGo7H6bW4sepRtSc+w9jpOjmDdIJc8exHU+zQ
         ctWA0k+vvtv9cfMo59wlhOFlocJPLMl0Fch/7q/hHtOzmn0tOBEQjFAPE/NmNY9K91vN
         Opu3bD036VgBgLkfIBCD7LJ38Sgw2sy45RjeA1/UEsTthFbKTeTay7l4zXyLGFK7lFIO
         d5G6TqapdP7hnV3xy4ZxJv73ou0uDdUPS3X/7vxqAKSjYuLHo9I+TeUjiiwOChseFiak
         H+VwihQse3UWxKe1A9dV9hhPzY0cgIFEOTEy1SWLgQE9ZWTJY1rKXKJbhMY+pBZCEQe4
         zB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142138; x=1797746938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSSkXNTspAGdmIXMTWuIQDXIIQGO4uO6pXx6OQ3Ch8M=;
        b=wiAM9P6eyNJeqZNBLlYSVBEXvLjvQ6Nqb43mu36oa6WkaarkF9Akb3CJyicVu7Wum2
         0ubtJJjNFgZgSuv710DixcZAlJUIflVYHHovX2EjBRO2cGi568h7et9lheoOSczlBYqF
         1H/jAvucMidGKWXHKp4uscL43n9xCP4d7fjCM+FeMVKrrTDuH+NcOgofVyQfQCqTPZ/w
         zdQxtnVfDnYJ4u+Gs0qcEwYuuklV/LvZfiaKOkcvAK+Nu/RJJi9c2kWkc0JiTHh3hjdY
         U5ocTAltsdB68IxonMOvChYgp2XYXfMWxdSh4FttGtCFFdcW+pFLe04A7dBF9aT6/dzk
         BwRg==
X-Gm-Message-State: AB4q+uEO0Yoq2rCnN4B5xGzBlWNHEyHCnahF47aitqRWlItVYkrKkBgd
	ROHkuDc+1Omjrs/Euw/nonassRiNTVAtuGXcNiAqhwh2ip2hnohj4gL57oHyyGF5Nc8=
X-Gm-Gg: AZFdTZdigI/tW2MMIl4H7E52Tr7MwWXxqBosmu2B6E8bik2m9vEsC79dniDbb4D6ILP
	fLZX9No+EBCo1aQwDWqJjQ5jU99vCin+94mHkfAWxnI1hQ4ZTy6f7qge/ZlL5ewxvrF5NjutQY4
	en+8oiRNgYrJcIOjh7pt9Tbb3sOxIZaJ7QXv9RGOVIPv2FzIvCqlGoxeCTBdrh7nWd7bVhT5qXh
	Z//0oFpoZmYbUNUkxk1Mn7JjuTWDRd9gfgW8B1t9T1UeLbVlVUZWM7GOcRY6AM6dGqFlnjd7UFG
	HzVCc8A1S+1gXkheyiiXPV1kHkcFktoG5swme7SBcza1A/z5gPa66rgzdYZaf1/srUYnW4kL+rV
	XdhLERI0+34BV/W0b64gLqGYBCETx0lD8fXk+HxnAgozzg5dAbJZ49zO6z8ynHeitt2OHrMxZhi
	SzLrlNic2rldtqzzGygklkvGi16QGdZoglWWCTWenHI/HHacI3+ski5BN8qsNH/Ob1TLEHUhYue
	EV28QGSXQlQbD/YXrjIJ0+iEH4E0wst898hW/BnjT3xThcwZfdqQId5ZYzm22RMq39w3/a7p7MK
	snGkbPLgYocAiNuKsREQMKh9R3vlTG6xTzfv25kHzHw5p6cEPCGZdXcrzdHQCwZr3ts8/DqorlD
	uIpls8yGssFFoT9/b4YydPidd0BELWdDUEaZWnXUugBd/Ek24KpeG7RmvCujfUWIYZOYOU5RSIX
	3I0aaKV9RLO8VQF72asV4+L30tmPIekn5xo094s37ByTduJCIANW2d3VMai2aMrlfG9VI5mDhfz
	4uI6nsd53l6p6zr6zixyg5J0ic8B+B1OF13O3WtAanKkbdRgv7BsF8uLot4BRo9Y1rtttwalJfH
	rPRMuB2nuh0WdcAvH4QP/UkWng==
X-Received: by 2002:a05:7300:730c:b0:386:b894:f6dc with SMTP id 5a478bee46e88-389f61e47c8mr4384289eec.2.1797142137968;
        Sat, 12 Dec 2026 22:08:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm14402767eec.20.2026.12.12.22.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/2] libgpiod: Fix racy seqno ptests
Date: Sat, 12 Dec 2026 22:08:54 -0800
Message-ID: <20261213060855.1403042-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060855.1403042-1-khem.raj@oss.qualcomm.com>
References: <20261213060855.1403042-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134397
Content-Type: text/plain; charset="utf-8"

The GLib bindings ptest failed on a loaded qemux86-64 musl guest in Yoe
CI:

  not ok 15 /gpiod/glib/edge-event/seqno
  assertion failed (cb_data.first_offset == 2): (3 == 2)

The seqno tests raise offsets 2 and 3 one millisecond apart and expect
the event for offset 2 to be read first. The kernel assigns the global
seqno in the hard interrupt handler but queues each line's event from
its own interrupt thread, so the two events can arrive in either order;
the seqnos themselves were correct. Match the events by offset in both
the core and GLib seqno tests.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-don-t-depend-on-event-order-in-the-.patch | 217 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 2 files changed, 218 insertions(+)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch
new file mode 100644
index 0000000000..ff8de5c322
--- /dev/null
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch
@@ -0,0 +1,217 @@
+From 866ac7455329ac08bf570f76909a326f0dbba450 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sat, 12 Dec 2026 06:13:05 -0800
+Subject: [PATCH] tests: edge-event: don't depend on event order in the seqno
+ tests
+
+The seqno tests in the core library and in the GLib bindings raise
+offsets 2 and 3 one millisecond apart and expect to read the event for
+offset 2 first. On a loaded QEMU guest the GLib test failed with the
+events swapped:
+
+  tests-edge-event.c:219:_gpiod_test_func_seqno: assertion failed (cb_data.first_offset == 2): (3 == 2)
+  tests-edge-event.c:223:_gpiod_test_func_seqno: assertion failed (cb_data.first_global_seqno == 1): (2 == 1)
+
+The sequence numbers themselves were right: offset 2 had global seqno 1
+and offset 3 had 2. The kernel assigns the global seqno in the hard
+interrupt handler (edge_irq_handler()) but queues the event from each
+line's interrupt thread (edge_irq_thread()), so events on two lines can
+be queued in a different order than their sequence numbers.
+
+Match the two events by offset instead of by arrival order, and keep
+checking that offset 2 got global seqno 1, offset 3 got 2, and that both
+have line seqno 1.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ bindings/glib/tests/tests-edge-event.c | 66 ++++++++++++-----------
+ tests/tests-edge-event.c               | 73 ++++++++++++--------------
+ 2 files changed, 70 insertions(+), 69 deletions(-)
+
+diff --git a/bindings/glib/tests/tests-edge-event.c b/bindings/glib/tests/tests-edge-event.c
+index 4368e0f..27b976d 100644
+--- a/bindings/glib/tests/tests-edge-event.c
++++ b/bindings/glib/tests/tests-edge-event.c
+@@ -114,38 +114,42 @@ GPIOD_TEST_CASE(read_both_events)
+ 
+ typedef struct {
+ 	gboolean failed;
+-	gboolean first;
+-	gboolean second;
+-	guint first_offset;
+-	guint second_offset;
+-	gulong first_line_seqno;
+-	gulong second_line_seqno;
+-	gulong first_global_seqno;
+-	gulong second_global_seqno;
++	guint num_events;
++	gboolean seen[2];
++	gulong line_seqno[2];
++	gulong global_seqno[2];
+ } SeqnoCallbackData;
+ 
++/*
++ * The kernel assigns the global sequence number in the hard interrupt handler
++ * but queues the event from the per-line interrupt thread, so edges on two
++ * lines may be read in either order. Match the events by offset.
++ */
+ static void on_seqno_edge_event(GpiodglibLineRequest *request G_GNUC_UNUSED,
+ 				GpiodglibEdgeEvent *event, gpointer data)
+ {
+ 	SeqnoCallbackData *cb_data = data;
++	guint offset, idx;
+ 
+-	if (!cb_data->first) {
+-		cb_data->first_offset =
+-			gpiodglib_edge_event_get_line_offset(event);
+-		cb_data->first_line_seqno =
+-			gpiodglib_edge_event_get_line_seqno(event);
+-		cb_data->first_global_seqno =
+-			gpiodglib_edge_event_get_global_seqno(event);
+-		cb_data->first = TRUE;
+-	} else {
+-		cb_data->second_offset =
+-			gpiodglib_edge_event_get_line_offset(event);
+-		cb_data->second_line_seqno =
+-			gpiodglib_edge_event_get_line_seqno(event);
+-		cb_data->second_global_seqno =
+-			gpiodglib_edge_event_get_global_seqno(event);
+-		cb_data->second = TRUE;
++	offset = gpiodglib_edge_event_get_line_offset(event);
++	if (offset != 2 && offset != 3) {
++		g_test_fail_printf("unexpected edge event on offset %u", offset);
++		cb_data->failed = TRUE;
++		return;
+ 	}
++
++	idx = offset - 2;
++	if (cb_data->seen[idx]) {
++		g_test_fail_printf("duplicate edge event on offset %u", offset);
++		cb_data->failed = TRUE;
++		return;
++	}
++
++	cb_data->line_seqno[idx] = gpiodglib_edge_event_get_line_seqno(event);
++	cb_data->global_seqno[idx] =
++		gpiodglib_edge_event_get_global_seqno(event);
++	cb_data->seen[idx] = TRUE;
++	cb_data->num_events++;
+ }
+ 
+ static gpointer rising_edge_events_on_two_offsets(gpointer data)
+@@ -210,16 +214,16 @@ GPIOD_TEST_CASE(seqno)
+ 			      rising_edge_events_on_two_offsets, sim);
+ 	g_thread_ref(thread);
+ 
+-	while (!cb_data.failed && (!cb_data.first || !cb_data.second))
++	while (!cb_data.failed && cb_data.num_events < 2)
+ 		g_main_context_iteration(NULL, TRUE);
+ 
+ 	g_source_remove(timeout_id);
+ 	g_thread_join(thread);
+ 
+-	g_assert_cmpuint(cb_data.first_offset, ==, 2);
+-	g_assert_cmpuint(cb_data.second_offset, ==, 3);
+-	g_assert_cmpuint(cb_data.first_line_seqno, ==, 1);
+-	g_assert_cmpuint(cb_data.second_line_seqno, ==, 1);
+-	g_assert_cmpuint(cb_data.first_global_seqno, ==, 1);
+-	g_assert_cmpuint(cb_data.second_global_seqno, ==, 2);
++	g_assert_true(cb_data.seen[0]);
++	g_assert_true(cb_data.seen[1]);
++	g_assert_cmpuint(cb_data.line_seqno[0], ==, 1);
++	g_assert_cmpuint(cb_data.line_seqno[1], ==, 1);
++	g_assert_cmpuint(cb_data.global_seqno[0], ==, 1);
++	g_assert_cmpuint(cb_data.global_seqno[1], ==, 2);
+ }
+diff --git a/tests/tests-edge-event.c b/tests/tests-edge-event.c
+index 6c7ce20..4ad12c0 100644
+--- a/tests/tests-edge-event.c
++++ b/tests/tests-edge-event.c
+@@ -458,7 +458,9 @@ GPIOD_TEST_CASE(seqno)
+ 	g_autoptr(GThread) thread = NULL;
+ 	g_autoptr(struct_gpiod_edge_event_buffer) buffer = NULL;
+ 	struct gpiod_edge_event *event;
+-	gint ret;
++	gboolean seen[2] = { FALSE, FALSE };
++	guint offset;
++	gint ret, i;
+ 
+ 	chip = gpiod_test_open_chip_or_fail(g_gpiosim_chip_get_dev_path(sim));
+ 	settings = gpiod_test_create_line_settings_or_fail();
+@@ -477,43 +479,38 @@ GPIOD_TEST_CASE(seqno)
+ 			      rising_edge_events_on_two_offsets, sim);
+ 	g_thread_ref(thread);
+ 
+-	/* First event. */
+-
+-	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
+-	g_assert_cmpint(ret, >, 0);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
+-	g_assert_cmpint(ret, ==, 1);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer), ==, 1);
+-	event = gpiod_edge_event_buffer_get_event(buffer, 0);
+-	g_assert_nonnull(event);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	g_assert_cmpuint(gpiod_edge_event_get_line_offset(event), ==, 2);
+-	g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==, 1);
+-	g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
+-
+-	/* Second event. */
+-
+-	ret = gpiod_line_request_wait_edge_events(request, 1000000000);
+-	g_assert_cmpint(ret, >, 0);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	ret = gpiod_line_request_read_edge_events(request, buffer, 1);
+-	g_assert_cmpint(ret, ==, 1);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer), ==, 1);
+-	event = gpiod_edge_event_buffer_get_event(buffer, 0);
+-	g_assert_nonnull(event);
+-	gpiod_test_join_thread_and_return_if_failed(thread);
+-
+-	g_assert_cmpuint(gpiod_edge_event_get_line_offset(event), ==, 3);
+-	g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==, 2);
+-	g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
++	/*
++	 * The kernel assigns the global sequence number in the hard interrupt
++	 * handler but queues the event from the per-line interrupt thread, so
++	 * the two events may be read in either order. Match them by offset.
++	 */
++	for (i = 0; i < 2; i++) {
++		ret = gpiod_line_request_wait_edge_events(request, 1000000000);
++		g_assert_cmpint(ret, >, 0);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++
++		ret = gpiod_line_request_read_edge_events(request, buffer, 1);
++		g_assert_cmpint(ret, ==, 1);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++
++		g_assert_cmpuint(gpiod_edge_event_buffer_get_num_events(buffer),
++				 ==, 1);
++		event = gpiod_edge_event_buffer_get_event(buffer, 0);
++		g_assert_nonnull(event);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++
++		offset = gpiod_edge_event_get_line_offset(event);
++		g_assert_true(offset == 2 || offset == 3);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++		g_assert_false(seen[offset - 2]);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++		seen[offset - 2] = TRUE;
++
++		g_assert_cmpuint(gpiod_edge_event_get_global_seqno(event), ==,
++				 offset - 1);
++		g_assert_cmpuint(gpiod_edge_event_get_line_seqno(event), ==, 1);
++		gpiod_test_join_thread_and_return_if_failed(thread);
++	}
+ 
+ 	g_thread_join(thread);
+ }
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index f21635f4d6..48a8ffd6c1 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -27,6 +27,7 @@ SRC_URI += " \
     file://gpio-manager.init \
     file://0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch \
     file://0002-tests-edge-event-fix-races-when-reading-more-events-.patch \
+    file://0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch \
 "
 
 SRC_URI[sha256sum] = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b"
