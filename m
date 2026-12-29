Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.631.1798569900342183529
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l0PbBmHx;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6953822eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569900; x=1799174700; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sJ6OIMegW7u/1FzpEQPn4IQif2N/wXxWgM7EKCMR4TA=;
        b=l0PbBmHxgvTbDsSHgXBqmocyute8hyXJMuvXSgiGnI3L2E9+uS5yZfvR8jg/rP8U3E
         bNjE8Px7ksMx+wGFpb0pp7LjUJ6BDFuaR4EZ/8uKBYsjK1IKI4qVS4LFheBay1BoEyGX
         +YtjztW+2KxnZXrxoiNkm/SB+FkB35ak+7WddGEIiFnT6CSH3EWhiq4H8smP5VYGqRNV
         ZoU6phpp2LUZzQzHSpxisWht+lNaLYB+E99MDrKn+ACgXzJh4AeiZooxBeGREJi8WalP
         AccL/EbRbzY4QjbXmQoC/jRtIhbqwRvpsmhJIh4trptu+9RUwx2A5d1FvTIKotrrlouc
         mQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569900; x=1799174700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sJ6OIMegW7u/1FzpEQPn4IQif2N/wXxWgM7EKCMR4TA=;
        b=x1ECMx5rvUyeUeyAjJso6ldnyDmWifwO1VO0LFQp9XEqyLa+T89SvLPNsVNnuAaimu
         05OAlAxmiLS6UQ3+sTk4DRbyq6nzKyXM6EmJj1n79CPn8yKuqbu8znuksdoFUqELcu+f
         A57cRruzjihju1kt4wCzDfi8FAamgJGuovwuPIp/bwvCAwWIZGw0ONktgRQAMHtDCb5w
         TWD9RPCd0x/sqriu09G89WDYinvNZWjLmRBm031d7SP3VVTO8y02xt7FhEKJITCZsazN
         WWsGingkE7iTK470qJjfFRStvQsC588Q/jSy+rtr54QNutrnwEWh4zMg9QoQzHJcnHBn
         ZxVg==
X-Gm-Message-State: AB4q+uGjqEE2ctP0pgvH46DahLK5d1PGfAu/9VTQALf3UVRVJkWqWQHx
	4HwsNS36VS6KodFZWk37Iz3pY9YJ/Noisf4iNIt03qhXUhdSQl+kh9LSX1hHQ9VS29Q=
X-Gm-Gg: AZFdTZfmexhpI2Buhf9/EKoc8Mj1aZsTBg3LDi9P61vT/35QnmZYprYRyo7Ao77NGZB
	77Qn/EfdofJGRQ2iOHyigAYmy6Q2YhU8ukHfGoLSmb1ODYlUBfJa/BBOcrMKb2SjHVjUSqsPSF4
	aSa+kSYEYGMcdMXVTnaJfZBU68fHXgPO44YPZKdAQ1xEs/g/WHanqnQqHMokaFCs/mbsDPa+pTp
	evGysRxLhmB41kaDfj8OQRJWgF5fcjTZ2Ui2MVaZsBJJofQa1j+mOR99Qois7b6kwEZlxwdq5pg
	xEpuV1cTTy4+dbw9xIsROW3MO+bAaBsJruCR3LofYzTb55kxxbmqaF711S5EiqoxhPboFAD7Ns4
	htFLYHmztG1wFMYwQe6xXSrU8KRtqCkh6+rMGjDOjELum69Gzq8QpBJVyV2UwVOH0oSJDOokbHH
	HyUR17yVy9yqj6YV2eWRamQmMi6BsFWaC92Tfn3AsmcvgWOSo/yColHd33zBYxgNYEQhwBvm/MI
	7dSQW4Uy2ayYnxDjJpFBpdHSk71XpR6mNJiThmCk3rStvt7tfYsY6H1X2ieL9RQ3eKM3yNjb7nH
	P87C+naLBoT22OIEQMwVovxARPVmJ9/FWv9J/StPOTSCU2n5z274wp+1rhsBzlv30szreAuHp2y
	4tkTOU0TfCco+2h1fxHGGwdyzcUBgk/fC+lmR+IsTNz2CbMENCwhUzwZjVeslwSpE+X4JIfAaGg
	QCp8FNbWre5rJmq5Bf8EWjskUY2UJc74RelC1x4u9BrtGzByWWzu/eHblklFvI3n+4JtbV+B1qN
	729FtgpjRyoqCKA2PzweLsRr3XEkrlfE4VCNvwoyhFIXhE13NKu/FwTsE3w7SYNi0aQ+3fS3T37
	+KUPUjfBUsY1RCqKEw==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr31692213eec.29.1798569899570;
        Tue, 29 Dec 2026 10:44:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.44.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:44:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 01/11] libgpiod: fix another edge-event race in the C++ ptest
Date: Tue, 29 Dec 2026 10:44:46 -0800
Message-ID: <20261229184456.3644234-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135130
Content-Type: text/plain; charset="utf-8"

gpiod-cxx-test failed on a loaded host:

  tests-edge-event.cpp:261: read_edge_events() returned 2, not 3

It is the same race as in the C tests: the simulator can merge or delay
edges, so one read does not always return all events.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ts-don-t-expect-all-edge-events-in-o.patch | 154 ++++++++++++++++++
 .../libgpiod/libgpiod_2.3.2.bb                |   1 +
 2 files changed, 155 insertions(+)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
new file mode 100644
index 0000000000..108a465d6a
--- /dev/null
+++ b/meta-oe/recipes-support/libgpiod/libgpiod-2.x/0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch
@@ -0,0 +1,154 @@
+From 7ab9f90531d48a8efe3f6c901da7470dfb7585a8 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 27 Dec 2026 21:18:02 -0800
+Subject: [PATCH] bindings: cxx: tests: don't expect all edge events in one
+ read
+
+"reading multiple events" and "edge_event_buffer can be moved" toggle one
+simulated line three times with a 10ms sleep after each toggle and then
+expect a single read to return all three events. On a loaded machine this
+fails:
+
+  tests-edge-event.cpp:261: REQUIRE( request.read_edge_events(buffer) == 3 )
+  with expansion: 2 == 3
+
+gpio-sim merges changes of the same line that happen before the interrupt
+is handled, and the events are queued asynchronously, so the last ones may
+not be there yet when the read happens.
+
+In the first test generate one edge on each of three lines and read until
+all of them have arrived. Don't depend on the order of events of different
+lines. The second test is only about moving the buffer, so compare with
+the number of events that was read.
+
+Upstream-Status: Pending
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ bindings/cxx/tests/tests-edge-event.cpp | 69 +++++++++++++++++--------
+ 1 file changed, 47 insertions(+), 22 deletions(-)
+
+diff --git a/bindings/cxx/tests/tests-edge-event.cpp b/bindings/cxx/tests/tests-edge-event.cpp
+index 961da63..39cab24 100644
+--- a/bindings/cxx/tests/tests-edge-event.cpp
++++ b/bindings/cxx/tests/tests-edge-event.cpp
+@@ -4,6 +4,7 @@
+ #include <catch2/catch_all.hpp>
+ #include <chrono>
+ #include <gpiod.hpp>
++#include <set>
+ #include <sstream>
+ #include <thread>
+ #include <utility>
+@@ -238,43 +239,64 @@ TEST_CASE("reading multiple events", "[edge-event]")
+ 	auto request = chip
+ 		.prepare_request()
+ 		.add_line_settings(
+-			1,
++			{ 0, 1, 2 },
+ 			::gpiod::line_settings()
+ 				.set_edge_detection(edge::BOTH)
+ 		)
+ 		.do_request();
+ 
+-	unsigned long line_seqno = 1, global_seqno = 1;
+-
+-	sim.set_pull(1, pull::PULL_UP);
+-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
+-	sim.set_pull(1, pull::PULL_DOWN);
+-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
+-	sim.set_pull(1, pull::PULL_UP);
+-	::std::this_thread::sleep_for(::std::chrono::milliseconds(10));
++	/*
++	 * Generate one edge per line and read until all of them have arrived:
++	 * the simulator merges changes of the same line that happen before its
++	 * interrupt is handled and the events are queued asynchronously, so on
++	 * a slow machine a single read may return fewer events than expected.
++	 */
++	for (unsigned int i = 0; i < 3; i++)
++		sim.set_pull(i, pull::PULL_UP);
+ 
+ 	SECTION("read multiple events")
+ 	{
++		::std::set<unsigned int> lines;
++		::std::set<unsigned long> global_seqnos;
+ 		::gpiod::edge_event_buffer buffer;
++		::std::size_t total = 0;
+ 
+-		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+-		REQUIRE(request.read_edge_events(buffer) == 3);
+-		REQUIRE(buffer.num_events() == 3);
++		while (total < 3) {
++			REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
++
++			auto num_events = request.read_edge_events(buffer);
++			REQUIRE(num_events > 0);
++			REQUIRE(buffer.num_events() == num_events);
++			total += num_events;
+ 
+-		for (const auto& event: buffer) {
+-			REQUIRE(event.line_offset() == 1);
+-			REQUIRE(event.line_seqno() == line_seqno++);
+-			REQUIRE(event.global_seqno() == global_seqno++);
++			for (const auto& event: buffer) {
++				REQUIRE(event.line_seqno() == 1);
++				lines.insert(event.line_offset());
++				global_seqnos.insert(event.global_seqno());
++			}
+ 		}
++
++		REQUIRE(total == 3);
++		REQUIRE(lines == ::std::set<unsigned int>({ 0, 1, 2 }));
++		REQUIRE(global_seqnos == ::std::set<unsigned long>({ 1, 2, 3 }));
+ 	}
+ 
+ 	SECTION("read over capacity")
+ 	{
+ 		::gpiod::edge_event_buffer buffer(2);
++		::std::size_t total = 0;
+ 
+-		REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+-		REQUIRE(request.read_edge_events(buffer) == 2);
+-		REQUIRE(buffer.num_events() == 2);
++		while (total < 3) {
++			REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
++
++			auto num_events = request.read_edge_events(buffer);
++			REQUIRE(num_events > 0);
++			REQUIRE(num_events <= 2);
++			REQUIRE(buffer.num_events() == num_events);
++			total += num_events;
++		}
++
++		REQUIRE(total == 3);
+ 	}
+ }
+ 
+@@ -307,13 +329,16 @@ TEST_CASE("edge_event_buffer can be moved", "[edge-event]")
+ 	::std::this_thread::sleep_for(::std::chrono::milliseconds(500));
+ 
+ 	REQUIRE(request.wait_edge_events(::std::chrono::seconds(1)));
+-	REQUIRE(request.read_edge_events(buffer) == 3);
++
++	/* On a slow machine not all of the events may be there yet. */
++	auto num_events = request.read_edge_events(buffer);
++	REQUIRE(num_events > 0);
+ 
+ 	SECTION("move constructor works")
+ 	{
+ 		auto moved(::std::move(buffer));
+ 		REQUIRE(moved.capacity() == 13);
+-		REQUIRE(moved.num_events() == 3);
++		REQUIRE(moved.num_events() == num_events);
+ 	}
+ 
+ 	SECTION("move assignment operator works")
+@@ -322,7 +347,7 @@ TEST_CASE("edge_event_buffer can be moved", "[edge-event]")
+ 
+ 		moved = ::std::move(buffer);
+ 		REQUIRE(moved.capacity() == 13);
+-		REQUIRE(moved.num_events() == 3);
++		REQUIRE(moved.num_events() == num_events);
+ 	}
+ }
+ 
diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index 5783363d6f..2ef12001d3 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -30,6 +30,7 @@ SRC_URI += " \
     file://0003-tests-edge-event-don-t-depend-on-event-order-in-the-.patch \
     file://0004-tests-edge-event-wait-for-all-events-in-the-index-ou.patch \
     file://0005-tests-edge-event-wait-for-the-rising-event-before-th.patch \
+    file://0006-bindings-cxx-tests-don-t-expect-all-edge-events-in-o.patch \
 "
 
 SRC_URI[sha256sum] = "dc48fb87cd72019745acb201599caf559556b5d913844df0ed011067d19e9a6b"
