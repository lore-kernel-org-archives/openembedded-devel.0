Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33400.1798233547835570626
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mbBumrW3;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3904846eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233547; x=1798838347; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0crlfMqe8CI5LlGk9Y1ln5U3AGKqLNJKBKRm6SW3rc=;
        b=mbBumrW3jyhTj0XPsA0FB4PEbcp0B2OPAbg6kz68X7XdLD/ROU93iU2eqAf/22FvPV
         Ykw+4wDQi09j/FLIAd5GdA5fM5AvLP8FLdZ3Emgu0SL8+NhYRQEsQzCtVcpt+ZhrH9Ii
         rBWqReaP7YP0oMufiRfpGvzxlLVYrJH04B8z4W49eu+4a0N/GXbdMbmQxtl2KwkB+iJE
         duOpEN/c3dweGZRZ8ohGVBspqnPx6QJb+RRdIyDrohBScLarCAgXufxMfsfpk9ts0yRA
         UQWyvYAr8H7JgB1w1DOXL3vx4kNefU1vryrU4D0Afw6W9o0wx9bImV/QXILF9M41r1H4
         HUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233547; x=1798838347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0crlfMqe8CI5LlGk9Y1ln5U3AGKqLNJKBKRm6SW3rc=;
        b=sP+Iybs0/w1igO/dzNu8Gj6qAgnp9R3VILKf99NiUR4cqb3+9jAwJIMuVPlSnytegH
         FSxb0rPmjTBCjzjSr6//32CJmtpo6yCrjw7lcuMbOgrVXULMJPkRLNtAu3lKdqRxxJzj
         GJvSQw070APMeJ0ybZ+fpbBtJN16RGHMX4ZyFrZ1UqX6p0NCG0jFCalkMolZ3ZQsrhVY
         98Er6Fpcte/tjOFi8cMdWXpSx8T3KgAmXGpZpKpCLdiDvzs8BduxLhQmvnXtkhiI6S9g
         JVxVHrIzBi+6vPsHzRmLtf3K1B5+lUYSwrjv8K+kT1u42ySBYavXlPAQNIXI/BAswkhr
         3Crw==
X-Gm-Message-State: AB4q+uEpSkM2mk01mWzfmK0DdVOpmf000CRA6Bdi0Y/cEvcARI+8lK4r
	vqYZE/5vI4CkxjYdUkS5Eq3XEksoUMpNZg9tybnxT9hURFtuQQaGm3vojJ0DNDkAkPM=
X-Gm-Gg: AZFdTZduuwyag5NCXqYLsvWSJXbEtnPyj5v7e6eMzGrFg31wyjR5PhSXwLmeT2lCczJ
	xvP4AvB6Fl3kI3laUj8SH5wFqVDDyhB+38o7uLk0jTIFbUm3wRUJre7mSmf/AIR/It8AoHqI0AL
	fhUsfjiggq5id7ebmcihmF7+Hut0yK1X8kzdMeNv8rPzRtHr5+Ixq/UyRuWt2mNxCb9XC+6KT+B
	qNtExmN5VvzAdqW2bwveotZrOjNrvI0dgQ0k51qhsSfAdvPFkM5KYDslA5F+N3hHNih/tYJcBSH
	PWkAInzswIP/ut7DIRYLCUCQ03ylIoJSOollOvp1jpnCeswBJXPheD/kKWy9ezr6dixTNeCh9yz
	V9toSb+RmUFgP8H2dwKtfCw8ZjXG0g6rAhoUbLAkSWleaPrcmdoPOQSCLOMKR6Pqnh82GiwhKjt
	jW1cditjgHXiVAK5SzMTCOpxcLJJ83/ovPL2o2b7dRmzsI5nCmCSImrxCCpeFDzgpWrM7CvORun
	B/WyJLDApA86HjUO/cq59U8gL2h4PGoD1s2FfAnuQF52dro/DzE8kvKoPlCRedSx8OoAqFJumaW
	s4y6C9CO1bYeFDuJIYoBISLZlvuEbriZcEis8GNg0QeTw+02zHm5A9LtLypRQVrTEzu04cxtA6N
	QquMfzE7tGLRdaCOZbC65qvm5M8HEMft3Y0Kc50Tm0u4wou/aiMMHzV53tuGbbgCp+qvQ1x1ujr
	1gNLSyB4Y27pr+U3nJr4VAtE5p4scFbrtiC7IXnuvHAp/dE99dnV+Tbp3vvxi8R0qf92IjVw6fF
	klkBt+RqGNS5QT/Sq8GNB1i7PNBBw1kAB+EsjjpzBOIN+eGva3EWn2fiGMvS5zn++xSDMQHkMT2
	F55Y7PLPhFClUKaG8r0/qOGYjw==
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr17172000eec.14.1798233546892;
        Fri, 25 Dec 2026 13:19:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/9] edit: Upgrade 2.0.0 -> 2.1.0
Date: Fri, 25 Dec 2026 13:18:55 -0800
Message-ID: <20261225211904.3868210-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135037
Content-Type: text/plain; charset="utf-8"

- new settings.json options: editor.autoIndent,
  editor.trimAutoWhitespace, editor.scrollBeyondLastLine and
  files.associations
- syntax highlighting for more file types (SQL, Zig, fish, GNU make,
  GNU assembly, .desktop files)
- fix several undo/redo, Find, word wrap and ICU usage bugs
- fix a panic on CSI sequences with more than 32 parameters, and
  reading of overly large files
- handle EINTR and the SIGWINCH race correctly

Regenerate edit-crates.inc with do_update_crates. Fetch from the main
branch instead of using nobranch=1, and add UPSTREAM_CHECK_GITTAGREGEX.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/edit/edit-crates.inc | 287 ++++++++++--------
 .../edit/{edit_2.0.0.bb => edit_2.1.0.bb}     |   5 +-
 2 files changed, 170 insertions(+), 122 deletions(-)
 rename meta-oe/recipes-extended/edit/{edit_2.0.0.bb => edit_2.1.0.bb} (84%)

diff --git a/meta-oe/recipes-extended/edit/edit-crates.inc b/meta-oe/recipes-extended/edit/edit-crates.inc
index 69d7e9bab6..01c3e3d21b 100644
--- a/meta-oe/recipes-extended/edit/edit-crates.inc
+++ b/meta-oe/recipes-extended/edit/edit-crates.inc
@@ -1,86 +1,91 @@
 # Autogenerated with 'bitbake -c update_crates edit'
+
 # from Cargo.lock
 SRC_URI += " \
-    crate://crates.io/aho-corasick/1.1.4 \
+    crate://crates.io/aho-corasick/1.1.5 \
     crate://crates.io/alloca/0.4.0 \
-    crate://crates.io/android_system_properties/0.1.5 \
+    crate://crates.io/android_system_properties/0.1.7 \
     crate://crates.io/anes/0.1.6 \
-    crate://crates.io/anstyle/1.0.14 \
-    crate://crates.io/anyhow/1.0.102 \
+    crate://crates.io/anstyle/1.0.15 \
+    crate://crates.io/anyhow/1.0.105 \
     crate://crates.io/argh/0.1.19 \
     crate://crates.io/argh_derive/0.1.19 \
     crate://crates.io/argh_shared/0.1.19 \
-    crate://crates.io/autocfg/1.5.0 \
-    crate://crates.io/bumpalo/3.20.2 \
+    crate://crates.io/autocfg/1.5.2 \
+    crate://crates.io/bumpalo/3.20.4 \
     crate://crates.io/cast/0.3.0 \
-    crate://crates.io/cc/1.2.58 \
-    crate://crates.io/cfg-if/1.0.4 \
-    crate://crates.io/chrono/0.4.44 \
+    crate://crates.io/cc/1.15.0 \
+    crate://crates.io/cfg-if/1.0.5 \
+    crate://crates.io/chrono/0.4.46 \
     crate://crates.io/ciborium/0.2.2 \
     crate://crates.io/ciborium-io/0.2.2 \
     crate://crates.io/ciborium-ll/0.2.2 \
-    crate://crates.io/clap/4.6.0 \
-    crate://crates.io/clap_builder/4.6.0 \
-    crate://crates.io/clap_lex/1.1.0 \
+    crate://crates.io/clap/4.6.10 \
+    crate://crates.io/clap_builder/4.6.10 \
+    crate://crates.io/clap_lex/1.1.2 \
     crate://crates.io/core-foundation-sys/0.8.7 \
     crate://crates.io/criterion/0.8.2 \
     crate://crates.io/criterion-plot/0.8.2 \
-    crate://crates.io/crossbeam-deque/0.8.6 \
-    crate://crates.io/crossbeam-epoch/0.9.18 \
-    crate://crates.io/crossbeam-utils/0.8.21 \
+    crate://crates.io/crossbeam-deque/0.8.8 \
+    crate://crates.io/crossbeam-epoch/0.9.21 \
+    crate://crates.io/crossbeam-utils/0.8.23 \
     crate://crates.io/crunchy/0.2.4 \
-    crate://crates.io/either/1.15.0 \
-    crate://crates.io/find-msvc-tools/0.1.9 \
-    crate://crates.io/getrandom/0.3.4 \
+    crate://crates.io/either/1.19.0 \
+    crate://crates.io/find-msvc-tools/0.1.18 \
+    crate://crates.io/futures-core/0.3.34 \
+    crate://crates.io/futures-task/0.3.34 \
+    crate://crates.io/futures-util/0.3.34 \
+    crate://crates.io/getrandom/0.4.4 \
     crate://crates.io/half/2.7.1 \
     crate://crates.io/iana-time-zone/0.1.65 \
     crate://crates.io/iana-time-zone-haiku/0.1.2 \
-    crate://crates.io/indoc/2.0.7 \
+    crate://crates.io/indoc/2.0.9 \
     crate://crates.io/itertools/0.13.0 \
-    crate://crates.io/itoa/1.0.18 \
-    crate://crates.io/jobserver/0.1.34 \
-    crate://crates.io/js-sys/0.3.91 \
-    crate://crates.io/libc/0.2.183 \
-    crate://crates.io/log/0.4.29 \
-    crate://crates.io/memchr/2.8.0 \
+    crate://crates.io/itoa/1.0.19 \
+    crate://crates.io/jobserver/0.1.36 \
+    crate://crates.io/js-sys/0.3.107 \
+    crate://crates.io/libc/0.2.192 \
+    crate://crates.io/log/0.4.35 \
+    crate://crates.io/memchr/2.8.4 \
     crate://crates.io/num-traits/0.2.19 \
-    crate://crates.io/once_cell/1.21.4 \
     crate://crates.io/oorandom/11.1.5 \
     crate://crates.io/page_size/0.6.0 \
     crate://crates.io/pico-args/0.5.0 \
-    crate://crates.io/pkg-config/0.3.32 \
+    crate://crates.io/pin-project-lite/0.2.19 \
+    crate://crates.io/pkg-config/0.3.34 \
     crate://crates.io/plotters/0.3.7 \
     crate://crates.io/plotters-backend/0.3.7 \
     crate://crates.io/plotters-svg/0.3.7 \
-    crate://crates.io/proc-macro2/1.0.106 \
-    crate://crates.io/quote/1.0.45 \
-    crate://crates.io/r-efi/5.3.0 \
-    crate://crates.io/rayon/1.11.0 \
+    crate://crates.io/proc-macro2/1.0.107 \
+    crate://crates.io/quote/1.0.47 \
+    crate://crates.io/r-efi/7.2.0 \
+    crate://crates.io/rayon/1.12.0 \
     crate://crates.io/rayon-core/1.13.0 \
-    crate://crates.io/regex/1.12.3 \
-    crate://crates.io/regex-automata/0.4.14 \
-    crate://crates.io/regex-syntax/0.8.10 \
-    crate://crates.io/roxmltree/0.21.1 \
-    crate://crates.io/rustversion/1.0.22 \
+    crate://crates.io/regex/1.13.2 \
+    crate://crates.io/regex-automata/0.4.19 \
+    crate://crates.io/regex-syntax/0.8.12 \
+    crate://crates.io/roxmltree/0.21.3 \
+    crate://crates.io/rustversion/1.0.23 \
     crate://crates.io/same-file/1.0.6 \
-    crate://crates.io/serde/1.0.228 \
-    crate://crates.io/serde_core/1.0.228 \
-    crate://crates.io/serde_derive/1.0.228 \
-    crate://crates.io/serde_json/1.0.149 \
-    crate://crates.io/shlex/1.3.0 \
-    crate://crates.io/smallvec/1.15.1 \
-    crate://crates.io/syn/2.0.117 \
+    crate://crates.io/serde/1.0.230 \
+    crate://crates.io/serde_core/1.0.230 \
+    crate://crates.io/serde_derive/1.0.230 \
+    crate://crates.io/serde_json/1.0.157 \
+    crate://crates.io/shlex/2.0.1 \
+    crate://crates.io/slab/0.4.12 \
+    crate://crates.io/smallvec/1.16.7 \
+    crate://crates.io/syn/2.0.119 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/tinytemplate/1.2.1 \
-    crate://crates.io/toml-span/0.7.1 \
-    crate://crates.io/unicode-ident/1.0.24 \
+    crate://crates.io/toml-span/0.7.2 \
+    crate://crates.io/unicode-ident/1.0.27 \
     crate://crates.io/version_check/0.9.5 \
-    crate://crates.io/walkdir/2.5.0 \
-    crate://crates.io/wasip2/1.0.2+wasi-0.2.9 \
-    crate://crates.io/wasm-bindgen/0.2.114 \
-    crate://crates.io/wasm-bindgen-macro/0.2.114 \
-    crate://crates.io/wasm-bindgen-macro-support/0.2.114 \
-    crate://crates.io/wasm-bindgen-shared/0.2.114 \
-    crate://crates.io/web-sys/0.3.91 \
+    crate://crates.io/walkdir/2.5.1 \
+    crate://crates.io/wasm-bindgen/0.2.130 \
+    crate://crates.io/wasm-bindgen-macro/0.2.130 \
+    crate://crates.io/wasm-bindgen-macro-support/0.2.130 \
+    crate://crates.io/wasm-bindgen-shared/0.2.130 \
+    crate://crates.io/web-sys/0.3.107 \
     crate://crates.io/winapi/0.3.9 \
     crate://crates.io/winapi-i686-pc-windows-gnu/0.4.0 \
     crate://crates.io/winapi-util/0.1.11 \
@@ -89,99 +94,104 @@ SRC_URI += " \
     crate://crates.io/windows-implement/0.60.2 \
     crate://crates.io/windows-interface/0.59.3 \
     crate://crates.io/windows-link/0.2.1 \
+    crate://crates.io/windows-link/0.101.0 \
     crate://crates.io/windows-result/0.4.1 \
     crate://crates.io/windows-strings/0.5.1 \
     crate://crates.io/windows-sys/0.61.2 \
-    crate://crates.io/winresource/0.1.31 \
-    crate://crates.io/wit-bindgen/0.51.0 \
-    crate://crates.io/zerocopy/0.8.47 \
-    crate://crates.io/zerocopy-derive/0.8.47 \
-    crate://crates.io/zmij/1.0.21 \
-    crate://crates.io/zstd/0.13.3 \
-    crate://crates.io/zstd-safe/7.2.4 \
-    crate://crates.io/zstd-sys/2.0.16+zstd.1.5.7 \
+    crate://crates.io/windows-sys/0.101.0 \
+    crate://crates.io/winresource/0.1.34 \
+    crate://crates.io/zerocopy/0.8.66 \
+    crate://crates.io/zerocopy-derive/0.8.66 \
+    crate://crates.io/zmij/1.0.23 \
+    crate://crates.io/zstd/0.14.6 \
+    crate://crates.io/zstd-safe/8.5.0 \
+    crate://crates.io/zstd-sys/2.2.1+zstd.1.6.0 \
 "
 
-SRC_URI[aho-corasick-1.1.4.sha256sum] = "ddd31a130427c27518df266943a5308ed92d4b226cc639f5a8f1002816174301"
+SRC_URI[aho-corasick-1.1.5.sha256sum] = "c982642fa9e8606056828ee9a8505737230110bb1099153c79efe865c59d12ba"
 SRC_URI[alloca-0.4.0.sha256sum] = "e5a7d05ea6aea7e9e64d25b9156ba2fee3fdd659e34e41063cd2fc7cd020d7f4"
-SRC_URI[android_system_properties-0.1.5.sha256sum] = "819e7219dbd41043ac279b19830f2efc897156490d7fd6ea916720117ee66311"
+SRC_URI[android_system_properties-0.1.7.sha256sum] = "204ddd8b860c1ff4b89d3cef1d23180caa4d0c34d34c9c2b009bc441ffb94d0f"
 SRC_URI[anes-0.1.6.sha256sum] = "4b46cbb362ab8752921c97e041f5e366ee6297bd428a31275b9fcf1e380f7299"
-SRC_URI[anstyle-1.0.14.sha256sum] = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
-SRC_URI[anyhow-1.0.102.sha256sum] = "7f202df86484c868dbad7eaa557ef785d5c66295e41b460ef922eca0723b842c"
+SRC_URI[anstyle-1.0.15.sha256sum] = "6c7a9e344b352bef7873e51ff425c2f90d5aa2a252db2b84289c93ff30beb3d7"
+SRC_URI[anyhow-1.0.105.sha256sum] = "2cb931c189b85683d69a5cfad41d4d418671e1ac413dd209f3f2fc31e3cfd902"
 SRC_URI[argh-0.1.19.sha256sum] = "211818e820cda9ca6f167a64a5c808837366a6dfd807157c64c1304c486cd033"
 SRC_URI[argh_derive-0.1.19.sha256sum] = "c442a9d18cef5dde467405d27d461d080d68972d6d0dfd0408265b6749ec427d"
 SRC_URI[argh_shared-0.1.19.sha256sum] = "e5ade012bac4db278517a0132c8c10c6427025868dca16c801087c28d5a411f1"
-SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
-SRC_URI[bumpalo-3.20.2.sha256sum] = "5d20789868f4b01b2f2caec9f5c4e0213b41e3e5702a50157d699ae31ced2fcb"
+SRC_URI[autocfg-1.5.2.sha256sum] = "107d767ae7f210ff0fc54d5c3a5b82d419af40bac5d038cc0a8a85c1c9720d0c"
+SRC_URI[bumpalo-3.20.4.sha256sum] = "87a0cf66fd1eb2fb7b822cb78370d82303750809bc6ba855f3f58e517d3238db"
 SRC_URI[cast-0.3.0.sha256sum] = "37b2a672a2cb129a2e41c10b1224bb368f9f37a2b16b612598138befd7b37eb5"
-SRC_URI[cc-1.2.58.sha256sum] = "e1e928d4b69e3077709075a938a05ffbedfa53a84c8f766efbf8220bb1ff60e1"
-SRC_URI[cfg-if-1.0.4.sha256sum] = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
-SRC_URI[chrono-0.4.44.sha256sum] = "c673075a2e0e5f4a1dde27ce9dee1ea4558c7ffe648f576438a20ca1d2acc4b0"
+SRC_URI[cc-1.15.0.sha256sum] = "6bcc41d6ea6a5a81790848dd0b869637a838ca83a3947105d9d9e415cb25f915"
+SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
+SRC_URI[chrono-0.4.46.sha256sum] = "5431821880927e54cba8ee9780c01a498b96e7ae3e8fc9916bdd85c073c1e8cb"
 SRC_URI[ciborium-0.2.2.sha256sum] = "42e69ffd6f0917f5c029256a24d0161db17cea3997d185db0d35926308770f0e"
 SRC_URI[ciborium-io-0.2.2.sha256sum] = "05afea1e0a06c9be33d539b876f1ce3692f4afea2cb41f740e7743225ed1c757"
 SRC_URI[ciborium-ll-0.2.2.sha256sum] = "57663b653d948a338bfb3eeba9bb2fd5fcfaecb9e199e87e1eda4d9e8b240fd9"
-SRC_URI[clap-4.6.0.sha256sum] = "b193af5b67834b676abd72466a96c1024e6a6ad978a1f484bd90b85c94041351"
-SRC_URI[clap_builder-4.6.0.sha256sum] = "714a53001bf66416adb0e2ef5ac857140e7dc3a0c48fb28b2f10762fc4b5069f"
-SRC_URI[clap_lex-1.1.0.sha256sum] = "c8d4a3bb8b1e0c1050499d1815f5ab16d04f0959b233085fb31653fbfc9d98f9"
+SRC_URI[clap-4.6.10.sha256sum] = "50066ca966813ca8957ee15361752f19424a8ff620dbe9c8993d9f99d99b04b3"
+SRC_URI[clap_builder-4.6.10.sha256sum] = "a0ed97c96ef4efb3cc84e09fa388df4463e7cc3224ec38d7b1d9e45749333590"
+SRC_URI[clap_lex-1.1.2.sha256sum] = "e0921b3876b3a1df8a1c9f912e7f94342458022c2e84288015893d83c4d62a79"
 SRC_URI[core-foundation-sys-0.8.7.sha256sum] = "773648b94d0e5d620f64f280777445740e61fe701025087ec8b57f45c791888b"
 SRC_URI[criterion-0.8.2.sha256sum] = "950046b2aa2492f9a536f5f4f9a3de7b9e2476e575e05bd6c333371add4d98f3"
 SRC_URI[criterion-plot-0.8.2.sha256sum] = "d8d80a2f4f5b554395e47b5d8305bc3d27813bacb73493eb1001e8f76dae29ea"
-SRC_URI[crossbeam-deque-0.8.6.sha256sum] = "9dd111b7b7f7d55b72c0a6ae361660ee5853c9af73f70c3c2ef6858b950e2e51"
-SRC_URI[crossbeam-epoch-0.9.18.sha256sum] = "5b82ac4a3c2ca9c3460964f020e1402edd5753411d7737aa39c3714ad1b5420e"
-SRC_URI[crossbeam-utils-0.8.21.sha256sum] = "d0a5c400df2834b80a4c3327b3aad3a4c4cd4de0629063962b03235697506a28"
+SRC_URI[crossbeam-deque-0.8.8.sha256sum] = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
+SRC_URI[crossbeam-epoch-0.9.21.sha256sum] = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
+SRC_URI[crossbeam-utils-0.8.23.sha256sum] = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
 SRC_URI[crunchy-0.2.4.sha256sum] = "460fbee9c2c2f33933d720630a6a0bac33ba7053db5344fac858d4b8952d77d5"
-SRC_URI[either-1.15.0.sha256sum] = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
-SRC_URI[find-msvc-tools-0.1.9.sha256sum] = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
-SRC_URI[getrandom-0.3.4.sha256sum] = "899def5c37c4fd7b2664648c28120ecec138e4d395b459e5ca34f9cce2dd77fd"
+SRC_URI[either-1.19.0.sha256sum] = "0e9c71c2167ca323c882b99918929403426e2373ea17242ff5653e0d5e1058be"
+SRC_URI[find-msvc-tools-0.1.18.sha256sum] = "4bdf85a5bc8b49a7a104626cda0d7687a65acf630529b5486b88f92a0d1160c1"
+SRC_URI[futures-core-0.3.34.sha256sum] = "92d699e522242e69e3003b94ecc1f960f3a5e015aa7c5d7486e65ad01dd94f5e"
+SRC_URI[futures-task-0.3.34.sha256sum] = "cd417de3d1d015fc3bfd2b1ea46dfc7bab72ef86f1cc7cc9c78e728b34a6d1fd"
+SRC_URI[futures-util-0.3.34.sha256sum] = "0d50a92467f8ba5dd6e3ee5d4bd04d73ab2e4e1c44474a0674821dfce14b79bc"
+SRC_URI[getrandom-0.4.4.sha256sum] = "5f75376cdd048a779756122d303fbc591883b726d51683b0d6f681990d188f3f"
 SRC_URI[half-2.7.1.sha256sum] = "6ea2d84b969582b4b1864a92dc5d27cd2b77b622a8d79306834f1be5ba20d84b"
 SRC_URI[iana-time-zone-0.1.65.sha256sum] = "e31bc9ad994ba00e440a8aa5c9ef0ec67d5cb5e5cb0cc7f8b744a35b389cc470"
 SRC_URI[iana-time-zone-haiku-0.1.2.sha256sum] = "f31827a206f56af32e590ba56d5d2d085f558508192593743f16b2306495269f"
-SRC_URI[indoc-2.0.7.sha256sum] = "79cf5c93f93228cf8efb3ba362535fb11199ac548a09ce117c9b1adc3030d706"
+SRC_URI[indoc-2.0.9.sha256sum] = "76e7217d10630ccd0e2f599fb4093264334839c620648a103ac60b863438b05d"
 SRC_URI[itertools-0.13.0.sha256sum] = "413ee7dfc52ee1a4949ceeb7dbc8a33f2d6c088194d9f922fb8318faf1f01186"
-SRC_URI[itoa-1.0.18.sha256sum] = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
-SRC_URI[jobserver-0.1.34.sha256sum] = "9afb3de4395d6b3e67a780b6de64b51c978ecf11cb9a462c66be7d4ca9039d33"
-SRC_URI[js-sys-0.3.91.sha256sum] = "b49715b7073f385ba4bc528e5747d02e66cb39c6146efb66b781f131f0fb399c"
-SRC_URI[libc-0.2.183.sha256sum] = "b5b646652bf6661599e1da8901b3b9522896f01e736bad5f723fe7a3a27f899d"
-SRC_URI[log-0.4.29.sha256sum] = "5e5032e24019045c762d3c0f28f5b6b8bbf38563a65908389bf7978758920897"
-SRC_URI[memchr-2.8.0.sha256sum] = "f8ca58f447f06ed17d5fc4043ce1b10dd205e060fb3ce5b979b8ed8e59ff3f79"
+SRC_URI[itoa-1.0.19.sha256sum] = "3bd1574e617a9a6c1f8f8181bd7e841e1f20e4277607ef28945765188d6284d4"
+SRC_URI[jobserver-0.1.36.sha256sum] = "a1cd2b3c7d559deea925c21c9ec750b70fccb124d77d9d66bdaad54796a61be2"
+SRC_URI[js-sys-0.3.107.sha256sum] = "8dc09d2154098bbf4ef54eab6b117a3c24cbbffe94046b16ee6d6d4510584d3a"
+SRC_URI[libc-0.2.192.sha256sum] = "8cccbe505377e09edd634cc071be482879f2a2c6e8503a71693da34dba924308"
+SRC_URI[log-0.4.35.sha256sum] = "5d15f86d12da44cd8d4ec3c73984537eb7f4cadcb9776a575a0a8a05ca11005c"
+SRC_URI[memchr-2.8.4.sha256sum] = "4566d79b1fa17cb1520b5ec00f8d8865b2121b8e2e27a6ebbac504f45d86eb36"
 SRC_URI[num-traits-0.2.19.sha256sum] = "071dfc062690e90b734c0b2273ce72ad0ffa95f0c74596bc250dcfd960262841"
-SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
 SRC_URI[oorandom-11.1.5.sha256sum] = "d6790f58c7ff633d8771f42965289203411a5e5c68388703c06e14f24770b41e"
 SRC_URI[page_size-0.6.0.sha256sum] = "30d5b2194ed13191c1999ae0704b7839fb18384fa22e49b57eeaa97d79ce40da"
 SRC_URI[pico-args-0.5.0.sha256sum] = "5be167a7af36ee22fe3115051bc51f6e6c7054c9348e28deb4f49bd6f705a315"
-SRC_URI[pkg-config-0.3.32.sha256sum] = "7edddbd0b52d732b21ad9a5fab5c704c14cd949e5e9a1ec5929a24fded1b904c"
+SRC_URI[pin-project-lite-0.2.19.sha256sum] = "f120c8d5021b34abd2f2ffd7ee96687cbcd6c54a3e68d86b6169f4a5cd480ffe"
+SRC_URI[pkg-config-0.3.34.sha256sum] = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
 SRC_URI[plotters-0.3.7.sha256sum] = "5aeb6f403d7a4911efb1e33402027fc44f29b5bf6def3effcc22d7bb75f2b747"
 SRC_URI[plotters-backend-0.3.7.sha256sum] = "df42e13c12958a16b3f7f4386b9ab1f3e7933914ecea48da7139435263a4172a"
 SRC_URI[plotters-svg-0.3.7.sha256sum] = "51bae2ac328883f7acdfea3d66a7c35751187f870bc81f94563733a154d7a670"
-SRC_URI[proc-macro2-1.0.106.sha256sum] = "8fd00f0bb2e90d81d1044c2b32617f68fcb9fa3bb7640c23e9c748e53fb30934"
-SRC_URI[quote-1.0.45.sha256sum] = "41f2619966050689382d2b44f664f4bc593e129785a36d6ee376ddf37259b924"
-SRC_URI[r-efi-5.3.0.sha256sum] = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
-SRC_URI[rayon-1.11.0.sha256sum] = "368f01d005bf8fd9b1206fb6fa653e6c4a81ceb1466406b81792d87c5677a58f"
+SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
+SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
+SRC_URI[r-efi-7.2.0.sha256sum] = "985ede7b27e96936c369ba18787c9178af0ef38d130792fc88e936242a7071c4"
+SRC_URI[rayon-1.12.0.sha256sum] = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
 SRC_URI[rayon-core-1.13.0.sha256sum] = "22e18b0f0062d30d4230b2e85ff77fdfe4326feb054b9783a3460d8435c8ab91"
-SRC_URI[regex-1.12.3.sha256sum] = "e10754a14b9137dd7b1e3e5b0493cc9171fdd105e0ab477f51b72e7f3ac0e276"
-SRC_URI[regex-automata-0.4.14.sha256sum] = "6e1dd4122fc1595e8162618945476892eefca7b88c52820e74af6262213cae8f"
-SRC_URI[regex-syntax-0.8.10.sha256sum] = "dc897dd8d9e8bd1ed8cdad82b5966c3e0ecae09fb1907d58efaa013543185d0a"
-SRC_URI[roxmltree-0.21.1.sha256sum] = "f1964b10c76125c36f8afe190065a4bf9a87bf324842c05701330bba9f1cacbb"
-SRC_URI[rustversion-1.0.22.sha256sum] = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
+SRC_URI[regex-1.13.2.sha256sum] = "9807af0e638c12e753aa1b4e601791bf2a8f71274023c8bbeec12fc149950857"
+SRC_URI[regex-automata-0.4.19.sha256sum] = "41d60ef07df457506a0a1a2073112eb4aae5733dbd2813c3da77d1b0fd441158"
+SRC_URI[regex-syntax-0.8.12.sha256sum] = "d902046e6a28a1e4c3cab97258a0ce11e994903f01c2d97a9447a0b3df85f4f6"
+SRC_URI[roxmltree-0.21.3.sha256sum] = "4a9cd7b33b8883867a277a43930e18c9ba8a6e0c4950fddc95e4bab50609787a"
+SRC_URI[rustversion-1.0.23.sha256sum] = "cf54715a573b99ac80df0bc206da022bcd442c974952c7b9720069370852e21f"
 SRC_URI[same-file-1.0.6.sha256sum] = "93fc1dc3aaa9bfed95e02e6eadabb4baf7e3078b0bd1b4d7b6b0b68378900502"
-SRC_URI[serde-1.0.228.sha256sum] = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
-SRC_URI[serde_core-1.0.228.sha256sum] = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
-SRC_URI[serde_derive-1.0.228.sha256sum] = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
-SRC_URI[serde_json-1.0.149.sha256sum] = "83fc039473c5595ace860d8c4fafa220ff474b3fc6bfdb4293327f1a37e94d86"
-SRC_URI[shlex-1.3.0.sha256sum] = "0fda2ff0d084019ba4d7c6f371c95d8fd75ce3524c3cb8fb653a3023f6323e64"
-SRC_URI[smallvec-1.15.1.sha256sum] = "67b1b7a3b5fe4f1376887184045fcf45c69e92af734b7aaddc05fb777b6fbd03"
-SRC_URI[syn-2.0.117.sha256sum] = "e665b8803e7b1d2a727f4023456bbbbe74da67099c585258af0ad9c5013b9b99"
+SRC_URI[serde-1.0.230.sha256sum] = "8437a8b4601ee770ce0c773480d21c760ee62f8fd64acfa662c4ab70a984f7a9"
+SRC_URI[serde_core-1.0.230.sha256sum] = "10d1b8f4d9b0d838d1d99669695e4f1624eee663c864b8082bf19e9ee97d9d28"
+SRC_URI[serde_derive-1.0.230.sha256sum] = "b0ae7ca74a3d1f19b1f0505dd53c9be96d8f4b54175516764124da7422cfb85e"
+SRC_URI[serde_json-1.0.157.sha256sum] = "debc07d7854b58dfc9e9b75c1ed833dbc8fa7e5a1458fc0c7e33d217567eb9cc"
+SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
+SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
+SRC_URI[smallvec-1.16.7.sha256sum] = "a45c9b37f353e2af7d6d19bee9af91fb0c46dec0cdf92fa014e882ee916cb56b"
+SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
 SRC_URI[tinytemplate-1.2.1.sha256sum] = "be4d6b5f19ff7664e8c98d03e2139cb510db9b0a60b55f8e8709b689d939b6bc"
-SRC_URI[toml-span-0.7.1.sha256sum] = "f22ba417d437b5fa5dcba6c27dbd6c14f38845315b724d89fed73b7a426451b7"
-SRC_URI[unicode-ident-1.0.24.sha256sum] = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
+SRC_URI[toml-span-0.7.2.sha256sum] = "ac7807845e399906fbe4e7f57369d284d5bf102836423073290b7c01948dbda3"
+SRC_URI[unicode-ident-1.0.27.sha256sum] = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
-SRC_URI[walkdir-2.5.0.sha256sum] = "29790946404f91d9c5d06f9874efddea1dc06c5efe94541a7d6863108e3a5e4b"
-SRC_URI[wasip2-1.0.2+wasi-0.2.9.sha256sum] = "9517f9239f02c069db75e65f174b3da828fe5f5b945c4dd26bd25d89c03ebcf5"
-SRC_URI[wasm-bindgen-0.2.114.sha256sum] = "6532f9a5c1ece3798cb1c2cfdba640b9b3ba884f5db45973a6f442510a87d38e"
-SRC_URI[wasm-bindgen-macro-0.2.114.sha256sum] = "18a2d50fcf105fb33bb15f00e7a77b772945a2ee45dcf454961fd843e74c18e6"
-SRC_URI[wasm-bindgen-macro-support-0.2.114.sha256sum] = "03ce4caeaac547cdf713d280eda22a730824dd11e6b8c3ca9e42247b25c631e3"
-SRC_URI[wasm-bindgen-shared-0.2.114.sha256sum] = "75a326b8c223ee17883a4251907455a2431acc2791c98c26279376490c378c16"
-SRC_URI[web-sys-0.3.91.sha256sum] = "854ba17bb104abfb26ba36da9729addc7ce7f06f5c0f90f3c391f8461cca21f9"
+SRC_URI[walkdir-2.5.1.sha256sum] = "b42e295b7452c4604982280d8586001fcad9b8b201cac67bca9771e7a7475403"
+SRC_URI[wasm-bindgen-0.2.130.sha256sum] = "a0181c14ddd6c7b8b0b0132a5f1ea2f32be0d893cd3ea97b6e3b28886b8a3d1c"
+SRC_URI[wasm-bindgen-macro-0.2.130.sha256sum] = "6e931a02a39abdbf66966fc35902b5ed58344750a70885bed4ebb3d8eaf28ed9"
+SRC_URI[wasm-bindgen-macro-support-0.2.130.sha256sum] = "2ca4b54280e455bd831e33a6b8e734baf432fe63fbc35c42ac14ce67a043a53a"
+SRC_URI[wasm-bindgen-shared-0.2.130.sha256sum] = "3b1f9c3798725016c6ee5f2f57869ec0831e8bbc0ab0310a86e787e97f41389e"
+SRC_URI[web-sys-0.3.107.sha256sum] = "d7d179596ff5ec0f6de4db64d54011bde6289cc49603d3a6e4ce3f329207ab88"
 SRC_URI[winapi-0.3.9.sha256sum] = "5c839a674fcd7a98952e593242ea400abe93992746761e38641405d28b00f419"
 SRC_URI[winapi-i686-pc-windows-gnu-0.4.0.sha256sum] = "ac3b87c63620426dd9b991e5ce0329eff545bccbbb34f3be09ff6fb6ab51b7b6"
 SRC_URI[winapi-util-0.1.11.sha256sum] = "c2a7b1c03c876122aa43f3020e6c3c3ee5c05081c9a00739faf7503aeba10d22"
@@ -190,14 +200,51 @@ SRC_URI[windows-core-0.62.2.sha256sum] = "b8e83a14d34d0623b51dce9581199302a22186
 SRC_URI[windows-implement-0.60.2.sha256sum] = "053e2e040ab57b9dc951b72c264860db7eb3b0200ba345b4e4c3b14f67855ddf"
 SRC_URI[windows-interface-0.59.3.sha256sum] = "3f316c4a2570ba26bbec722032c4099d8c8bc095efccdc15688708623367e358"
 SRC_URI[windows-link-0.2.1.sha256sum] = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
+SRC_URI[windows-link-0.101.0.sha256sum] = "f4e57b2aae53a240c62b65069a63eaf8d5fa747f5d0d8e670c5210a98847bce4"
 SRC_URI[windows-result-0.4.1.sha256sum] = "7781fa89eaf60850ac3d2da7af8e5242a5ea78d1a11c49bf2910bb5a73853eb5"
 SRC_URI[windows-strings-0.5.1.sha256sum] = "7837d08f69c77cf6b07689544538e017c1bfcf57e34b4c0ff58e6c2cd3b37091"
 SRC_URI[windows-sys-0.61.2.sha256sum] = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
-SRC_URI[winresource-0.1.31.sha256sum] = "0986a8b1d586b7d3e4fe3d9ea39fb451ae22869dcea4aa109d287a374d866087"
-SRC_URI[wit-bindgen-0.51.0.sha256sum] = "d7249219f66ced02969388cf2bb044a09756a083d0fab1e566056b04d9fbcaa5"
-SRC_URI[zerocopy-0.8.47.sha256sum] = "efbb2a062be311f2ba113ce66f697a4dc589f85e78a4aea276200804cea0ed87"
-SRC_URI[zerocopy-derive-0.8.47.sha256sum] = "0e8bc7269b54418e7aeeef514aa68f8690b8c0489a06b0136e5f57c4c5ccab89"
-SRC_URI[zmij-1.0.21.sha256sum] = "b8848ee67ecc8aedbaf3e4122217aff892639231befc6a1b58d29fff4c2cabaa"
-SRC_URI[zstd-0.13.3.sha256sum] = "e91ee311a569c327171651566e07972200e76fcfe2242a4fa446149a3881c08a"
-SRC_URI[zstd-safe-7.2.4.sha256sum] = "8f49c4d5f0abb602a93fb8736af2a4f4dd9512e36f7f570d66e65ff867ed3b9d"
-SRC_URI[zstd-sys-2.0.16+zstd.1.5.7.sha256sum] = "91e19ebc2adc8f83e43039e79776e3fda8ca919132d68a1fed6a5faca2683748"
+SRC_URI[windows-sys-0.101.0.sha256sum] = "eed2df9f5f458664c87437f6758f0d93085b06433bf66b2b84c23c19f3d2012c"
+SRC_URI[winresource-0.1.34.sha256sum] = "a2bc6d36480b829272a5bdabf08e6dca8004761c1da7e35efef800540c66221b"
+SRC_URI[zerocopy-0.8.66.sha256sum] = "cba8a86aee14fc8cc6c208af60854b3d4ab7185a9a369a12c648faa2716ff42a"
+SRC_URI[zerocopy-derive-0.8.66.sha256sum] = "f89bca3b96ceb3cfcb4572790402f977442270d252b9a8504ebc258760c55f94"
+SRC_URI[zmij-1.0.23.sha256sum] = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac83319345b1b44ccfc1b"
+SRC_URI[zstd-0.14.6.sha256sum] = "d25f36787002b70aac879a442581115c6e081666bcb8c3ed9e84ce39d7808e7f"
+SRC_URI[zstd-safe-8.5.0.sha256sum] = "0f95732a2aa71ff534f91aeeab9563307c63f6cf74e84c6dac899e6bcdec8fcc"
+SRC_URI[zstd-sys-2.2.1+zstd.1.6.0.sha256sum] = "f2942abde77c8e89708627091e1001f664c8f50e4979ca99d0d30a4ee5f40127"
+# from fuzz/Cargo.lock
+SRC_URI += " \
+    crate://crates.io/arbitrary/1.5.0 \
+    crate://crates.io/cc/1.15.0 \
+    crate://crates.io/cfg-if/1.0.5 \
+    crate://crates.io/find-msvc-tools/0.1.18 \
+    crate://crates.io/getrandom/0.4.4 \
+    crate://crates.io/jobserver/0.1.36 \
+    crate://crates.io/libc/0.2.192 \
+    crate://crates.io/libfuzzer-sys/0.4.13 \
+    crate://crates.io/r-efi/7.2.0 \
+    crate://crates.io/shlex/2.0.1 \
+    crate://crates.io/smallvec/1.16.7 \
+    crate://crates.io/toml-span/0.7.2 \
+    crate://crates.io/version_check/0.9.5 \
+    crate://crates.io/windows-link/0.101.0 \
+    crate://crates.io/windows-sys/0.101.0 \
+    crate://crates.io/winresource/0.1.34 \
+"
+
+SRC_URI[arbitrary-1.5.0.sha256sum] = "3bc62ac97cc33321f50863d514c3bc38a453947a8f9e781137e47c7401020aed"
+SRC_URI[cc-1.15.0.sha256sum] = "6bcc41d6ea6a5a81790848dd0b869637a838ca83a3947105d9d9e415cb25f915"
+SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
+SRC_URI[find-msvc-tools-0.1.18.sha256sum] = "4bdf85a5bc8b49a7a104626cda0d7687a65acf630529b5486b88f92a0d1160c1"
+SRC_URI[getrandom-0.4.4.sha256sum] = "5f75376cdd048a779756122d303fbc591883b726d51683b0d6f681990d188f3f"
+SRC_URI[jobserver-0.1.36.sha256sum] = "a1cd2b3c7d559deea925c21c9ec750b70fccb124d77d9d66bdaad54796a61be2"
+SRC_URI[libc-0.2.192.sha256sum] = "8cccbe505377e09edd634cc071be482879f2a2c6e8503a71693da34dba924308"
+SRC_URI[libfuzzer-sys-0.4.13.sha256sum] = "a9fd2f41a1cba099f79a0b6b6c35656cf7c03351a7bae8ff0f28f25270f929d2"
+SRC_URI[r-efi-7.2.0.sha256sum] = "985ede7b27e96936c369ba18787c9178af0ef38d130792fc88e936242a7071c4"
+SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
+SRC_URI[smallvec-1.16.7.sha256sum] = "a45c9b37f353e2af7d6d19bee9af91fb0c46dec0cdf92fa014e882ee916cb56b"
+SRC_URI[toml-span-0.7.2.sha256sum] = "ac7807845e399906fbe4e7f57369d284d5bf102836423073290b7c01948dbda3"
+SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
+SRC_URI[windows-link-0.101.0.sha256sum] = "f4e57b2aae53a240c62b65069a63eaf8d5fa747f5d0d8e670c5210a98847bce4"
+SRC_URI[windows-sys-0.101.0.sha256sum] = "eed2df9f5f458664c87437f6758f0d93085b06433bf66b2b84c23c19f3d2012c"
+SRC_URI[winresource-0.1.34.sha256sum] = "a2bc6d36480b829272a5bdabf08e6dca8004761c1da7e35efef800540c66221b"
diff --git a/meta-oe/recipes-extended/edit/edit_2.0.0.bb b/meta-oe/recipes-extended/edit/edit_2.1.0.bb
similarity index 84%
rename from meta-oe/recipes-extended/edit/edit_2.0.0.bb
rename to meta-oe/recipes-extended/edit/edit_2.1.0.bb
index 426cb2dc31..9af545f0a8 100644
--- a/meta-oe/recipes-extended/edit/edit_2.0.0.bb
+++ b/meta-oe/recipes-extended/edit/edit_2.1.0.bb
@@ -6,8 +6,9 @@ DESCRIPTION = "A simple, fast terminal text editor from Microsoft, \
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=040b55c26aec8b690f86784e2ce5c674"
 
-SRC_URI = "git://github.com/microsoft/edit.git;protocol=https;nobranch=1;tag=v${PV}"
-SRCREV = "d3f86975dc3c1298bf7300dbdf409a1df8d8b2b7"
+SRC_URI = "git://github.com/microsoft/edit.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "c1c3a5437206fd9a929274532968cfd31455386f"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cargo cargo-update-recipe-crates
 
