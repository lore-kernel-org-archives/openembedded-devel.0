Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17771.1797503765118131704
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Dzb13rbL;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso759191eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503764; x=1798108564; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=td/bQiDoQyqcFMYpJDjZ88ZLOQ3pEjDJ7oUJ/Ew61rw=;
        b=Dzb13rbLAZ//ns5jW5Tv/xT8pO0p98IGUz/GHbxST+ufPGx9sOMCyDoi9wz4r/lnKP
         nmy5OTEbu0rk7YFjPvgRSEneLZqG5lfNQu9joiBeVgnVCYG4xdYwfJ+gCIYhHARjWT9v
         UNaOwqURN0CPQ//fnEUtmMP45Dg9LuGubcJp/WZALCddITxZKTQZnlZDMuyhsyShKggy
         USUndG/SdXkWIwM60gyj/dNFc7pnjXxprr5U6gG7N86dcEaiT79z1ln1UOyIPyvAPZI9
         JzKD2basmNKAC0Rpo1TC+YXUM8xGGpndmTuFcnj12o1QhtWXvQj4ehDX8wEOs5xLkOYa
         NHdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503764; x=1798108564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=td/bQiDoQyqcFMYpJDjZ88ZLOQ3pEjDJ7oUJ/Ew61rw=;
        b=p/aLUHej+J0Lt4DyqSpwWeJ9a9xje4nxcOqjCwBPIZ9TcZ5OQVYUCmw14848u+4CoY
         Xg1tVK+qupegdvcBTek5XdIngtMKZVuiOiG5Nc8Xbp7aGBZOHjlMZtOTC7IW9FbLxSrN
         Gwiz7SwLCxYdK8hBcwoow1XV8jWjFaR6xTbVJbOSEueJxfsX4NALL4XW7RTjZ85zqtgZ
         ce+FLMePWB3ujVOIIOfOj/S4OcNpBahaFqCeCjqXMnRl/qqPB2EzfggQR7+c40ps0GCf
         hTaELd46WTp6y2XFDiWUx4xhuwnf6LtXmoj8PfvewNxgrQNP5FaViCA83zYofNhUvjtQ
         le9A==
X-Gm-Message-State: AB4q+uFnx/M35sNBpSRQHVlRpBMWz+7JMQsIBU7Ugq+QP39WSecE0LhY
	IljIYDcISEUgtFezVKuNcWgfPToiUEsJiZTnZtfm7cXHieTVOAzoMMilRYvhqnkgR9g=
X-Gm-Gg: AZFdTZeOrgwGxmdFz4f+d0qOd9HI4s34kH3N8F16qYdkUwLwO+tIEuUNXhLJEPY2xsO
	7kl3UflTy35aGVR7ku2AexgaBC3EjkAn2zVEcaIW6w5BIzk+rmyALdmXvoDPfNrP81id4aE+fO8
	U5dN9BiVcnmQLEvfwSqHH7QbN9+Ax4hGb8qS28djIMIBB7E4Klm70Qne7wFsakmSrLPxtmVzDYh
	zuZKXXaumvn1eb7c+UnTldQErBmrxP91qeHb1OT3cZelCSUtG+vMy4dpMJrvPhC0SHU7XzTA262
	lKTdALzDTVHCkiZYKh3A71zR8G9jnv6JW2+V8lAYj0JljG+Al6FHQ7GP/TA/YSOmDLgO2ju1BDw
	7SQeqadOfyDBzVgKQ/5PHcJiQ3mmLUaz59CzQhyTMqfwKmbIMbqSwsExPQXNAhGYhI2/bheCm0S
	U7YsuIOAMr734bCNoIw0QMNBQ+gKFm0EhQSabq82nZe0YWEw5F9mpW12n+QXrnDyS1tyfgeOBCv
	g2cOt1x73Pv195BwXyw3mqDG5GTdNByIWg8hmGbUXa5+YtYYuy04AQFOZX+nTck5QmDXcUnNnLj
	OfSQ2XrYmQ8EXYVvTBN47wsa/C9NkjV57bmYdYqq6manLKigP/+QYAnaU0Mr0x3UytiBveiTf5G
	ujowR8w1m3pgFFQ9HWb69INEfvB2zaMyHdV4azedQa0btNwFPQz/NRgpNpMYcUxs8FIQK7NrkIZ
	kX4kFzA6W7vwM9GGetKcW3ZBSBgKVqpa9alFLC0PQbSZaHnPkAinI+4HXj7vulvrPCw0V2TF0v+
	pB/24k+aRx2/AWGA2AOhZ7fhK3q2nwFMvr2KpUCYUS08juzYZo839c/8ryxlEUzfy6NhGZ6FBPi
	oQB2bqAkJnumTpcjSkvnb8oOhQ==
X-Received: by 2002:a05:7301:6783:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a7265e002mr1589251eec.28.1797503764113;
        Thu, 17 Dec 2026 02:36:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 18/21] thin-provisioning-tools: Upgrade 1.3.4 -> 1.3.5
Date: Thu, 17 Dec 2026 02:35:36 -0800
Message-ID: <20261217103539.603366-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134561
Content-Type: text/plain; charset="utf-8"

- Cache tools support metadata without a clean shutdown; new
  cache_dump --raw; cache_dump and cache_restore handle partially
  initialized metadata
- Fix unit names in thin_ls, thin_metadata_size and cache_metadata_size
- Security: quick-xml 0.42 (RUSTSEC-2026-0194, RUSTSEC-2026-0195) and
  rustix (RUSTSEC-2026-0486)

Refresh 0001-Use-portable-atomics-crate.patch for the quick-xml bump,
regenerate thin-provisioning-tools-crates.inc with update_crates and
anchor UPSTREAM_CHECK_GITTAGREGEX.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../thin-provisioning-tools-crates.inc        | 310 +++++++++---------
 .../0001-Use-portable-atomics-crate.patch     |   2 +-
 ....4.bb => thin-provisioning-tools_1.3.5.bb} |   4 +-
 3 files changed, 155 insertions(+), 161 deletions(-)
 rename meta-oe/recipes-support/thin-provisioning-tools/{thin-provisioning-tools_1.3.4.bb => thin-provisioning-tools_1.3.5.bb} (94%)

diff --git a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools-crates.inc b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools-crates.inc
index 4805c35151..25e514a0f6 100644
--- a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools-crates.inc
+++ b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools-crates.inc
@@ -4,164 +4,159 @@
 SRC_URI += " \
     crate://crates.io/adler2/2.0.1 \
     crate://crates.io/aho-corasick/1.1.5 \
-    crate://crates.io/allocator-api2/0.2.21 \
-    crate://crates.io/anstream/1.0.0 \
-    crate://crates.io/anstyle/1.0.14 \
-    crate://crates.io/anstyle-parse/1.0.0 \
-    crate://crates.io/anstyle-query/1.1.5 \
-    crate://crates.io/anstyle-wincon/3.0.11 \
-    crate://crates.io/anyhow/1.0.104 \
+    crate://crates.io/allocator-api2/0.2.22 \
+    crate://crates.io/anstream/1.0.1 \
+    crate://crates.io/anstyle/1.0.15 \
+    crate://crates.io/anstyle-parse/1.0.1 \
+    crate://crates.io/anstyle-query/1.1.6 \
+    crate://crates.io/anstyle-wincon/3.0.12 \
+    crate://crates.io/anyhow/1.0.105 \
     crate://crates.io/approx/0.5.1 \
-    crate://crates.io/autocfg/1.5.1 \
+    crate://crates.io/autocfg/1.5.2 \
     crate://crates.io/base64/0.22.1 \
     crate://crates.io/bindgen/0.72.1 \
-    crate://crates.io/bitflags/1.3.2 \
     crate://crates.io/bitflags/2.13.2 \
-    crate://crates.io/bumpalo/3.20.3 \
+    crate://crates.io/bumpalo/3.20.4 \
     crate://crates.io/by_address/1.2.1 \
     crate://crates.io/bytemuck/1.25.2 \
-    crate://crates.io/byteorder/1.5.0 \
+    crate://crates.io/byteorder/1.5.1 \
     crate://crates.io/castaway/0.2.4 \
     crate://crates.io/cexpr/0.6.0 \
     crate://crates.io/cfg-if/1.0.5 \
     crate://crates.io/cfg_aliases/0.2.2 \
     crate://crates.io/chacha20/0.10.2 \
     crate://crates.io/clang-sys/1.9.1 \
-    crate://crates.io/clap/4.6.7 \
-    crate://crates.io/clap_builder/4.6.7 \
-    crate://crates.io/clap_lex/1.1.1 \
-    crate://crates.io/colorchoice/1.0.5 \
+    crate://crates.io/clap/4.6.10 \
+    crate://crates.io/clap_builder/4.6.10 \
+    crate://crates.io/clap_lex/1.1.2 \
+    crate://crates.io/colorchoice/1.0.6 \
     crate://crates.io/compact_str/0.9.1 \
-    crate://crates.io/console/0.16.6 \
-    crate://crates.io/cpufeatures/0.3.1 \
-    crate://crates.io/crc32c/0.6.8 \
-    crate://crates.io/crc32fast/1.5.2 \
+    crate://crates.io/console/0.16.8 \
+    crate://crates.io/cpufeatures/0.3.2 \
+    crate://crates.io/crc32c/0.6.9 \
+    crate://crates.io/crc32fast/1.5.6 \
     crate://crates.io/darling/0.24.1 \
     crate://crates.io/darling_core/0.24.1 \
     crate://crates.io/darling_macro/0.24.1 \
     crate://crates.io/data-encoding/2.11.1 \
-    crate://crates.io/defmt/1.1.1 \
-    crate://crates.io/defmt-macros/1.1.1 \
-    crate://crates.io/defmt-parser/1.0.0 \
-    crate://crates.io/deranged/0.5.8 \
+    crate://crates.io/deranged/0.5.9 \
     crate://crates.io/devicemapper/0.34.8 \
     crate://crates.io/devicemapper-sys/0.3.3 \
     crate://crates.io/downcast/0.11.0 \
     crate://crates.io/duct/1.1.2 \
-    crate://crates.io/either/1.18.0 \
+    crate://crates.io/either/1.19.0 \
     crate://crates.io/encode_unicode/1.0.0 \
-    crate://crates.io/env_filter/2.0.0 \
-    crate://crates.io/env_logger/0.11.11 \
-    crate://crates.io/equivalent/1.0.2 \
-    crate://crates.io/errno/0.3.14 \
+    crate://crates.io/env_filter/2.1.0 \
+    crate://crates.io/env_logger/0.11.13 \
+    crate://crates.io/equivalent/1.0.3 \
+    crate://crates.io/errno/0.3.15 \
     crate://crates.io/exitcode/1.1.2 \
     crate://crates.io/fastrand/2.5.0 \
-    crate://crates.io/fixedbitset/0.5.7 \
-    crate://crates.io/flate2/1.1.10 \
+    crate://crates.io/fixedbitset/0.5.9 \
+    crate://crates.io/flate2/1.1.11 \
     crate://crates.io/foldhash/0.2.0 \
     crate://crates.io/fragile/2.1.0 \
     crate://crates.io/futures-core/0.3.34 \
     crate://crates.io/futures-task/0.3.34 \
     crate://crates.io/futures-util/0.3.34 \
     crate://crates.io/getrandom/0.3.4 \
-    crate://crates.io/getrandom/0.4.3 \
+    crate://crates.io/getrandom/0.4.4 \
     crate://crates.io/glob/0.3.4 \
-    crate://crates.io/hashbrown/0.16.1 \
-    crate://crates.io/hashbrown/0.17.1 \
+    crate://crates.io/hashbrown/0.17.2 \
     crate://crates.io/heck/0.5.0 \
     crate://crates.io/hermit-abi/0.3.9 \
     crate://crates.io/hermit-abi/0.5.3 \
     crate://crates.io/ident_case/1.0.1 \
     crate://crates.io/indicatif/0.18.6 \
-    crate://crates.io/indoc/2.0.7 \
-    crate://crates.io/instability/0.3.13 \
+    crate://crates.io/indoc/2.0.8 \
+    crate://crates.io/instability/0.3.14 \
     crate://crates.io/io-lifetimes/1.0.11 \
-    crate://crates.io/io-uring/0.7.15 \
+    crate://crates.io/io-uring/0.7.17 \
     crate://crates.io/iovec/0.1.4 \
     crate://crates.io/is_terminal_polyfill/1.70.2 \
     crate://crates.io/itertools/0.13.0 \
     crate://crates.io/itertools/0.14.0 \
-    crate://crates.io/itoa/1.0.18 \
-    crate://crates.io/jiff/0.2.37 \
-    crate://crates.io/jiff-core/0.1.1 \
-    crate://crates.io/jiff-static/0.2.37 \
-    crate://crates.io/js-sys/0.3.105 \
-    crate://crates.io/kasuari/0.4.12 \
-    crate://crates.io/libc/0.2.189 \
+    crate://crates.io/itoa/1.0.19 \
+    crate://crates.io/jiff/1.1.1 \
+    crate://crates.io/jiff-core/1.1.1 \
+    crate://crates.io/jiff-static/1.1.1 \
+    crate://crates.io/js-sys/0.3.107 \
+    crate://crates.io/kasuari/0.4.13 \
+    crate://crates.io/libc/0.2.191 \
     crate://crates.io/libloading/0.8.9 \
     crate://crates.io/libm/0.2.16 \
     crate://crates.io/libudev-sys/0.1.4 \
     crate://crates.io/line-clipping/0.3.8 \
     crate://crates.io/linux-raw-sys/0.12.1 \
-    crate://crates.io/log/0.4.34 \
-    crate://crates.io/lru/0.18.4 \
-    crate://crates.io/memchr/2.8.3 \
+    crate://crates.io/log/0.4.35 \
+    crate://crates.io/lru/0.18.5 \
+    crate://crates.io/memchr/2.8.4 \
     crate://crates.io/minimal-lexical/0.2.1 \
     crate://crates.io/miniz_oxide/0.9.1 \
     crate://crates.io/mockall/0.13.1 \
     crate://crates.io/mockall_derive/0.13.1 \
-    crate://crates.io/nix/0.31.3 \
+    crate://crates.io/nix/0.31.4 \
     crate://crates.io/nom/7.1.3 \
     crate://crates.io/nom/8.0.0 \
     crate://crates.io/num-conv/0.2.2 \
     crate://crates.io/num-derive/0.4.2 \
     crate://crates.io/num-traits/0.2.19 \
     crate://crates.io/num_cpus/1.17.0 \
-    crate://crates.io/num_threads/0.1.7 \
+    crate://crates.io/num_threads/0.1.8 \
     crate://crates.io/numtoa/0.2.4 \
     crate://crates.io/once_cell/1.21.4 \
     crate://crates.io/once_cell_polyfill/1.70.2 \
-    crate://crates.io/os_pipe/1.2.3 \
+    crate://crates.io/os_pipe/1.2.4 \
     crate://crates.io/palette/0.7.7 \
     crate://crates.io/palette_derive/0.7.7 \
     crate://crates.io/palette_math/0.7.7 \
-    crate://crates.io/pin-project-lite/0.2.17 \
+    crate://crates.io/pin-project-lite/0.2.19 \
     crate://crates.io/pkg-config/0.3.34 \
     crate://crates.io/portable-atomic/1.15.0 \
     crate://crates.io/portable-atomic-util/0.2.8 \
-    crate://crates.io/powerfmt/0.2.0 \
+    crate://crates.io/powerfmt/0.2.1 \
     crate://crates.io/ppv-lite86/0.2.21 \
     crate://crates.io/predicates/3.1.4 \
     crate://crates.io/predicates-core/1.0.10 \
     crate://crates.io/predicates-tree/1.0.13 \
     crate://crates.io/prettyplease/0.2.37 \
     crate://crates.io/proc-macro2/1.0.107 \
-    crate://crates.io/quick-xml/0.38.4 \
+    crate://crates.io/quick-xml/0.42.0 \
     crate://crates.io/quickcheck/1.1.0 \
     crate://crates.io/quickcheck_macros/1.2.0 \
     crate://crates.io/quote/1.0.47 \
     crate://crates.io/r-efi/5.3.0 \
-    crate://crates.io/r-efi/6.0.0 \
+    crate://crates.io/r-efi/7.2.0 \
     crate://crates.io/rand/0.9.5 \
-    crate://crates.io/rand/0.10.2 \
+    crate://crates.io/rand/0.10.5 \
     crate://crates.io/rand_chacha/0.9.0 \
     crate://crates.io/rand_core/0.9.5 \
     crate://crates.io/rand_core/0.10.1 \
-    crate://crates.io/rangemap/1.8.0 \
+    crate://crates.io/rangemap/1.9.0 \
     crate://crates.io/ratatui/0.30.2 \
     crate://crates.io/ratatui-core/0.1.2 \
     crate://crates.io/ratatui-termion/0.1.2 \
     crate://crates.io/ratatui-widgets/0.3.2 \
-    crate://crates.io/regex/1.13.1 \
-    crate://crates.io/regex-automata/0.4.18 \
-    crate://crates.io/regex-syntax/0.8.11 \
-    crate://crates.io/retry/2.2.0 \
+    crate://crates.io/regex/1.13.2 \
+    crate://crates.io/regex-automata/0.4.19 \
+    crate://crates.io/regex-syntax/0.8.12 \
+    crate://crates.io/retry/2.3.0 \
     crate://crates.io/roaring/0.11.5 \
-    crate://crates.io/rustc-hash/2.1.3 \
+    crate://crates.io/rustc-hash/2.1.4 \
     crate://crates.io/rustc_version/0.4.1 \
-    crate://crates.io/rustix/1.1.5 \
+    crate://crates.io/rustix/1.1.6 \
     crate://crates.io/rustversion/1.0.23 \
     crate://crates.io/ryu/1.0.23 \
     crate://crates.io/semver/1.0.28 \
-    crate://crates.io/serde/1.0.229 \
-    crate://crates.io/serde_core/1.0.229 \
-    crate://crates.io/serde_derive/1.0.229 \
+    crate://crates.io/serde/1.0.230 \
+    crate://crates.io/serde_core/1.0.230 \
+    crate://crates.io/serde_derive/1.0.230 \
     crate://crates.io/shared_child/1.1.2 \
     crate://crates.io/shared_thread/0.2.1 \
     crate://crates.io/shlex/1.3.0 \
     crate://crates.io/sigchld/0.2.5 \
-    crate://crates.io/signal-hook/0.4.4 \
-    crate://crates.io/signal-hook-registry/1.4.8 \
+    crate://crates.io/signal-hook/0.4.6 \
+    crate://crates.io/signal-hook-registry/1.4.9 \
     crate://crates.io/simd-adler32/0.3.10 \
     crate://crates.io/slab/0.4.12 \
     crate://crates.io/static_assertions/1.1.0 \
@@ -169,30 +164,32 @@ SRC_URI += " \
     crate://crates.io/strum/0.28.0 \
     crate://crates.io/strum_macros/0.28.0 \
     crate://crates.io/syn/2.0.119 \
-    crate://crates.io/syn/3.0.6 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/termion/4.0.6 \
     crate://crates.io/termtree/0.5.1 \
-    crate://crates.io/thiserror/2.0.20 \
-    crate://crates.io/thiserror-impl/2.0.20 \
+    crate://crates.io/thiserror/2.0.21 \
+    crate://crates.io/thiserror-impl/2.0.21 \
     crate://crates.io/time/0.3.55 \
     crate://crates.io/time-core/0.1.9 \
     crate://crates.io/udev/0.9.3 \
-    crate://crates.io/unicode-ident/1.0.26 \
-    crate://crates.io/unicode-segmentation/1.13.3 \
+    crate://crates.io/unicode-ident/1.0.27 \
+    crate://crates.io/unicode-segmentation/1.14.0 \
     crate://crates.io/unicode-truncate/2.0.1 \
-    crate://crates.io/unicode-width/0.2.2 \
+    crate://crates.io/unicode-width/0.2.3 \
     crate://crates.io/unit-prefix/0.5.2 \
     crate://crates.io/utf8parse/0.2.2 \
     crate://crates.io/wasip2/1.0.4+wasi-0.2.12 \
-    crate://crates.io/wasm-bindgen/0.2.128 \
-    crate://crates.io/wasm-bindgen-macro/0.2.128 \
-    crate://crates.io/wasm-bindgen-macro-support/0.2.128 \
-    crate://crates.io/wasm-bindgen-shared/0.2.128 \
+    crate://crates.io/wasm-bindgen/0.2.130 \
+    crate://crates.io/wasm-bindgen-macro/0.2.130 \
+    crate://crates.io/wasm-bindgen-macro-support/0.2.130 \
+    crate://crates.io/wasm-bindgen-shared/0.2.130 \
     crate://crates.io/web-time/1.1.0 \
     crate://crates.io/windows-link/0.2.1 \
+    crate://crates.io/windows-link/0.101.0 \
     crate://crates.io/windows-sys/0.48.0 \
     crate://crates.io/windows-sys/0.61.2 \
+    crate://crates.io/windows-sys/0.101.0 \
     crate://crates.io/windows-targets/0.48.5 \
     crate://crates.io/windows_aarch64_gnullvm/0.48.5 \
     crate://crates.io/windows_aarch64_msvc/0.48.5 \
@@ -202,171 +199,166 @@ SRC_URI += " \
     crate://crates.io/windows_x86_64_gnullvm/0.48.5 \
     crate://crates.io/windows_x86_64_msvc/0.48.5 \
     crate://crates.io/wit-bindgen/0.57.1 \
-    crate://crates.io/zerocopy/0.8.57 \
-    crate://crates.io/zerocopy-derive/0.8.57 \
-    crate://crates.io/zlib-rs/0.6.8 \
+    crate://crates.io/zerocopy/0.8.66 \
+    crate://crates.io/zerocopy-derive/0.8.66 \
+    crate://crates.io/zlib-rs/0.6.9 \
 "
 
 SRC_URI[adler2-2.0.1.sha256sum] = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
 SRC_URI[aho-corasick-1.1.5.sha256sum] = "c982642fa9e8606056828ee9a8505737230110bb1099153c79efe865c59d12ba"
-SRC_URI[allocator-api2-0.2.21.sha256sum] = "683d7910e743518b0e34f1186f92494becacb047c7b6bf616c96772180fef923"
-SRC_URI[anstream-1.0.0.sha256sum] = "824a212faf96e9acacdbd09febd34438f8f711fb84e09a8916013cd7815ca28d"
-SRC_URI[anstyle-1.0.14.sha256sum] = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
-SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
-SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
-SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
-SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
+SRC_URI[allocator-api2-0.2.22.sha256sum] = "57b212daf2e827b1ccdd778b7eb48ba433e58cb0e4f27b43cd6b7a608425a014"
+SRC_URI[anstream-1.0.1.sha256sum] = "85c097ce94629611e0a15ef1078a2fe2ce3b4a0f4b44708e85eeb09dd5f188eb"
+SRC_URI[anstyle-1.0.15.sha256sum] = "6c7a9e344b352bef7873e51ff425c2f90d5aa2a252db2b84289c93ff30beb3d7"
+SRC_URI[anstyle-parse-1.0.1.sha256sum] = "a0571a23d2188b4aae7adc1df454cc81d6232cf37674fa717ac119f6c74d0dc1"
+SRC_URI[anstyle-query-1.1.6.sha256sum] = "76a5cf9d05ffa9c878c447b33b069605e890ebcd36d2761f86367873c2ecaa7f"
+SRC_URI[anstyle-wincon-3.0.12.sha256sum] = "2c2d00c1b2d84cef823d89d4da02ad8ff1e76c969e029da990b40f16dc834221"
+SRC_URI[anyhow-1.0.105.sha256sum] = "2cb931c189b85683d69a5cfad41d4d418671e1ac413dd209f3f2fc31e3cfd902"
 SRC_URI[approx-0.5.1.sha256sum] = "cab112f0a86d568ea0e627cc1d6be74a1e9cd55214684db5561995f6dad897c6"
-SRC_URI[autocfg-1.5.1.sha256sum] = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
+SRC_URI[autocfg-1.5.2.sha256sum] = "107d767ae7f210ff0fc54d5c3a5b82d419af40bac5d038cc0a8a85c1c9720d0c"
 SRC_URI[base64-0.22.1.sha256sum] = "72b3254f16251a8381aa12e40e3c4d2f0199f8c6508fbecb9d91f575e0fbb8c6"
 SRC_URI[bindgen-0.72.1.sha256sum] = "993776b509cfb49c750f11b8f07a46fa23e0a1386ffc01fb1e7d343efc387895"
-SRC_URI[bitflags-1.3.2.sha256sum] = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
 SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
-SRC_URI[bumpalo-3.20.3.sha256sum] = "72f5acc6cb2ba439de613abc23857ec3d78374d8ed5ac84e9d11336e87da8649"
+SRC_URI[bumpalo-3.20.4.sha256sum] = "87a0cf66fd1eb2fb7b822cb78370d82303750809bc6ba855f3f58e517d3238db"
 SRC_URI[by_address-1.2.1.sha256sum] = "64fa3c856b712db6612c019f14756e64e4bcea13337a6b33b696333a9eaa2d06"
 SRC_URI[bytemuck-1.25.2.sha256sum] = "95832e849adfb21180ccb6826a99da14e5d266ae5c2e668e1602cf234f153797"
-SRC_URI[byteorder-1.5.0.sha256sum] = "1fd0f2584146f6f2ef48085050886acf353beff7305ebd1ae69500e27c67f64b"
+SRC_URI[byteorder-1.5.1.sha256sum] = "34fb07aac3b9f547c7af8dc897dfe73c10847b6c71130c364bdd7891d979c816"
 SRC_URI[castaway-0.2.4.sha256sum] = "dec551ab6e7578819132c713a93c022a05d60159dc86e7a7050223577484c55a"
 SRC_URI[cexpr-0.6.0.sha256sum] = "6fac387a98bb7c37292057cffc56d62ecb629900026402633ae9160df93a8766"
 SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
 SRC_URI[cfg_aliases-0.2.2.sha256sum] = "f079e83a288787bcd14a6aea84cee5c87a67c5a3e660c30f557a3d24761b3527"
 SRC_URI[chacha20-0.10.2.sha256sum] = "65c35e4b699c7e15ccbe7ee35c005e4fc0a278d22238a2857e6ce2dadeda1b06"
 SRC_URI[clang-sys-1.9.1.sha256sum] = "157a8ba7b480713b56f4c09fd13fc3e0a22a5dfab8097ba61cbc5feef950788a"
-SRC_URI[clap-4.6.7.sha256sum] = "aa8876b300ab35ba921adea3dfd70157a46249b33f95c9084ae5709785478946"
-SRC_URI[clap_builder-4.6.7.sha256sum] = "ec0797fb7aeb1406c84efac526901f7ec3ead2124f946b494e72879d4b54704d"
-SRC_URI[clap_lex-1.1.1.sha256sum] = "1c133bc6a41be0d194c306b5506d15e6feeea7b1d6604bd3f8310dfb2ca96486"
-SRC_URI[colorchoice-1.0.5.sha256sum] = "1d07550c9036bf2ae0c684c4297d503f838287c83c53686d05370d0e139ae570"
+SRC_URI[clap-4.6.10.sha256sum] = "50066ca966813ca8957ee15361752f19424a8ff620dbe9c8993d9f99d99b04b3"
+SRC_URI[clap_builder-4.6.10.sha256sum] = "a0ed97c96ef4efb3cc84e09fa388df4463e7cc3224ec38d7b1d9e45749333590"
+SRC_URI[clap_lex-1.1.2.sha256sum] = "e0921b3876b3a1df8a1c9f912e7f94342458022c2e84288015893d83c4d62a79"
+SRC_URI[colorchoice-1.0.6.sha256sum] = "8f7f11958434c85b6efac08f8299dc08bd263184ce080232e2168940cda4368e"
 SRC_URI[compact_str-0.9.1.sha256sum] = "9dfdd1c2274d9aa354115b09dc9a901d6c5576818cdf70d14cae2bdb47df00ab"
-SRC_URI[console-0.16.6.sha256sum] = "e96a4956774c13c126a8b5af4daa79384f4d826534c95a02d76afb39e2ab64e3"
-SRC_URI[cpufeatures-0.3.1.sha256sum] = "5ca28b0ae3115b884660db4118d803791fd6756b6e88f39c0f3f7859060d7566"
-SRC_URI[crc32c-0.6.8.sha256sum] = "3a47af21622d091a8f0fb295b88bc886ac74efcc613efc19f5d0b21de5c89e47"
-SRC_URI[crc32fast-1.5.2.sha256sum] = "01a7799fd6b852db0e61728dde9a204c423b44d689dbd432522543614b490e78"
+SRC_URI[console-0.16.8.sha256sum] = "dd750a4de70c5061be919fd94fc5a79d6edb134ca5c1b18e0826c8de9e4f72f3"
+SRC_URI[cpufeatures-0.3.2.sha256sum] = "792875f53bfca91efff5671af88fdc4e2522c9f2252002f23045316c3aaaba4f"
+SRC_URI[crc32c-0.6.9.sha256sum] = "7f132a176423ee852e8f0a35d43088d1850966b50745be818a88b76f64b1c6cb"
+SRC_URI[crc32fast-1.5.6.sha256sum] = "fd9ae8fcb3ea71b0b26338b4ffb13006bb175de8fd07921089a906ce7e5e6945"
 SRC_URI[darling-0.24.1.sha256sum] = "ed17f5901b6630b993ca003def43f2f8ef4014fc13b047b57aad617ff32bc2ec"
 SRC_URI[darling_core-0.24.1.sha256sum] = "6837e2cf7485aaae18f86181d2f0e9a7ed297a025e220aeabf63fdebd3a2ddff"
 SRC_URI[darling_macro-0.24.1.sha256sum] = "2ac7135c3ef02b2f7833bbeb1be5ba7f966dcde8a87c6b87f65a778d71a02785"
 SRC_URI[data-encoding-2.11.1.sha256sum] = "4583a4551df46e2792f82ceeac45e850d2e2d5debba0b91f102385cda5b11f06"
-SRC_URI[defmt-1.1.1.sha256sum] = "e2953bfe4f93bbd20cc71198842756f77d161884c99ebbabc41d80231ded88d1"
-SRC_URI[defmt-macros-1.1.1.sha256sum] = "bad9c72e7ca2137e0dc3813245a0d282fd6daad32fd800af018306a9169b5fe8"
-SRC_URI[defmt-parser-1.0.0.sha256sum] = "10d60334b3b2e7c9d91ef8150abfb6fa4c1c39ebbcf4a81c2e346aad939fee3e"
-SRC_URI[deranged-0.5.8.sha256sum] = "7cd812cc2bc1d69d4764bd80df88b4317eaef9e773c75226407d9bc0876b211c"
+SRC_URI[deranged-0.5.9.sha256sum] = "9e9de72ce2ad1f90dc62fa25f0f430ef85eb4b0d8fa0be4f30373bc40a21d28e"
 SRC_URI[devicemapper-0.34.8.sha256sum] = "6d95021344f9715868259d6b500aa0fb2a3b53c39b5c88fc45814355e53ce83a"
 SRC_URI[devicemapper-sys-0.3.3.sha256sum] = "06421aaad10b53bd5d1fe004c26efddfaaeaa4438ff52b84a0f660b3c87d63e6"
 SRC_URI[downcast-0.11.0.sha256sum] = "1435fa1053d8b2fbbe9be7e97eca7f33d37b28409959813daefc1446a14247f1"
 SRC_URI[duct-1.1.2.sha256sum] = "61b9e2a29ff01e8bb526a571ad06c10ed72aae80d5999ed204f7971f99f19974"
-SRC_URI[either-1.18.0.sha256sum] = "252afb9ae5eaa683babdc6a068b3f5726eb19e05070c731f9b2a23a7c3e8ed34"
+SRC_URI[either-1.19.0.sha256sum] = "0e9c71c2167ca323c882b99918929403426e2373ea17242ff5653e0d5e1058be"
 SRC_URI[encode_unicode-1.0.0.sha256sum] = "34aa73646ffb006b8f5147f3dc182bd4bcb190227ce861fc4a4844bf8e3cb2c0"
-SRC_URI[env_filter-2.0.0.sha256sum] = "900d271a03799a1ee8d1ca9b19893b48ca674a9284fefcfb85f05e74ed314217"
-SRC_URI[env_logger-0.11.11.sha256sum] = "de671bd27a75a797dc9ae289ba1e77276e75e2026408aab65185384e2d5cd3f6"
-SRC_URI[equivalent-1.0.2.sha256sum] = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619886d18145fea96c3ffe5c0f"
-SRC_URI[errno-0.3.14.sha256sum] = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
+SRC_URI[env_filter-2.1.0.sha256sum] = "288efae2d67fb0418d01f837feb55c7a9cdc4c5db38d3dee91324a1c7ec6fd31"
+SRC_URI[env_logger-0.11.13.sha256sum] = "75847ee931171ade8f5ed56a733d210d192a925283b9f32a7cff9d50cd82fe47"
+SRC_URI[equivalent-1.0.3.sha256sum] = "00d174d5400e5e8fd687ad1049e2f578285fa914201b1af7e8b112a4546bd826"
+SRC_URI[errno-0.3.15.sha256sum] = "e35d6e78f4cebb90e51d543db8fe41528851d6deeef6ef21ebd4bfdc1e784776"
 SRC_URI[exitcode-1.1.2.sha256sum] = "de853764b47027c2e862a995c34978ffa63c1501f2e15f987ba11bd4f9bba193"
 SRC_URI[fastrand-2.5.0.sha256sum] = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
-SRC_URI[fixedbitset-0.5.7.sha256sum] = "1d674e81391d1e1ab681a28d99df07927c6d4aa5b027d7da16ba32d1d21ecd99"
-SRC_URI[flate2-1.1.10.sha256sum] = "6e634e2e0ebac1ee034020da1ca582e17ffe4e0f5e985823721e168928136dcb"
+SRC_URI[fixedbitset-0.5.9.sha256sum] = "5905ec755cc8386d7928353e4d356d2be3e89e81e5ca01fe630a1ca4d08dc175"
+SRC_URI[flate2-1.1.11.sha256sum] = "626d4928326b646e70f65ed36fc7cf9f206bdb68a0019ee7c6b4709da4e084c4"
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
 SRC_URI[fragile-2.1.0.sha256sum] = "8878864ba14bb86e818a412bfd6f18f9eabd4ec0f008a28e8f7eb61db532fcf9"
 SRC_URI[futures-core-0.3.34.sha256sum] = "92d699e522242e69e3003b94ecc1f960f3a5e015aa7c5d7486e65ad01dd94f5e"
 SRC_URI[futures-task-0.3.34.sha256sum] = "cd417de3d1d015fc3bfd2b1ea46dfc7bab72ef86f1cc7cc9c78e728b34a6d1fd"
 SRC_URI[futures-util-0.3.34.sha256sum] = "0d50a92467f8ba5dd6e3ee5d4bd04d73ab2e4e1c44474a0674821dfce14b79bc"
 SRC_URI[getrandom-0.3.4.sha256sum] = "899def5c37c4fd7b2664648c28120ecec138e4d395b459e5ca34f9cce2dd77fd"
-SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
+SRC_URI[getrandom-0.4.4.sha256sum] = "5f75376cdd048a779756122d303fbc591883b726d51683b0d6f681990d188f3f"
 SRC_URI[glob-0.3.4.sha256sum] = "e4eba85ea1d0a966a983acd07deee566e67395d2d96b6fb39e62b5a833f1eb0b"
-SRC_URI[hashbrown-0.16.1.sha256sum] = "841d1cc9bed7f9236f321df977030373f4a4163ae1a7dbfe1a51a2c1a51d9100"
-SRC_URI[hashbrown-0.17.1.sha256sum] = "ed5909b6e89a2db4456e54cd5f673791d7eca6732202bbf2a9cc504fe2f9b84a"
+SRC_URI[hashbrown-0.17.2.sha256sum] = "735eaa21a6a5ffb2e84362faaeb90c05ba8e19797ca30428478cb6ea3a4921bc"
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
 SRC_URI[hermit-abi-0.3.9.sha256sum] = "d231dfb89cfffdbc30e7fc41579ed6066ad03abda9e567ccafae602b97ec5024"
 SRC_URI[hermit-abi-0.5.3.sha256sum] = "e17592d60ebacc7d5e169f4663c5f84f9161cc90328abcfe8456f41e4dfcb284"
 SRC_URI[ident_case-1.0.1.sha256sum] = "b9e0384b61958566e926dc50660321d12159025e767c18e043daf26b70104c39"
 SRC_URI[indicatif-0.18.6.sha256sum] = "9433806cd6b4ec1aba79c021c7e4c58fb4c3b9977c085062e611ac929998fb0c"
-SRC_URI[indoc-2.0.7.sha256sum] = "79cf5c93f93228cf8efb3ba362535fb11199ac548a09ce117c9b1adc3030d706"
-SRC_URI[instability-0.3.13.sha256sum] = "2bf84e73fa6f27f299dec58e13223cf70db80da872eb921d4f6138342a0eabc8"
+SRC_URI[indoc-2.0.8.sha256sum] = "a37b2691796cffeb8a8cd305ac66e65841559f147f4e63231d0eafa4db5384d1"
+SRC_URI[instability-0.3.14.sha256sum] = "4c3b5acc1e2fd9375041a388da33d1eb8aed5f7a8c0dd3543e3ea2805adfbe20"
 SRC_URI[io-lifetimes-1.0.11.sha256sum] = "eae7b9aee968036d54dce06cebaefd919e4472e753296daccd6d344e3e2df0c2"
-SRC_URI[io-uring-0.7.15.sha256sum] = "ed3bd0ecfbb87805f538bb7b32e5239ca0763890c623e349860ecba69469f2bb"
+SRC_URI[io-uring-0.7.17.sha256sum] = "42a8b27af47f173c8ccb750868620435d2afc8190ca314356f9dc29470274123"
 SRC_URI[iovec-0.1.4.sha256sum] = "b2b3ea6ff95e175473f8ffe6a7eb7c00d054240321b84c57051175fe3c1e075e"
 SRC_URI[is_terminal_polyfill-1.70.2.sha256sum] = "a6cb138bb79a146c1bd460005623e142ef0181e3d0219cb493e02f7d08a35695"
 SRC_URI[itertools-0.13.0.sha256sum] = "413ee7dfc52ee1a4949ceeb7dbc8a33f2d6c088194d9f922fb8318faf1f01186"
 SRC_URI[itertools-0.14.0.sha256sum] = "2b192c782037fadd9cfa75548310488aabdbf3d2da73885b31bd0abd03351285"
-SRC_URI[itoa-1.0.18.sha256sum] = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
-SRC_URI[jiff-0.2.37.sha256sum] = "0ab1baf72f08796de0260609515130699b890ac25f30e610ad894bc5856cafdb"
-SRC_URI[jiff-core-0.1.1.sha256sum] = "5e52fe76043ccecc9005d2305ebaadf7d7fc0cc89ca6baa10a94d6bc68c7128c"
-SRC_URI[jiff-static-0.2.37.sha256sum] = "378268a1116ad67ae6228701118ac9f491d78fda38a40a1f1a9e1348de6f7212"
-SRC_URI[js-sys-0.3.105.sha256sum] = "ce57d20d1ea864ce2ac172ab472d409214f4fd359f0b2a2775abdf522e2af99e"
-SRC_URI[kasuari-0.4.12.sha256sum] = "bde5057d6143cc94e861d90f591b9303d6716c6b9602309150bd068853c10899"
-SRC_URI[libc-0.2.189.sha256sum] = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+SRC_URI[itoa-1.0.19.sha256sum] = "3bd1574e617a9a6c1f8f8181bd7e841e1f20e4277607ef28945765188d6284d4"
+SRC_URI[jiff-1.1.1.sha256sum] = "9d5393684dfd5427b4d4082e58d89fcbf1d7ed781ccb099fa4abd2274a77c2ec"
+SRC_URI[jiff-core-1.1.1.sha256sum] = "b1f918f02a7e79250969f68b51dd20caaf737427f9d48d66067690338cbce62c"
+SRC_URI[jiff-static-1.1.1.sha256sum] = "b59343d353d716f83000dd6cb7aad197cdb44001e4ada78d71f93d4e57bb851b"
+SRC_URI[js-sys-0.3.107.sha256sum] = "8dc09d2154098bbf4ef54eab6b117a3c24cbbffe94046b16ee6d6d4510584d3a"
+SRC_URI[kasuari-0.4.13.sha256sum] = "72f14c90e40a6133f4805b83542a7ed7364f56070b447f56e7f4e90297122209"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[libloading-0.8.9.sha256sum] = "d7c4b02199fee7c5d21a5ae7d8cfa79a6ef5bb2fc834d6e9058e89c825efdc55"
 SRC_URI[libm-0.2.16.sha256sum] = "b6d2cec3eae94f9f509c767b45932f1ada8350c4bdb85af2fcab4a3c14807981"
 SRC_URI[libudev-sys-0.1.4.sha256sum] = "3c8469b4a23b962c1396b9b451dda50ef5b283e8dd309d69033475fa9b334324"
 SRC_URI[line-clipping-0.3.8.sha256sum] = "e752191d037c44ad111a8caa762921926658402f01cc1253f7bef2020ece4f5e"
 SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
-SRC_URI[log-0.4.34.sha256sum] = "f9f8bd3e56ce4dfc153cf470fffbfa98c7620958b312ca5c3a4b8d5181fd13c6"
-SRC_URI[lru-0.18.4.sha256sum] = "ff9840bcc50b71349309900da0ce7279aa336ae71d73250b07998932c7d97c25"
-SRC_URI[memchr-2.8.3.sha256sum] = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
+SRC_URI[log-0.4.35.sha256sum] = "5d15f86d12da44cd8d4ec3c73984537eb7f4cadcb9776a575a0a8a05ca11005c"
+SRC_URI[lru-0.18.5.sha256sum] = "ef9ac18847474e638e3702b76c65d4eb93428471a74778ef0f1be711717f89b5"
+SRC_URI[memchr-2.8.4.sha256sum] = "4566d79b1fa17cb1520b5ec00f8d8865b2121b8e2e27a6ebbac504f45d86eb36"
 SRC_URI[minimal-lexical-0.2.1.sha256sum] = "68354c5c6bd36d73ff3feceb05efa59b6acb7626617f4962be322a825e61f79a"
 SRC_URI[miniz_oxide-0.9.1.sha256sum] = "b63fbc4a50860e98e7b2aa7804ded1db5cbc3aff9193adaff57a6931bf7c4b4c"
 SRC_URI[mockall-0.13.1.sha256sum] = "39a6bfcc6c8c7eed5ee98b9c3e33adc726054389233e201c95dab2d41a3839d2"
 SRC_URI[mockall_derive-0.13.1.sha256sum] = "25ca3004c2efe9011bd4e461bd8256445052b9615405b4f7ea43fc8ca5c20898"
-SRC_URI[nix-0.31.3.sha256sum] = "cf20d2fde8ff38632c426f1165ed7436270b44f199fc55284c38276f9db47c3d"
+SRC_URI[nix-0.31.4.sha256sum] = "2bc81ce8148d3b4f3274da811f11cdd824ae661ee4ef732cdb229825cf5be7f7"
 SRC_URI[nom-7.1.3.sha256sum] = "d273983c5a657a70a3e8f2a01329822f3b8c8172b73826411a55751e404a0a4a"
 SRC_URI[nom-8.0.0.sha256sum] = "df9761775871bdef83bee530e60050f7e54b1105350d6884eb0fb4f46c2f9405"
 SRC_URI[num-conv-0.2.2.sha256sum] = "521739c6d2bac4aa25192232afe6841231376b2b26d4d9fae5ecf8ca5772e441"
 SRC_URI[num-derive-0.4.2.sha256sum] = "ed3955f1a9c7c0c15e092f9c887db08b1fc683305fdf6eb6684f22555355e202"
 SRC_URI[num-traits-0.2.19.sha256sum] = "071dfc062690e90b734c0b2273ce72ad0ffa95f0c74596bc250dcfd960262841"
 SRC_URI[num_cpus-1.17.0.sha256sum] = "91df4bbde75afed763b708b7eee1e8e7651e02d97f6d5dd763e89367e957b23b"
-SRC_URI[num_threads-0.1.7.sha256sum] = "5c7398b9c8b70908f6371f47ed36737907c87c52af34c268fed0bf0ceb92ead9"
+SRC_URI[num_threads-0.1.8.sha256sum] = "cabcc654086861f9e1bc5115258de62ef92c79b20f4615a1b0cc57c4e82027d4"
 SRC_URI[numtoa-0.2.4.sha256sum] = "6aa2c4e539b869820a2b82e1aef6ff40aa85e65decdd5185e83fb4b1249cd00f"
 SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
 SRC_URI[once_cell_polyfill-1.70.2.sha256sum] = "384b8ab6d37215f3c5301a95a4accb5d64aa607f1fcb26a11b5303878451b4fe"
-SRC_URI[os_pipe-1.2.3.sha256sum] = "7d8fae84b431384b68627d0f9b3b1245fcf9f46f6c0e3dc902e9dce64edd1967"
+SRC_URI[os_pipe-1.2.4.sha256sum] = "54a351c59c9045dfd196da7bc84279dbe6d891c2fc0bb19b988de169dd60f1c9"
 SRC_URI[palette-0.7.7.sha256sum] = "ddeed8580d347d2abf3dcf06a5f0b3dc020258338526b277847cd4248a70fc64"
 SRC_URI[palette_derive-0.7.7.sha256sum] = "88537020289b719d81be994ccf1bbf4990f477e2f69ee52fe3e45f43a02e56be"
 SRC_URI[palette_math-0.7.7.sha256sum] = "6e6eb142958d64335fb0e345c5b9ead2ecd6fc438c307e9d7d3c4fd428dbaf12"
-SRC_URI[pin-project-lite-0.2.17.sha256sum] = "a89322df9ebe1c1578d689c92318e070967d1042b512afbe49518723f4e6d5cd"
+SRC_URI[pin-project-lite-0.2.19.sha256sum] = "f120c8d5021b34abd2f2ffd7ee96687cbcd6c54a3e68d86b6169f4a5cd480ffe"
 SRC_URI[pkg-config-0.3.34.sha256sum] = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
 SRC_URI[portable-atomic-1.15.0.sha256sum] = "05c8b63e8d9609db387f0324918f81d68fe27748f084ef092fb35954d0539a85"
 SRC_URI[portable-atomic-util-0.2.8.sha256sum] = "10ab3eb7f3becc3a1cbc4f2c6f20267996cfc1a6467a873763411b136a122715"
-SRC_URI[powerfmt-0.2.0.sha256sum] = "439ee305def115ba05938db6eb1644ff94165c5ab5e9420d1c1bcedbba909391"
+SRC_URI[powerfmt-0.2.1.sha256sum] = "4a6394b9e965e73d0a289ee54f589087e2c676aedf60885baf52c76b771e4958"
 SRC_URI[ppv-lite86-0.2.21.sha256sum] = "85eae3c4ed2f50dcfe72643da4befc30deadb458a9b590d720cde2f2b1e97da9"
 SRC_URI[predicates-3.1.4.sha256sum] = "ada8f2932f28a27ee7b70dd6c1c39ea0675c55a36879ab92f3a715eaa1e63cfe"
 SRC_URI[predicates-core-1.0.10.sha256sum] = "cad38746f3166b4031b1a0d39ad9f954dd291e7854fcc0eed52ee41a0b50d144"
 SRC_URI[predicates-tree-1.0.13.sha256sum] = "d0de1b847b39c8131db0467e9df1ff60e6d0562ab8e9a16e568ad0fdb372e2f2"
 SRC_URI[prettyplease-0.2.37.sha256sum] = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
-SRC_URI[quick-xml-0.38.4.sha256sum] = "b66c2058c55a409d601666cffe35f04333cf1013010882cec174a7467cd4e21c"
+SRC_URI[quick-xml-0.42.0.sha256sum] = "41b1177fdf999d2321d3fb46ff47159d9c1fb9ad66a4879f8c50a0b504615e9b"
 SRC_URI[quickcheck-1.1.0.sha256sum] = "95c589f335db0f6aaa168a7cd27b1fc6920f5e1470c804f814d9cd6e62a0f70b"
 SRC_URI[quickcheck_macros-1.2.0.sha256sum] = "a9a28b8493dd664c8b171dd944da82d933f7d456b829bfb236738e1fe06c5ba4"
 SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
 SRC_URI[r-efi-5.3.0.sha256sum] = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
-SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
+SRC_URI[r-efi-7.2.0.sha256sum] = "985ede7b27e96936c369ba18787c9178af0ef38d130792fc88e936242a7071c4"
 SRC_URI[rand-0.9.5.sha256sum] = "b9ef1d0d795eb7d84685bca4f72f3649f064e6641543d3a8c415898726a57b41"
-SRC_URI[rand-0.10.2.sha256sum] = "c7f5fa3a058cd35567ef9bfa5e75732bee0f9e4c55fa90477bef2dfcdbc4be80"
+SRC_URI[rand-0.10.5.sha256sum] = "c3c39e495a89562f371647a166266ac5e2e5e1734a9961edbf41222eab2697d7"
 SRC_URI[rand_chacha-0.9.0.sha256sum] = "d3022b5f1df60f26e1ffddd6c66e8aa15de382ae63b3a0c1bfc0e4d3e3f325cb"
 SRC_URI[rand_core-0.9.5.sha256sum] = "76afc826de14238e6e8c374ddcc1fa19e374fd8dd986b0d2af0d02377261d83c"
 SRC_URI[rand_core-0.10.1.sha256sum] = "63b8176103e19a2643978565ca18b50549f6101881c443590420e4dc998a3c69"
-SRC_URI[rangemap-1.8.0.sha256sum] = "a611d15b50743feb4c76b7d03edcb0e64f399c26961e4efe6975bc398be6aa3d"
+SRC_URI[rangemap-1.9.0.sha256sum] = "f2d43a8c8c74056248124068fde0df374d1ddf9039e747d190f01c36faeaab08"
 SRC_URI[ratatui-0.30.2.sha256sum] = "3274ba0a2c5e1bcad2a2005d20f4dc59dad26b2eb0940fb094500dba4099d57d"
 SRC_URI[ratatui-core-0.1.2.sha256sum] = "cbb175c433c8e28a809d1f5773a2ae96e68c0ce40db865cbab1020bf33ae479c"
 SRC_URI[ratatui-termion-0.1.2.sha256sum] = "87c732202fa5a71a9da0991013f0853e53f87048f45198e3a1ca3ee722accc2f"
 SRC_URI[ratatui-widgets-0.3.2.sha256sum] = "66e3d19bcc9130ca376277d93b60767ff121ace3be06f5f95f81dd68956407d1"
-SRC_URI[regex-1.13.1.sha256sum] = "f020237b6c8eed93db2e2cb53c00c60a8e1bc73da7d073199a1180401450218d"
-SRC_URI[regex-automata-0.4.18.sha256sum] = "ad8553b9b26413251cbf30e620595c7a41b3887f03da04579c0e6b0d6a06b4b2"
-SRC_URI[regex-syntax-0.8.11.sha256sum] = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
-SRC_URI[retry-2.2.0.sha256sum] = "1cab9bd343c737660e523ee69f788018f3db686d537d2fd0f99c9f747c1bda4f"
+SRC_URI[regex-1.13.2.sha256sum] = "9807af0e638c12e753aa1b4e601791bf2a8f71274023c8bbeec12fc149950857"
+SRC_URI[regex-automata-0.4.19.sha256sum] = "41d60ef07df457506a0a1a2073112eb4aae5733dbd2813c3da77d1b0fd441158"
+SRC_URI[regex-syntax-0.8.12.sha256sum] = "d902046e6a28a1e4c3cab97258a0ce11e994903f01c2d97a9447a0b3df85f4f6"
+SRC_URI[retry-2.3.0.sha256sum] = "6dd400c4eba9cb4ba35c5193c527b6fcac9111018e2f99e69773e82e06e79ee8"
 SRC_URI[roaring-0.11.5.sha256sum] = "18bd8a37d17a58532776dcdf6041ce64929adca78e8489d5cacbafe99229d3e1"
-SRC_URI[rustc-hash-2.1.3.sha256sum] = "6b1e7f9a428571be2dc5bc0505c13fb6bf936822b894ec87abf8a08a4e51742d"
+SRC_URI[rustc-hash-2.1.4.sha256sum] = "ca420ddf5554e546a707e0ecb8bd311d505ee00b40982a7064b8bdc48aa59336"
 SRC_URI[rustc_version-0.4.1.sha256sum] = "cfcb3a22ef46e85b45de6ee7e79d063319ebb6594faafcf1c225ea92ab6e9b92"
-SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
+SRC_URI[rustix-1.1.6.sha256sum] = "e5e76742e5294153d4dde1207dbec5bdd81eef6fabdc0d2118babadabfd858aa"
 SRC_URI[rustversion-1.0.23.sha256sum] = "cf54715a573b99ac80df0bc206da022bcd442c974952c7b9720069370852e21f"
 SRC_URI[ryu-1.0.23.sha256sum] = "9774ba4a74de5f7b1c1451ed6cd5285a32eddb5cccb8cc655a4e50009e06477f"
 SRC_URI[semver-1.0.28.sha256sum] = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
-SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
-SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
-SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
+SRC_URI[serde-1.0.230.sha256sum] = "8437a8b4601ee770ce0c773480d21c760ee62f8fd64acfa662c4ab70a984f7a9"
+SRC_URI[serde_core-1.0.230.sha256sum] = "10d1b8f4d9b0d838d1d99669695e4f1624eee663c864b8082bf19e9ee97d9d28"
+SRC_URI[serde_derive-1.0.230.sha256sum] = "b0ae7ca74a3d1f19b1f0505dd53c9be96d8f4b54175516764124da7422cfb85e"
 SRC_URI[shared_child-1.1.2.sha256sum] = "607549934f6cc26b89cfecfdc46fa90f1e5d1536a68349b0c3a4f9d1c0d37959"
 SRC_URI[shared_thread-0.2.1.sha256sum] = "de1c6cdf07f3a4b1900680728ac1a12f72aa6424f37138f9253116461576e00f"
 SRC_URI[shlex-1.3.0.sha256sum] = "0fda2ff0d084019ba4d7c6f371c95d8fd75ce3524c3cb8fb653a3023f6323e64"
 SRC_URI[sigchld-0.2.5.sha256sum] = "24f2b37f04360cd465089b87a9c3869c08220a2f3458463f0adf8badf5e77f2c"
-SRC_URI[signal-hook-0.4.4.sha256sum] = "b2a0c28ca5908dbdbcd52e6fdaa00358ab88637f8ab33e1f188dd510eb44b53d"
-SRC_URI[signal-hook-registry-1.4.8.sha256sum] = "c4db69cba1110affc0e9f7bcd48bbf87b3f4fc7c61fc9155afd4c469eb3d6c1b"
+SRC_URI[signal-hook-0.4.6.sha256sum] = "49f7447afd772ca79ad17ae0a3972a6b0df0cb4b80990fd82707593e9e012a74"
+SRC_URI[signal-hook-registry-1.4.9.sha256sum] = "e8688983a5d291cd2220e0f2823aa7b29a2c221ae7066b5815408ea3a3808a34"
 SRC_URI[simd-adler32-0.3.10.sha256sum] = "3a219298ac11a56ea9a6d2120044824d6f01aeb034955e7af7bc16858527deea"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
 SRC_URI[static_assertions-1.1.0.sha256sum] = "a2eb9349b6444b326872e140eb1cf5e7c522154d69e7a0ffb0fb81c06b37543f"
@@ -374,30 +366,32 @@ SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70
 SRC_URI[strum-0.28.0.sha256sum] = "9628de9b8791db39ceda2b119bbe13134770b56c138ec1d3af810d045c04f9bd"
 SRC_URI[strum_macros-0.28.0.sha256sum] = "ab85eea0270ee17587ed4156089e10b9e6880ee688791d45a905f5b1ca36f664"
 SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
-SRC_URI[syn-3.0.6.sha256sum] = "8593e8e72159ed2257d083c7a454a85cbf854f37a0966d8d483aff8c8a3ebcee"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[termion-4.0.6.sha256sum] = "f44138a9ae08f0f502f24104d82517ef4da7330c35acd638f1f29d3cd5475ecb"
 SRC_URI[termtree-0.5.1.sha256sum] = "8f50febec83f5ee1df3015341d8bd429f2d1cc62bcba7ea2076759d315084683"
-SRC_URI[thiserror-2.0.20.sha256sum] = "ec86235f5fcc2a73650310756d2ac5b138a5780bbbdfae3eeccec992c435ba4f"
-SRC_URI[thiserror-impl-2.0.20.sha256sum] = "bc04cd3e1236dd4a98afca4569f2deb3f120e5422a4023be2cb683f8486292af"
+SRC_URI[thiserror-2.0.21.sha256sum] = "09e52cb86a36cede5cb101bf8908837b3e4c6e5e59fe7fd85c23fb56200d189e"
+SRC_URI[thiserror-impl-2.0.21.sha256sum] = "fe5197923287db20a58125f0bc85c062f7f2c892de97b18c356f9efb14b28524"
 SRC_URI[time-0.3.55.sha256sum] = "cdb87b95ec50ddfa440816d227a17b2ccbdda963a316a727fda0fc4334f7d134"
 SRC_URI[time-core-0.1.9.sha256sum] = "9e1c906769ad99c88eaa54e728060edef082f8e358ff32030cb7c7d315e81109"
 SRC_URI[udev-0.9.3.sha256sum] = "af4e37e9ea4401fc841ff54b9ddfc9be1079b1e89434c1a6a865dd68980f7e9f"
-SRC_URI[unicode-ident-1.0.26.sha256sum] = "d245f478577f809a851594d02313b640fb437e0bb33866753cff937863096954"
-SRC_URI[unicode-segmentation-1.13.3.sha256sum] = "c6f5d3c3b1bf09027a88a6bc961fc00497d651009560b5463668dc81b0fa87a8"
+SRC_URI[unicode-ident-1.0.27.sha256sum] = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
+SRC_URI[unicode-segmentation-1.14.0.sha256sum] = "8d309bcbf7a8c8c9b320728bfe9b8c49c0f177e26fd5bff47528db4cb7df8ddc"
 SRC_URI[unicode-truncate-2.0.1.sha256sum] = "16b380a1238663e5f8a691f9039c73e1cdae598a30e9855f541d29b08b53e9a5"
-SRC_URI[unicode-width-0.2.2.sha256sum] = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
+SRC_URI[unicode-width-0.2.3.sha256sum] = "ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557"
 SRC_URI[unit-prefix-0.5.2.sha256sum] = "81e544489bf3d8ef66c953931f56617f423cd4b5494be343d9b9d3dda037b9a3"
 SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
 SRC_URI[wasip2-1.0.4+wasi-0.2.12.sha256sum] = "b67efb37e106e55ce722a510d6b5f9c17f083e5fc79afc2badeb12cc313d9487"
-SRC_URI[wasm-bindgen-0.2.128.sha256sum] = "aecb87a33d3b0c5e3b7aa46336eaf486cffafbd281b195e4c8b80d50df2351bf"
-SRC_URI[wasm-bindgen-macro-0.2.128.sha256sum] = "a690d511e3c1a8b3a55e33511e3c2c00c78415cd23650f32b808627f5696b9ed"
-SRC_URI[wasm-bindgen-macro-support-0.2.128.sha256sum] = "411e4887f0071ef2d2164a9d5fdf2d20efbef78fccd3a78b0c10a1dc5295e48a"
-SRC_URI[wasm-bindgen-shared-0.2.128.sha256sum] = "81941cd78d0c92026c33e5e01312845a4cb1e9af3407f9134b100dd03144103e"
+SRC_URI[wasm-bindgen-0.2.130.sha256sum] = "a0181c14ddd6c7b8b0b0132a5f1ea2f32be0d893cd3ea97b6e3b28886b8a3d1c"
+SRC_URI[wasm-bindgen-macro-0.2.130.sha256sum] = "6e931a02a39abdbf66966fc35902b5ed58344750a70885bed4ebb3d8eaf28ed9"
+SRC_URI[wasm-bindgen-macro-support-0.2.130.sha256sum] = "2ca4b54280e455bd831e33a6b8e734baf432fe63fbc35c42ac14ce67a043a53a"
+SRC_URI[wasm-bindgen-shared-0.2.130.sha256sum] = "3b1f9c3798725016c6ee5f2f57869ec0831e8bbc0ab0310a86e787e97f41389e"
 SRC_URI[web-time-1.1.0.sha256sum] = "5a6580f308b1fad9207618087a65c04e7a10bc77e02c8e84e9b00dd4b12fa0bb"
 SRC_URI[windows-link-0.2.1.sha256sum] = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
+SRC_URI[windows-link-0.101.0.sha256sum] = "f4e57b2aae53a240c62b65069a63eaf8d5fa747f5d0d8e670c5210a98847bce4"
 SRC_URI[windows-sys-0.48.0.sha256sum] = "677d2418bec65e3338edb076e806bc1ec15693c5d0104683f2efe857f61056a9"
 SRC_URI[windows-sys-0.61.2.sha256sum] = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
+SRC_URI[windows-sys-0.101.0.sha256sum] = "eed2df9f5f458664c87437f6758f0d93085b06433bf66b2b84c23c19f3d2012c"
 SRC_URI[windows-targets-0.48.5.sha256sum] = "9a2fa6e2155d7247be68c096456083145c183cbbbc2764150dda45a87197940c"
 SRC_URI[windows_aarch64_gnullvm-0.48.5.sha256sum] = "2b38e32f0abccf9987a4e3079dfb67dcd799fb61361e53e2882c3cbaf0d905d8"
 SRC_URI[windows_aarch64_msvc-0.48.5.sha256sum] = "dc35310971f3b2dbbf3f0690a219f40e2d9afcf64f9ab7cc1be722937c26b4bc"
@@ -407,6 +401,6 @@ SRC_URI[windows_x86_64_gnu-0.48.5.sha256sum] = "53d40abd2583d23e4718fddf1ebec84d
 SRC_URI[windows_x86_64_gnullvm-0.48.5.sha256sum] = "0b7b52767868a23d5bab768e390dc5f5c55825b6d30b86c844ff2dc7414044cc"
 SRC_URI[windows_x86_64_msvc-0.48.5.sha256sum] = "ed94fce61571a4006852b7389a063ab983c02eb1bb37b47f8272ce92d06d9538"
 SRC_URI[wit-bindgen-0.57.1.sha256sum] = "1ebf944e87a7c253233ad6766e082e3cd714b5d03812acc24c318f549614536e"
-SRC_URI[zerocopy-0.8.57.sha256sum] = "d35102a9f36d089ccae9e4c6802bc118be4487b80aaffc0ab4e0cf5ce92d2873"
-SRC_URI[zerocopy-derive-0.8.57.sha256sum] = "146c01f5ab44258da43cf276c74a2763db2ff3969c9c652c3f2de07041d0b2bc"
-SRC_URI[zlib-rs-0.6.8.sha256sum] = "b268e58e7c693d7c271f93ffc4ba3b380412554231c85bf61ca7af91042a4112"
+SRC_URI[zerocopy-0.8.66.sha256sum] = "cba8a86aee14fc8cc6c208af60854b3d4ab7185a9a369a12c648faa2716ff42a"
+SRC_URI[zerocopy-derive-0.8.66.sha256sum] = "f89bca3b96ceb3cfcb4572790402f977442270d252b9a8504ebc258760c55f94"
+SRC_URI[zlib-rs-0.6.9.sha256sum] = "aa76918995d776d9dd34d371030be228d021137449771493d56e29f77e4148ac"
diff --git a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools/0001-Use-portable-atomics-crate.patch b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools/0001-Use-portable-atomics-crate.patch
index 05d6d9b1a4..ebe07c11a0 100644
--- a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools/0001-Use-portable-atomics-crate.patch
+++ b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools/0001-Use-portable-atomics-crate.patch
@@ -45,7 +45,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  num-derive = "0.4"
  num-traits = "0.2"
 +portable-atomic = "1.11"
- quick-xml = "0.38"
+ quick-xml = "0.42"
  rand = "0.9"
  rangemap = "1.6"
 --- a/src/cache/writeback.rs
diff --git a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.4.bb b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.5.bb
similarity index 94%
rename from meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.4.bb
rename to meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.5.bb
index c6ae257ad5..82bf5db4d9 100644
--- a/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.4.bb
+++ b/meta-oe/recipes-support/thin-provisioning-tools/thin-provisioning-tools_1.3.5.bb
@@ -15,8 +15,8 @@ SRC_URI = " \
         '', d)} \
     "
 
-SRCREV = "b4db8332a7586985149b9545bb2592d4b274c99e"
-UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+SRCREV = "32d994b7be9a86749100d8c88267b97b1104a3f5"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cargo cargo-update-recipe-crates
 inherit pkgconfig siteinfo
