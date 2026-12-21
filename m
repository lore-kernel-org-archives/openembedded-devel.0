Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53137.1797869136776850993
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NsX1GrqO;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso206555f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869135; x=1798473935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOP+E2MLI0hqsYEWBx0IHfEWGJagsqRmdfyxHGYUwlI=;
        b=NsX1GrqOfOLuhNg8hWtnCzL7V8PaFj/iWyx7xLTdNpI4CnjSZ9jZFLbOOn7k8+Z2fD
         cRDUBL3e9tbCqDg/yC/Ij0fzpstIu/X1VNqN2vwMXulKc8K8wqFRQCfnEpl/oytXgnpI
         XasOve+yBWJ77CsDgCPAXzDfRF9wbVv6tNt1g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869135; x=1798473935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOP+E2MLI0hqsYEWBx0IHfEWGJagsqRmdfyxHGYUwlI=;
        b=x/44UX0UzALV0a50ZcNpzxHWam5GgRbTWQ17e67wN0ddM09Zrh4lGunzT7pJawyjEn
         hdiHPlq5Gr/83oC0WIrrHalunYaLDQOM3nRZ65+dgwwPxHt5NP8YssVTSnbfz8ECL1gU
         3v+//JTLSU0uvOVF4a6GnFcFK6kLkdyKX3PLQyeydT+xxiaWi3GSrf0liMMPO1+d7jcR
         DcAiych5vzd0+hXFW2lgywwmVXnP8cc0uuDePRW7zZ01ybmev3lNgRTFBoXcR4XPGP0z
         +APhlUvp1EL4Gx9SYa69I0VOktgFB60pcCTzZuxjq/IE0Mtt5AZvdCzYNis3+aQ9DSme
         XchQ==
X-Gm-Message-State: AB4q+uE0FgeZ3Bv13NGxzF8P32ouzNoL0dfyvztAWD0hZR6TcmEKDLAh
	TvUo0GcjU718TJ7cVwnsClt9GUHZCa+jvgoa41eR0SVJPai3nS4ywUSl+ULHKjhqLKzOUmfulsE
	EFhUVWXs=
X-Gm-Gg: AZFdTZdUh9DdEBWLkd8yKqgBO7+R4azz+lt/OFAMhzKaI1n8iqt+vLyyyNuW499/8w4
	v85PE60Tw2RoMIbl0ixg+IstIyaYrNrLf1LKOoL+/wAMwcu1R/UG5A5lnUT2dMdhHkEq/aThyn5
	5EmA8sf6aYHkLFb7h7dki3eS0Xd8AFp90ycDT+94/RvmOEkoy9/MLjtBZ1OQiwM7E2iU5W7kral
	6qAylFe0qFGnyT6qYu0FNmYsuFL99HIloPdBxoB5aPwLi83dxjftg+eBU2WK3i7Ha9hm9uE4ZF9
	Em61l2Wz3li48cyWRGoSsbqXgI9dW7/zPzCikjrQ6o72WJgIx9iJDx/xWKcyBfYP0xF6IdGoCae
	ucTqqCDS3vkHLP0tNa5X2/P5+Q3IcAhF9UZzhCrR78lxKf4BPW/0jtf+jpW8wtw6BXrFBUfYYsG
	Nbf0bN6u8loXJyzA5aNXYjeUAdrladvtesGdHapX+qjE8HaA46QLpobmz3unoz9I94MiDN7NqMA
	T19Rz21xAkn9NOSrKjgBICz+YWpb1QyWtFJJOGuNBJl2LAFXuEofEuALl7wq9l5ovokr2fLc+gn
	brEZGmxUDPgJlvFieQWmRYdUJ+WeFa1uAI0UbwkGk/TlbiDpD7rLYPGu7vRqWOkTZkXXYRwnU6z
	3upalyTuDN+pKtIBxJvXWe1zSue6x4S8oIaCDOIupVTBRelrqvr+fqEJZmy9cL58E8+G+gHxcFI
	g9
X-Received: by 2002:a05:600c:4e46:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcce28695mr9513015e9.5.1797869134975;
        Mon, 21 Dec 2026 08:05:34 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:34 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 2/6] libperfetto-c: Upgrade 59.1 -> 60.0
Date: Mon, 21 Dec 2026 18:05:27 +0200
Message-ID: <20261221160531.164329-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221160531.164329-1-leon.anavi@konsulko.com>
References: <20261221160531.164329-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134785
Content-Type: text/plain; charset="utf-8"

Upgrade to release 60.0:

Tracing service and probes:

- TraceBufferV2 is now the default trace buffer, with left-shift
  compaction enabled. Added BufferConfig.buffer_type and deprecated
  experimental_mode and
  TraceConfig.experimental_trace_buffer_v2_compaction. Set
 `buffer_type { v1 {} }` to keep TraceBufferV1 until it is removed in
  27Q2.
- Added TracePacket.authoritative_trigger and Trigger.trigger_mode.
  The service writes authoritative_trigger uncompressed with the initial
  packets, and Trace Processor uses it for the trace_trigger row in the
  metadata table.
- When run as `Type=notify` systemd services, traced and traced_probes
  now send `READY=1` to `$NOTIFY_SOCKET` once ready.
- Added skip_frozen_processes to HeapprofdConfig and JavaHprofConfig so
  profiling skips Android processes frozen in cgroup.freeze.
- Reduced CPU usage in traced and traced_probes for linux.sys_stats
  polling, TraceConfig.trace_filter, and Zstd trace compression.

Trace Processor:

- SQL ATTACH DATABASE and DETACH DATABASE now fail unless
  `--allow-sql-file-access` or Config::enable_sql_file_access is set
  (breaking change). When enabled, ATTACH opens existing files read-only.
  VACUUM and VACUUM INTO always fail.
- sys_stats devfreq counters from devfreq_period_ms now write to
  `devfreq_<dev>` tracks of type linux_device_frequency instead of
  `<dev> Frequency` clock_frequency tracks, so they share a track with
  ftrace devfreq (breaking change).
- ART .hprof dumps now add the `ROOT_` prefix to
  heap_graph_object.root_type values like ROOT_JNI_GLOBAL to match proto
  heap graphs (breaking change).
- InterruptQuery() now needs SQLite progress handlers, so it does nothing
  when SQLite is built with SQLITE_OMIT_PROGRESS_CALLBACK.
- Added producer-declared track dimensions (TrackDescriptor.dimensions)
  under `custom_dimension.<name>` and
  `custom_dimension_display_name.<name>`. Thread descriptors must set
  disallow_merging_with_system_tracks to use them.
- Added StackSample.error so profilers can report failed or unwind-failed
  samples. Trace Processor records these samples in the stats table
  (`stack_sample_error.<name>` for producer-defined kinds) and import
  logs.
- Added histogram stats via the stats_histogram_bucket view and
  heapprofd_unwind_time_us_histogram. Also stopped
  heapprofd_unwind_time_us from double-counting split ProfilePacket
  messages.
- Added parsing for the Android WindowManager v2 trace format.
- `arrow_tar` and `perfetto` exports now write all-null columns with the
  Arrow Null type, which makes large trace exports up to 23% smaller.
  `perfetto` exports also split sparse columns into `.__validity` and
  `.__values` (format version 3).
- Updated the Python API and package.
  - TraceProcessor supports metric() and trace_summary() over `remote`
    Unix socket sessions.
  - Query results expose as_arrow_table() and the Arrow PyCapsule
    interface for PyArrow, Polars, and DuckDB.
  - The `perfetto` package ships a `py.typed` marker for inline type
    checking.
- Added Android stdlib tables and modules.
  - heap_graph_shortest_path_tree in
    android.memory.heap_graph.shortest_path_tree, plus
    android.memory.heap_graph.binder (android_heap_graph_binder_stub) and
    binder_proxy (android_heap_graph_binder_proxy).
  - android_process_state_intervals, android_cuj_frame_boundaries,
    android_cuj_frame_blocking_calls, and
    android.frame_blocking_calls.instructions.
- Reduced peak memory and load time for android.memory.heap_graph, and
  sped up stdlib tables (cpu_frequency_counters,
  memory_rss_and_swap_per_process, `thread_slice_*`,
  android.startup.startup_breakdowns, critical paths, Wattson), SQL
  ORDER BY, and regexp_replace_simple().
- Fixed trace import bugs.
  - Merged archives no longer drop packets when proto files without a
    ClockSnapshot sort first, or in non-BOOTTIME traces like perf.data.
  - Stopped rss_stat_throttled hist-trigger races from attributing memory
    to the wrong process, and added `curr` to the trigger key in
    traced_probes.
- Fixed Android CUJ metric bugs.
  - Resolved a v59.0 slowdown in android_jank_cuj metrics on large traces.
  - Stopped android.cujs, android_sysui_jank_cujs,
    android_jank_latency_cujs, android_cuj_blocking_calls, and
    android_blocking_calls_cuj_per_frame_metric from dropping CUJs or
    frames without DrawFrame slices, or counting non-overlapping frames
    when `FT#beginVsync` is stale.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../perfetto/{libperfetto-c_59.1.bb => libperfetto-c_60.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perfetto/{libperfetto-c_59.1.bb => libperfetto-c_60.0.bb} (89%)

diff --git a/meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb b/meta-oe/recipes-devtools/perfetto/libperfetto-c_60.0.bb
similarity index 89%
rename from meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb
rename to meta-oe/recipes-devtools/perfetto/libperfetto-c_60.0.bb
index 7f558f15e7..bc950e66be 100644
--- a/meta-oe/recipes-devtools/perfetto/libperfetto-c_59.1.bb
+++ b/meta-oe/recipes-devtools/perfetto/libperfetto-c_60.0.bb
@@ -11,7 +11,7 @@ SRC_URI = "\
     file://libperfetto_c.map;subdir=${BP} \
 "
 
-SRC_URI[sha256sum] = "28d497a5b01c7517b2084c4b4768a1fdbbac587242775af50f5219936056361f"
+SRC_URI[sha256sum] = "715e9ef7080690749620a4e39899b1efb57807042110c93175ec5d09d5097002"
 
 UPSTREAM_CHECK_URI = "https://github.com/google/perfetto/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)$"
-- 
2.47.3

