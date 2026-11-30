Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28574.1796028478433131552
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HKE1U0Ez;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4632778b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028478; x=1796633278; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/7GXr/8/CLZPMCNhtaFvD57WpZ1pU6UqdciWM+GhlQ=;
        b=HKE1U0EzpUp1Qs50UvYbU/GSJ2E0M+I7JGBGFsd8T7u7036kgSG6lin9Cgy7gUtUOr
         mP1rL1nAyCQXM2yKImVcPSi5qoZ3jYuJEtbtfvyylcGYmpJxfyS83LO3uuEEZfXOnAkO
         3nuUs+2LXCQCCIGDhIrp1gjFG7uPCffE1MRTfE9aPYdtRjMinqyt9HWKIv64GkXn6w0b
         NmQyvZ4udEejJqj0tbHdQcyfnnQeisrhFjMoU6mtMFreuTXyTnlPVimm3XVsHGI+1y0L
         oaeUfPOgzBkcj6At+LZPMu5RM9YLffi7BYkJGN0tMKLTBT12wIR4GiD68H2HGWg26gEZ
         i08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028478; x=1796633278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W/7GXr/8/CLZPMCNhtaFvD57WpZ1pU6UqdciWM+GhlQ=;
        b=bWm2qoLmf9SPVT32vkPShok6DltR6PuAts/1nqVxqmyheN7+FfdYb3c1YC3TLuairo
         rrSguQ83cKrJQL/JEW7GjqAOKfhEiWFSGk514viDnpOpEtoBU6KfS0nKwkYrxhJH/rmv
         e+yRgKFLrDH/ZxeZqiy/0zhmyFiC34i4jb76VTuzUEVAH0YQKAjS2SyG3HjR36cD+I+f
         6xC0UA3FxxFLT1lBdIFvoonL5QoJxL4B5enO4rRMXx/T+DlLVIcv6UHF31J2zDxq4e3X
         7Y5gf1mD04CnkgYMVNRio/E1SxRPy5smULDxJB0EoYh2Q/aq3Izif9aU5phMgecFaJh1
         Ujug==
X-Gm-Message-State: APuU4Z/okgbxxmm+umcHL7oCHAGg0fLg6e6HkVP+jxBiRBn2QeVmEZ73
	Mna3prAa0x5JjBC4hzMjWIjRqb/4e9FiNY9UKG1uz+5wq5Q9PrEVkFKmUDdLfEBG
X-Gm-Gg: AZFdTZc0qOUjU2uaUk7y5unhaoiAtGohzR04JQnG56sqsXG0lhAijPHbA7hlkFypE7G
	nAf3k15u6f90ZQNa/1GQ1JxuaIXpl5pBZ8ED3/7L9Z8NJg5O/s4jfBHJK+vTJh6Uf3hSFWVMZy3
	yu+ftIhwq1VtYYX7C2ACbIqth7dq+AQAaRuoilmMAnxbpXYbJYpZ+lC8NjmikXJgKxL15RgFmfq
	MMq8rBA9s502EFyTXED1n9KfNcLhHcTxyFdirx7oeH9i1AQ2zHFg3QzGi4/wE1TuxtGL8Yn+1wz
	hFWgf1byM4QoZhdufX+eAFIWMWXwAo0MjyznP3p6p7AyukXJ8kZR6EXizfkX/ArxwWds7fQrZkm
	MgksTC0+QD3eG/eZfIeqN11meOwSNlb1kNZP5cyRa8SL7O3KxbDgbLEXvWdhgpMrRp4nOql3F75
	xkgPgBtk4Rf6s2YeRyVoXwWOdb3ehTBEDsWfysZZbiEGtfZsocSNXyjBwZuh3/RUdkkxDD+AW3F
	cE1J3i5igUQPx7UHLRYztH1bCDzP26abpcLhM0UhtRkXVOO/jzjgIBKEoVaFSHkt87LJc40fY10
	gkN+184JVtPwY9EFBltmChYwoL1totHlzZOaEhnq462pKxhKMZQmf+RM7Gk4xJswNIFohHvp0S+
	g7CiCS5Q6sfFALGQV7GcRR6ByYwJKseaEho98Dk2MWqEo57q0qg1L0eRdkqx4rMblzUx5adXZJx
	aubbcveaRMmMYtSR+8UEMyIqE/P/hWjcbwi/ZKKqoukTH9ch3MZHHW7wbiDqXKDBK37zBsShxkC
	28vYYDloCXkOQptNCRb6IfUQRRvNqJk+orJNx1Tf4FUQWRRo0q5tuw2/GKR/G6VYXUYxMVS2E3t
	a7Pa
X-Received: by 2002:a05:6a00:13a2:b0:8b6:ac2e:a340 with SMTP id d2e1a72fcca58-8c7dd306849mr23936737b3a.16.1796028477540;
        Mon, 30 Nov 2026 00:47:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 70/72] libflux: Add recipe
Date: Mon, 30 Nov 2026 00:46:41 -0800
Message-ID: <20261130084643.1500716-71-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133507
Content-Type: text/plain; charset="utf-8"

libflux is the Rust core of the Flux query language (parser, semantic
analysis and compiled standard library) from influxdata/flux. InfluxDB
1.9 and later link it into influxd through cgo (#cgo pkg-config: flux).

Upstream normally builds it on the fly with the influxdata/pkg-config
wrapper, which runs cargo from the Go module cache. Build it as a normal
cargo recipe instead and install the static library, flux.h and a
flux.pc matching the one the wrapper generates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-dbs/influxdb/libflux-crates.inc   | 382 ++++++++++++++++++
 .../recipes-dbs/influxdb/libflux_0.200.0.bb   |  40 ++
 2 files changed, 422 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/influxdb/libflux-crates.inc
 create mode 100644 meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb

diff --git a/meta-oe/recipes-dbs/influxdb/libflux-crates.inc b/meta-oe/reci=
pes-dbs/influxdb/libflux-crates.inc
new file mode 100644
index 0000000000..862e9b3dd2
--- /dev/null
+++ b/meta-oe/recipes-dbs/influxdb/libflux-crates.inc
@@ -0,0 +1,382 @@
+# Autogenerated with 'bitbake -c update_crates libflux'
+
+# from Cargo.lock
+SRC_URI +=3D " \
+    crate://crates.io/adler32/1.2.0 \
+    crate://crates.io/aho-corasick/1.1.4 \
+    crate://crates.io/allocator-api2/0.2.21 \
+    crate://crates.io/android_system_properties/0.1.5 \
+    crate://crates.io/anstream/0.6.21 \
+    crate://crates.io/anstyle/1.0.13 \
+    crate://crates.io/anstyle-parse/0.2.7 \
+    crate://crates.io/anstyle-query/1.1.5 \
+    crate://crates.io/anstyle-wincon/3.0.11 \
+    crate://crates.io/anyhow/1.0.100 \
+    crate://crates.io/arrayvec/0.5.2 \
+    crate://crates.io/atty/0.2.14 \
+    crate://crates.io/autocfg/1.5.0 \
+    crate://crates.io/bitflags/1.3.2 \
+    crate://crates.io/bitflags/2.10.0 \
+    crate://crates.io/bumpalo/3.19.0 \
+    crate://crates.io/cast/0.3.0 \
+    crate://crates.io/cc/1.2.47 \
+    crate://crates.io/cfg-if/1.0.4 \
+    crate://crates.io/chrono/0.4.42 \
+    crate://crates.io/clap/2.34.0 \
+    crate://crates.io/clap/4.5.53 \
+    crate://crates.io/clap_builder/4.5.53 \
+    crate://crates.io/clap_derive/4.5.49 \
+    crate://crates.io/clap_lex/0.7.6 \
+    crate://crates.io/codespan-reporting/0.11.1 \
+    crate://crates.io/colorchoice/1.0.4 \
+    crate://crates.io/colored/2.2.0 \
+    crate://crates.io/core-foundation-sys/0.8.7 \
+    crate://crates.io/core2/0.4.0 \
+    crate://crates.io/crc32fast/1.5.0 \
+    crate://crates.io/criterion/0.3.6 \
+    crate://crates.io/criterion-plot/0.4.5 \
+    crate://crates.io/crossbeam-channel/0.5.15 \
+    crate://crates.io/crossbeam-deque/0.8.6 \
+    crate://crates.io/crossbeam-epoch/0.9.18 \
+    crate://crates.io/crossbeam-utils/0.8.21 \
+    crate://crates.io/csv/1.4.0 \
+    crate://crates.io/csv-core/0.1.13 \
+    crate://crates.io/dary_heap/0.3.8 \
+    crate://crates.io/derivative/2.2.0 \
+    crate://crates.io/derive_more/2.0.1 \
+    crate://crates.io/derive_more-impl/2.0.1 \
+    crate://crates.io/diff/0.1.13 \
+    crate://crates.io/dissimilar/1.0.10 \
+    crate://crates.io/either/1.15.0 \
+    crate://crates.io/ena/0.14.3 \
+    crate://crates.io/env_filter/0.1.4 \
+    crate://crates.io/env_logger/0.11.8 \
+    crate://crates.io/equivalent/1.0.2 \
+    crate://crates.io/errno/0.3.14 \
+    crate://crates.io/expect-test/1.5.1 \
+    crate://crates.io/fallible-iterator/0.3.0 \
+    crate://crates.io/fallible-streaming-iterator/0.1.9 \
+    crate://crates.io/fastrand/2.3.0 \
+    crate://crates.io/find-msvc-tools/0.1.5 \
+    crate://crates.io/flatbuffers/25.9.23 \
+    crate://crates.io/fluent-uri/0.1.4 \
+    crate://crates.io/fnv/1.0.7 \
+    crate://crates.io/foldhash/0.1.5 \
+    crate://crates.io/foldhash/0.2.0 \
+    crate://crates.io/getrandom/0.2.16 \
+    crate://crates.io/getrandom/0.3.4 \
+    crate://crates.io/half/1.8.3 \
+    crate://crates.io/hashbrown/0.12.3 \
+    crate://crates.io/hashbrown/0.15.5 \
+    crate://crates.io/hashbrown/0.16.1 \
+    crate://crates.io/hashlink/0.10.0 \
+    crate://crates.io/heck/0.3.3 \
+    crate://crates.io/heck/0.5.0 \
+    crate://crates.io/hermit-abi/0.1.19 \
+    crate://crates.io/iana-time-zone/0.1.64 \
+    crate://crates.io/iana-time-zone-haiku/0.1.2 \
+    crate://crates.io/indexmap/1.9.3 \
+    crate://crates.io/instant/0.1.13 \
+    crate://crates.io/is_terminal_polyfill/1.70.2 \
+    crate://crates.io/itertools/0.10.5 \
+    crate://crates.io/itoa/1.0.15 \
+    crate://crates.io/jiff/0.2.16 \
+    crate://crates.io/jiff-static/0.2.16 \
+    crate://crates.io/js-sys/0.3.82 \
+    crate://crates.io/lazy_static/1.5.0 \
+    crate://crates.io/libc/0.2.177 \
+    crate://crates.io/libflate/2.2.1 \
+    crate://crates.io/libflate_lz77/2.2.0 \
+    crate://crates.io/libsqlite3-sys/0.35.0 \
+    crate://crates.io/linux-raw-sys/0.11.0 \
+    crate://crates.io/lock_api/0.4.14 \
+    crate://crates.io/log/0.4.28 \
+    crate://crates.io/lsp-types/0.97.0 \
+    crate://crates.io/maplit/1.0.2 \
+    crate://crates.io/memchr/2.7.6 \
+    crate://crates.io/num-traits/0.2.19 \
+    crate://crates.io/once_cell/1.21.3 \
+    crate://crates.io/once_cell_polyfill/1.70.2 \
+    crate://crates.io/oorandom/11.1.5 \
+    crate://crates.io/ordered-float/3.9.2 \
+    crate://crates.io/pad/0.1.6 \
+    crate://crates.io/parking_lot/0.11.2 \
+    crate://crates.io/parking_lot_core/0.8.6 \
+    crate://crates.io/pkg-config/0.3.32 \
+    crate://crates.io/plotters/0.3.7 \
+    crate://crates.io/plotters-backend/0.3.7 \
+    crate://crates.io/plotters-svg/0.3.7 \
+    crate://crates.io/portable-atomic/1.11.1 \
+    crate://crates.io/portable-atomic-util/0.2.4 \
+    crate://crates.io/pretty/0.11.3 \
+    crate://crates.io/pretty_assertions/1.4.1 \
+    crate://crates.io/proc-macro2/1.0.103 \
+    crate://crates.io/pulldown-cmark/0.13.0 \
+    crate://crates.io/quote/1.0.42 \
+    crate://crates.io/r-efi/5.3.0 \
+    crate://crates.io/rand/0.8.5 \
+    crate://crates.io/rand_core/0.6.4 \
+    crate://crates.io/rayon/1.11.0 \
+    crate://crates.io/rayon-core/1.13.0 \
+    crate://crates.io/redox_syscall/0.2.16 \
+    crate://crates.io/regex/1.12.2 \
+    crate://crates.io/regex-automata/0.4.13 \
+    crate://crates.io/regex-syntax/0.8.8 \
+    crate://crates.io/rle-decode-fast/1.0.3 \
+    crate://crates.io/rusqlite/0.37.0 \
+    crate://crates.io/rustc-hash/1.1.0 \
+    crate://crates.io/rustc_version/0.4.1 \
+    crate://crates.io/rustix/1.1.2 \
+    crate://crates.io/rustversion/1.0.22 \
+    crate://crates.io/ryu/1.0.20 \
+    crate://crates.io/salsa/0.17.0-pre.2 \
+    crate://crates.io/salsa-macros/0.17.0-pre.2 \
+    crate://crates.io/same-file/1.0.6 \
+    crate://crates.io/scopeguard/1.2.0 \
+    crate://crates.io/semver/1.0.27 \
+    crate://crates.io/serde/1.0.228 \
+    crate://crates.io/serde_cbor/0.11.2 \
+    crate://crates.io/serde_core/1.0.228 \
+    crate://crates.io/serde_derive/1.0.228 \
+    crate://crates.io/serde_json/1.0.145 \
+    crate://crates.io/serde_repr/0.1.20 \
+    crate://crates.io/shlex/1.3.0 \
+    crate://crates.io/smallvec/1.15.1 \
+    crate://crates.io/strsim/0.11.1 \
+    crate://crates.io/syn/1.0.109 \
+    crate://crates.io/syn/2.0.111 \
+    crate://crates.io/tempfile/3.23.0 \
+    crate://crates.io/termcolor/1.4.1 \
+    crate://crates.io/textwrap/0.11.0 \
+    crate://crates.io/thiserror/1.0.69 \
+    crate://crates.io/thiserror-impl/1.0.69 \
+    crate://crates.io/tinytemplate/1.2.1 \
+    crate://crates.io/typed-arena/2.0.2 \
+    crate://crates.io/unicase/2.8.1 \
+    crate://crates.io/unicode-ident/1.0.22 \
+    crate://crates.io/unicode-segmentation/1.12.0 \
+    crate://crates.io/unicode-width/0.1.14 \
+    crate://crates.io/unicode-xid/0.2.6 \
+    crate://crates.io/utf8parse/0.2.2 \
+    crate://crates.io/vcpkg/0.2.15 \
+    crate://crates.io/walkdir/2.5.0 \
+    crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 \
+    crate://crates.io/wasip2/1.0.1+wasi-0.2.4 \
+    crate://crates.io/wasm-bindgen/0.2.105 \
+    crate://crates.io/wasm-bindgen-macro/0.2.105 \
+    crate://crates.io/wasm-bindgen-macro-support/0.2.105 \
+    crate://crates.io/wasm-bindgen-shared/0.2.105 \
+    crate://crates.io/web-sys/0.3.82 \
+    crate://crates.io/winapi/0.3.9 \
+    crate://crates.io/winapi-i686-pc-windows-gnu/0.4.0 \
+    crate://crates.io/winapi-util/0.1.11 \
+    crate://crates.io/winapi-x86_64-pc-windows-gnu/0.4.0 \
+    crate://crates.io/windows-core/0.62.2 \
+    crate://crates.io/windows-implement/0.60.2 \
+    crate://crates.io/windows-interface/0.59.3 \
+    crate://crates.io/windows-link/0.2.1 \
+    crate://crates.io/windows-result/0.4.1 \
+    crate://crates.io/windows-strings/0.5.1 \
+    crate://crates.io/windows-sys/0.59.0 \
+    crate://crates.io/windows-sys/0.61.2 \
+    crate://crates.io/windows-targets/0.52.6 \
+    crate://crates.io/windows_aarch64_gnullvm/0.52.6 \
+    crate://crates.io/windows_aarch64_msvc/0.52.6 \
+    crate://crates.io/windows_i686_gnu/0.52.6 \
+    crate://crates.io/windows_i686_gnullvm/0.52.6 \
+    crate://crates.io/windows_i686_msvc/0.52.6 \
+    crate://crates.io/windows_x86_64_gnu/0.52.6 \
+    crate://crates.io/windows_x86_64_gnullvm/0.52.6 \
+    crate://crates.io/windows_x86_64_msvc/0.52.6 \
+    crate://crates.io/wit-bindgen/0.46.0 \
+    crate://crates.io/yansi/1.0.1 \
+"
+
+SRC_URI[adler32-1.2.0.sha256sum] =3D "aae1277d39aeec15cb388266ecc24b11c804=
69deae6067e17a1a7aa9e5c1f234"
+SRC_URI[aho-corasick-1.1.4.sha256sum] =3D "ddd31a130427c27518df266943a5308=
ed92d4b226cc639f5a8f1002816174301"
+SRC_URI[allocator-api2-0.2.21.sha256sum] =3D "683d7910e743518b0e34f1186f92=
494becacb047c7b6bf616c96772180fef923"
+SRC_URI[android_system_properties-0.1.5.sha256sum] =3D "819e7219dbd41043ac=
279b19830f2efc897156490d7fd6ea916720117ee66311"
+SRC_URI[anstream-0.6.21.sha256sum] =3D "43d5b281e737544384e969a5ccad3f1cdd=
24b48086a0fc1b2a5262a26b8f4f4a"
+SRC_URI[anstyle-1.0.13.sha256sum] =3D "5192cca8006f1fd4f7237516f40fa183bb0=
7f8fbdfedaa0036de5ea9b0b45e78"
+SRC_URI[anstyle-parse-0.2.7.sha256sum] =3D "4e7644824f0aa2c7b9384579234ef1=
0eb7efb6a0deb83f9630a49594dd9c15c2"
+SRC_URI[anstyle-query-1.1.5.sha256sum] =3D "40c48f72fd53cd289104fc64099abc=
a73db4166ad86ea0b4341abe65af83dadc"
+SRC_URI[anstyle-wincon-3.0.11.sha256sum] =3D "291e6a250ff86cd4a820112fb889=
8808a366d8f9f58ce16d1f538353ad55747d"
+SRC_URI[anyhow-1.0.100.sha256sum] =3D "a23eb6b1614318a8071c9b2521f36b424b2=
c83db5eb3a0fead4a6c0809af6e61"
+SRC_URI[arrayvec-0.5.2.sha256sum] =3D "23b62fc65de8e4e7f52534fb52b0f3ed047=
46ae267519eef2a83941e8085068b"
+SRC_URI[atty-0.2.14.sha256sum] =3D "d9b39be18770d11421cdb1b9947a45dd3f37e9=
3092cbf377614828a319d5fee8"
+SRC_URI[autocfg-1.5.0.sha256sum] =3D "c08606f8c3cbf4ce6ec8e28fb0014a2c0867=
08fe954eaa885384a6165172e7e8"
+SRC_URI[bitflags-1.3.2.sha256sum] =3D "bef38d45163c2f1dde094a7dfd33ccf595c=
92905c8f8f4fdc18d06fb1037718a"
+SRC_URI[bitflags-2.10.0.sha256sum] =3D "812e12b5285cc515a9c72a5c1d3b6d46a1=
9dac5acfef5265968c166106e31dd3"
+SRC_URI[bumpalo-3.19.0.sha256sum] =3D "46c5e41b57b8bba42a04676d81cb89e9ee8=
e859a1a66f80a5a72e1cb76b34d43"
+SRC_URI[cast-0.3.0.sha256sum] =3D "37b2a672a2cb129a2e41c10b1224bb368f9f37a=
2b16b612598138befd7b37eb5"
+SRC_URI[cc-1.2.47.sha256sum] =3D "cd405d82c84ff7f35739f175f67d8b9fb7687a0e=
84ccdc78bd3568839827cf07"
+SRC_URI[cfg-if-1.0.4.sha256sum] =3D "9330f8b2ff13f34540b44e946ef3511182572=
7b38d33286ef986142615121801"
+SRC_URI[chrono-0.4.42.sha256sum] =3D "145052bdd345b87320e369255277e3fb5152=
762ad123a901ef5c262dd38fe8d2"
+SRC_URI[clap-2.34.0.sha256sum] =3D "a0610544180c38b88101fecf2dd634b174a62e=
ef6946f84dfc6a7127512b381c"
+SRC_URI[clap-4.5.53.sha256sum] =3D "c9e340e012a1bf4935f5282ed1436d1489548e=
8f72308207ea5df0e23d2d03f8"
+SRC_URI[clap_builder-4.5.53.sha256sum] =3D "d76b5d13eaa18c901fd2f7fca939fe=
fe3a0727a953561fefdf3b2922b8569d00"
+SRC_URI[clap_derive-4.5.49.sha256sum] =3D "2a0b5487afeab2deb2ff4e03a807ad1=
a03ac532ff5a2cee5d86884440c7f7671"
+SRC_URI[clap_lex-0.7.6.sha256sum] =3D "a1d728cc89cf3aee9ff92b05e62b19ee65a=
02b5702cff7d5a377e32c6ae29d8d"
+SRC_URI[codespan-reporting-0.11.1.sha256sum] =3D "3538270d33cc669650c4b093=
848450d380def10c331d38c768e34cac80576e6e"
+SRC_URI[colorchoice-1.0.4.sha256sum] =3D "b05b61dc5112cbb17e4b6cd61790d984=
5d13888356391624cbe7e41efeac1e75"
+SRC_URI[colored-2.2.0.sha256sum] =3D "117725a109d387c937a1533ce01b450cbde6=
b88abceea8473c4d7a85853cda3c"
+SRC_URI[core-foundation-sys-0.8.7.sha256sum] =3D "773648b94d0e5d620f64f280=
777445740e61fe701025087ec8b57f45c791888b"
+SRC_URI[core2-0.4.0.sha256sum] =3D "b49ba7ef1ad6107f8824dbe97de947cbaac53c=
44e7f9756a1fba0d37c1eec505"
+SRC_URI[crc32fast-1.5.0.sha256sum] =3D "9481c1c90cbf2ac953f07c8d4a58aa3945=
c425b7185c9154d67a65e4230da511"
+SRC_URI[criterion-0.3.6.sha256sum] =3D "b01d6de93b2b6c65e17c634a26653a29d1=
07b3c98c607c765bf38d041531cd8f"
+SRC_URI[criterion-plot-0.4.5.sha256sum] =3D "2673cc8207403546f45f5fd319a97=
4b1e6983ad1a3ee7e6041650013be041876"
+SRC_URI[crossbeam-channel-0.5.15.sha256sum] =3D "82b8f8f868b36967f9606790d=
1903570de9ceaf870a7bf9fbbd3016d636a2cb2"
+SRC_URI[crossbeam-deque-0.8.6.sha256sum] =3D "9dd111b7b7f7d55b72c0a6ae3616=
60ee5853c9af73f70c3c2ef6858b950e2e51"
+SRC_URI[crossbeam-epoch-0.9.18.sha256sum] =3D "5b82ac4a3c2ca9c3460964f020e=
1402edd5753411d7737aa39c3714ad1b5420e"
+SRC_URI[crossbeam-utils-0.8.21.sha256sum] =3D "d0a5c400df2834b80a4c3327b3a=
ad3a4c4cd4de0629063962b03235697506a28"
+SRC_URI[csv-1.4.0.sha256sum] =3D "52cd9d68cf7efc6ddfaaee42e7288d3a99d613d4=
b50f76ce9827ae0c6e14f938"
+SRC_URI[csv-core-0.1.13.sha256sum] =3D "704a3c26996a80471189265814dbc2c257=
598b96b8a7feae2d31ace646bb9782"
+SRC_URI[dary_heap-0.3.8.sha256sum] =3D "06d2e3287df1c007e74221c49ca10a95d5=
57349e54b3a75dc2fb14712c751f04"
+SRC_URI[derivative-2.2.0.sha256sum] =3D "fcc3dd5e9e9c0b295d6e1e4d811fb6f15=
7d5ffd784b8d202fc62eac8035a770b"
+SRC_URI[derive_more-2.0.1.sha256sum] =3D "093242cf7570c207c83073cf82f79706=
fe7b8317e98620a47d5be7c3d8497678"
+SRC_URI[derive_more-impl-2.0.1.sha256sum] =3D "bda628edc44c4bb645fbe0f7587=
97143e4e07926f7ebf4e9bdfbd3d2ce621df3"
+SRC_URI[diff-0.1.13.sha256sum] =3D "56254986775e3233ffa9c4d7d3faaf6d36a2c0=
9d30b20687e9f88bc8bafc16c8"
+SRC_URI[dissimilar-1.0.10.sha256sum] =3D "8975ffdaa0ef3661bfe02dbdcc06c9f8=
29dfafe6a3c474de366a8d5e44276921"
+SRC_URI[either-1.15.0.sha256sum] =3D "48c757948c5ede0e46177b7add2e67155f70=
e33c07fea8284df6576da70b3719"
+SRC_URI[ena-0.14.3.sha256sum] =3D "3d248bdd43ce613d87415282f69b9bb99d947d2=
90b10962dd6c56233312c2ad5"
+SRC_URI[env_filter-0.1.4.sha256sum] =3D "1bf3c259d255ca70051b30e2e95b5446c=
db8949ac4cd22c0d7fd634d89f568e2"
+SRC_URI[env_logger-0.11.8.sha256sum] =3D "13c863f0904021b108aa8b2f55046443=
e6b1ebde8fd4a15c399893aae4fa069f"
+SRC_URI[equivalent-1.0.2.sha256sum] =3D "877a4ace8713b0bcf2a4e7eec82529c02=
9f1d0619886d18145fea96c3ffe5c0f"
+SRC_URI[errno-0.3.14.sha256sum] =3D "39cab71617ae0d63f51a36d69f866391735b5=
1691dbda63cf6f96d042b63efeb"
+SRC_URI[expect-test-1.5.1.sha256sum] =3D "63af43ff4431e848fb47472a920f14fa=
71c24de13255a5692e93d4e90302acb0"
+SRC_URI[fallible-iterator-0.3.0.sha256sum] =3D "2acce4a10f12dc2fb14a218589=
d4f1f62ef011b2d0cc4b3cb1bba8e94da14649"
+SRC_URI[fallible-streaming-iterator-0.1.9.sha256sum] =3D "7360491ce676a36b=
f9bb3c56c1aa791658183a54d2744120f27285738d90465a"
+SRC_URI[fastrand-2.3.0.sha256sum] =3D "37909eebbb50d72f9059c3b6d82c0463f2f=
f062c9e95845c43a6c9c0355411be"
+SRC_URI[find-msvc-tools-0.1.5.sha256sum] =3D "3a3076410a55c90011c298b04d0c=
fa770b00fa04e1e3c97d3f6c9de105a03844"
+SRC_URI[flatbuffers-25.9.23.sha256sum] =3D "09b6620799e7340ebd9968d2e0708e=
b82cf1971e9a16821e2091b6d6e475eed5"
+SRC_URI[fluent-uri-0.1.4.sha256sum] =3D "17c704e9dbe1ddd863da1e6ff35677950=
87b1eb201ce80d8fa81162e1516500d"
+SRC_URI[fnv-1.0.7.sha256sum] =3D "3f9eec918d3f24069decb9af1554cad7c880e2da=
24a9afd88aca000531ab82c1"
+SRC_URI[foldhash-0.1.5.sha256sum] =3D "d9c4f5dac5e15c24eb999c26181a6ca40b3=
9fe946cbe4c263c7209467bc83af2"
+SRC_URI[foldhash-0.2.0.sha256sum] =3D "77ce24cb58228fbb8aa041425bb1050850a=
c19177686ea6e0f41a70416f56fdb"
+SRC_URI[getrandom-0.2.16.sha256sum] =3D "335ff9f135e4384c8150d6f27c6daed43=
3577f86b4750418338c01a1a2528592"
+SRC_URI[getrandom-0.3.4.sha256sum] =3D "899def5c37c4fd7b2664648c28120ecec1=
38e4d395b459e5ca34f9cce2dd77fd"
+SRC_URI[half-1.8.3.sha256sum] =3D "1b43ede17f21864e81be2fa654110bf1e793774=
238d86ef8555c37e6519c0403"
+SRC_URI[hashbrown-0.12.3.sha256sum] =3D "8a9ee70c43aaf417c914396645a0fa852=
624801b24ebb7ae78fe8272889ac888"
+SRC_URI[hashbrown-0.15.5.sha256sum] =3D "9229cfe53dfd69f0609a49f65461bd930=
01ea1ef889cd5529dd176593f5338a1"
+SRC_URI[hashbrown-0.16.1.sha256sum] =3D "841d1cc9bed7f9236f321df977030373f=
4a4163ae1a7dbfe1a51a2c1a51d9100"
+SRC_URI[hashlink-0.10.0.sha256sum] =3D "7382cf6263419f2d8df38c55d7da83da5c=
18aef87fc7a7fc1fb1e344edfe14c1"
+SRC_URI[heck-0.3.3.sha256sum] =3D "6d621efb26863f0e9924c6ac577e8275e5e6b77=
455db64ffa6c65c904e9e132c"
+SRC_URI[heck-0.5.0.sha256sum] =3D "2304e00983f87ffb38b55b444b5e3b60a884b5d=
30c0fca7d82fe33449bbe55ea"
+SRC_URI[hermit-abi-0.1.19.sha256sum] =3D "62b467343b94ba476dcb2500d242dadb=
b39557df889310ac77c5d99100aaac33"
+SRC_URI[iana-time-zone-0.1.64.sha256sum] =3D "33e57f83510bb73707521ebaffa7=
89ec8caf86f9657cad665b092b581d40e9fb"
+SRC_URI[iana-time-zone-haiku-0.1.2.sha256sum] =3D "f31827a206f56af32e590ba=
56d5d2d085f558508192593743f16b2306495269f"
+SRC_URI[indexmap-1.9.3.sha256sum] =3D "bd070e393353796e801d209ad339e89596e=
b4c8d430d18ede6a1cced8fafbd99"
+SRC_URI[instant-0.1.13.sha256sum] =3D "e0242819d153cba4b4b05a5a8f2a7e9bbf9=
7b6055b2a002b395c96b5ff3c0222"
+SRC_URI[is_terminal_polyfill-1.70.2.sha256sum] =3D "a6cb138bb79a146c1bd460=
005623e142ef0181e3d0219cb493e02f7d08a35695"
+SRC_URI[itertools-0.10.5.sha256sum] =3D "b0fd2260e829bddf4cb6ea802289de2f8=
6d6a7a690192fbe91b3f46e0f2c8473"
+SRC_URI[itoa-1.0.15.sha256sum] =3D "4a5f13b858c8d314ee3e8f639011f7ccefe71f=
97f96e50151fb991f267928e2c"
+SRC_URI[jiff-0.2.16.sha256sum] =3D "49cce2b81f2098e7e3efc35bc2e0a6b7abec9d=
34128283d7a26fa8f32a6dbb35"
+SRC_URI[jiff-static-0.2.16.sha256sum] =3D "980af8b43c3ad5d8d349ace167ec817=
0839f753a42d233ba19e08afe1850fa69"
+SRC_URI[js-sys-0.3.82.sha256sum] =3D "b011eec8cc36da2aab2d5cff675ec18454fa=
d408585853910a202391cf9f8e65"
+SRC_URI[lazy_static-1.5.0.sha256sum] =3D "bbd2bcb4c963f2ddae06a2efc7e9f359=
1312473c50c6685e1f298068316e66fe"
+SRC_URI[libc-0.2.177.sha256sum] =3D "2874a2af47a2325c2001a6e6fad9b16a53b80=
2102b528163885171cf92b15976"
+SRC_URI[libflate-2.2.1.sha256sum] =3D "e3248b8d211bd23a104a42d81b4fa8bb8ac=
4a3b75e7a43d85d2c9ccb6179cd74"
+SRC_URI[libflate_lz77-2.2.0.sha256sum] =3D "a599cb10a9cd92b1300debcef28da8=
f70b935ec937f44fcd1b70a7c986a11c5c"
+SRC_URI[libsqlite3-sys-0.35.0.sha256sum] =3D "133c182a6a2c87864fe97778797e=
46c7e999672690dc9fa3ee8e241aa4a9c13f"
+SRC_URI[linux-raw-sys-0.11.0.sha256sum] =3D "df1d3c3b53da64cf5760482273a98=
e575c651a67eec7f77df96b5b642de8f039"
+SRC_URI[lock_api-0.4.14.sha256sum] =3D "224399e74b87b5f3557511d98dff8b1408=
9b3dadafcab6bb93eab67d3aace965"
+SRC_URI[log-0.4.28.sha256sum] =3D "34080505efa8e45a4b816c349525ebe327ceaa8=
559756f0356cba97ef3bf7432"
+SRC_URI[lsp-types-0.97.0.sha256sum] =3D "53353550a17c04ac46c585feb189c2db8=
2154fc84b79c7a66c96c2c644f66071"
+SRC_URI[maplit-1.0.2.sha256sum] =3D "3e2e65a1a2e43cfcb47a895c4c8b10d1f4a61=
097f9f254f183aee60cad9c651d"
+SRC_URI[memchr-2.7.6.sha256sum] =3D "f52b00d39961fc5b2736ea853c9cc86238e16=
5017a493d1d5c8eac6bdc4cc273"
+SRC_URI[num-traits-0.2.19.sha256sum] =3D "071dfc062690e90b734c0b2273ce72ad=
0ffa95f0c74596bc250dcfd960262841"
+SRC_URI[once_cell-1.21.3.sha256sum] =3D "42f5e15c9953c5e4ccceeb2e7382a7164=
82c34515315f7b03532b8b4e8393d2d"
+SRC_URI[once_cell_polyfill-1.70.2.sha256sum] =3D "384b8ab6d37215f3c5301a95=
a4accb5d64aa607f1fcb26a11b5303878451b4fe"
+SRC_URI[oorandom-11.1.5.sha256sum] =3D "d6790f58c7ff633d8771f4296528920341=
1a5e5c68388703c06e14f24770b41e"
+SRC_URI[ordered-float-3.9.2.sha256sum] =3D "f1e1c390732d15f1d48471625cd92d=
154e66db2c56645e29a9cd26f4699f72dc"
+SRC_URI[pad-0.1.6.sha256sum] =3D "d2ad9b889f1b12e0b9ee24db044b5129150d5ead=
a288edc800f789928dc8c0e3"
+SRC_URI[parking_lot-0.11.2.sha256sum] =3D "7d17b78036a60663b797adeaee46f5c=
9dfebb86948d1255007a1d6be0271ff99"
+SRC_URI[parking_lot_core-0.8.6.sha256sum] =3D "60a2cfe6f0ad2bfc16aefa463b4=
97d5c7a5ecd44a23efa72aa342d90177356dc"
+SRC_URI[pkg-config-0.3.32.sha256sum] =3D "7edddbd0b52d732b21ad9a5fab5c704c=
14cd949e5e9a1ec5929a24fded1b904c"
+SRC_URI[plotters-0.3.7.sha256sum] =3D "5aeb6f403d7a4911efb1e33402027fc44f2=
9b5bf6def3effcc22d7bb75f2b747"
+SRC_URI[plotters-backend-0.3.7.sha256sum] =3D "df42e13c12958a16b3f7f4386b9=
ab1f3e7933914ecea48da7139435263a4172a"
+SRC_URI[plotters-svg-0.3.7.sha256sum] =3D "51bae2ac328883f7acdfea3d66a7c35=
751187f870bc81f94563733a154d7a670"
+SRC_URI[portable-atomic-1.11.1.sha256sum] =3D "f84267b20a16ea918e43c6a8843=
3c2d54fa145c92a811b5b047ccbe153674483"
+SRC_URI[portable-atomic-util-0.2.4.sha256sum] =3D "d8a2f0d8d040d7848a709ca=
f78912debcc3f33ee4b3cac47d73d1e1069e83507"
+SRC_URI[pretty-0.11.3.sha256sum] =3D "83f3aa1e3ca87d3b124db7461265ac176b40=
c277f37e503eaa29c9c75c037846"
+SRC_URI[pretty_assertions-1.4.1.sha256sum] =3D "3ae130e2f271fbc2ac3a40fb1d=
07180839cdbbe443c7a27e1e3c13c5cac0116d"
+SRC_URI[proc-macro2-1.0.103.sha256sum] =3D "5ee95bc4ef87b8d5ba32e8b7714ccc=
834865276eab0aed5c9958d00ec45f49e8"
+SRC_URI[pulldown-cmark-0.13.0.sha256sum] =3D "1e8bbe1a966bd2f362681a44f6ed=
ce3c2310ac21e4d5067a6e7ec396297a6ea0"
+SRC_URI[quote-1.0.42.sha256sum] =3D "a338cc41d27e6cc6dce6cefc13a0729dfbb81=
c262b1f519331575dd80ef3067f"
+SRC_URI[r-efi-5.3.0.sha256sum] =3D "69cdb34c158ceb288df11e18b4bd39de994f66=
57d83847bdffdbd7f346754b0f"
+SRC_URI[rand-0.8.5.sha256sum] =3D "34af8d1a0e25924bc5b7c43c079c942339d8f0a=
8b57c39049bef581b46327404"
+SRC_URI[rand_core-0.6.4.sha256sum] =3D "ec0be4795e2f6a28069bec0b5ff3e2ac9b=
afc99e6a9a7dc3547996c5c816922c"
+SRC_URI[rayon-1.11.0.sha256sum] =3D "368f01d005bf8fd9b1206fb6fa653e6c4a81c=
eb1466406b81792d87c5677a58f"
+SRC_URI[rayon-core-1.13.0.sha256sum] =3D "22e18b0f0062d30d4230b2e85ff77fdf=
e4326feb054b9783a3460d8435c8ab91"
+SRC_URI[redox_syscall-0.2.16.sha256sum] =3D "fb5a58c1855b4b6819d5901215560=
3f0b22ad30cad752600aadfcb695265519a"
+SRC_URI[regex-1.12.2.sha256sum] =3D "843bc0191f75f3e22651ae5f1e72939ab2f72=
a4bc30fa80a066bd66edefc24d4"
+SRC_URI[regex-automata-0.4.13.sha256sum] =3D "5276caf25ac86c8d810222b3dbb9=
38e512c55c6831a10f3e6ed1c93b84041f1c"
+SRC_URI[regex-syntax-0.8.8.sha256sum] =3D "7a2d987857b319362043e95f5353c05=
35c1f58eec5336fdfcf626430af7def58"
+SRC_URI[rle-decode-fast-1.0.3.sha256sum] =3D "3582f63211428f83597b51b2ddb8=
8e2a91a9d52d12831f9d08f5e624e8977422"
+SRC_URI[rusqlite-0.37.0.sha256sum] =3D "165ca6e57b20e1351573e3729b958bc62f=
0e48025386970b6e4d29e7a7e71f3f"
+SRC_URI[rustc-hash-1.1.0.sha256sum] =3D "08d43f7aa6b08d49f382cde6a7982047c=
3426db949b1424bc4b7ec9ae12c6ce2"
+SRC_URI[rustc_version-0.4.1.sha256sum] =3D "cfcb3a22ef46e85b45de6ee7e79d06=
3319ebb6594faafcf1c225ea92ab6e9b92"
+SRC_URI[rustix-1.1.2.sha256sum] =3D "cd15f8a2c5551a84d56efdc1cd049089e409a=
c19a3072d5037a17fd70719ff3e"
+SRC_URI[rustversion-1.0.22.sha256sum] =3D "b39cdef0fa800fc44525c84ccb54a02=
9961a8215f9619753635a9c0d2538d46d"
+SRC_URI[ryu-1.0.20.sha256sum] =3D "28d3b2b1366ec20994f1fd18c3c594f05c5dd4b=
c44d8bb0c1c632c8d6829481f"
+SRC_URI[salsa-0.17.0-pre.2.sha256sum] =3D "9b223dccb46c32753144d0b51290da7=
230bb4aedcd8379d6b4c9a474c18bf17a"
+SRC_URI[salsa-macros-0.17.0-pre.2.sha256sum] =3D "ac6c2e352df550bf019da7b1=
6164ed2f7fa107c39653d1311d1bba42d1582ff7"
+SRC_URI[same-file-1.0.6.sha256sum] =3D "93fc1dc3aaa9bfed95e02e6eadabb4baf7=
e3078b0bd1b4d7b6b0b68378900502"
+SRC_URI[scopeguard-1.2.0.sha256sum] =3D "94143f37725109f92c262ed2cf5e59bce=
7498c01bcc1502d7b9afe439a4e9f49"
+SRC_URI[semver-1.0.27.sha256sum] =3D "d767eb0aabc880b29956c35734170f26ed55=
1a859dbd361d140cdbeca61ab1e2"
+SRC_URI[serde-1.0.228.sha256sum] =3D "9a8e94ea7f378bd32cbbd37198a4a9143618=
0c5bb472411e48b5ec2e2124ae9e"
+SRC_URI[serde_cbor-0.11.2.sha256sum] =3D "2bef2ebfde456fb76bbcf9f59315333d=
ecc4fda0b2b44b420243c11e0f5ec1f5"
+SRC_URI[serde_core-1.0.228.sha256sum] =3D "41d385c7d4ca58e59fc732af25c3983=
b67ac852c1a25000afe1175de458b67ad"
+SRC_URI[serde_derive-1.0.228.sha256sum] =3D "d540f220d3187173da220f885ab66=
608367b6574e925011a9353e4badda91d79"
+SRC_URI[serde_json-1.0.145.sha256sum] =3D "402a6f66d8c709116cf22f558eab210=
f5a50187f702eb4d7e5ef38d9a7f1c79c"
+SRC_URI[serde_repr-0.1.20.sha256sum] =3D "175ee3e80ae9982737ca543e96133087=
cbd9a485eecc3bc4de9c1a37b47ea59c"
+SRC_URI[shlex-1.3.0.sha256sum] =3D "0fda2ff0d084019ba4d7c6f371c95d8fd75ce3=
524c3cb8fb653a3023f6323e64"
+SRC_URI[smallvec-1.15.1.sha256sum] =3D "67b1b7a3b5fe4f1376887184045fcf45c6=
9e92af734b7aaddc05fb777b6fbd03"
+SRC_URI[strsim-0.11.1.sha256sum] =3D "7da8b5736845d9f2fcb837ea5d9e2628564b=
3b043a70948a3f0b778838c5fb4f"
+SRC_URI[syn-1.0.109.sha256sum] =3D "72b64191b275b66ffe2469e8af2c1cfe3bafa6=
7b529ead792a6d0160888b4237"
+SRC_URI[syn-2.0.111.sha256sum] =3D "390cc9a294ab71bdb1aa2e99d13be9c753cd2d=
7bd6560c77118597410c4d2e87"
+SRC_URI[tempfile-3.23.0.sha256sum] =3D "2d31c77bdf42a745371d260a26ca7163f1=
e0924b64afa0b688e61b5a9fa02f16"
+SRC_URI[termcolor-1.4.1.sha256sum] =3D "06794f8f6c5c898b3275aebefa6b8a1cb2=
4cd2c6c79397ab15774837a0bc5755"
+SRC_URI[textwrap-0.11.0.sha256sum] =3D "d326610f408c7a4eb6f51c37c330e496b0=
8506c9457c9d34287ecc38809fb060"
+SRC_URI[thiserror-1.0.69.sha256sum] =3D "b6aaf5339b578ea85b50e080feb250a3e=
8ae8cfcdff9a461c9ec2904bc923f52"
+SRC_URI[thiserror-impl-1.0.69.sha256sum] =3D "4fee6c4efc90059e10f81e6d42c6=
0a18f76588c3d74cb83a0b242a2b6c7504c1"
+SRC_URI[tinytemplate-1.2.1.sha256sum] =3D "be4d6b5f19ff7664e8c98d03e2139cb=
510db9b0a60b55f8e8709b689d939b6bc"
+SRC_URI[typed-arena-2.0.2.sha256sum] =3D "6af6ae20167a9ece4bcb41af5b80f8a1=
f1df981f6391189ce00fd257af04126a"
+SRC_URI[unicase-2.8.1.sha256sum] =3D "75b844d17643ee918803943289730bec8aac=
480150456169e647ed0b576ba539"
+SRC_URI[unicode-ident-1.0.22.sha256sum] =3D "9312f7c4f6ff9069b165498234ce8=
be658059c6728633667c526e27dc2cf1df5"
+SRC_URI[unicode-segmentation-1.12.0.sha256sum] =3D "f6ccf251212114b54433ec=
949fd6a7841275f9ada20dddd2f29e9ceea4501493"
+SRC_URI[unicode-width-0.1.14.sha256sum] =3D "7dd6e30e90baa6f72411720665d41=
d89b9a3d039dc45b8faea1ddd07f617f6af"
+SRC_URI[unicode-xid-0.2.6.sha256sum] =3D "ebc1c04c71510c7f702b52b7c350734c=
9ff1295c464a03335b00bb84fc54f853"
+SRC_URI[utf8parse-0.2.2.sha256sum] =3D "06abde3611657adf66d383f00b093d7fae=
cc7fa57071cce2578660c9f1010821"
+SRC_URI[vcpkg-0.2.15.sha256sum] =3D "accd4ea62f7bb7a82fe23066fb0957d48ef67=
7f6eeb8215f372f52e48bb32426"
+SRC_URI[walkdir-2.5.0.sha256sum] =3D "29790946404f91d9c5d06f9874efddea1dc0=
6c5efe94541a7d6863108e3a5e4b"
+SRC_URI[wasi-0.11.1+wasi-snapshot-preview1.sha256sum] =3D "ccf3ec651a847eb=
01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
+SRC_URI[wasip2-1.0.1+wasi-0.2.4.sha256sum] =3D "0562428422c63773dad2c345a1=
882263bbf4d65cf3f42e90921f787ef5ad58e7"
+SRC_URI[wasm-bindgen-0.2.105.sha256sum] =3D "da95793dfc411fbbd93f5be7715b0=
578ec61fe87cb1a42b12eb625caa5c5ea60"
+SRC_URI[wasm-bindgen-macro-0.2.105.sha256sum] =3D "04264334509e04a7bf8690f=
2384ef5265f05143a4bff3889ab7a3269adab59c2"
+SRC_URI[wasm-bindgen-macro-support-0.2.105.sha256sum] =3D "420bc339d9f322e=
562942d52e115d57e950d12d88983a14c79b86859ee6c7ebc"
+SRC_URI[wasm-bindgen-shared-0.2.105.sha256sum] =3D "76f218a38c84bcb33c25ec=
7059b07847d465ce0e0a76b995e134a45adcb6af76"
+SRC_URI[web-sys-0.3.82.sha256sum] =3D "3a1f95c0d03a47f4ae1f7a64643a6bb9746=
5d9b740f0fa8f90ea33915c99a9a1"
+SRC_URI[winapi-0.3.9.sha256sum] =3D "5c839a674fcd7a98952e593242ea400abe939=
92746761e38641405d28b00f419"
+SRC_URI[winapi-i686-pc-windows-gnu-0.4.0.sha256sum] =3D "ac3b87c63620426dd=
9b991e5ce0329eff545bccbbb34f3be09ff6fb6ab51b7b6"
+SRC_URI[winapi-util-0.1.11.sha256sum] =3D "c2a7b1c03c876122aa43f3020e6c3c3=
ee5c05081c9a00739faf7503aeba10d22"
+SRC_URI[winapi-x86_64-pc-windows-gnu-0.4.0.sha256sum] =3D "712e227841d057c=
1ee1cd2fb22fa7e5a5461ae8e48fa2ca79ec42cfc1931183f"
+SRC_URI[windows-core-0.62.2.sha256sum] =3D "b8e83a14d34d0623b51dce95811993=
02a221863196a1dde71a7663a4c2be9deb"
+SRC_URI[windows-implement-0.60.2.sha256sum] =3D "053e2e040ab57b9dc951b72c2=
64860db7eb3b0200ba345b4e4c3b14f67855ddf"
+SRC_URI[windows-interface-0.59.3.sha256sum] =3D "3f316c4a2570ba26bbec72203=
2c4099d8c8bc095efccdc15688708623367e358"
+SRC_URI[windows-link-0.2.1.sha256sum] =3D "f0805222e57f7521d6a62e36fa9163b=
c891acd422f971defe97d64e70d0a4fe5"
+SRC_URI[windows-result-0.4.1.sha256sum] =3D "7781fa89eaf60850ac3d2da7af8e5=
242a5ea78d1a11c49bf2910bb5a73853eb5"
+SRC_URI[windows-strings-0.5.1.sha256sum] =3D "7837d08f69c77cf6b07689544538=
e017c1bfcf57e34b4c0ff58e6c2cd3b37091"
+SRC_URI[windows-sys-0.59.0.sha256sum] =3D "1e38bc4d79ed67fd075bcc251a1c39b=
32a1776bbe92e5bef1f0bf1f8c531853b"
+SRC_URI[windows-sys-0.61.2.sha256sum] =3D "ae137229bcbd6cdf0f7b80a31df6176=
6145077ddf49416a728b02cb3921ff3fc"
+SRC_URI[windows-targets-0.52.6.sha256sum] =3D "9b724f72796e036ab90c1021d47=
80d4d3d648aca59e491e6b98e725b84e99973"
+SRC_URI[windows_aarch64_gnullvm-0.52.6.sha256sum] =3D "32a4622180e7a0ec044=
bb555404c800bc9fd9ec262ec147edd5989ccd0c02cd3"
+SRC_URI[windows_aarch64_msvc-0.52.6.sha256sum] =3D "09ec2a7bb152e2252b53fa=
7803150007879548bc709c039df7627cabbd05d469"
+SRC_URI[windows_i686_gnu-0.52.6.sha256sum] =3D "8e9b5ad5ab802e97eb8e295ac6=
720e509ee4c243f69d781394014ebfe8bbfa0b"
+SRC_URI[windows_i686_gnullvm-0.52.6.sha256sum] =3D "0eee52d38c090b3caa76c5=
63b86c3a4bd71ef1a819287c19d586d7334ae8ed66"
+SRC_URI[windows_i686_msvc-0.52.6.sha256sum] =3D "240948bc05c5e7c6dabba28bf=
89d89ffce3e303022809e73deaefe4f6ec56c66"
+SRC_URI[windows_x86_64_gnu-0.52.6.sha256sum] =3D "147a5c80aabfbf0c7d901cb5=
895d1de30ef2907eb21fbbab29ca94c5b08b1a78"
+SRC_URI[windows_x86_64_gnullvm-0.52.6.sha256sum] =3D "24d5b23dc41741267968=
1396f2b49f3de8c1473deb516bd34410872eff51ed0d"
+SRC_URI[windows_x86_64_msvc-0.52.6.sha256sum] =3D "589f6da84c646204747d127=
0a2a5661ea66ed1cced2631d546fdfb155959f9ec"
+SRC_URI[wit-bindgen-0.46.0.sha256sum] =3D "f17a85883d4e6d00e8a97c586de764d=
abcc06133f7f1d55dce5cdc070ad7fe59"
+SRC_URI[yansi-1.0.1.sha256sum] =3D "cfe53a6657fd280eaa890a3bc59152892ffa3e=
30101319d168b781ed6529b049"
diff --git a/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb b/meta-oe/reci=
pes-dbs/influxdb/libflux_0.200.0.bb
new file mode 100644
index 0000000000..5aa629dd1e
--- /dev/null
+++ b/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
@@ -0,0 +1,40 @@
+SUMMARY =3D "Flux data scripting language core library"
+DESCRIPTION =3D "libflux is the Rust part of the Flux language: the parser=
, \
+semantic analysis and the compiled standard library. InfluxDB 1.x links it=
 \
+in statically through cgo."
+HOMEPAGE =3D "https://github.com/influxdata/flux"
+SECTION =3D "libs"
+
+LICENSE =3D "MIT"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df39a8d10930fb37bd59adabb3b9d0bd=
6"
+
+SRC_URI =3D "git://github.com/influxdata/flux.git;protocol=3Dhttps;branch=
=3Dmaster;tag=3Dv${PV}"
+SRCREV =3D "b03b6bce7c27b8accc0cd00b12e32439a8fe19c3"
+
+require ${BPN}-crates.inc
+
+inherit cargo cargo-update-recipe-crates
+
+CARGO_SRC_DIR =3D "libflux"
+CARGO_LOCK_SRC_DIR =3D "${S}/libflux"
+CARGO_BUILD_FLAGS:append =3D " -p flux --lib"
+
+do_install() {
+    install -d ${D}${libdir}/pkgconfig ${D}${includedir}/influxdata
+    install -m 0644 ${B}/target/${CARGO_TARGET_SUBDIR}/libflux.a ${D}${lib=
dir}/
+    install -m 0644 ${S}/libflux/include/influxdata/flux.h ${D}${includedi=
r}/influxdata/
+    cat > ${D}${libdir}/pkgconfig/flux.pc <<EOF
+prefix=3D${prefix}
+libdir=3D${libdir}
+includedir=3D${includedir}
+
+Name: Flux
+Version: ${PV}
+Description: Library for the InfluxData Flux engine
+Libs: -L${libdir} -lflux -ldl -lpthread -lm
+Cflags: -I${includedir}
+EOF
+}
+
+# Only a static library is installed; the main package would be empty.
+ALLOW_EMPTY:${PN} =3D "1"
