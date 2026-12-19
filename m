Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10336.1797657105200804983
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e+1g82/P;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b978so397045c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657105; x=1798261905; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e/1jKO2CxLGdLKa/49874EjK9VBQDKcgC/r8ShL7SM=;
        b=e+1g82/PDYJTPzN3tvu+uMix0VrFNl4pqccnf4rXTansDJhl1c5uNkVQir3c5drgm5
         nJ2hwqGl0r8ATZ7Sm55ux20+pyrbg1jdISi+W9PWtWbHiGhZDNEyVstgqKp/4s6bk8yh
         ooflF+tncBi/nrUjGvteFx52kMKZyFsxb+SayzH8Vpdjsykh1SeHJ3ezVi5yfDxIkjQZ
         NwhflxWMKCrEvuYkl8iWusNLr8qmHXEVnp8H2CR1+CHOxDqpNxY4xELrHS17cAdT1eMm
         lG6yLTyeLz2B2o7pFVOv1pxs/amVh0gqrfiB8ZCar19u3FOauEVqYJNltgx+fK7t+1V5
         FDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657105; x=1798261905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+e/1jKO2CxLGdLKa/49874EjK9VBQDKcgC/r8ShL7SM=;
        b=E3aus92kNsWVI0TlOEYNf4ykcqmaFU0dWd7pv35XZUDolVXxzKQ+ldbNU/tNW82Nq3
         htWYP8W7zMRzT8aLsbrbW0OSGLIM0y9FSbiLy/zcPaeac3AlHiYsTC39D0kO9SIn900X
         KsQrChaKE6nNCpx1VElFcioZXniWCOUm3+USY9Q32Xd3nb1sBZnP28v3pvY5xXaP7MxN
         HOCO4LBjR5/8ILkb13wxop46VyjotxHwRkUR57Q1ixBNqvHcoqdgySLEw3+HbKjAxQNq
         F65FzC4xRvzPqkNGsSybJOUEs/MXHZt2Urnxk70QM4cSgRZ3d/XKGt6xsz7+d3nSggbi
         VkdQ==
X-Gm-Message-State: AB4q+uELDpl4SlOeMaU/Tq2LfjBsYNGoARM94crqvkhz7yNvp1os79EK
	uShvbyO1ZY503a7+I3ldIp2b+YqOWGY98jUaHi1c2dVpZdYxkB5s4MHyZC+FpaL625k=
X-Gm-Gg: AZFdTZeVJKQp9BNLMpqRsKPrSjA/bmgXqd6VCPVRxVg87t54ZGhvhaYPnXMZ+00RiTf
	YYurd9j0thCxUj8d4htbj8ccJoTrhk7xLah5NT3V/5Pu9aLFE/F3/SeiEJFBxl8EE5kyGKhckgJ
	hyB7j8C9j0YKee/uLpB2ztHVHjIhgWYH12OfTA2d/nHm2ynbjOgVxSnkbjhgWfMIjwplfGRRGWO
	kPZYwopDmG9JodhPnmdBek5M8WC6nBdWmOBYFnbd4NLf5VPPRstdCB1fmplrMjvwIdWz1tNiIVo
	9+fU07sOhMjp05Bth9XWeu197rk7mOXm77Q5fLh+6PSACAKD8N0HeiTh1XMRT5lusk+UVNJPCYe
	iH1mV++x7eyVEztsj7FvDEw5n4Ijf0G0pJh/tf4pl4hkTyjnxh8i34b/ojfX8g3UjcQursRHLXv
	Wdr5bb1bjRl/rnJKV6UWU8tK8Jjmtl54QO7oYUcAb6HR4I6j38ENT6q+24oVbyp+TqZ42dkP6FK
	3v44nC3Pz24rZnaovJdhSOcrDxlllROvdHvOaFY8w1uWKHZ+4lw3cs9h/6G0D3lA4V+xLEsDj7o
	Ti5UX0Kky/rWk6cuMI7b/EnVyflFKFhoi0PVQNXU4BECw/E+1250bIRE2iOpVxkb5qzkRurEfdv
	+3gbiBjQ/DoL3U6pgNN3BqcYWfPWylHAF1JpEG3gAAqMp+zyPFfZ39mj41lmzGmvNuL6v7R7cyK
	RU0mK8hAt/fii1jaUtMfGlxFjeDscpTqZZXZcsUK1y9vsh+BglbQwztJtn3Ry6R8Dz/VM/kVf0L
	ba8PeZp1pNPsbLWwS+YCUznXttikoU4VO6tm8VZcMjSye3UQcYMrUdwS9Ui9SK8MpfnFwNcKd6A
	xydnyf/oNl1v4PfZVqVQ5dCLNjJYNI6IoNvGn8OVav17uJM=
X-Received: by 2002:a05:701a:6956:20b0:17a:a3d4:8b17 with SMTP id a92af1059eb24-1c150a8fc07mr1019012c88.12.1797657104099;
        Fri, 18 Dec 2026 21:11:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 12/12] influxdb3: Upgrade 3.12.3 -> 3.12.4
Date: Fri, 18 Dec 2026 21:11:29 -0800
Message-ID: <20261219051129.75099-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134666
Content-Type: text/plain; charset="utf-8"

- Security: dependency updates for RustSec advisories (url 2.5.9 for
  RUSTSEC-2026-0592, serde, wasmtime via datafusion-udf-wasm-host, other
  vulnerable crates), yanked pin-project-lite replaced.
- object_store: reload AWS credentials when a HEAD request gets a 400.
- TLS: name the rustls crypto provider explicitly.
- Upstream's bundled Python build updated (not used here, the recipe
  links against oe-core python3).

datafusion-udf-wasm moved to c2ec439efca0: update SRCREV_udfwasm and the
pinned precompiled Python UDF component (build 2026-12-07T23-39-42) and
its checksums. Refresh 0001-Use-pre-fetched-git-dependencies.patch for the
new datafusion-udf-wasm rev and regenerate influxdb3-crates.inc.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../influxdb3/influxdb3-crates.inc            | 234 +++++++++---------
 ...001-Use-pre-fetched-git-dependencies.patch |  86 +++----
 ...nfluxdb3_3.12.3.bb => influxdb3_3.12.4.bb} |  14 +-
 3 files changed, 167 insertions(+), 167 deletions(-)
 rename meta-oe/recipes-dbs/influxdb3/{influxdb3_3.12.3.bb => influxdb3_3.12.4.bb} (90%)

diff --git a/meta-oe/recipes-dbs/influxdb3/influxdb3-crates.inc b/meta-oe/recipes-dbs/influxdb3/influxdb3-crates.inc
index 0df21a30f8..cb73b6fdc9 100644
--- a/meta-oe/recipes-dbs/influxdb3/influxdb3-crates.inc
+++ b/meta-oe/recipes-dbs/influxdb3/influxdb3-crates.inc
@@ -1,10 +1,10 @@
-# Autogenerated with 'bitbake -c update_crates influxdb'
+# Autogenerated with 'bitbake -c update_crates influxdb3'
 
 # from Cargo.lock
 SRC_URI += " \
     crate://crates.io/addr2line/0.26.1 \
     crate://crates.io/adler2/2.0.1 \
-    crate://crates.io/ahash/0.8.12 \
+    crate://crates.io/ahash/0.8.17 \
     crate://crates.io/aho-corasick/1.1.4 \
     crate://crates.io/alloc-no-stdlib/2.0.4 \
     crate://crates.io/alloc-stdlib/0.2.2 \
@@ -19,23 +19,23 @@ SRC_URI += " \
     crate://crates.io/anstyle-parse/1.0.0 \
     crate://crates.io/anstyle-query/1.1.5 \
     crate://crates.io/anstyle-wincon/3.0.11 \
-    crate://crates.io/anyhow/1.0.104 \
+    crate://crates.io/anyhow/1.0.105 \
     crate://crates.io/ar_archive_writer/0.5.1 \
     crate://crates.io/arrayvec/0.7.6 \
     crate://crates.io/arrow/57.3.1 \
     crate://crates.io/arrow-arith/57.3.1 \
-    crate://crates.io/arrow-array/57.3.2 \
-    crate://crates.io/arrow-buffer/57.3.2 \
+    crate://crates.io/arrow-array/57.3.3 \
+    crate://crates.io/arrow-buffer/57.3.3 \
     crate://crates.io/arrow-cast/57.3.1 \
     crate://crates.io/arrow-csv/57.3.1 \
-    crate://crates.io/arrow-data/57.3.2 \
+    crate://crates.io/arrow-data/57.3.3 \
     crate://crates.io/arrow-flight/57.3.1 \
-    crate://crates.io/arrow-ipc/57.3.2 \
+    crate://crates.io/arrow-ipc/57.3.3 \
     crate://crates.io/arrow-json/57.3.1 \
     crate://crates.io/arrow-ord/57.3.1 \
     crate://crates.io/arrow-row/57.3.1 \
-    crate://crates.io/arrow-schema/57.3.2 \
-    crate://crates.io/arrow-select/57.3.2 \
+    crate://crates.io/arrow-schema/57.3.3 \
+    crate://crates.io/arrow-select/57.3.3 \
     crate://crates.io/arrow-string/57.3.1 \
     crate://crates.io/assert-json-diff/2.0.2 \
     crate://crates.io/assert_cmd/2.2.2 \
@@ -78,8 +78,8 @@ SRC_URI += " \
     crate://crates.io/bstr/1.12.1 \
     crate://crates.io/bumpalo/3.20.2 \
     crate://crates.io/bytemuck/1.25.0 \
-    crate://crates.io/byteorder/1.5.0 \
-    crate://crates.io/bytes/1.12.1 \
+    crate://crates.io/byteorder/1.5.1 \
+    crate://crates.io/bytes/1.12.2 \
     crate://crates.io/bzip2/0.6.1 \
     crate://crates.io/cap-primitives/4.0.3 \
     crate://crates.io/cast/0.3.0 \
@@ -87,7 +87,7 @@ SRC_URI += " \
     crate://crates.io/cfg-if/1.0.4 \
     crate://crates.io/cfg_aliases/0.2.1 \
     crate://crates.io/chacha20/0.10.2 \
-    crate://crates.io/chrono/0.4.45 \
+    crate://crates.io/chrono/0.4.46 \
     crate://crates.io/chrono-tz/0.10.4 \
     crate://crates.io/ciborium/0.2.2 \
     crate://crates.io/ciborium-io/0.2.2 \
@@ -115,12 +115,12 @@ SRC_URI += " \
     crate://crates.io/cpp_demangle/0.5.1 \
     crate://crates.io/cpufeatures/0.2.17 \
     crate://crates.io/cpufeatures/0.3.0 \
-    crate://crates.io/cranelift-bforest/0.135.8 \
-    crate://crates.io/cranelift-bitset/0.135.8 \
-    crate://crates.io/cranelift-entity/0.135.8 \
+    crate://crates.io/cranelift-bforest/0.135.11 \
+    crate://crates.io/cranelift-bitset/0.135.11 \
+    crate://crates.io/cranelift-entity/0.135.11 \
     crate://crates.io/crc/3.4.0 \
     crate://crates.io/crc-catalog/2.5.0 \
-    crate://crates.io/crc32fast/1.5.5 \
+    crate://crates.io/crc32fast/1.5.6 \
     crate://crates.io/criterion/0.5.1 \
     crate://crates.io/criterion/0.8.2 \
     crate://crates.io/criterion-plot/0.5.0 \
@@ -179,7 +179,7 @@ SRC_URI += " \
     crate://crates.io/fnv/1.0.7 \
     crate://crates.io/foldhash/0.1.5 \
     crate://crates.io/foldhash/0.2.0 \
-    crate://crates.io/form_urlencoded/1.2.2 \
+    crate://crates.io/form_urlencoded/1.2.3 \
     crate://crates.io/fragile/2.1.0 \
     crate://crates.io/fs-set-times/0.20.3 \
     crate://crates.io/funty/2.0.0 \
@@ -232,11 +232,11 @@ SRC_URI += " \
     crate://crates.io/humantime-serde/1.1.1 \
     crate://crates.io/hybrid-array/0.4.11 \
     crate://crates.io/hyper/0.14.32 \
-    crate://crates.io/hyper/1.11.1 \
+    crate://crates.io/hyper/1.13.1 \
     crate://crates.io/hyper-rustls/0.27.10 \
     crate://crates.io/hyper-timeout/0.4.1 \
     crate://crates.io/hyper-timeout/0.5.2 \
-    crate://crates.io/hyper-util/0.1.21 \
+    crate://crates.io/hyper-util/0.1.22 \
     crate://crates.io/iana-time-zone/0.1.65 \
     crate://crates.io/iana-time-zone-haiku/0.1.2 \
     crate://crates.io/icu_collections/2.2.0 \
@@ -345,7 +345,7 @@ SRC_URI += " \
     crate://crates.io/ordered-float/2.10.1 \
     crate://crates.io/ordered-float/3.9.2 \
     crate://crates.io/ordered-float/5.5.1 \
-    crate://crates.io/owo-colors/4.4.0 \
+    crate://crates.io/owo-colors/4.4.2 \
     crate://crates.io/page_size/0.6.0 \
     crate://crates.io/parking/2.2.1 \
     crate://crates.io/parking_lot/0.12.5 \
@@ -367,7 +367,7 @@ SRC_URI += " \
     crate://crates.io/phf_shared/0.12.1 \
     crate://crates.io/pin-project/1.1.13 \
     crate://crates.io/pin-project-internal/1.1.13 \
-    crate://crates.io/pin-project-lite/0.2.17 \
+    crate://crates.io/pin-project-lite/0.2.19 \
     crate://crates.io/pkcs1/0.7.5 \
     crate://crates.io/pkcs8/0.10.2 \
     crate://crates.io/pkg-config/0.3.33 \
@@ -401,8 +401,8 @@ SRC_URI += " \
     crate://crates.io/psm/0.1.31 \
     crate://crates.io/pulldown-cmark/0.13.6 \
     crate://crates.io/pulldown-cmark-to-cmark/22.0.0 \
-    crate://crates.io/pulley-interpreter/48.0.8 \
-    crate://crates.io/pulley-macros/48.0.8 \
+    crate://crates.io/pulley-interpreter/48.0.11 \
+    crate://crates.io/pulley-macros/48.0.11 \
     crate://crates.io/pyo3/0.29.3 \
     crate://crates.io/pyo3-build-config/0.29.3 \
     crate://crates.io/pyo3-ffi/0.29.3 \
@@ -436,9 +436,9 @@ SRC_URI += " \
     crate://crates.io/redox_syscall/0.7.4 \
     crate://crates.io/ref-cast/1.0.25 \
     crate://crates.io/ref-cast-impl/1.0.25 \
-    crate://crates.io/regex/1.13.1 \
-    crate://crates.io/regex-automata/0.4.18 \
-    crate://crates.io/regex-syntax/0.8.11 \
+    crate://crates.io/regex/1.13.2 \
+    crate://crates.io/regex-automata/0.4.19 \
+    crate://crates.io/regex-syntax/0.8.12 \
     crate://crates.io/relative-path/1.9.3 \
     crate://crates.io/reqwest/0.12.28 \
     crate://crates.io/reqwest/0.13.4 \
@@ -450,11 +450,11 @@ SRC_URI += " \
     crate://crates.io/rstest_macros/0.26.1 \
     crate://crates.io/rust_decimal/1.43.0 \
     crate://crates.io/rustc-demangle/0.1.27 \
-    crate://crates.io/rustc-hash/2.1.3 \
+    crate://crates.io/rustc-hash/2.1.4 \
     crate://crates.io/rustc_version/0.4.1 \
     crate://crates.io/rustix/1.1.5 \
     crate://crates.io/rustix-linux-procfs/0.1.1 \
-    crate://crates.io/rustls/0.23.46 \
+    crate://crates.io/rustls/0.23.49 \
     crate://crates.io/rustls-native-certs/0.8.3 \
     crate://crates.io/rustls-pemfile/2.2.0 \
     crate://crates.io/rustls-pki-types/1.14.1 \
@@ -474,10 +474,10 @@ SRC_URI += " \
     crate://crates.io/security-framework-sys/2.17.0 \
     crate://crates.io/semver/1.0.28 \
     crate://crates.io/seq-macro/0.3.6 \
-    crate://crates.io/serde/1.0.229 \
-    crate://crates.io/serde_core/1.0.229 \
-    crate://crates.io/serde_derive/1.0.229 \
-    crate://crates.io/serde_json/1.0.154 \
+    crate://crates.io/serde/1.0.230 \
+    crate://crates.io/serde_core/1.0.230 \
+    crate://crates.io/serde_derive/1.0.230 \
+    crate://crates.io/serde_json/1.0.157 \
     crate://crates.io/serde_urlencoded/0.7.1 \
     crate://crates.io/serde_with/3.22.0 \
     crate://crates.io/serde_with_macros/3.22.0 \
@@ -492,9 +492,9 @@ SRC_URI += " \
     crate://crates.io/simd_cesu8/1.2.0 \
     crate://crates.io/simdutf8/0.1.5 \
     crate://crates.io/similar/2.7.0 \
-    crate://crates.io/siphasher/1.0.4 \
+    crate://crates.io/siphasher/1.0.5 \
     crate://crates.io/slab/0.4.12 \
-    crate://crates.io/smallvec/1.16.5 \
+    crate://crates.io/smallvec/1.16.6 \
     crate://crates.io/snafu/0.8.9 \
     crate://crates.io/snafu/0.9.2 \
     crate://crates.io/snafu-derive/0.8.9 \
@@ -563,11 +563,11 @@ SRC_URI += " \
     crate://crates.io/toml_edit/0.25.11+spec-1.1.0 \
     crate://crates.io/toml_parser/1.1.2+spec-1.1.0 \
     crate://crates.io/tonic/0.9.2 \
-    crate://crates.io/tonic/0.14.9 \
-    crate://crates.io/tonic-build/0.14.9 \
-    crate://crates.io/tonic-prost/0.14.9 \
-    crate://crates.io/tonic-prost-build/0.14.9 \
-    crate://crates.io/tonic-reflection/0.14.9 \
+    crate://crates.io/tonic/0.14.10 \
+    crate://crates.io/tonic-build/0.14.10 \
+    crate://crates.io/tonic-prost/0.14.10 \
+    crate://crates.io/tonic-prost-build/0.14.10 \
+    crate://crates.io/tonic-reflection/0.14.10 \
     crate://crates.io/tower/0.4.13 \
     crate://crates.io/tower/0.5.3 \
     crate://crates.io/tower-http/0.6.8 \
@@ -596,7 +596,7 @@ SRC_URI += " \
     crate://crates.io/unty/0.0.4 \
     crate://crates.io/ureq/3.4.3 \
     crate://crates.io/ureq-proto/0.6.5 \
-    crate://crates.io/url/2.5.8 \
+    crate://crates.io/url/2.5.9 \
     crate://crates.io/urlencoding/1.3.3 \
     crate://crates.io/utf8-zero/0.8.1 \
     crate://crates.io/utf8_iter/1.0.4 \
@@ -607,8 +607,8 @@ SRC_URI += " \
     crate://crates.io/version_check/0.9.5 \
     crate://crates.io/virtue/0.0.18 \
     crate://crates.io/wait-timeout/0.2.1 \
-    crate://crates.io/walkdir/2.5.0 \
-    crate://crates.io/want/0.3.1 \
+    crate://crates.io/walkdir/2.5.1 \
+    crate://crates.io/want/0.3.2 \
     crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 \
     crate://crates.io/wasip2/1.0.3+wasi-0.2.9 \
     crate://crates.io/wasip3/0.4.0+wasi-0.3.0-rc-2026-01-06 \
@@ -626,20 +626,20 @@ SRC_URI += " \
     crate://crates.io/wasm-streams/0.5.0 \
     crate://crates.io/wasmparser/0.244.0 \
     crate://crates.io/wasmparser/0.254.2 \
-    crate://crates.io/wasmtime/48.0.8 \
-    crate://crates.io/wasmtime-environ/48.0.8 \
-    crate://crates.io/wasmtime-internal-component-macro/48.0.8 \
-    crate://crates.io/wasmtime-internal-component-util/48.0.8 \
-    crate://crates.io/wasmtime-internal-core/48.0.8 \
-    crate://crates.io/wasmtime-internal-fiber/48.0.8 \
-    crate://crates.io/wasmtime-internal-jit-debug/48.0.8 \
-    crate://crates.io/wasmtime-internal-jit-icache-coherence/48.0.8 \
-    crate://crates.io/wasmtime-internal-unwinder/48.0.8 \
-    crate://crates.io/wasmtime-internal-versioned-export-macros/48.0.8 \
-    crate://crates.io/wasmtime-internal-wit-bindgen/48.0.8 \
-    crate://crates.io/wasmtime-wasi/48.0.8 \
-    crate://crates.io/wasmtime-wasi-http/48.0.8 \
-    crate://crates.io/wasmtime-wasi-io/48.0.8 \
+    crate://crates.io/wasmtime/48.0.11 \
+    crate://crates.io/wasmtime-environ/48.0.11 \
+    crate://crates.io/wasmtime-internal-component-macro/48.0.11 \
+    crate://crates.io/wasmtime-internal-component-util/48.0.11 \
+    crate://crates.io/wasmtime-internal-core/48.0.11 \
+    crate://crates.io/wasmtime-internal-fiber/48.0.11 \
+    crate://crates.io/wasmtime-internal-jit-debug/48.0.11 \
+    crate://crates.io/wasmtime-internal-jit-icache-coherence/48.0.11 \
+    crate://crates.io/wasmtime-internal-unwinder/48.0.11 \
+    crate://crates.io/wasmtime-internal-versioned-export-macros/48.0.11 \
+    crate://crates.io/wasmtime-internal-wit-bindgen/48.0.11 \
+    crate://crates.io/wasmtime-wasi/48.0.11 \
+    crate://crates.io/wasmtime-wasi-http/48.0.11 \
+    crate://crates.io/wasmtime-wasi-io/48.0.11 \
     crate://crates.io/web-sys/0.3.97 \
     crate://crates.io/web-time/1.1.0 \
     crate://crates.io/webpki-root-certs/1.0.10 \
@@ -709,16 +709,16 @@ SRC_URI += " \
     crate://crates.io/zerovec-derive/0.11.3 \
     crate://crates.io/zlib-rs/0.6.8 \
     crate://crates.io/zmij/1.0.21 \
-    crate://crates.io/zstd/0.13.4 \
+    crate://crates.io/zstd/0.13.6 \
     crate://crates.io/zstd/0.14.3 \
-    crate://crates.io/zstd-safe/7.4.1 \
+    crate://crates.io/zstd-safe/7.4.2 \
     crate://crates.io/zstd-safe/8.2.0 \
-    crate://crates.io/zstd-sys/2.1.2+zstd.1.5.7 \
+    crate://crates.io/zstd-sys/2.2.0+zstd.1.6.0 \
 "
 
 SRC_URI[addr2line-0.26.1.sha256sum] = "59317f77929f0e679d39364702289274de2f0f0b22cbf50b2b8cff2169a0b27a"
 SRC_URI[adler2-2.0.1.sha256sum] = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
-SRC_URI[ahash-0.8.12.sha256sum] = "5a15f179cd60c4584b8a8c596927aadc462e27f2ca70c04e0071964a73ba7a75"
+SRC_URI[ahash-0.8.17.sha256sum] = "ee2b2e91eb5db869ce567ad25f44ac14e1e3d1017d9866214b4314c108909860"
 SRC_URI[aho-corasick-1.1.4.sha256sum] = "ddd31a130427c27518df266943a5308ed92d4b226cc639f5a8f1002816174301"
 SRC_URI[alloc-no-stdlib-2.0.4.sha256sum] = "cc7bb162ec39d46ab1ca8c77bf72e890535becd1751bb45f64c597edb4c8c6b3"
 SRC_URI[alloc-stdlib-0.2.2.sha256sum] = "94fb8275041c72129eb51b7d0322c29b8387a0386127718b096429201a5d6ece"
@@ -733,23 +733,23 @@ SRC_URI[anstyle-1.0.14.sha256sum] = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac
 SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
 SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
 SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
-SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
+SRC_URI[anyhow-1.0.105.sha256sum] = "2cb931c189b85683d69a5cfad41d4d418671e1ac413dd209f3f2fc31e3cfd902"
 SRC_URI[ar_archive_writer-0.5.1.sha256sum] = "7eb93bbb63b9c227414f6eb3a0adfddca591a8ce1e9b60661bb08969b87e340b"
 SRC_URI[arrayvec-0.7.6.sha256sum] = "7c02d123df017efcdfbd739ef81735b36c5ba83ec3c59c80a9d7ecc718f92e50"
 SRC_URI[arrow-57.3.1.sha256sum] = "3bd47f2a6ddc39244bd722a27ee5da66c03369d087b9e024eafdb03e98b98ea7"
 SRC_URI[arrow-arith-57.3.1.sha256sum] = "7c7bbd679c5418b8639b92be01f361d60013c4906574b578b77b63c78356594c"
-SRC_URI[arrow-array-57.3.2.sha256sum] = "b67610949fd1bfd49b85d85acf24b3811838c7c2495368fdcbb53a2e43049c8b"
-SRC_URI[arrow-buffer-57.3.2.sha256sum] = "d9d1f6c599fe82bc5bab08bcefaded604b6049e337195e0309e8da346c8ed725"
+SRC_URI[arrow-array-57.3.3.sha256sum] = "045909b258aa883996a25ed4f82aeddb7612b17af4273c623b53497facee1640"
+SRC_URI[arrow-buffer-57.3.3.sha256sum] = "72be03105a6ee460ecaad494c2c843a79bef2178d22c284f32e187b9cd84949d"
 SRC_URI[arrow-cast-57.3.1.sha256sum] = "722b5c41dd1d14d0a879a1bce92c6fe33f546101bb2acce57a209825edd075b3"
 SRC_URI[arrow-csv-57.3.1.sha256sum] = "27ddb80a4848e03b1655af496d5ac2563a779e5742fcb48f2ca2e089c9cd2197"
-SRC_URI[arrow-data-57.3.2.sha256sum] = "c8ffe1898115a178cb3b39a34eb3038512da1d3a8421afb1a026d1174b1ec1af"
+SRC_URI[arrow-data-57.3.3.sha256sum] = "90d91cf65accca5571a193da79505d16555a16b7eb217606a3e2734119380871"
 SRC_URI[arrow-flight-57.3.1.sha256sum] = "c7950df881e69c9c05b7d1775e770393c71925f871625debd3e3ed92c7f2ba94"
-SRC_URI[arrow-ipc-57.3.2.sha256sum] = "28c5798660f7f231639c9713006d173a05123b2cdc4ad5c4508a55377f050184"
+SRC_URI[arrow-ipc-57.3.3.sha256sum] = "6327db8c20ccb2786d23744fbf1cb7c520b7b00085380ff573e01272a9cc5dd6"
 SRC_URI[arrow-json-57.3.1.sha256sum] = "a84a905f41fedfcd7679813c89a61dc369c0f932b27aa8dcc6aa051cc781a97d"
 SRC_URI[arrow-ord-57.3.1.sha256sum] = "082342947d4e5a2bcccf029a0a0397e21cb3bb8421edd9571d34fb5dd2670256"
 SRC_URI[arrow-row-57.3.1.sha256sum] = "e3a931b520a2a5e22033e01a6f2486b4cdc26f9106b759abeebc320f125e94d7"
-SRC_URI[arrow-schema-57.3.2.sha256sum] = "aa4512df738ac4c7b03ac93f185fefa294e4548ec0f8561e5f733a4a93f82cec"
-SRC_URI[arrow-select-57.3.2.sha256sum] = "b355b168599fd9f4653d5b2c50d559efbd855ad9971e76a76463e006f0275680"
+SRC_URI[arrow-schema-57.3.3.sha256sum] = "1a1c956458f2c82e89aefc0213e76e41ef75bad8dffa21928e5601e80c9bf139"
+SRC_URI[arrow-select-57.3.3.sha256sum] = "fbc53a3e99496197d8ec589a7e9480ab874cd61f0ea8f8ac560bf61cda165836"
 SRC_URI[arrow-string-57.3.1.sha256sum] = "b493e99162e5764077e7823e50ba284858d365922631c7aaefe9487b1abd02c2"
 SRC_URI[assert-json-diff-2.0.2.sha256sum] = "47e4f2b81832e72834d7518d8487a0396a28cc408186a2e8854c0f98011faf12"
 SRC_URI[assert_cmd-2.2.2.sha256sum] = "2aa3a22042e45de04255c7bf3626e239f450200fd0493c1e382263544b20aea6"
@@ -792,8 +792,8 @@ SRC_URI[bs58-0.5.1.sha256sum] = "bf88ba1141d185c399bee5288d850d63b8369520c1eafc3
 SRC_URI[bstr-1.12.1.sha256sum] = "63044e1ae8e69f3b5a92c736ca6269b8d12fa7efe39bf34ddb06d102cf0e2cab"
 SRC_URI[bumpalo-3.20.2.sha256sum] = "5d20789868f4b01b2f2caec9f5c4e0213b41e3e5702a50157d699ae31ced2fcb"
 SRC_URI[bytemuck-1.25.0.sha256sum] = "c8efb64bd706a16a1bdde310ae86b351e4d21550d98d056f22f8a7f7a2183fec"
-SRC_URI[byteorder-1.5.0.sha256sum] = "1fd0f2584146f6f2ef48085050886acf353beff7305ebd1ae69500e27c67f64b"
-SRC_URI[bytes-1.12.1.sha256sum] = "fc652a48c352aef3ea3aed32080501cf3ef6ed5da78602a020c991775b0aff04"
+SRC_URI[byteorder-1.5.1.sha256sum] = "34fb07aac3b9f547c7af8dc897dfe73c10847b6c71130c364bdd7891d979c816"
+SRC_URI[bytes-1.12.2.sha256sum] = "776dfebd015e2d8732c684a2c71003674ccb49457b539b9e82151ba38e96dd7c"
 SRC_URI[bzip2-0.6.1.sha256sum] = "f3a53fac24f34a81bc9954b5d6cfce0c21e18ec6959f44f56e8e90e4bb7c346c"
 SRC_URI[cap-primitives-4.0.3.sha256sum] = "8b5f74729fd2f44701d1a8eb47e906cdb3ccd9ec0f02baad85a744b791940b18"
 SRC_URI[cast-0.3.0.sha256sum] = "37b2a672a2cb129a2e41c10b1224bb368f9f37a2b16b612598138befd7b37eb5"
@@ -801,7 +801,7 @@ SRC_URI[cc-1.2.61.sha256sum] = "d16d90359e986641506914ba71350897565610e87ce0ad9e
 SRC_URI[cfg-if-1.0.4.sha256sum] = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
 SRC_URI[cfg_aliases-0.2.1.sha256sum] = "613afe47fcd5fac7ccf1db93babcb082c5994d996f20b8b159f2ad1658eb5724"
 SRC_URI[chacha20-0.10.2.sha256sum] = "65c35e4b699c7e15ccbe7ee35c005e4fc0a278d22238a2857e6ce2dadeda1b06"
-SRC_URI[chrono-0.4.45.sha256sum] = "1aa79e62e7697b8e29b513a68abacf485adcd1fe8284a4316c5ae868e6633327"
+SRC_URI[chrono-0.4.46.sha256sum] = "5431821880927e54cba8ee9780c01a498b96e7ae3e8fc9916bdd85c073c1e8cb"
 SRC_URI[chrono-tz-0.10.4.sha256sum] = "a6139a8597ed92cf816dfb33f5dd6cf0bb93a6adc938f11039f371bc5bcd26c3"
 SRC_URI[ciborium-0.2.2.sha256sum] = "42e69ffd6f0917f5c029256a24d0161db17cea3997d185db0d35926308770f0e"
 SRC_URI[ciborium-io-0.2.2.sha256sum] = "05afea1e0a06c9be33d539b876f1ce3692f4afea2cb41f740e7743225ed1c757"
@@ -829,12 +829,12 @@ SRC_URI[core-foundation-sys-0.8.7.sha256sum] = "773648b94d0e5d620f64f28077744574
 SRC_URI[cpp_demangle-0.5.1.sha256sum] = "0667304c32ea56cb4cd6d2d7c0cfe9a2f8041229db8c033af7f8d69492429def"
 SRC_URI[cpufeatures-0.2.17.sha256sum] = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
 SRC_URI[cpufeatures-0.3.0.sha256sum] = "8b2a41393f66f16b0823bb79094d54ac5fbd34ab292ddafb9a0456ac9f87d201"
-SRC_URI[cranelift-bforest-0.135.8.sha256sum] = "32a9ad33269057337a70db66950f426fbdce436a66fe8071f55851a13a2e40cd"
-SRC_URI[cranelift-bitset-0.135.8.sha256sum] = "d322e6584efe3b229b1164b49edf55aec561553426f7fe3e228a45e80a15a190"
-SRC_URI[cranelift-entity-0.135.8.sha256sum] = "ccbd0c43e96db753f44a84e44f680f9423ed0a475b81f301ba7c44b5db52c37b"
+SRC_URI[cranelift-bforest-0.135.11.sha256sum] = "623f68af32e80294d3b979a94c06d56124891cb6d1fe9a125535cdc5d618505a"
+SRC_URI[cranelift-bitset-0.135.11.sha256sum] = "9787d9909b83e3285efd86d3bed3957ea93d8f5a6aedb0598fb474ea019ec187"
+SRC_URI[cranelift-entity-0.135.11.sha256sum] = "d76fca35f3d807525c4fbd84907641d20a148f4b4b498b25716feb2500aa8088"
 SRC_URI[crc-3.4.0.sha256sum] = "5eb8a2a1cd12ab0d987a5d5e825195d372001a4094a0376319d5a0ad71c1ba0d"
 SRC_URI[crc-catalog-2.5.0.sha256sum] = "217698eaf96b4a3f0bc4f3662aaa55bdf913cd54d7204591faa790070c6d0853"
-SRC_URI[crc32fast-1.5.5.sha256sum] = "2b929dd2a135771f40afabd1073f85eed59c800b7c61901e5c254270497dad64"
+SRC_URI[crc32fast-1.5.6.sha256sum] = "fd9ae8fcb3ea71b0b26338b4ffb13006bb175de8fd07921089a906ce7e5e6945"
 SRC_URI[criterion-0.5.1.sha256sum] = "f2b12d017a929603d80db1831cd3a24082f8137ce19c69e6447f54f5fc8d692f"
 SRC_URI[criterion-0.8.2.sha256sum] = "950046b2aa2492f9a536f5f4f9a3de7b9e2476e575e05bd6c333371add4d98f3"
 SRC_URI[criterion-plot-0.5.0.sha256sum] = "6b50826342786a51a89e2da3a28f1c32b06e387201bc2d19791f622c673706b1"
@@ -893,7 +893,7 @@ SRC_URI[flume-0.11.1.sha256sum] = "da0e4dd2a88388a1f4ccc7c9ce104604dab68d9f408dc
 SRC_URI[fnv-1.0.7.sha256sum] = "3f9eec918d3f24069decb9af1554cad7c880e2da24a9afd88aca000531ab82c1"
 SRC_URI[foldhash-0.1.5.sha256sum] = "d9c4f5dac5e15c24eb999c26181a6ca40b39fe946cbe4c263c7209467bc83af2"
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
-SRC_URI[form_urlencoded-1.2.2.sha256sum] = "cb4cb245038516f5f85277875cdaa4f7d2c9a0fa0468de06ed190163b1581fcf"
+SRC_URI[form_urlencoded-1.2.3.sha256sum] = "afa489199eaffb1211795df1c6236ce1ad0d41a6fa45250add73e3b02420f06e"
 SRC_URI[fragile-2.1.0.sha256sum] = "8878864ba14bb86e818a412bfd6f18f9eabd4ec0f008a28e8f7eb61db532fcf9"
 SRC_URI[fs-set-times-0.20.3.sha256sum] = "94e7099f6313ecacbe1256e8ff9d617b75d1bcb16a6fddef94866d225a01a14a"
 SRC_URI[funty-2.0.0.sha256sum] = "e6d5a32815ae3f33302d95fdcb2ce17862f8c65363dcfd29360480ba1001fc9c"
@@ -946,11 +946,11 @@ SRC_URI[humantime-2.4.0.sha256sum] = "15cdd26707701c53297e2fa6afb323d55fbc1d0810
 SRC_URI[humantime-serde-1.1.1.sha256sum] = "57a3db5ea5923d99402c94e9feb261dc5ee9b4efa158b0315f788cf549cc200c"
 SRC_URI[hybrid-array-0.4.11.sha256sum] = "08d46837a0ed51fe95bd3b05de33cd64a1ee88fc797477ca48446872504507c5"
 SRC_URI[hyper-0.14.32.sha256sum] = "41dfc780fdec9373c01bae43289ea34c972e40ee3c9f6b3c8801a35f35586ce7"
-SRC_URI[hyper-1.11.1.sha256sum] = "27b501faa50e7a26c3d3560ca625132f4078a17771f4810baf70475ae48cbe43"
+SRC_URI[hyper-1.13.1.sha256sum] = "0b4103e2402359816f712c8d94e2258d6a1af36030e67bdec27448b22526eb0c"
 SRC_URI[hyper-rustls-0.27.10.sha256sum] = "dfa8e654703247911e29c23fbeaa261834bd9bb74efba2f9acddc37bfb127f53"
 SRC_URI[hyper-timeout-0.4.1.sha256sum] = "bbb958482e8c7be4bc3cf272a766a2b0bf1a6755e7a6ae777f017a31d11b13b1"
 SRC_URI[hyper-timeout-0.5.2.sha256sum] = "2b90d566bffbce6a75bd8b09a05aa8c2cb1fabb6cb348f8840c9e4c90a0d83b0"
-SRC_URI[hyper-util-0.1.21.sha256sum] = "ddc03d96684f9226b8a787cdb71488417b53ab5ea8fdb1dac946cb9431cc8bff"
+SRC_URI[hyper-util-0.1.22.sha256sum] = "94af64f0498600fb68aac31ebe9a148489f3f12b989fc22072be2b82368e268a"
 SRC_URI[iana-time-zone-0.1.65.sha256sum] = "e31bc9ad994ba00e440a8aa5c9ef0ec67d5cb5e5cb0cc7f8b744a35b389cc470"
 SRC_URI[iana-time-zone-haiku-0.1.2.sha256sum] = "f31827a206f56af32e590ba56d5d2d085f558508192593743f16b2306495269f"
 SRC_URI[icu_collections-2.2.0.sha256sum] = "2984d1cd16c883d7935b9e07e44071dca8d917fd52ecc02c04d5fa0b5a3f191c"
@@ -1059,7 +1059,7 @@ SRC_URI[openssl-probe-0.2.1.sha256sum] = "7c87def4c32ab89d880effc9e097653c8da5d6
 SRC_URI[ordered-float-2.10.1.sha256sum] = "68f19d67e5a2795c94e73e0bb1cc1a7edeb2e28efd39e2e1c9b7a40c1108b11c"
 SRC_URI[ordered-float-3.9.2.sha256sum] = "f1e1c390732d15f1d48471625cd92d154e66db2c56645e29a9cd26f4699f72dc"
 SRC_URI[ordered-float-5.5.1.sha256sum] = "7f59006ce1e204c30956638535b74d317bca99477b9356dfaec54c37f6f600ab"
-SRC_URI[owo-colors-4.4.0.sha256sum] = "13c45bb4a6ae1280ec0803b1ef9d3455eb50f01efbbe1447ab020f1d54fba9d8"
+SRC_URI[owo-colors-4.4.2.sha256sum] = "87951d615e539b79093477ecd12fd25e8870d41a7f842dfb76bbda747f971117"
 SRC_URI[page_size-0.6.0.sha256sum] = "30d5b2194ed13191c1999ae0704b7839fb18384fa22e49b57eeaa97d79ce40da"
 SRC_URI[parking-2.2.1.sha256sum] = "f38d5652c16fde515bb1ecef450ab0f6a219d619a7274976324d5e377f7dceba"
 SRC_URI[parking_lot-0.12.5.sha256sum] = "93857453250e3077bd71ff98b6a65ea6621a19bb0f559a85248955ac12c45a1a"
@@ -1081,7 +1081,7 @@ SRC_URI[phf-0.12.1.sha256sum] = "913273894cec178f401a31ec4b656318d95473527be05c0
 SRC_URI[phf_shared-0.12.1.sha256sum] = "06005508882fb681fd97892ecff4b7fd0fee13ef1aa569f8695dae7ab9099981"
 SRC_URI[pin-project-1.1.13.sha256sum] = "2466b2336ed02bcdca6b294417127b90ec92038d1d5c4fbeac971a922e0e0924"
 SRC_URI[pin-project-internal-1.1.13.sha256sum] = "c96395f0a926bc13b1c17622aaddda1ecb55d49c8f1bf9777e4d877800a43f8b"
-SRC_URI[pin-project-lite-0.2.17.sha256sum] = "a89322df9ebe1c1578d689c92318e070967d1042b512afbe49518723f4e6d5cd"
+SRC_URI[pin-project-lite-0.2.19.sha256sum] = "f120c8d5021b34abd2f2ffd7ee96687cbcd6c54a3e68d86b6169f4a5cd480ffe"
 SRC_URI[pkcs1-0.7.5.sha256sum] = "c8ffb9f10fa047879315e6625af03c164b16962a5368d724ed16323b68ace47f"
 SRC_URI[pkcs8-0.10.2.sha256sum] = "f950b2377845cebe5cf8b5165cb3cc1a5e0fa5cfa3e1f7f55707d8fd82e0a7b7"
 SRC_URI[pkg-config-0.3.33.sha256sum] = "19f132c84eca552bf34cab8ec81f1c1dcc229b811638f9d283dceabe58c5569e"
@@ -1115,8 +1115,8 @@ SRC_URI[prost-types-0.14.6.sha256sum] = "f29a7c4c7a84cef41a53d338a2d10d4f1b043ea
 SRC_URI[psm-0.1.31.sha256sum] = "645dbe486e346d9b5de3ef16ede18c26e6c70ad97418f4874b8b1889d6e761ea"
 SRC_URI[pulldown-cmark-0.13.6.sha256sum] = "3db2be46835f013dd3f4fa7f5f7402c537787b54ebb6fe2b94bbdd7e2669bb7b"
 SRC_URI[pulldown-cmark-to-cmark-22.0.0.sha256sum] = "50793def1b900256624a709439404384204a5dc3a6ec580281bfaac35e882e90"
-SRC_URI[pulley-interpreter-48.0.8.sha256sum] = "4e6d73adcf2f76b98d3de7a31831b6d6436fd2b6518e0ad4f7cc722a12ad4133"
-SRC_URI[pulley-macros-48.0.8.sha256sum] = "5bde547f939ab9aa321a54c6694aef2e1e27741c2523c0627ff306677b3cbcff"
+SRC_URI[pulley-interpreter-48.0.11.sha256sum] = "d1510b66d7a8c8bd9f906bea02fcc90c2ca72e34c9620ae23180d55037c2f833"
+SRC_URI[pulley-macros-48.0.11.sha256sum] = "05d8e379d86b1edcfbad8cc4cbde6cd24c23e687bbc2ca9f5550b2135b43d434"
 SRC_URI[pyo3-0.29.3.sha256sum] = "700d18fa267b73b9b521fd7e13580e2f446916f176cacee1ab63fcc8191f1655"
 SRC_URI[pyo3-build-config-0.29.3.sha256sum] = "7b3fc0c4d08f6bb10e71fe39dfb9e2f59c6eb6854e22ec8092f50c69a4499adb"
 SRC_URI[pyo3-ffi-0.29.3.sha256sum] = "dfc0b8e19df29aad7086cf977bb0c2a2f143e30567eb113e9cf72b62ca698330"
@@ -1150,9 +1150,9 @@ SRC_URI[redox_syscall-0.5.18.sha256sum] = "ed2bf2547551a7053d6fdfafda3f938979645
 SRC_URI[redox_syscall-0.7.4.sha256sum] = "f450ad9c3b1da563fb6948a8e0fb0fb9269711c9c73d9ea1de5058c79c8d643a"
 SRC_URI[ref-cast-1.0.25.sha256sum] = "f354300ae66f76f1c85c5f84693f0ce81d747e2c3f21a45fef496d89c960bf7d"
 SRC_URI[ref-cast-impl-1.0.25.sha256sum] = "b7186006dcb21920990093f30e3dea63b7d6e977bf1256be20c3563a5db070da"
-SRC_URI[regex-1.13.1.sha256sum] = "f020237b6c8eed93db2e2cb53c00c60a8e1bc73da7d073199a1180401450218d"
-SRC_URI[regex-automata-0.4.18.sha256sum] = "ad8553b9b26413251cbf30e620595c7a41b3887f03da04579c0e6b0d6a06b4b2"
-SRC_URI[regex-syntax-0.8.11.sha256sum] = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
+SRC_URI[regex-1.13.2.sha256sum] = "9807af0e638c12e753aa1b4e601791bf2a8f71274023c8bbeec12fc149950857"
+SRC_URI[regex-automata-0.4.19.sha256sum] = "41d60ef07df457506a0a1a2073112eb4aae5733dbd2813c3da77d1b0fd441158"
+SRC_URI[regex-syntax-0.8.12.sha256sum] = "d902046e6a28a1e4c3cab97258a0ce11e994903f01c2d97a9447a0b3df85f4f6"
 SRC_URI[relative-path-1.9.3.sha256sum] = "ba39f3699c378cd8970968dcbff9c43159ea4cfbd88d43c00b22f2ef10a435d2"
 SRC_URI[reqwest-0.12.28.sha256sum] = "eddd3ca559203180a307f12d114c268abf583f59b03cb906fd0b3ff8646c1147"
 SRC_URI[reqwest-0.13.4.sha256sum] = "219c5811de6525e5416c7d5d53bb656d3afdbc6c5af816e0802bcfa42dbdc1c3"
@@ -1164,11 +1164,11 @@ SRC_URI[rstest-0.26.1.sha256sum] = "f5a3193c063baaa2a95a33f03035c8a72b83d97a5491
 SRC_URI[rstest_macros-0.26.1.sha256sum] = "9c845311f0ff7951c5506121a9ad75aec44d083c31583b2ea5a30bcb0b0abba0"
 SRC_URI[rust_decimal-1.43.0.sha256sum] = "7653272e75dcac41dc199fbea6f5797633994fafd339943c06c9af16bf29cd3a"
 SRC_URI[rustc-demangle-0.1.27.sha256sum] = "b50b8869d9fc858ce7266cce0194bd74df58b9d0e3f6df3a9fc8eb470d95c09d"
-SRC_URI[rustc-hash-2.1.3.sha256sum] = "6b1e7f9a428571be2dc5bc0505c13fb6bf936822b894ec87abf8a08a4e51742d"
+SRC_URI[rustc-hash-2.1.4.sha256sum] = "ca420ddf5554e546a707e0ecb8bd311d505ee00b40982a7064b8bdc48aa59336"
 SRC_URI[rustc_version-0.4.1.sha256sum] = "cfcb3a22ef46e85b45de6ee7e79d063319ebb6594faafcf1c225ea92ab6e9b92"
 SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
 SRC_URI[rustix-linux-procfs-0.1.1.sha256sum] = "2fc84bf7e9aa16c4f2c758f27412dc9841341e16aa682d9c7ac308fe3ee12056"
-SRC_URI[rustls-0.23.46.sha256sum] = "48e13bd8c0e9365c43cfa5c9e8f9ad49d3c8444926c9aac819e0e4dc503c8fdf"
+SRC_URI[rustls-0.23.49.sha256sum] = "4f50569e424c72a5b49c9f321ca3ecde65f8eb362d4e4c97d651575eb6bec11f"
 SRC_URI[rustls-native-certs-0.8.3.sha256sum] = "612460d5f7bea540c490b2b6395d8e34a953e52b491accd6c86c8164c5932a63"
 SRC_URI[rustls-pemfile-2.2.0.sha256sum] = "dce314e5fee3f39953d46bb63bb8a46d40c2f8fb7cc5a3b6cab2bde9721d6e50"
 SRC_URI[rustls-pki-types-1.14.1.sha256sum] = "30a7197ae7eb376e574fe940d068c30fe0462554a3ddbe4eca7838e049c937a9"
@@ -1188,10 +1188,10 @@ SRC_URI[security-framework-3.7.0.sha256sum] = "b7f4bc775c73d9a02cde8bf7b2ec4c9d1
 SRC_URI[security-framework-sys-2.17.0.sha256sum] = "6ce2691df843ecc5d231c0b14ece2acc3efb62c0a398c7e1d875f3983ce020e3"
 SRC_URI[semver-1.0.28.sha256sum] = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
 SRC_URI[seq-macro-0.3.6.sha256sum] = "1bc711410fbe7399f390ca1c3b60ad0f53f80e95c5eb935e52268a0e2cd49acc"
-SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
-SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
-SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
-SRC_URI[serde_json-1.0.154.sha256sum] = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
+SRC_URI[serde-1.0.230.sha256sum] = "8437a8b4601ee770ce0c773480d21c760ee62f8fd64acfa662c4ab70a984f7a9"
+SRC_URI[serde_core-1.0.230.sha256sum] = "10d1b8f4d9b0d838d1d99669695e4f1624eee663c864b8082bf19e9ee97d9d28"
+SRC_URI[serde_derive-1.0.230.sha256sum] = "b0ae7ca74a3d1f19b1f0505dd53c9be96d8f4b54175516764124da7422cfb85e"
+SRC_URI[serde_json-1.0.157.sha256sum] = "debc07d7854b58dfc9e9b75c1ed833dbc8fa7e5a1458fc0c7e33d217567eb9cc"
 SRC_URI[serde_urlencoded-0.7.1.sha256sum] = "d3491c14715ca2294c4d6a88f15e84739788c1d030eed8c110436aafdaa2f3fd"
 SRC_URI[serde_with-3.22.0.sha256sum] = "ee78f1fbe43ac4a0e47aadb3dbd357b69eb0d3793e948624cd03dd2750ab1c0a"
 SRC_URI[serde_with_macros-3.22.0.sha256sum] = "8705578779c2b6bd90d84d66eb2e206b708b1a4d7b9f17641b293545bf1c7e46"
@@ -1206,9 +1206,9 @@ SRC_URI[simd-adler32-0.3.9.sha256sum] = "703d5c7ef118737c72f1af64ad2f6f8c5e1921f
 SRC_URI[simd_cesu8-1.2.0.sha256sum] = "11031e251abf8611c80f460e19dbdeb54a66db918e49c65a7065b46ac7aec520"
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
-SRC_URI[siphasher-1.0.4.sha256sum] = "33f4fe9184a62d842c9ef383018f3306d8ba224fd9d836f56d7288308847c256"
+SRC_URI[siphasher-1.0.5.sha256sum] = "54b968a05db2b6e4775083dace666558c5ebb5fce602385006c48dfe8d68454e"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.5.sha256sum] = "149309498a5f7334b12ddae0cad8aba81ce785fe91755068867e017cf98fee46"
+SRC_URI[smallvec-1.16.6.sha256sum] = "3244542535d5de959d90ec55d1b5ff0fd2bb7b1310223907d5f11932847f7b59"
 SRC_URI[snafu-0.8.9.sha256sum] = "6e84b3f4eacbf3a1ce05eac6763b4d629d60cbc94d632e4092c54ade71f1e1a2"
 SRC_URI[snafu-0.9.2.sha256sum] = "e45cb604038abb7b926b679887b3226d8d0f23874b66623625a0454be425a4b7"
 SRC_URI[snafu-derive-0.8.9.sha256sum] = "c1c97747dbf44bb1ca44a561ece23508e99cb592e862f22222dcf42f51d1e451"
@@ -1277,11 +1277,11 @@ SRC_URI[toml_datetime-1.1.1+spec-1.1.0.sha256sum] = "3165f65f62e28e0115a00b2ebdd
 SRC_URI[toml_edit-0.25.11+spec-1.1.0.sha256sum] = "0b59c4d22ed448339746c59b905d24568fcbb3ab65a500494f7b8c3e97739f2b"
 SRC_URI[toml_parser-1.1.2+spec-1.1.0.sha256sum] = "a2abe9b86193656635d2411dc43050282ca48aa31c2451210f4202550afb7526"
 SRC_URI[tonic-0.9.2.sha256sum] = "3082666a3a6433f7f511c7192923fa1fe07c69332d3c6a2e6bb040b569199d5a"
-SRC_URI[tonic-0.14.9.sha256sum] = "e2cdfc673aabd30fe8fee92e65837b644c37c5d47f0f97ae6d5e0f1237d15e1b"
-SRC_URI[tonic-build-0.14.9.sha256sum] = "ac6d916d206ed7bdda1778ddff9bda43303789c258877e7bc22fb44ee5c984b4"
-SRC_URI[tonic-prost-0.14.9.sha256sum] = "eba464054e2226f182a34489b8b079bf4c6e3e7ab5fd7fc30e024f24aa92a484"
-SRC_URI[tonic-prost-build-0.14.9.sha256sum] = "2ea216ddc448e08e7839ab09e20e60b06b6a1c32745ccb212c0ebd161c199f1b"
-SRC_URI[tonic-reflection-0.14.9.sha256sum] = "7eb4700e220803efd45baf3babaa1958c79adc9e0fe6fbd4422f9188d1e57d26"
+SRC_URI[tonic-0.14.10.sha256sum] = "4afa42e3e9b8699a6306ba7dc44fb6f276300b0e1ea1a53f6e7a1571575c7673"
+SRC_URI[tonic-build-0.14.10.sha256sum] = "a0b9d275c2aa9925b202586dcf4817db808c7d9bd81f23d7a5e06e45f6659cf6"
+SRC_URI[tonic-prost-0.14.10.sha256sum] = "661635665bad9a3fe07d971e82b445144a7821a2e30658a8ba42ac16a7018179"
+SRC_URI[tonic-prost-build-0.14.10.sha256sum] = "9dd5b286cbca4792d6754dd3d65bd3f5ecf0c5166b5e25494bff9458a3f7c87d"
+SRC_URI[tonic-reflection-0.14.10.sha256sum] = "71f2f25ce56a36028d3938067ddc9959564de50e31c099dbbd6b9631c6eb7157"
 SRC_URI[tower-0.4.13.sha256sum] = "b8fa9be0de6cf49e536ce1851f987bd21a43b771b09473c3549a6c853db37c1c"
 SRC_URI[tower-0.5.3.sha256sum] = "ebe5ef63511595f1344e2d5cfa636d973292adc0eec1f0ad45fae9f0851ab1d4"
 SRC_URI[tower-http-0.6.8.sha256sum] = "d4e6559d53cc268e5031cd8429d05415bc4cb4aefc4aa5d6cc35fbf5b924a1f8"
@@ -1310,7 +1310,7 @@ SRC_URI[untrusted-0.9.0.sha256sum] = "8ecb6da28b8a351d773b68d5825ac39017e680750f
 SRC_URI[unty-0.0.4.sha256sum] = "6d49784317cd0d1ee7ec5c716dd598ec5b4483ea832a2dced265471cc0f690ae"
 SRC_URI[ureq-3.4.3.sha256sum] = "71a613995874d87599dc425d9d6da30b237ec89044efa7845909f4755931ddfd"
 SRC_URI[ureq-proto-0.6.5.sha256sum] = "841583fc36089d7d59419568ae157f43a5a03a2e5a81ba87c77d1596ef46e922"
-SRC_URI[url-2.5.8.sha256sum] = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
+SRC_URI[url-2.5.9.sha256sum] = "f00cd2407bb42c0ef17be88d4cf020f5cceffd121665bac9b8b9493a369b3b1a"
 SRC_URI[urlencoding-1.3.3.sha256sum] = "5a1f0175e03a0973cf4afd476bef05c26e228520400eb1fd473ad417b1c00ffb"
 SRC_URI[utf8-zero-0.8.1.sha256sum] = "b8c0a043c9540bae7c578c88f91dda8bd82e59ae27c21baca69c8b191aaf5a6e"
 SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
@@ -1321,8 +1321,8 @@ SRC_URI[vcpkg-0.2.15.sha256sum] = "accd4ea62f7bb7a82fe23066fb0957d48ef677f6eeb82
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
 SRC_URI[virtue-0.0.18.sha256sum] = "051eb1abcf10076295e815102942cc58f9d5e3b4560e46e53c21e8ff6f3af7b1"
 SRC_URI[wait-timeout-0.2.1.sha256sum] = "09ac3b126d3914f9849036f826e054cbabdc8519970b8998ddaf3b5bd3c65f11"
-SRC_URI[walkdir-2.5.0.sha256sum] = "29790946404f91d9c5d06f9874efddea1dc06c5efe94541a7d6863108e3a5e4b"
-SRC_URI[want-0.3.1.sha256sum] = "bfa7760aed19e106de2c7c0b581b509f2f25d3dacaf737cb82ac61bc6d760b0e"
+SRC_URI[walkdir-2.5.1.sha256sum] = "b42e295b7452c4604982280d8586001fcad9b8b201cac67bca9771e7a7475403"
+SRC_URI[want-0.3.2.sha256sum] = "ec4cdd0dd910afe868b7ef477227d8d538b46b3075031afee8a9f2acb0a2ed0b"
 SRC_URI[wasi-0.11.1+wasi-snapshot-preview1.sha256sum] = "ccf3ec651a847eb01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
 SRC_URI[wasip2-1.0.3+wasi-0.2.9.sha256sum] = "20064672db26d7cdc89c7798c48a0fdfac8213434a1186e5ef29fd560ae223d6"
 SRC_URI[wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06.sha256sum] = "5428f8bf88ea5ddc08faddef2ac4a67e390b88186c703ce6dbd955e1c145aca5"
@@ -1340,20 +1340,20 @@ SRC_URI[wasm-streams-0.4.2.sha256sum] = "15053d8d85c7eccdbefef60f06769760a563c7f
 SRC_URI[wasm-streams-0.5.0.sha256sum] = "9d1ec4f6517c9e11ae630e200b2b65d193279042e28edd4a2cda233e46670bbb"
 SRC_URI[wasmparser-0.244.0.sha256sum] = "47b807c72e1bac69382b3a6fb3dbe8ea4c0ed87ff5629b8685ae6b9a611028fe"
 SRC_URI[wasmparser-0.254.2.sha256sum] = "c5ff8685b587722894b6f25958fc608d315b93b8d23647bfb567664e7006d757"
-SRC_URI[wasmtime-48.0.8.sha256sum] = "a2afcadb2e7d0417cb8f3f322c66eff49338b288f22290c0ca0bd3e9570732aa"
-SRC_URI[wasmtime-environ-48.0.8.sha256sum] = "2de252f4aedfff6c2054ea5bea2454878a931c56e2553c6356b581e5e30a7e4e"
-SRC_URI[wasmtime-internal-component-macro-48.0.8.sha256sum] = "14127b0c5d6e543fa0b90747df60b3f96af499df8570f829acb7b8e2a98faa85"
-SRC_URI[wasmtime-internal-component-util-48.0.8.sha256sum] = "e5ad52499e6246d30bf8bf509506bd637248eee17c8dd623e0c7dbe43e7a1036"
-SRC_URI[wasmtime-internal-core-48.0.8.sha256sum] = "d8838d7debfc98a69342d260a990ea6f64adf498184915fccfdbd6718bb40a9b"
-SRC_URI[wasmtime-internal-fiber-48.0.8.sha256sum] = "96dce7a8ea302c0f1eb4154eb1756525c90c595bbabbc590abad64d4c5ff8bbb"
-SRC_URI[wasmtime-internal-jit-debug-48.0.8.sha256sum] = "895f3231b24ce0c12c8a7bb129a9f6ddc6772ec78e59748e53af743dcdd733d1"
-SRC_URI[wasmtime-internal-jit-icache-coherence-48.0.8.sha256sum] = "28b60a0c1f735da6b862679b763f8bab653caa477ccc603a25752488b795fec5"
-SRC_URI[wasmtime-internal-unwinder-48.0.8.sha256sum] = "b97b2c29c8f458bdf1b948058bfbb8141aad0f7abcf0f7cb3479866f4316bf3c"
-SRC_URI[wasmtime-internal-versioned-export-macros-48.0.8.sha256sum] = "32766b38d56927eca9a65858ea8c7b1803424db82562aafd69727aa970057561"
-SRC_URI[wasmtime-internal-wit-bindgen-48.0.8.sha256sum] = "407a8c055545e5c4c6c942237d934c9906cd995639a17af89f3368f0a05534eb"
-SRC_URI[wasmtime-wasi-48.0.8.sha256sum] = "a678afa77874a2d6eed071852f7777ccd77495e0bfbc30f7b8089e1d00b2485f"
-SRC_URI[wasmtime-wasi-http-48.0.8.sha256sum] = "1ce402d792df4c6440de3a48b6fb34ebb06309584bd9777832d14ad7a486f762"
-SRC_URI[wasmtime-wasi-io-48.0.8.sha256sum] = "0879bd441bddd61e1c15cc5f39ec297de8ee34ffc12f5459aad3b7ab6afcf510"
+SRC_URI[wasmtime-48.0.11.sha256sum] = "3059629769d95e301589c3211149aa64f76e5792556e0b6dad5d45c9c62cb1d8"
+SRC_URI[wasmtime-environ-48.0.11.sha256sum] = "f25844ee95522f697b1fa2c5ed6c4fd6962e35388de10c1267b29967a9b0f46e"
+SRC_URI[wasmtime-internal-component-macro-48.0.11.sha256sum] = "9def04a9272e11a13f4dd579d784d681470f84739cb8b778d130eba5dd6efcba"
+SRC_URI[wasmtime-internal-component-util-48.0.11.sha256sum] = "357ba204c96ff48acd8597d18dad31aba5a5f5f438838d6df81aa74b6cbf4791"
+SRC_URI[wasmtime-internal-core-48.0.11.sha256sum] = "5f3e8ce1ba03e2bb9514396f51c5379f01d3c8713664b3dc90f5484ed8c62eaf"
+SRC_URI[wasmtime-internal-fiber-48.0.11.sha256sum] = "f4b74a1f1a89f159db012ba8453e0b542444bd49b7c2d9a419fd2d6c552d0fce"
+SRC_URI[wasmtime-internal-jit-debug-48.0.11.sha256sum] = "5ee2ad6f8cadcac1f8478099aef284afdbb089d1bc4b3e0c64e7270a47d33d8a"
+SRC_URI[wasmtime-internal-jit-icache-coherence-48.0.11.sha256sum] = "435d8bd2dea07593271c9869b5e968be7a1afbe936b20447061d3f7262e1032f"
+SRC_URI[wasmtime-internal-unwinder-48.0.11.sha256sum] = "7d324ca6683cfc1c92638f8a4431324173c19d0571f78c76be35987a0531b798"
+SRC_URI[wasmtime-internal-versioned-export-macros-48.0.11.sha256sum] = "f27097b3202522e4690c4c5cbc538d28aab6dd4ab7a6121da95144d8d14e3d14"
+SRC_URI[wasmtime-internal-wit-bindgen-48.0.11.sha256sum] = "f8791ea51c28020e9379ddafe35d694a419a8af137eb7c9c097770275fcb25f5"
+SRC_URI[wasmtime-wasi-48.0.11.sha256sum] = "2490a6df8e530318767aedde70146540080c1b8ec2f57dfb412f8f41669d10fb"
+SRC_URI[wasmtime-wasi-http-48.0.11.sha256sum] = "b821ad107ee641d3b34ae991f94fa708e16cbdf4b4871968e28276b03db46802"
+SRC_URI[wasmtime-wasi-io-48.0.11.sha256sum] = "7bc5332e7c0d23b645c5d263045aead826f4adf37a057caceb42a68672b64705"
 SRC_URI[web-sys-0.3.97.sha256sum] = "2eadbac71025cd7b0834f20d1fe8472e8495821b4e9801eb0a60bd1f19827602"
 SRC_URI[web-time-1.1.0.sha256sum] = "5a6580f308b1fad9207618087a65c04e7a10bc77e02c8e84e9b00dd4b12fa0bb"
 SRC_URI[webpki-root-certs-1.0.10.sha256sum] = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
@@ -1423,8 +1423,8 @@ SRC_URI[zerovec-0.11.6.sha256sum] = "90f911cbc359ab6af17377d242225f4d75119aec87e
 SRC_URI[zerovec-derive-0.11.3.sha256sum] = "625dc425cab0dca6dc3c3319506e6593dcb08a9f387ea3b284dbd52a92c40555"
 SRC_URI[zlib-rs-0.6.8.sha256sum] = "b268e58e7c693d7c271f93ffc4ba3b380412554231c85bf61ca7af91042a4112"
 SRC_URI[zmij-1.0.21.sha256sum] = "b8848ee67ecc8aedbaf3e4122217aff892639231befc6a1b58d29fff4c2cabaa"
-SRC_URI[zstd-0.13.4.sha256sum] = "cdb02c3132d251ab1606e9fc913a7da6c6ed08cc263df15edf082e1dc497d157"
+SRC_URI[zstd-0.13.6.sha256sum] = "b04655dc7bf4abd8ebe23dac6bef20fceea52a29ad19e37a4101b3951d7e8b45"
 SRC_URI[zstd-0.14.3.sha256sum] = "db3ae9bf90af6e40197bef767eeefc46ad6397420fe873830bd85e5fbbfb3c70"
-SRC_URI[zstd-safe-7.4.1.sha256sum] = "498d94ad68720c89b4fbe41b9090850651e68cb2dd9210ce7ffbff3a94653819"
+SRC_URI[zstd-safe-7.4.2.sha256sum] = "df2575690b2a3eccad509fe7898cdde32a5afca06a06449ff4dcfb318c7b7281"
 SRC_URI[zstd-safe-8.2.0.sha256sum] = "ded520f16b29e1a9b771c722221b2b0a0398c2316d9bb3c42b458a5414d7434b"
-SRC_URI[zstd-sys-2.1.2+zstd.1.5.7.sha256sum] = "481ada9c543b2323cbb7bbdbb5249177fbf0188ed959ed2c15e4b22421c84ed3"
+SRC_URI[zstd-sys-2.2.0+zstd.1.6.0.sha256sum] = "c3f4089cda6dda4dc43c43dd9f8964140064fd2f752f3da46c3a483c3c175160"
diff --git a/meta-oe/recipes-dbs/influxdb3/influxdb3/0001-Use-pre-fetched-git-dependencies.patch b/meta-oe/recipes-dbs/influxdb3/influxdb3/0001-Use-pre-fetched-git-dependencies.patch
index e4cb6f4875..96a3b2273d 100644
--- a/meta-oe/recipes-dbs/influxdb3/influxdb3/0001-Use-pre-fetched-git-dependencies.patch
+++ b/meta-oe/recipes-dbs/influxdb3/influxdb3/0001-Use-pre-fetched-git-dependencies.patch
@@ -17,10 +17,10 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  2 files changed, 9 insertions(+), 46 deletions(-)
 
 diff --git a/Cargo.lock b/Cargo.lock
-index 7a42748..020bbc8 100644
+index cc0414e..5fa6544 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1655,7 +1655,6 @@ dependencies = [
+@@ -1656,7 +1656,6 @@ dependencies = [
  [[package]]
  name = "datafusion"
  version = "52.5.0"
@@ -28,7 +28,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "arrow-schema",
-@@ -1709,7 +1708,6 @@ dependencies = [
+@@ -1710,7 +1709,6 @@ dependencies = [
  [[package]]
  name = "datafusion-catalog"
  version = "52.5.0"
@@ -36,7 +36,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1733,7 +1731,6 @@ dependencies = [
+@@ -1734,7 +1732,6 @@ dependencies = [
  [[package]]
  name = "datafusion-catalog-listing"
  version = "52.5.0"
@@ -44,7 +44,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1755,7 +1752,6 @@ dependencies = [
+@@ -1756,7 +1753,6 @@ dependencies = [
  [[package]]
  name = "datafusion-common"
  version = "52.5.0"
@@ -52,7 +52,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -1778,7 +1774,6 @@ dependencies = [
+@@ -1779,7 +1775,6 @@ dependencies = [
  [[package]]
  name = "datafusion-common-runtime"
  version = "52.5.0"
@@ -60,7 +60,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "futures",
   "log",
-@@ -1788,7 +1783,6 @@ dependencies = [
+@@ -1789,7 +1784,6 @@ dependencies = [
  [[package]]
  name = "datafusion-datasource"
  version = "52.5.0"
@@ -68,7 +68,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-compression",
-@@ -1822,7 +1816,6 @@ dependencies = [
+@@ -1823,7 +1817,6 @@ dependencies = [
  [[package]]
  name = "datafusion-datasource-arrow"
  version = "52.5.0"
@@ -76,7 +76,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "arrow-ipc",
-@@ -1845,7 +1838,6 @@ dependencies = [
+@@ -1846,7 +1839,6 @@ dependencies = [
  [[package]]
  name = "datafusion-datasource-csv"
  version = "52.5.0"
@@ -84,7 +84,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1867,7 +1859,6 @@ dependencies = [
+@@ -1868,7 +1860,6 @@ dependencies = [
  [[package]]
  name = "datafusion-datasource-json"
  version = "52.5.0"
@@ -92,7 +92,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1888,7 +1879,6 @@ dependencies = [
+@@ -1889,7 +1880,6 @@ dependencies = [
  [[package]]
  name = "datafusion-datasource-parquet"
  version = "52.5.0"
@@ -100,7 +100,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1917,12 +1907,10 @@ dependencies = [
+@@ -1918,12 +1908,10 @@ dependencies = [
  [[package]]
  name = "datafusion-doc"
  version = "52.5.0"
@@ -113,7 +113,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1942,7 +1930,6 @@ dependencies = [
+@@ -1943,7 +1931,6 @@ dependencies = [
  [[package]]
  name = "datafusion-expr"
  version = "52.5.0"
@@ -121,7 +121,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -1964,7 +1951,6 @@ dependencies = [
+@@ -1965,7 +1952,6 @@ dependencies = [
  [[package]]
  name = "datafusion-expr-common"
  version = "52.5.0"
@@ -129,7 +129,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -1976,7 +1962,6 @@ dependencies = [
+@@ -1977,7 +1963,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions"
  version = "52.5.0"
@@ -137,7 +137,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "arrow-buffer",
-@@ -2005,7 +1990,6 @@ dependencies = [
+@@ -2006,7 +1991,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-aggregate"
  version = "52.5.0"
@@ -145,7 +145,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -2025,7 +2009,6 @@ dependencies = [
+@@ -2026,7 +2010,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-aggregate-common"
  version = "52.5.0"
@@ -153,7 +153,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -2037,7 +2020,6 @@ dependencies = [
+@@ -2038,7 +2021,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-nested"
  version = "52.5.0"
@@ -161,7 +161,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "arrow-ord",
-@@ -2059,7 +2041,6 @@ dependencies = [
+@@ -2060,7 +2042,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-table"
  version = "52.5.0"
@@ -169,7 +169,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "async-trait",
-@@ -2074,7 +2055,6 @@ dependencies = [
+@@ -2075,7 +2056,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-window"
  version = "52.5.0"
@@ -177,7 +177,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2091,7 +2071,6 @@ dependencies = [
+@@ -2092,7 +2072,6 @@ dependencies = [
  [[package]]
  name = "datafusion-functions-window-common"
  version = "52.5.0"
@@ -185,7 +185,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "datafusion-common",
   "datafusion-physical-expr-common",
-@@ -2100,7 +2079,6 @@ dependencies = [
+@@ -2101,7 +2080,6 @@ dependencies = [
  [[package]]
  name = "datafusion-macros"
  version = "52.5.0"
@@ -193,7 +193,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "datafusion-doc",
   "quote",
-@@ -2110,7 +2088,6 @@ dependencies = [
+@@ -2111,7 +2089,6 @@ dependencies = [
  [[package]]
  name = "datafusion-optimizer"
  version = "52.5.0"
@@ -201,7 +201,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "chrono",
-@@ -2129,7 +2106,6 @@ dependencies = [
+@@ -2130,7 +2107,6 @@ dependencies = [
  [[package]]
  name = "datafusion-physical-expr"
  version = "52.5.0"
@@ -209,7 +209,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -2152,7 +2128,6 @@ dependencies = [
+@@ -2153,7 +2129,6 @@ dependencies = [
  [[package]]
  name = "datafusion-physical-expr-adapter"
  version = "52.5.0"
@@ -217,7 +217,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2166,7 +2141,6 @@ dependencies = [
+@@ -2167,7 +2142,6 @@ dependencies = [
  [[package]]
  name = "datafusion-physical-expr-common"
  version = "52.5.0"
@@ -225,7 +225,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -2182,7 +2156,6 @@ dependencies = [
+@@ -2183,7 +2157,6 @@ dependencies = [
  [[package]]
  name = "datafusion-physical-optimizer"
  version = "52.5.0"
@@ -233,7 +233,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2200,7 +2173,6 @@ dependencies = [
+@@ -2201,7 +2174,6 @@ dependencies = [
  [[package]]
  name = "datafusion-physical-plan"
  version = "52.5.0"
@@ -241,7 +241,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "ahash",
   "arrow",
-@@ -2230,7 +2202,6 @@ dependencies = [
+@@ -2231,7 +2203,6 @@ dependencies = [
  [[package]]
  name = "datafusion-proto"
  version = "52.5.0"
@@ -249,7 +249,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "chrono",
-@@ -2256,7 +2227,6 @@ dependencies = [
+@@ -2257,7 +2228,6 @@ dependencies = [
  [[package]]
  name = "datafusion-proto-common"
  version = "52.5.0"
@@ -257,7 +257,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2266,7 +2236,6 @@ dependencies = [
+@@ -2267,7 +2237,6 @@ dependencies = [
  [[package]]
  name = "datafusion-pruning"
  version = "52.5.0"
@@ -265,7 +265,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2282,7 +2251,6 @@ dependencies = [
+@@ -2283,7 +2252,6 @@ dependencies = [
  [[package]]
  name = "datafusion-session"
  version = "52.5.0"
@@ -273,7 +273,7 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "async-trait",
   "datafusion-common",
-@@ -2295,7 +2263,6 @@ dependencies = [
+@@ -2296,7 +2264,6 @@ dependencies = [
  [[package]]
  name = "datafusion-sql"
  version = "52.5.0"
@@ -281,31 +281,31 @@ index 7a42748..020bbc8 100644
  dependencies = [
   "arrow",
   "bigdecimal",
-@@ -2312,7 +2279,6 @@ dependencies = [
+@@ -2313,7 +2280,6 @@ dependencies = [
  [[package]]
  name = "datafusion-udf-wasm-arrow2bytes"
  version = "0.1.0"
--source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=9186474d530904e787e8903b61f586c10e97e317#9186474d530904e787e8903b61f586c10e97e317"
+-source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=c2ec439efca08b8ef1ec7f062fb9334eba9cf30c#c2ec439efca08b8ef1ec7f062fb9334eba9cf30c"
  dependencies = [
   "arrow",
  ]
-@@ -2320,7 +2286,6 @@ dependencies = [
+@@ -2321,7 +2287,6 @@ dependencies = [
  [[package]]
  name = "datafusion-udf-wasm-host"
  version = "0.1.0"
--source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=9186474d530904e787e8903b61f586c10e97e317#9186474d530904e787e8903b61f586c10e97e317"
+-source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=c2ec439efca08b8ef1ec7f062fb9334eba9cf30c#c2ec439efca08b8ef1ec7f062fb9334eba9cf30c"
  dependencies = [
   "arrow",
   "datafusion-common",
-@@ -2348,7 +2313,6 @@ dependencies = [
+@@ -2349,7 +2314,6 @@ dependencies = [
  [[package]]
  name = "datafusion-udf-wasm-query"
  version = "0.1.0"
--source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=9186474d530904e787e8903b61f586c10e97e317#9186474d530904e787e8903b61f586c10e97e317"
+-source = "git+https://github.com/influxdata/datafusion-udf-wasm.git?rev=c2ec439efca08b8ef1ec7f062fb9334eba9cf30c#c2ec439efca08b8ef1ec7f062fb9334eba9cf30c"
  dependencies = [
   "datafusion-common",
   "datafusion-execution",
-@@ -5598,7 +5562,6 @@ dependencies = [
+@@ -5600,7 +5564,6 @@ dependencies = [
  [[package]]
  name = "object_store"
  version = "0.12.5"
@@ -314,15 +314,15 @@ index 7a42748..020bbc8 100644
   "async-trait",
   "base64 0.22.1",
 diff --git a/Cargo.toml b/Cargo.toml
-index 46fee4e..bc6dacd 100644
+index 4b65556..772f255 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
 @@ -267,8 +267,8 @@ parquet_file = { path = "core/parquet_file" }
  influxdb3_shutdown = { path = "influxdb3_shutdown" }
  
  # Datafusion UDF WASM hosting for the iox_query_udf crate:
--datafusion-udf-wasm-host = { git = "https://github.com/influxdata/datafusion-udf-wasm.git", rev = "9186474d530904e787e8903b61f586c10e97e317", default-features = false }
--datafusion-udf-wasm-query = { git = "https://github.com/influxdata/datafusion-udf-wasm.git", rev = "9186474d530904e787e8903b61f586c10e97e317" }
+-datafusion-udf-wasm-host = { git = "https://github.com/influxdata/datafusion-udf-wasm.git", rev = "c2ec439efca08b8ef1ec7f062fb9334eba9cf30c", default-features = false }
+-datafusion-udf-wasm-query = { git = "https://github.com/influxdata/datafusion-udf-wasm.git", rev = "c2ec439efca08b8ef1ec7f062fb9334eba9cf30c" }
 +datafusion-udf-wasm-host = { path = "../influxdb-git-deps/datafusion-udf-wasm/host", default-features = false }
 +datafusion-udf-wasm-query = { path = "../influxdb-git-deps/datafusion-udf-wasm/query" }
  
diff --git a/meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.3.bb b/meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.4.bb
similarity index 90%
rename from meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.3.bb
rename to meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.4.bb
index e051fc9f40..da2f046d90 100644
--- a/meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.3.bb
+++ b/meta-oe/recipes-dbs/influxdb3/influxdb3_3.12.4.bb
@@ -23,25 +23,25 @@ SRC_URI = "\
     file://influxdb3.service \
     file://influxdb3.conf \
 "
-SRCREV_influxdb = "51f4ac865b8670e0d3555ae992639ec05ecc334e"
+SRCREV_influxdb = "4f12e593bd7f24a2df517a0cf32b126919934581"
 # Revisions pinned in Cargo.toml
 SRCREV_datafusion = "676dd338f8fe8464a861b5c74ec3c4de8325d382"
 SRCREV_objectstore = "36cca19484f8a7da8a7bbfb3410135791c8e929e"
-SRCREV_udfwasm = "9186474d530904e787e8903b61f586c10e97e317"
+SRCREV_udfwasm = "c2ec439efca08b8ef1ec7f062fb9334eba9cf30c"
 SRCREV_FORMAT = "influxdb_datafusion_objectstore_udfwasm"
 
 # Path used by 0001-Use-pre-fetched-git-dependencies.patch
 GIT_DEPS_DIR = "influxdb-git-deps"
 
 # Precompiled Python WASM UDF component, pinned in core/iox_query_udf/build.rs
-UDF_WASM_COMMIT = "171fb4746619c95167162a89f289633e9891a3f9"
-UDF_WASM_BUILD = "2026-08-24T15-37-49"
+UDF_WASM_COMMIT = "c2ec439efca08b8ef1ec7f062fb9334eba9cf30c"
+UDF_WASM_BUILD = "2026-12-07T23-39-42"
 UDF_WASM_URL = "https://github.com/influxdata/datafusion-udf-wasm/releases/download/wasm-binaries/${UDF_WASM_BUILD}/${UDF_WASM_COMMIT}"
 UDF_WASM_TARGET = "${TARGET_ARCH}-unknown-linux-gnu"
 UDF_WASM_ELF = "datafusion_udf_wasm_python.release.${UDF_WASM_TARGET}.elf"
-SRC_URI[udf-sums.sha256sum] = "a25fec27067332f63cd342e5a87967b0848d836124387a0d9f48f7b56fc99fd7"
-SRC_URI[udf-aarch64.sha256sum] = "88b8daa5f2277d8fbbdaeb00ee759ae3bf3113c6143701d9c0576b0b9ce85eba"
-SRC_URI[udf-x86_64.sha256sum] = "7f951ba7f55c0e6ecaa7ebffcf02debbb9e73eb5764f9d47db62c27b52eab299"
+SRC_URI[udf-sums.sha256sum] = "439bb1856780fde327ad1682fa71c593a2836012e87fbb3621a896499563fd3f"
+SRC_URI[udf-aarch64.sha256sum] = "5569c7b2585d250e41883c8c9bd3581e1b9a70111012da02babbbea769f42889"
+SRC_URI[udf-x86_64.sha256sum] = "70b40824bc4b5007bf732ba541792103c8d4d95af82321416ee9d9e88d2daf31"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
