Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28772.1796028523163607084
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ozAn9BCK;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b563e32936so5707101c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028522; x=1796633322; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+k+lNus8L9nnWBvXsCXxIIb4XMBl/f4jFdZz1L4/d8M=;
        b=ozAn9BCKfekTj58UwXmz1Flz++6Fp3vJx8fzhc6ckLgCeRxABpdk7zP3ERRnOgPiWR
         4rjn8OCrPnkq7N54F+XgtsYjX0iZ8ZDnu5Bjsx/mXAhKhZTeG6c6TRkOTFoxQvrCx6lJ
         iT4MpFfLunUw9v2DMbSPk/pnpFR7SohznJ5PgkdYPXOtai1APJfvIsZ9cwNUeDKl9ae/
         hCm5gz8lJHiE6J43E1aNpdxfiHnQUYwEgBZsnjzKXApQf11j3dJ19oAQ+WR5u/TT2WVC
         EG5tlCLLv4qoVrN9wXhiJDl/7hC4JUcIAXGblVdwEc//hVALfJlZzNSRfh06BY2YkEPZ
         WGpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028522; x=1796633322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+k+lNus8L9nnWBvXsCXxIIb4XMBl/f4jFdZz1L4/d8M=;
        b=ShM5KgRWeCVdrRq6enRmYgvv3c6rnbcLuoPLl5WVoKg/qWPeHXE/eGQCeKgSJf7peI
         dkSb2cnDsovcpNBB0bjPiQgE8/aSIoHCq6MTZHFspuzaxNVk7ubkoyWXWTcceJQV2zCs
         Mp/b8SuzZ3q/TDieQdq+k1+rDGDLqlCssim0BBOHH3ZNHNPuuawOFKELlgU4aJLGVTHp
         4PFSXd74W0tvj+yD/RHSNjMShmoW6jMaCkmw7On4RJpCzuiH+NSyJAKLRWC9iEfWua1q
         NoXx+3IyVfg7YUkRy3pJyANd1CL4XJrHt25ybUIo8+McfSN2tCVhX1qAdQUqmfGuLuox
         dJjg==
X-Gm-Message-State: APuU4Z+8VoWZp/4wxkdEgFxEx8omceGB9luRV6mlX6BwPHXayb1TxyU2
	3dVuYERpPgDOk/kFpbMdgSzsS57hZG6rs9UvZvwuYj4DNAd+rsWGCVlIj0yD5lUO
X-Gm-Gg: AZFdTZflxwLwYj+lIJkXZsWX0EUYjUZyK+WvHdPfkep3+11tzmgKj7Wip10manJSoFj
	Rv5SLIcG9N1B4RQXYK7afvvVVOnhoTbUERnNcKGXk8k4xfy5+OAt2zqT6XOOGrQ3dtOll1l2M0M
	jP7wDML7IFQ39ML3Xezwo3QY2UvkgSO4ZQnwS10TxMoxxUNPQK5YVn9ujvl6COayKlDq7jhOt0S
	0hKr5zjnHMCxvi5Isr4VmC+cNADBIgW15MmNael6x1rxuw4EfWpx+ShtHcA6hfndvcrepynYYb9
	UgTnxH2vcjupxr1TTxmYqFjsN45JYR02BSBpSaRMmlLzZ4CVxMd1aoqaTYKtw2Tt/53afj1a6W9
	767V0aZsTSZZNrEzGRljnXTrOVuaATw+595KTwJopF07kwjkGS3+wvn12rUibxyOGyrLsf55BiW
	9wAh0DOxn0k2kSV6H+6xDK9591o2JPikieR8UsxDHJzuRLIWrAUCCUBSzd73eATBADtKJYhTqLF
	5v25rN4HeoDT2OcVgL5lR3dilac6s48N9xrMNy2uDPw25IiHxog1V/gymLVNTJJuPqnkTU8dPst
	lkZqcGnFz5cr3JX9IQhsXpDVaBr3f7WkDVA8oSCXMU3p3Rxe013u8jCCP9+Hch2VOWDbFv4EWpc
	1Dx2S9sSZ95qYIZv0NeS8NBrVboU2fmGx2IcwL4RsDGa0NAsT982kipp1S3FcQIkq4xX4O3Cnhg
	BYuRy/KB63WRf999qip0bF4QRXxcPdnOPVPEF0c438vfxKiGE/VyC/YNHw6fNScr8UMg8Rowd9p
	Y7ApyfLsjrCvspeQkX39X8/hb5x5RdoNy+10P2VFTPEbbZX+xE9h6iTUXWghXshZw9ubHf8eFZI
	8Dz5
X-Received: by 2002:a05:7301:7187:b0:386:bd8:7ab3 with SMTP id 5a478bee46e88-3860bd88965mr31559954eec.29.1796028521799;
        Mon, 30 Nov 2026 00:48:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 15/22] python3-pyruvate: Upgrade 1.2.1 -> 1.6.1
Date: Mon, 30 Nov 2026 00:48:14 -0800
Message-ID: <20261130084821.1501209-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133525
Content-Type: text/plain; charset="utf-8"

- 1.3.0/1.4.0: PyO3 and pyo3-ffi bindings instead of rust-cpython, Python
  3.12 and 3.13 support, a simpler response timeout and Python API, and
  fixed PasteDeploy entry point defaults.
- 1.4.1: properly deregister connections with mio 1.0.3.
- 1.5.0: builds with maturin and PyO3 >=3D 0.25.1.
- 1.6.0: Python 3.14 support, drops Python 3.9.
- 1.6.1: std::sync channels replace crossbeam-channel, simpler
  Content-Length parsing, PyO3 0.28 (needed for Python 3.15).

Switch to python_maturin and regenerate python3-pyruvate-crates.inc. The
seven carried patches against the vendored nix 0.23.2, libc 0.2.138 and
libsystemd 0.5.0 crates are in the versions now locked (nix 0.29/0.31,
libc 0.2.186, libsystemd 0.7.2); drop them, and drop the
crossbeam_no_atomic_64 RUSTFLAGS now that crossbeam is gone.

src/lib.rs enables the unstable mpmc_channel std feature (upstream CI
builds with nightly), so export RUSTC_BOOTSTRAP=3D1. 1.6.0 builds on stable
but its PyO3 0.26 rejects Python 3.15.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-pyruvate-crates.inc        | 470 +++++++++++-------
 ...-targets-for-stat.st_dev-definitions.patch |  47 --
 ...-Define-consts-for-rv32-architecture.patch |  26 -
 ...-musl-Define-O_LARGEFILE-for-riscv32.patch |  21 -
 ...Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch |  99 ----
 ...efine-SOCK_SEQPACKET-in-common-place.patch |  92 ----
 ...GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch | 140 ------
 ...ine-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch |  35 --
 .../python/python3-pyruvate_1.2.1.bb          |  48 --
 .../python/python3-pyruvate_1.6.1.bb          |  30 ++
 10 files changed, 310 insertions(+), 698 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-check-for-mips-targets-for-stat.st_dev-definitions.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-linux.rs-Define-consts-for-rv32-architecture.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-O_LARGEFILE-for-riscv32.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-SOCK_SEQPACKET-in-common-place.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Move-F_OFD_GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-riscv32-Define-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate_1.=
2.1.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-pyruvate_1.=
6.1.bb

diff --git a/meta-python/recipes-devtools/python/python3-pyruvate-crates.in=
c b/meta-python/recipes-devtools/python/python3-pyruvate-crates.inc
index b8a74e617f..5632ff0b15 100644
--- a/meta-python/recipes-devtools/python/python3-pyruvate-crates.inc
+++ b/meta-python/recipes-devtools/python/python3-pyruvate-crates.inc
@@ -2,22 +2,26 @@
=20
 # from Cargo.lock
 SRC_URI +=3D " \
-    crate://crates.io/aho-corasick/0.7.20 \
-    crate://crates.io/autocfg/1.1.0 \
-    crate://crates.io/bitflags/1.3.2 \
-    crate://crates.io/block-buffer/0.10.3 \
-    crate://crates.io/cc/1.0.78 \
-    crate://crates.io/cfg-if/1.0.0 \
-    crate://crates.io/cpufeatures/0.2.5 \
-    crate://crates.io/cpython/0.7.1 \
-    crate://crates.io/crossbeam/0.8.2 \
-    crate://crates.io/crossbeam-channel/0.5.6 \
-    crate://crates.io/crossbeam-deque/0.8.2 \
-    crate://crates.io/crossbeam-epoch/0.9.13 \
-    crate://crates.io/crossbeam-queue/0.3.8 \
-    crate://crates.io/crossbeam-utils/0.8.14 \
-    crate://crates.io/crypto-common/0.1.6 \
-    crate://crates.io/digest/0.10.6 \
+    crate://crates.io/aho-corasick/1.1.4 \
+    crate://crates.io/anstream/1.0.0 \
+    crate://crates.io/anstyle/1.0.14 \
+    crate://crates.io/anstyle-parse/1.0.0 \
+    crate://crates.io/anstyle-query/1.1.5 \
+    crate://crates.io/anstyle-wincon/3.0.11 \
+    crate://crates.io/anyhow/1.0.102 \
+    crate://crates.io/autocfg/1.5.0 \
+    crate://crates.io/bitflags/2.11.1 \
+    crate://crates.io/block-buffer/0.10.4 \
+    crate://crates.io/bumpalo/3.20.2 \
+    crate://crates.io/cfg-if/1.0.4 \
+    crate://crates.io/cfg_aliases/0.2.1 \
+    crate://crates.io/chacha20/0.10.0 \
+    crate://crates.io/colorchoice/1.0.5 \
+    crate://crates.io/cpufeatures/0.2.17 \
+    crate://crates.io/cpufeatures/0.3.0 \
+    crate://crates.io/crypto-common/0.1.7 \
+    crate://crates.io/deranged/0.5.8 \
+    crate://crates.io/digest/0.10.7 \
     crate://crates.io/encoding/0.2.33 \
     crate://crates.io/encoding-index-japanese/1.20141219.5 \
     crate://crates.io/encoding-index-korean/1.20141219.5 \
@@ -25,106 +29,151 @@ SRC_URI +=3D " \
     crate://crates.io/encoding-index-singlebyte/1.20141219.5 \
     crate://crates.io/encoding-index-tradchinese/1.20141219.5 \
     crate://crates.io/encoding_index_tests/0.1.4 \
-    crate://crates.io/env_logger/0.10.0 \
-    crate://crates.io/errno/0.2.8 \
-    crate://crates.io/errno-dragonfly/0.1.2 \
-    crate://crates.io/fastrand/1.8.0 \
-    crate://crates.io/generic-array/0.14.6 \
-    crate://crates.io/getrandom/0.2.8 \
-    crate://crates.io/hermit-abi/0.1.19 \
-    crate://crates.io/hermit-abi/0.2.6 \
+    crate://crates.io/env_filter/1.0.1 \
+    crate://crates.io/env_logger/0.11.10 \
+    crate://crates.io/equivalent/1.0.2 \
+    crate://crates.io/errno/0.3.14 \
+    crate://crates.io/fastrand/2.4.1 \
+    crate://crates.io/foldhash/0.1.5 \
+    crate://crates.io/futures-core/0.3.32 \
+    crate://crates.io/futures-task/0.3.32 \
+    crate://crates.io/futures-util/0.3.32 \
+    crate://crates.io/generic-array/0.14.7 \
+    crate://crates.io/getrandom/0.4.2 \
+    crate://crates.io/hashbrown/0.15.5 \
+    crate://crates.io/hashbrown/0.17.1 \
+    crate://crates.io/heck/0.5.0 \
+    crate://crates.io/hermit-abi/0.5.2 \
     crate://crates.io/hmac/0.12.1 \
-    crate://crates.io/httparse/1.8.0 \
-    crate://crates.io/humantime/2.1.0 \
-    crate://crates.io/instant/0.1.12 \
-    crate://crates.io/io-lifetimes/1.0.3 \
-    crate://crates.io/is-terminal/0.4.1 \
-    crate://crates.io/itoa/1.0.5 \
-    crate://crates.io/libc/0.2.138 \
-    crate://crates.io/libsystemd/0.5.0 \
-    crate://crates.io/linux-raw-sys/0.1.4 \
-    crate://crates.io/log/0.4.17 \
-    crate://crates.io/memchr/2.5.0 \
-    crate://crates.io/memoffset/0.6.5 \
-    crate://crates.io/memoffset/0.7.1 \
-    crate://crates.io/minimal-lexical/0.2.1 \
-    crate://crates.io/mio/0.8.5 \
-    crate://crates.io/nix/0.23.2 \
-    crate://crates.io/nix/0.26.1 \
-    crate://crates.io/nom/7.1.1 \
-    crate://crates.io/num-traits/0.2.15 \
-    crate://crates.io/num_cpus/1.14.0 \
-    crate://crates.io/num_threads/0.1.6 \
-    crate://crates.io/once_cell/1.16.0 \
-    crate://crates.io/paste/1.0.11 \
-    crate://crates.io/pin-utils/0.1.0 \
-    crate://crates.io/ppv-lite86/0.2.17 \
-    crate://crates.io/proc-macro2/1.0.49 \
-    crate://crates.io/python3-sys/0.7.1 \
-    crate://crates.io/quote/1.0.23 \
-    crate://crates.io/rand/0.8.5 \
-    crate://crates.io/rand_chacha/0.3.1 \
-    crate://crates.io/rand_core/0.6.4 \
-    crate://crates.io/redox_syscall/0.2.16 \
-    crate://crates.io/regex/1.7.0 \
-    crate://crates.io/regex-syntax/0.6.28 \
-    crate://crates.io/remove_dir_all/0.5.3 \
-    crate://crates.io/rustix/0.36.5 \
-    crate://crates.io/scopeguard/1.1.0 \
-    crate://crates.io/serde/1.0.151 \
-    crate://crates.io/serde_derive/1.0.151 \
-    crate://crates.io/sha2/0.10.6 \
-    crate://crates.io/signal-hook/0.3.14 \
-    crate://crates.io/signal-hook-registry/1.4.0 \
-    crate://crates.io/simplelog/0.12.0 \
+    crate://crates.io/httparse/1.10.1 \
+    crate://crates.io/id-arena/2.3.0 \
+    crate://crates.io/indexmap/2.14.0 \
+    crate://crates.io/is_terminal_polyfill/1.70.2 \
+    crate://crates.io/itoa/1.0.18 \
+    crate://crates.io/jiff/0.2.24 \
+    crate://crates.io/jiff-static/0.2.24 \
+    crate://crates.io/js-sys/0.3.98 \
+    crate://crates.io/lazy_static/1.5.0 \
+    crate://crates.io/leb128fmt/0.1.0 \
+    crate://crates.io/libc/0.2.186 \
+    crate://crates.io/libsystemd/0.7.2 \
+    crate://crates.io/linux-raw-sys/0.12.1 \
+    crate://crates.io/log/0.4.29 \
+    crate://crates.io/matchers/0.2.0 \
+    crate://crates.io/memchr/2.8.0 \
+    crate://crates.io/memoffset/0.9.1 \
+    crate://crates.io/mio/1.2.0 \
+    crate://crates.io/nix/0.29.0 \
+    crate://crates.io/nix/0.31.3 \
+    crate://crates.io/nom/8.0.0 \
+    crate://crates.io/nu-ansi-term/0.50.3 \
+    crate://crates.io/num-conv/0.2.1 \
+    crate://crates.io/num_cpus/1.17.0 \
+    crate://crates.io/num_threads/0.1.7 \
+    crate://crates.io/once_cell/1.21.4 \
+    crate://crates.io/once_cell_polyfill/1.70.2 \
+    crate://crates.io/pin-project-lite/0.2.17 \
+    crate://crates.io/portable-atomic/1.13.1 \
+    crate://crates.io/portable-atomic-util/0.2.7 \
+    crate://crates.io/powerfmt/0.2.0 \
+    crate://crates.io/prettyplease/0.2.37 \
+    crate://crates.io/proc-macro2/1.0.106 \
+    crate://crates.io/pyo3/0.28.3 \
+    crate://crates.io/pyo3-build-config/0.28.3 \
+    crate://crates.io/pyo3-ffi/0.28.3 \
+    crate://crates.io/pyo3-macros/0.28.3 \
+    crate://crates.io/pyo3-macros-backend/0.28.3 \
+    crate://crates.io/quote/1.0.45 \
+    crate://crates.io/r-efi/6.0.0 \
+    crate://crates.io/rand/0.10.1 \
+    crate://crates.io/rand_core/0.10.1 \
+    crate://crates.io/regex/1.12.3 \
+    crate://crates.io/regex-automata/0.4.14 \
+    crate://crates.io/regex-syntax/0.8.10 \
+    crate://crates.io/rustix/1.1.4 \
+    crate://crates.io/rustversion/1.0.22 \
+    crate://crates.io/semver/1.0.28 \
+    crate://crates.io/serde/1.0.228 \
+    crate://crates.io/serde_core/1.0.228 \
+    crate://crates.io/serde_derive/1.0.228 \
+    crate://crates.io/serde_json/1.0.149 \
+    crate://crates.io/sha2/0.10.9 \
+    crate://crates.io/sharded-slab/0.1.7 \
+    crate://crates.io/signal-hook/0.4.4 \
+    crate://crates.io/signal-hook-registry/1.4.8 \
+    crate://crates.io/simplelog/0.12.2 \
+    crate://crates.io/slab/0.4.12 \
     crate://crates.io/spmc/0.3.0 \
-    crate://crates.io/static_assertions/1.1.0 \
-    crate://crates.io/subtle/2.4.1 \
-    crate://crates.io/syn/1.0.107 \
-    crate://crates.io/tempfile/3.3.0 \
-    crate://crates.io/termcolor/1.1.3 \
-    crate://crates.io/thiserror/1.0.38 \
-    crate://crates.io/thiserror-impl/1.0.38 \
+    crate://crates.io/subtle/2.6.1 \
+    crate://crates.io/syn/2.0.117 \
+    crate://crates.io/target-lexicon/0.13.5 \
+    crate://crates.io/tempfile/3.27.0 \
+    crate://crates.io/termcolor/1.4.1 \
+    crate://crates.io/test-log/0.2.20 \
+    crate://crates.io/test-log-core/0.2.20 \
+    crate://crates.io/test-log-macros/0.2.20 \
+    crate://crates.io/thiserror/2.0.18 \
+    crate://crates.io/thiserror-impl/2.0.18 \
+    crate://crates.io/thread_local/1.1.9 \
     crate://crates.io/threadpool/1.8.1 \
-    crate://crates.io/time/0.3.17 \
-    crate://crates.io/time-core/0.1.0 \
-    crate://crates.io/time-macros/0.2.6 \
-    crate://crates.io/typenum/1.16.0 \
-    crate://crates.io/unicode-ident/1.0.6 \
-    crate://crates.io/urlencoding/2.1.2 \
-    crate://crates.io/uuid/0.8.2 \
-    crate://crates.io/version_check/0.9.4 \
-    crate://crates.io/wasi/0.11.0+wasi-snapshot-preview1 \
-    crate://crates.io/winapi/0.3.9 \
-    crate://crates.io/winapi-i686-pc-windows-gnu/0.4.0 \
-    crate://crates.io/winapi-util/0.1.5 \
-    crate://crates.io/winapi-x86_64-pc-windows-gnu/0.4.0 \
-    crate://crates.io/windows-sys/0.42.0 \
-    crate://crates.io/windows_aarch64_gnullvm/0.42.0 \
-    crate://crates.io/windows_aarch64_msvc/0.42.0 \
-    crate://crates.io/windows_i686_gnu/0.42.0 \
-    crate://crates.io/windows_i686_msvc/0.42.0 \
-    crate://crates.io/windows_x86_64_gnu/0.42.0 \
-    crate://crates.io/windows_x86_64_gnullvm/0.42.0 \
-    crate://crates.io/windows_x86_64_msvc/0.42.0 \
+    crate://crates.io/time/0.3.47 \
+    crate://crates.io/time-core/0.1.8 \
+    crate://crates.io/time-macros/0.2.27 \
+    crate://crates.io/tracing/0.1.44 \
+    crate://crates.io/tracing-core/0.1.36 \
+    crate://crates.io/tracing-log/0.2.0 \
+    crate://crates.io/tracing-subscriber/0.3.23 \
+    crate://crates.io/typenum/1.20.0 \
+    crate://crates.io/unicode-ident/1.0.24 \
+    crate://crates.io/unicode-xid/0.2.6 \
+    crate://crates.io/urlencoding/2.1.3 \
+    crate://crates.io/utf8parse/0.2.2 \
+    crate://crates.io/uuid/1.23.1 \
+    crate://crates.io/valuable/0.1.1 \
+    crate://crates.io/version_check/0.9.5 \
+    crate://crates.io/wasi/0.11.1+wasi-snapshot-preview1 \
+    crate://crates.io/wasip2/1.0.3+wasi-0.2.9 \
+    crate://crates.io/wasip3/0.4.0+wasi-0.3.0-rc-2026-01-06 \
+    crate://crates.io/wasm-bindgen/0.2.121 \
+    crate://crates.io/wasm-bindgen-macro/0.2.121 \
+    crate://crates.io/wasm-bindgen-macro-support/0.2.121 \
+    crate://crates.io/wasm-bindgen-shared/0.2.121 \
+    crate://crates.io/wasm-encoder/0.244.0 \
+    crate://crates.io/wasm-metadata/0.244.0 \
+    crate://crates.io/wasmparser/0.244.0 \
+    crate://crates.io/winapi-util/0.1.11 \
+    crate://crates.io/windows-link/0.2.1 \
+    crate://crates.io/windows-sys/0.61.2 \
+    crate://crates.io/wit-bindgen/0.51.0 \
+    crate://crates.io/wit-bindgen/0.57.1 \
+    crate://crates.io/wit-bindgen-core/0.51.0 \
+    crate://crates.io/wit-bindgen-rust/0.51.0 \
+    crate://crates.io/wit-bindgen-rust-macro/0.51.0 \
+    crate://crates.io/wit-component/0.244.0 \
+    crate://crates.io/wit-parser/0.244.0 \
+    crate://crates.io/zmij/1.0.21 \
 "
=20
-SRC_URI[aho-corasick-0.7.20.sha256sum] =3D "cc936419f96fa211c1b9166887b38e=
5e40b19958e5b895be7c1f93adec7071ac"
-SRC_URI[autocfg-1.1.0.sha256sum] =3D "d468802bab17cbc0cc575e9b053f41e72aa3=
6bfa6b7f55e3529ffa43161b97fa"
-SRC_URI[bitflags-1.3.2.sha256sum] =3D "bef38d45163c2f1dde094a7dfd33ccf595c=
92905c8f8f4fdc18d06fb1037718a"
-SRC_URI[block-buffer-0.10.3.sha256sum] =3D "69cce20737498f97b993470a6e536b=
8523f0af7892a4f928cceb1ac5e52ebe7e"
-SRC_URI[cc-1.0.78.sha256sum] =3D "a20104e2335ce8a659d6dd92a51a767a0c062599=
c73b343fd152cb401e828c3d"
-SRC_URI[cfg-if-1.0.0.sha256sum] =3D "baf1de4339761588bc0619e3cbc0120ee582e=
bb74b53b4efbf79117bd2da40fd"
-SRC_URI[cpufeatures-0.2.5.sha256sum] =3D "28d997bd5e24a5928dd43e46dc529867=
e207907fe0b239c3477d924f7f2ca320"
-SRC_URI[cpython-0.7.1.sha256sum] =3D "3052106c29da7390237bc2310c1928335733=
b286287754ea85e6093d2495280e"
-SRC_URI[crossbeam-0.8.2.sha256sum] =3D "2801af0d36612ae591caa9568261fddce3=
2ce6e08a7275ea334a06a4ad021a2c"
-SRC_URI[crossbeam-channel-0.5.6.sha256sum] =3D "c2dd04ddaf88237dc3b8d8f9a3=
c1004b506b54b3313403944054d23c0870c521"
-SRC_URI[crossbeam-deque-0.8.2.sha256sum] =3D "715e8152b692bba2d374b53d4875=
445368fdf21a94751410af607a5ac677d1fc"
-SRC_URI[crossbeam-epoch-0.9.13.sha256sum] =3D "01a9af1f4c2ef74bb8aa1f7e197=
06bc72d03598c8a570bb5de72243c7a9d9d5a"
-SRC_URI[crossbeam-queue-0.3.8.sha256sum] =3D "d1cfb3ea8a53f37c40dea2c7bedc=
bd88bdfae54f5e2175d6ecaff1c988353add"
-SRC_URI[crossbeam-utils-0.8.14.sha256sum] =3D "4fb766fa798726286dbbb842f17=
4001dab8abc7b627a1dd86e0b7222a95d929f"
-SRC_URI[crypto-common-0.1.6.sha256sum] =3D "1bfb12502f3fc46cca1bb51ac28df9=
d618d813cdc3d2f25b9fe775a34af26bb3"
-SRC_URI[digest-0.10.6.sha256sum] =3D "8168378f4e5023e7218c89c891c0fd8ecdb5=
e5e4f18cb78f38cf245dd021e76f"
+SRC_URI[aho-corasick-1.1.4.sha256sum] =3D "ddd31a130427c27518df266943a5308=
ed92d4b226cc639f5a8f1002816174301"
+SRC_URI[anstream-1.0.0.sha256sum] =3D "824a212faf96e9acacdbd09febd34438f8f=
711fb84e09a8916013cd7815ca28d"
+SRC_URI[anstyle-1.0.14.sha256sum] =3D "940b3a0ca603d1eade50a4846a2afffd5ef=
57a9feac2c0e2ec2e14f9ead76000"
+SRC_URI[anstyle-parse-1.0.0.sha256sum] =3D "52ce7f38b242319f7cabaa68130554=
67063ecdc9d355bbb4ce0c68908cd8130e"
+SRC_URI[anstyle-query-1.1.5.sha256sum] =3D "40c48f72fd53cd289104fc64099abc=
a73db4166ad86ea0b4341abe65af83dadc"
+SRC_URI[anstyle-wincon-3.0.11.sha256sum] =3D "291e6a250ff86cd4a820112fb889=
8808a366d8f9f58ce16d1f538353ad55747d"
+SRC_URI[anyhow-1.0.102.sha256sum] =3D "7f202df86484c868dbad7eaa557ef785d5c=
66295e41b460ef922eca0723b842c"
+SRC_URI[autocfg-1.5.0.sha256sum] =3D "c08606f8c3cbf4ce6ec8e28fb0014a2c0867=
08fe954eaa885384a6165172e7e8"
+SRC_URI[bitflags-2.11.1.sha256sum] =3D "c4512299f36f043ab09a583e57bceb5a5a=
ab7a73db1805848e8fef3c9e8c78b3"
+SRC_URI[block-buffer-0.10.4.sha256sum] =3D "3078c7629b62d3f0439517fa394996=
acacc5cbc91c5a20d8c658e77abd503a71"
+SRC_URI[bumpalo-3.20.2.sha256sum] =3D "5d20789868f4b01b2f2caec9f5c4e0213b4=
1e3e5702a50157d699ae31ced2fcb"
+SRC_URI[cfg-if-1.0.4.sha256sum] =3D "9330f8b2ff13f34540b44e946ef3511182572=
7b38d33286ef986142615121801"
+SRC_URI[cfg_aliases-0.2.1.sha256sum] =3D "613afe47fcd5fac7ccf1db93babcb082=
c5994d996f20b8b159f2ad1658eb5724"
+SRC_URI[chacha20-0.10.0.sha256sum] =3D "6f8d983286843e49675a4b7a2d174efe13=
6dc93a18d69130dd18198a6c167601"
+SRC_URI[colorchoice-1.0.5.sha256sum] =3D "1d07550c9036bf2ae0c684c4297d503f=
838287c83c53686d05370d0e139ae570"
+SRC_URI[cpufeatures-0.2.17.sha256sum] =3D "59ed5838eebb26a2bb2e58f6d5b5316=
989ae9d08bab10e0e6d103e656d1b0280"
+SRC_URI[cpufeatures-0.3.0.sha256sum] =3D "8b2a41393f66f16b0823bb79094d54ac=
5fbd34ab292ddafb9a0456ac9f87d201"
+SRC_URI[crypto-common-0.1.7.sha256sum] =3D "78c8292055d1c1df0cce5d180393dc=
8cce0abec0a7102adb6c7b1eef6016d60a"
+SRC_URI[deranged-0.5.8.sha256sum] =3D "7cd812cc2bc1d69d4764bd80df88b4317ea=
ef9e773c75226407d9bc0876b211c"
+SRC_URI[digest-0.10.7.sha256sum] =3D "9ed9a281f7bc9b7576e61468ba615a66a5c8=
cfdff42420a70aa82701a3b1e292"
 SRC_URI[encoding-0.2.33.sha256sum] =3D "6b0d943856b990d12d3b55b359144ff341=
533e516d94098b1d3fc1ac666d36ec"
 SRC_URI[encoding-index-japanese-1.20141219.5.sha256sum] =3D "04e8b2ff42e9a=
05335dbf8b5c6f7567e5591d0d916ccef4e0b1710d32a0d0c91"
 SRC_URI[encoding-index-korean-1.20141219.5.sha256sum] =3D "4dc33fb8e6bcba2=
13fe2f14275f0963fd16f0a02c878e3095ecfdf5bee529d81"
@@ -132,85 +181,126 @@ SRC_URI[encoding-index-simpchinese-1.20141219.5.sha2=
56sum] =3D "d87a7194909b9118fc
 SRC_URI[encoding-index-singlebyte-1.20141219.5.sha256sum] =3D "3351d5acffb=
224af9ca265f435b859c7c01537c0849754d3db3fdf2bfe2ae84a"
 SRC_URI[encoding-index-tradchinese-1.20141219.5.sha256sum] =3D "fd0e20d568=
8ce3cab59eb3ef3a2083a5c77bf496cb798dc6fcdb75f323890c18"
 SRC_URI[encoding_index_tests-0.1.4.sha256sum] =3D "a246d82be1c9d791c5dfde9=
a2bd045fc3cbba3fa2b11ad558f27d01712f00569"
-SRC_URI[env_logger-0.10.0.sha256sum] =3D "85cdab6a89accf66733ad5a1693a4dcc=
ed6aeff64602b634530dd73c1f3ee9f0"
-SRC_URI[errno-0.2.8.sha256sum] =3D "f639046355ee4f37944e44f60642c6f3a7efa3=
cf6b78c78a0d989a8ce6c396a1"
-SRC_URI[errno-dragonfly-0.1.2.sha256sum] =3D "aa68f1b12764fab894d2755d2518=
754e71b4fd80ecfb822714a1206c2aab39bf"
-SRC_URI[fastrand-1.8.0.sha256sum] =3D "a7a407cfaa3385c4ae6b23e84623d48c279=
8d06e3e6a1878f7f59f17b3f86499"
-SRC_URI[generic-array-0.14.6.sha256sum] =3D "bff49e947297f3312447abdca79f4=
5f4738097cc82b06e72054d2223f601f1b9"
-SRC_URI[getrandom-0.2.8.sha256sum] =3D "c05aeb6a22b8f62540c194aac980f2115a=
f067bfe15a0734d7277a768d396b31"
-SRC_URI[hermit-abi-0.1.19.sha256sum] =3D "62b467343b94ba476dcb2500d242dadb=
b39557df889310ac77c5d99100aaac33"
-SRC_URI[hermit-abi-0.2.6.sha256sum] =3D "ee512640fe35acbfb4bb779db6f0d8070=
4c2cacfa2e39b601ef3e3f47d1ae4c7"
+SRC_URI[env_filter-1.0.1.sha256sum] =3D "32e90c2accc4b07a8456ea0debdc2e758=
7bdd890680d71173a15d4ae604f6eef"
+SRC_URI[env_logger-0.11.10.sha256sum] =3D "0621c04f2196ac3f488dd583365b9c0=
9be011a4ab8b9f37248ffcc8f6198b56a"
+SRC_URI[equivalent-1.0.2.sha256sum] =3D "877a4ace8713b0bcf2a4e7eec82529c02=
9f1d0619886d18145fea96c3ffe5c0f"
+SRC_URI[errno-0.3.14.sha256sum] =3D "39cab71617ae0d63f51a36d69f866391735b5=
1691dbda63cf6f96d042b63efeb"
+SRC_URI[fastrand-2.4.1.sha256sum] =3D "9f1f227452a390804cdb637b74a86990f2a=
7d7ba4b7d5693aac9b4dd6defd8d6"
+SRC_URI[foldhash-0.1.5.sha256sum] =3D "d9c4f5dac5e15c24eb999c26181a6ca40b3=
9fe946cbe4c263c7209467bc83af2"
+SRC_URI[futures-core-0.3.32.sha256sum] =3D "7e3450815272ef58cec6d564423f6e=
755e25379b217b0bc688e295ba24df6b1d"
+SRC_URI[futures-task-0.3.32.sha256sum] =3D "037711b3d59c33004d3856fbdc83b9=
9d4ff37a24768fa1be9ce3538a1cde4393"
+SRC_URI[futures-util-0.3.32.sha256sum] =3D "389ca41296e6190b48053de0321d02=
a77f32f8a5d2461dd38762c0593805c6d6"
+SRC_URI[generic-array-0.14.7.sha256sum] =3D "85649ca51fd72272d7821adaf274a=
d91c288277713d9c18820d8499a7ff69e9a"
+SRC_URI[getrandom-0.4.2.sha256sum] =3D "0de51e6874e94e7bf76d726fc5d13ba782=
deca734ff60d5bb2fb2607c7406555"
+SRC_URI[hashbrown-0.15.5.sha256sum] =3D "9229cfe53dfd69f0609a49f65461bd930=
01ea1ef889cd5529dd176593f5338a1"
+SRC_URI[hashbrown-0.17.1.sha256sum] =3D "ed5909b6e89a2db4456e54cd5f673791d=
7eca6732202bbf2a9cc504fe2f9b84a"
+SRC_URI[heck-0.5.0.sha256sum] =3D "2304e00983f87ffb38b55b444b5e3b60a884b5d=
30c0fca7d82fe33449bbe55ea"
+SRC_URI[hermit-abi-0.5.2.sha256sum] =3D "fc0fef456e4baa96da950455cd02c081c=
a953b141298e41db3fc7e36b1da849c"
 SRC_URI[hmac-0.12.1.sha256sum] =3D "6c49c37c09c17a53d937dfbb742eb3a961d65a=
994e6bcdcf37e7399d0cc8ab5e"
-SRC_URI[httparse-1.8.0.sha256sum] =3D "d897f394bad6a705d5f4104762e116a7563=
9e470d80901eed05a860a95cb1904"
-SRC_URI[humantime-2.1.0.sha256sum] =3D "9a3a5bfb195931eeb336b2a7b4d761daec=
841b97f947d34394601737a7bba5e4"
-SRC_URI[instant-0.1.12.sha256sum] =3D "7a5bbe824c507c5da5956355e86a746d82e=
0e1464f65d862cc5e71da70e94b2c"
-SRC_URI[io-lifetimes-1.0.3.sha256sum] =3D "46112a93252b123d31a119a8d1a1ac1=
9deac4fac6e0e8b0df58f0d4e5870e63c"
-SRC_URI[is-terminal-0.4.1.sha256sum] =3D "927609f78c2913a6f6ac3c27a4fe87f4=
3e2a35367c0c4b0f8265e8f49a104330"
-SRC_URI[itoa-1.0.5.sha256sum] =3D "fad582f4b9e86b6caa621cabeb0963332d92eea=
04729ab12892c2533951e6440"
-SRC_URI[libc-0.2.138.sha256sum] =3D "db6d7e329c562c5dfab7a46a2afabc8b987ab=
9a4834c9d1ca04dc54c1546cef8"
-SRC_URI[libsystemd-0.5.0.sha256sum] =3D "8144587c71c16756b1055d3dcb0c75cb6=
05a10ecd6523cc33702d5f90902bf6d"
-SRC_URI[linux-raw-sys-0.1.4.sha256sum] =3D "f051f77a7c8e6957c0696eac88f26b=
0117e54f52d3fc682ab19397a8812846a4"
-SRC_URI[log-0.4.17.sha256sum] =3D "abb12e687cfb44aa40f41fc3978ef76448f9b60=
38cad6aef4259d3c095a2382e"
-SRC_URI[memchr-2.5.0.sha256sum] =3D "2dffe52ecf27772e601905b7522cb4ef790d2=
cc203488bbd0e2fe85fcb74566d"
-SRC_URI[memoffset-0.6.5.sha256sum] =3D "5aa361d4faea93603064a027415f07bd8e=
1d5c88c9fbf68bf56a285428fd79ce"
-SRC_URI[memoffset-0.7.1.sha256sum] =3D "5de893c32cde5f383baa4c04c5d6dbdd73=
5cfd4a794b0debdb2bb1b421da5ff4"
-SRC_URI[minimal-lexical-0.2.1.sha256sum] =3D "68354c5c6bd36d73ff3feceb05ef=
a59b6acb7626617f4962be322a825e61f79a"
-SRC_URI[mio-0.8.5.sha256sum] =3D "e5d732bc30207a6423068df043e3d02e0735b155=
ad7ce1a6f76fe2baa5b158de"
-SRC_URI[nix-0.23.2.sha256sum] =3D "8f3790c00a0150112de0f4cd161e3d7fc4b2d8a=
5542ffc35f099a2562aecb35c"
-SRC_URI[nix-0.26.1.sha256sum] =3D "46a58d1d356c6597d08cde02c2f09d785b09e28=
711837b1ed667dc652c08a694"
-SRC_URI[nom-7.1.1.sha256sum] =3D "a8903e5a29a317527874d0402f867152a3d21c90=
8bb0b933e416c65e301d4c36"
-SRC_URI[num-traits-0.2.15.sha256sum] =3D "578ede34cf02f8924ab9447f50c28075=
b4d3e5b269972345e7e0372b38c6cdcd"
-SRC_URI[num_cpus-1.14.0.sha256sum] =3D "f6058e64324c71e02bc2b150e4f3bc8286=
db6c83092132ffa3f6b1eab0f9def5"
-SRC_URI[num_threads-0.1.6.sha256sum] =3D "2819ce041d2ee131036f4fc9d6ae7ae1=
25a3a40e97ba64d04fe799ad9dabbb44"
-SRC_URI[once_cell-1.16.0.sha256sum] =3D "86f0b0d4bf799edbc74508c1e8bf170ff=
5f41238e5f8225603ca7caaae2b7860"
-SRC_URI[paste-1.0.11.sha256sum] =3D "d01a5bd0424d00070b0098dd17ebca6f961a9=
59dead1dbcbbbc1d1cd8d3deeba"
-SRC_URI[pin-utils-0.1.0.sha256sum] =3D "8b870d8c151b6f2fb93e84a13146138f05=
d02ed11c7e7c54f8826aaaf7c9f184"
-SRC_URI[ppv-lite86-0.2.17.sha256sum] =3D "5b40af805b3121feab8a3c29f04d8ad2=
62fa8e0561883e7653e024ae4479e6de"
-SRC_URI[proc-macro2-1.0.49.sha256sum] =3D "57a8eca9f9c4ffde41714334dee7775=
96264c7825420f521abc92b5b5deb63a5"
-SRC_URI[python3-sys-0.7.1.sha256sum] =3D "49f8b50d72fb3015735aa403eebf19bb=
d72c093bfeeae24ee798be5f2f1aab52"
-SRC_URI[quote-1.0.23.sha256sum] =3D "8856d8364d252a14d474036ea1358d63c9e69=
65c8e5c1885c18f73d70bff9c7b"
-SRC_URI[rand-0.8.5.sha256sum] =3D "34af8d1a0e25924bc5b7c43c079c942339d8f0a=
8b57c39049bef581b46327404"
-SRC_URI[rand_chacha-0.3.1.sha256sum] =3D "e6c10a63a0fa32252be49d21e7709d4d=
4baf8d231c2dbce1eaa8141b9b127d88"
-SRC_URI[rand_core-0.6.4.sha256sum] =3D "ec0be4795e2f6a28069bec0b5ff3e2ac9b=
afc99e6a9a7dc3547996c5c816922c"
-SRC_URI[redox_syscall-0.2.16.sha256sum] =3D "fb5a58c1855b4b6819d5901215560=
3f0b22ad30cad752600aadfcb695265519a"
-SRC_URI[regex-1.7.0.sha256sum] =3D "e076559ef8e241f2ae3479e36f97bd5741c033=
0689e217ad51ce2c76808b868a"
-SRC_URI[regex-syntax-0.6.28.sha256sum] =3D "456c603be3e8d448b072f410900c09=
faf164fbce2d480456f50eea6e25f9c848"
-SRC_URI[remove_dir_all-0.5.3.sha256sum] =3D "3acd125665422973a33ac9d3dd2df=
85edad0f4ae9b00dafb1a05e43a9f5ef8e7"
-SRC_URI[rustix-0.36.5.sha256sum] =3D "a3807b5d10909833d3e9acd1eb5fb988f793=
76ff10fce42937de71a449c4c588"
-SRC_URI[scopeguard-1.1.0.sha256sum] =3D "d29ab0c6d3fc0ee92fe66e2d99f700eab=
17a8d57d1c1d3b748380fb20baa78cd"
-SRC_URI[serde-1.0.151.sha256sum] =3D "97fed41fc1a24994d044e6db6935e69511a1=
153b52c15eb42493b26fa87feba0"
-SRC_URI[serde_derive-1.0.151.sha256sum] =3D "255abe9a125a985c05190d687b320=
c12f9b1f0b99445e608c21ba0782c719ad8"
-SRC_URI[sha2-0.10.6.sha256sum] =3D "82e6b795fe2e3b1e845bafcb27aa35405c4d47=
cdfc92af5fc8d3002f76cebdc0"
-SRC_URI[signal-hook-0.3.14.sha256sum] =3D "a253b5e89e2698464fc26b545c9edce=
b338e18a89effeeecfea192c3025be29d"
-SRC_URI[signal-hook-registry-1.4.0.sha256sum] =3D "e51e73328dc4ac0c7ccbda3=
a494dfa03df1de2f46018127f60c693f2648455b0"
-SRC_URI[simplelog-0.12.0.sha256sum] =3D "48dfff04aade74dd495b007c831cd6f4e=
0cee19c344dd9dc0884c0289b70a786"
+SRC_URI[httparse-1.10.1.sha256sum] =3D "6dbf3de79e51f3d586ab4cb9d5c3e2c14a=
a28ed23d180cf89b4df0454a69cc87"
+SRC_URI[id-arena-2.3.0.sha256sum] =3D "3d3067d79b975e8844ca9eb072e16b31c3c=
1c36928edf9c6789548c524d0d954"
+SRC_URI[indexmap-2.14.0.sha256sum] =3D "d466e9454f08e4a911e14806c24e16fba1=
b4c121d1ea474396f396069cf949d9"
+SRC_URI[is_terminal_polyfill-1.70.2.sha256sum] =3D "a6cb138bb79a146c1bd460=
005623e142ef0181e3d0219cb493e02f7d08a35695"
+SRC_URI[itoa-1.0.18.sha256sum] =3D "8f42a60cbdf9a97f5d2305f08a87dc4e09308d=
1276d28c869c684d7777685682"
+SRC_URI[jiff-0.2.24.sha256sum] =3D "f00b5dbd620d61dfdcb6007c9c1f6054ebd753=
19f163d886a9055cec1155073d"
+SRC_URI[jiff-static-0.2.24.sha256sum] =3D "e000de030ff8022ea1da3f466fbb0f3=
a809f5e51ed31f6dd931c35181ad8e6d7"
+SRC_URI[js-sys-0.3.98.sha256sum] =3D "67df7112613f8bfd9150013a0314e196f480=
0d3201ae742489d999db2f979f08"
+SRC_URI[lazy_static-1.5.0.sha256sum] =3D "bbd2bcb4c963f2ddae06a2efc7e9f359=
1312473c50c6685e1f298068316e66fe"
+SRC_URI[leb128fmt-0.1.0.sha256sum] =3D "09edd9e8b54e49e587e4f6295a7d29c3ea=
94d469cb40ab8ca70b288248a81db2"
+SRC_URI[libc-0.2.186.sha256sum] =3D "68ab91017fe16c622486840e4c83c9a37afef=
f978bd239b5293d61ece587de66"
+SRC_URI[libsystemd-0.7.2.sha256sum] =3D "19c97a761fc86953c5b885422b22c891d=
bf5bcb9dcc99d0110d6ce4c052759f0"
+SRC_URI[linux-raw-sys-0.12.1.sha256sum] =3D "32a66949e030da00e8c7d4434b251=
670a91556f4144941d37452769c25d58a53"
+SRC_URI[log-0.4.29.sha256sum] =3D "5e5032e24019045c762d3c0f28f5b6b8bbf3856=
3a65908389bf7978758920897"
+SRC_URI[matchers-0.2.0.sha256sum] =3D "d1525a2a28c7f4fa0fc98bb91ae755d1e2d=
1505079e05539e35bc876b5d65ae9"
+SRC_URI[memchr-2.8.0.sha256sum] =3D "f8ca58f447f06ed17d5fc4043ce1b10dd205e=
060fb3ce5b979b8ed8e59ff3f79"
+SRC_URI[memoffset-0.9.1.sha256sum] =3D "488016bfae457b036d996092f6cb448677=
611ce4449e970ceaf42695203f218a"
+SRC_URI[mio-1.2.0.sha256sum] =3D "50b7e5b27aa02a74bac8c3f23f448f8d87ff11f9=
2d3aac1a6ed369ee08cc56c1"
+SRC_URI[nix-0.29.0.sha256sum] =3D "71e2746dc3a24dd78b3cfcb7be93368c6de9963=
d30f43a6a73998a9cf4b17b46"
+SRC_URI[nix-0.31.3.sha256sum] =3D "cf20d2fde8ff38632c426f1165ed7436270b44f=
199fc55284c38276f9db47c3d"
+SRC_URI[nom-8.0.0.sha256sum] =3D "df9761775871bdef83bee530e60050f7e54b1105=
350d6884eb0fb4f46c2f9405"
+SRC_URI[nu-ansi-term-0.50.3.sha256sum] =3D "7957b9740744892f114936ab4a57b3=
f487491bbeafaf8083688b16841a4240e5"
+SRC_URI[num-conv-0.2.1.sha256sum] =3D "c6673768db2d862beb9b39a78fdcb1a6943=
9615d5794a1be50caa9bc92c81967"
+SRC_URI[num_cpus-1.17.0.sha256sum] =3D "91df4bbde75afed763b708b7eee1e8e765=
1e02d97f6d5dd763e89367e957b23b"
+SRC_URI[num_threads-0.1.7.sha256sum] =3D "5c7398b9c8b70908f6371f47ed367379=
07c87c52af34c268fed0bf0ceb92ead9"
+SRC_URI[once_cell-1.21.4.sha256sum] =3D "9f7c3e4beb33f85d45ae3e3a179218570=
6c8e16d043238c593331cc7cd313b50"
+SRC_URI[once_cell_polyfill-1.70.2.sha256sum] =3D "384b8ab6d37215f3c5301a95=
a4accb5d64aa607f1fcb26a11b5303878451b4fe"
+SRC_URI[pin-project-lite-0.2.17.sha256sum] =3D "a89322df9ebe1c1578d689c923=
18e070967d1042b512afbe49518723f4e6d5cd"
+SRC_URI[portable-atomic-1.13.1.sha256sum] =3D "c33a9471896f1c69cecef8d20cb=
e2f7accd12527ce60845ff44c153bb2a21b49"
+SRC_URI[portable-atomic-util-0.2.7.sha256sum] =3D "c2a106d1259c23fac8e5432=
72398ae0e3c0b8d33c88ed73d0cc71b0f1d902618"
+SRC_URI[powerfmt-0.2.0.sha256sum] =3D "439ee305def115ba05938db6eb1644ff941=
65c5ab5e9420d1c1bcedbba909391"
+SRC_URI[prettyplease-0.2.37.sha256sum] =3D "479ca8adacdd7ce8f1fb39ce9ecccb=
fe93a3f1344b3d0d97f20bc0196208f62b"
+SRC_URI[proc-macro2-1.0.106.sha256sum] =3D "8fd00f0bb2e90d81d1044c2b32617f=
68fcb9fa3bb7640c23e9c748e53fb30934"
+SRC_URI[pyo3-0.28.3.sha256sum] =3D "91fd8e38a3b50ed1167fb981cd6fd60147e091=
784c427b8f7183a7ee32c31c12"
+SRC_URI[pyo3-build-config-0.28.3.sha256sum] =3D "e368e7ddfdeb98c9bca7f8383=
be1648fd84ab466bf2bc015e94008db6d35611e"
+SRC_URI[pyo3-ffi-0.28.3.sha256sum] =3D "7f29e10af80b1f7ccaf7f69eace800a03e=
cd13e883acfacc1e5d0988605f651e"
+SRC_URI[pyo3-macros-0.28.3.sha256sum] =3D "df6e520eff47c45997d2fc7dd8214b2=
5dd1310918bbb2642156ef66a67f29813"
+SRC_URI[pyo3-macros-backend-0.28.3.sha256sum] =3D "c4cdc218d835738f81c2338=
f822078af45b4afdf8b2e33cbb5916f108b813acb"
+SRC_URI[quote-1.0.45.sha256sum] =3D "41f2619966050689382d2b44f664f4bc593e1=
29785a36d6ee376ddf37259b924"
+SRC_URI[r-efi-6.0.0.sha256sum] =3D "f8dcc9c7d52a811697d2151c701e0d08956f92=
b0e24136cf4cf27b57a6a0d9bf"
+SRC_URI[rand-0.10.1.sha256sum] =3D "d2e8e8bcc7961af1fdac401278c6a831614941=
f6164ee3bf4ce61b7edb162207"
+SRC_URI[rand_core-0.10.1.sha256sum] =3D "63b8176103e19a2643978565ca18b5054=
9f6101881c443590420e4dc998a3c69"
+SRC_URI[regex-1.12.3.sha256sum] =3D "e10754a14b9137dd7b1e3e5b0493cc9171fdd=
105e0ab477f51b72e7f3ac0e276"
+SRC_URI[regex-automata-0.4.14.sha256sum] =3D "6e1dd4122fc1595e816261894547=
6892eefca7b88c52820e74af6262213cae8f"
+SRC_URI[regex-syntax-0.8.10.sha256sum] =3D "dc897dd8d9e8bd1ed8cdad82b5966c=
3e0ecae09fb1907d58efaa013543185d0a"
+SRC_URI[rustix-1.1.4.sha256sum] =3D "b6fe4565b9518b83ef4f91bb47ce29620ca82=
8bd32cb7e408f0062e9930ba190"
+SRC_URI[rustversion-1.0.22.sha256sum] =3D "b39cdef0fa800fc44525c84ccb54a02=
9961a8215f9619753635a9c0d2538d46d"
+SRC_URI[semver-1.0.28.sha256sum] =3D "8a7852d02fc848982e0c167ef163aaff9cd9=
1dc640ba85e263cb1ce46fae51cd"
+SRC_URI[serde-1.0.228.sha256sum] =3D "9a8e94ea7f378bd32cbbd37198a4a9143618=
0c5bb472411e48b5ec2e2124ae9e"
+SRC_URI[serde_core-1.0.228.sha256sum] =3D "41d385c7d4ca58e59fc732af25c3983=
b67ac852c1a25000afe1175de458b67ad"
+SRC_URI[serde_derive-1.0.228.sha256sum] =3D "d540f220d3187173da220f885ab66=
608367b6574e925011a9353e4badda91d79"
+SRC_URI[serde_json-1.0.149.sha256sum] =3D "83fc039473c5595ace860d8c4fafa22=
0ff474b3fc6bfdb4293327f1a37e94d86"
+SRC_URI[sha2-0.10.9.sha256sum] =3D "a7507d819769d01a365ab707794a4084392c82=
4f54a7a6a7862f8c3d0892b283"
+SRC_URI[sharded-slab-0.1.7.sha256sum] =3D "f40ca3c46823713e0d4209592e8d6e8=
26aa57e928f09752619fc696c499637f6"
+SRC_URI[signal-hook-0.4.4.sha256sum] =3D "b2a0c28ca5908dbdbcd52e6fdaa00358=
ab88637f8ab33e1f188dd510eb44b53d"
+SRC_URI[signal-hook-registry-1.4.8.sha256sum] =3D "c4db69cba1110affc0e9f7b=
cd48bbf87b3f4fc7c61fc9155afd4c469eb3d6c1b"
+SRC_URI[simplelog-0.12.2.sha256sum] =3D "16257adbfaef1ee58b1363bdc0664c9b8=
e1e30aed86049635fb5f147d065a9c0"
+SRC_URI[slab-0.4.12.sha256sum] =3D "0c790de23124f9ab44544d7ac05d60440adc58=
6479ce501c1d6d7da3cd8c9cf5"
 SRC_URI[spmc-0.3.0.sha256sum] =3D "02a8428da277a8e3a15271d79943e80ccc2ef25=
4e78813a166a08d65e4c3ece5"
-SRC_URI[static_assertions-1.1.0.sha256sum] =3D "a2eb9349b6444b326872e140eb=
1cf5e7c522154d69e7a0ffb0fb81c06b37543f"
-SRC_URI[subtle-2.4.1.sha256sum] =3D "6bdef32e8150c2a081110b42772ffe7d7c903=
2b606bc226c8260fd97e0976601"
-SRC_URI[syn-1.0.107.sha256sum] =3D "1f4064b5b16e03ae50984a5a8ed5d4f8803e6b=
c1fd170a3cda91a1be4b18e3f5"
-SRC_URI[tempfile-3.3.0.sha256sum] =3D "5cdb1ef4eaeeaddc8fbd371e5017057064a=
f0911902ef36b39801f67cc6d79e4"
-SRC_URI[termcolor-1.1.3.sha256sum] =3D "bab24d30b911b2376f3a13cc2cd443142f=
0c81dda04c118693e35b3835757755"
-SRC_URI[thiserror-1.0.38.sha256sum] =3D "6a9cd18aa97d5c45c6603caea1da66287=
90b37f7a34b6ca89522331c5180fed0"
-SRC_URI[thiserror-impl-1.0.38.sha256sum] =3D "1fb327af4685e4d03fa8cbcf1716=
380da910eeb2bb8be417e7f9fd3fb164f36f"
+SRC_URI[subtle-2.6.1.sha256sum] =3D "13c2bddecc57b384dee18652358fb23172fac=
b8a2c51ccc10d74c157bdea3292"
+SRC_URI[syn-2.0.117.sha256sum] =3D "e665b8803e7b1d2a727f4023456bbbbe74da67=
099c585258af0ad9c5013b9b99"
+SRC_URI[target-lexicon-0.13.5.sha256sum] =3D "adb6935a6f5c20170eeceb1a3835=
a49e12e19d792f6dd344ccc76a985ca5a6ca"
+SRC_URI[tempfile-3.27.0.sha256sum] =3D "32497e9a4c7b38532efcdebeef879707aa=
9f794296a4f0244f6f69e9bc8574bd"
+SRC_URI[termcolor-1.4.1.sha256sum] =3D "06794f8f6c5c898b3275aebefa6b8a1cb2=
4cd2c6c79397ab15774837a0bc5755"
+SRC_URI[test-log-0.2.20.sha256sum] =3D "2f46bf474f0a4afebf92f076d54fd5e634=
23d9438b8c278a3d2ccb0f47f7cdb3"
+SRC_URI[test-log-core-0.2.20.sha256sum] =3D "37d4d41320b48bc4a211a9021678f=
cc0c99569b594ea31c93735b8e517102b4c"
+SRC_URI[test-log-macros-0.2.20.sha256sum] =3D "9beb9249a81e430dffd42400a49=
019bcf548444f1968ff23080a625de0d4d320"
+SRC_URI[thiserror-2.0.18.sha256sum] =3D "4288b5bcbc7920c07a1149a35cf9590a2=
aa808e0bc1eafaade0b80947865fbc4"
+SRC_URI[thiserror-impl-2.0.18.sha256sum] =3D "ebc4ee7f67670e9b64d05fa4253e=
753e016c6c95ff35b89b7941d6b856dec1d5"
+SRC_URI[thread_local-1.1.9.sha256sum] =3D "f60246a4944f24f6e018aa17cdeffb7=
818b76356965d03b07d6a9886e8962185"
 SRC_URI[threadpool-1.8.1.sha256sum] =3D "d050e60b33d41c19108b32cea32164033=
a9013fe3b46cbd4457559bfbf77afaa"
-SRC_URI[time-0.3.17.sha256sum] =3D "a561bf4617eebd33bca6434b988f39ed798e52=
7f51a1e797d0ee4f61c0a38376"
-SRC_URI[time-core-0.1.0.sha256sum] =3D "2e153e1f1acaef8acc537e68b44906d2db=
6436e2b35ac2c6b42640fff91f00fd"
-SRC_URI[time-macros-0.2.6.sha256sum] =3D "d967f99f534ca7e495c575c62638eebc=
2898a8c84c119b89e250477bc4ba16b2"
-SRC_URI[typenum-1.16.0.sha256sum] =3D "497961ef93d974e23eb6f433eb5fe1b7930=
b659f06d12dec6fc44a8f554c0bba"
-SRC_URI[unicode-ident-1.0.6.sha256sum] =3D "84a22b9f218b40614adcb3f4ff08b7=
03773ad44fa9423e4e0d346d5db86e4ebc"
-SRC_URI[urlencoding-2.1.2.sha256sum] =3D "e8db7427f936968176eaa7cdf81b7f98=
b980b18495ec28f1b5791ac3bfe3eea9"
-SRC_URI[uuid-0.8.2.sha256sum] =3D "bc5cf98d8186244414c848017f0e2676b3fcb46=
807f6668a97dfe67359a3c4b7"
-SRC_URI[version_check-0.9.4.sha256sum] =3D "49874b5167b65d7193b8aba1567f5c=
7d93d001cafc34600cee003eda787e483f"
-SRC_URI[wasi-0.11.0+wasi-snapshot-preview1.sha256sum] =3D "9c8d87e72b64a3b=
4db28d11ce29237c246188f4f51057d65a7eab63b7987e423"
-SRC_URI[winapi-0.3.9.sha256sum] =3D "5c839a674fcd7a98952e593242ea400abe939=
92746761e38641405d28b00f419"
-SRC_URI[winapi-i686-pc-windows-gnu-0.4.0.sha256sum] =3D "ac3b87c63620426dd=
9b991e5ce0329eff545bccbbb34f3be09ff6fb6ab51b7b6"
-SRC_URI[winapi-util-0.1.5.sha256sum] =3D "70ec6ce85bb158151cae5e5c87f95a8e=
97d2c0c4b001223f33a334e3ce5de178"
-SRC_URI[winapi-x86_64-pc-windows-gnu-0.4.0.sha256sum] =3D "712e227841d057c=
1ee1cd2fb22fa7e5a5461ae8e48fa2ca79ec42cfc1931183f"
-SRC_URI[windows-sys-0.42.0.sha256sum] =3D "5a3e1820f08b8513f676f7ab6c1f99f=
f312fb97b553d30ff4dd86f9f15728aa7"
-SRC_URI[windows_aarch64_gnullvm-0.42.0.sha256sum] =3D "41d2aa71f6f0cbe00ae=
5167d90ef3cfe66527d6f613ca78ac8024c3ccab9a19e"
-SRC_URI[windows_aarch64_msvc-0.42.0.sha256sum] =3D "dd0f252f5a35cac83d6311=
b2e795981f5ee6e67eb1f9a7f64eb4500fbc4dcdb4"
-SRC_URI[windows_i686_gnu-0.42.0.sha256sum] =3D "fbeae19f6716841636c28d6953=
75df17562ca208b2b7d0dc47635a50ae6c5de7"
-SRC_URI[windows_i686_msvc-0.42.0.sha256sum] =3D "84c12f65daa39dd2babe6e442=
988fc329d6243fdce47d7d2d155b8d874862246"
-SRC_URI[windows_x86_64_gnu-0.42.0.sha256sum] =3D "bf7b1b21b5362cbc318f6861=
50e5bcea75ecedc74dd157d874d754a2ca44b0ed"
-SRC_URI[windows_x86_64_gnullvm-0.42.0.sha256sum] =3D "09d525d2ba30eeb32976=
65bd434a54297e4170c7f1a44cad4ef58095b4cd2028"
-SRC_URI[windows_x86_64_msvc-0.42.0.sha256sum] =3D "f40009d85759725a34da6d8=
9a94e63d7bdc50a862acf0dbc7c8e488f1edcb6f5"
+SRC_URI[time-0.3.47.sha256sum] =3D "743bd48c283afc0388f9b8827b976905fb217a=
d9e647fae3a379a9283c4def2c"
+SRC_URI[time-core-0.1.8.sha256sum] =3D "7694e1cfe791f8d31026952abf09c69ca6=
f6fa4e1a1229e18988f06a04a12dca"
+SRC_URI[time-macros-0.2.27.sha256sum] =3D "2e70e4c5a0e0a8a4823ad65dfe1a693=
0e4f4d756dcd9dd7939022b5e8c501215"
+SRC_URI[tracing-0.1.44.sha256sum] =3D "63e71662fa4b2a2c3a26f570f037eb95bb1=
f85397f3cd8076caed2f026a6d100"
+SRC_URI[tracing-core-0.1.36.sha256sum] =3D "db97caf9d906fbde555dd62fa95ddb=
a9eecfd14cb388e4f491a66d74cd5fb79a"
+SRC_URI[tracing-log-0.2.0.sha256sum] =3D "ee855f1f400bd0e5c02d150ae5de3840=
039a3f54b025156404e34c23c03f47c3"
+SRC_URI[tracing-subscriber-0.3.23.sha256sum] =3D "cb7f578e5945fb242538965c=
2d0b04418d38ec25c79d160cd279bf0731c8d319"
+SRC_URI[typenum-1.20.0.sha256sum] =3D "40ce102ab67701b8526c123c1bab5cbe42d=
7040ccfd0f64af1a385808d2f43de"
+SRC_URI[unicode-ident-1.0.24.sha256sum] =3D "e6e4313cd5fcd3dad5cafa179702e=
2b244f760991f45397d14d4ebf38247da75"
+SRC_URI[unicode-xid-0.2.6.sha256sum] =3D "ebc1c04c71510c7f702b52b7c350734c=
9ff1295c464a03335b00bb84fc54f853"
+SRC_URI[urlencoding-2.1.3.sha256sum] =3D "daf8dba3b7eb870caf1ddeed7bc9d2a0=
49f3cfdfae7cb521b087cc33ae4c49da"
+SRC_URI[utf8parse-0.2.2.sha256sum] =3D "06abde3611657adf66d383f00b093d7fae=
cc7fa57071cce2578660c9f1010821"
+SRC_URI[uuid-1.23.1.sha256sum] =3D "ddd74a9687298c6858e9b88ec8935ec45d22e8=
fd5e6394fa1bd4e99a87789c76"
+SRC_URI[valuable-0.1.1.sha256sum] =3D "ba73ea9cf16a25df0c8caa16c51acb937d5=
712a8429db78a3ee29d5dcacd3a65"
+SRC_URI[version_check-0.9.5.sha256sum] =3D "0b928f33d975fc6ad9f86c8f283853=
ad26bdd5b10b7f1542aa2fa15e2289105a"
+SRC_URI[wasi-0.11.1+wasi-snapshot-preview1.sha256sum] =3D "ccf3ec651a847eb=
01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
+SRC_URI[wasip2-1.0.3+wasi-0.2.9.sha256sum] =3D "20064672db26d7cdc89c7798c4=
8a0fdfac8213434a1186e5ef29fd560ae223d6"
+SRC_URI[wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06.sha256sum] =3D "5428f8bf88ea=
5ddc08faddef2ac4a67e390b88186c703ce6dbd955e1c145aca5"
+SRC_URI[wasm-bindgen-0.2.121.sha256sum] =3D "49ace1d07c165b0864824eee61958=
0c4689389afa9dc9ed3a4c75040d82e6790"
+SRC_URI[wasm-bindgen-macro-0.2.121.sha256sum] =3D "8e68e6f4afd367a562002c0=
5637acb8578ff2dea1943df76afb9e83d177c8578"
+SRC_URI[wasm-bindgen-macro-support-0.2.121.sha256sum] =3D "d95a9ec35c64b2a=
7cb35d3fead40c4238d0940c86d107136999567a4703259f2"
+SRC_URI[wasm-bindgen-shared-0.2.121.sha256sum] =3D "c4e0100b01e9f0d03189a9=
2b96772a1fb998639d981193d7dbab487302513441"
+SRC_URI[wasm-encoder-0.244.0.sha256sum] =3D "990065f2fe63003fe337b932cfb5e=
3b80e0b4d0f5ff650e6985b1048f62c8319"
+SRC_URI[wasm-metadata-0.244.0.sha256sum] =3D "bb0e353e6a2fbdc176932bbaab49=
3762eb1255a7900fe0fea1a2f96c296cc909"
+SRC_URI[wasmparser-0.244.0.sha256sum] =3D "47b807c72e1bac69382b3a6fb3dbe8e=
a4c0ed87ff5629b8685ae6b9a611028fe"
+SRC_URI[winapi-util-0.1.11.sha256sum] =3D "c2a7b1c03c876122aa43f3020e6c3c3=
ee5c05081c9a00739faf7503aeba10d22"
+SRC_URI[windows-link-0.2.1.sha256sum] =3D "f0805222e57f7521d6a62e36fa9163b=
c891acd422f971defe97d64e70d0a4fe5"
+SRC_URI[windows-sys-0.61.2.sha256sum] =3D "ae137229bcbd6cdf0f7b80a31df6176=
6145077ddf49416a728b02cb3921ff3fc"
+SRC_URI[wit-bindgen-0.51.0.sha256sum] =3D "d7249219f66ced02969388cf2bb044a=
09756a083d0fab1e566056b04d9fbcaa5"
+SRC_URI[wit-bindgen-0.57.1.sha256sum] =3D "1ebf944e87a7c253233ad6766e082e3=
cd714b5d03812acc24c318f549614536e"
+SRC_URI[wit-bindgen-core-0.51.0.sha256sum] =3D "ea61de684c3ea68cb082b7a885=
08a8b27fcc8b797d738bfc99a82facf1d752dc"
+SRC_URI[wit-bindgen-rust-0.51.0.sha256sum] =3D "b7c566e0f4b284dd6561c786d9=
cb0142da491f46a9fbed79ea69cdad5db17f21"
+SRC_URI[wit-bindgen-rust-macro-0.51.0.sha256sum] =3D "0c0f9bfd77e6a48eccf5=
1359e3ae77140a7f50b1e2ebfe62422d8afdaffab17a"
+SRC_URI[wit-component-0.244.0.sha256sum] =3D "9d66ea20e9553b30172b5e831994=
e35fbde2d165325bec84fc43dbf6f4eb9cb2"
+SRC_URI[wit-parser-0.244.0.sha256sum] =3D "ecc8ac4bc1dc3381b7f59c34f00b67e=
18f910c2c0f50015669dde7def656a736"
+SRC_URI[zmij-1.0.21.sha256sum] =3D "b8848ee67ecc8aedbaf3e4122217aff8926392=
31befc6a1b58d29fff4c2cabaa"
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-chec=
k-for-mips-targets-for-stat.st_dev-definitions.patch b/meta-python/recipes-=
devtools/python/python3-pyruvate/0001-check-for-mips-targets-for-stat.st_de=
v-definitions.patch
deleted file mode 100644
index 3f8256b027..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-check-for-m=
ips-targets-for-stat.st_dev-definitions.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 56984b19469ff5b69b8b8e180dc75cf825bb1123 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Tue, 25 Jan 2022 22:28:11 -0800
-Subject: [PATCH] check for mips targets for stat.st_dev definitions
-
-st_dev has wrong type in glibc when using mips/O32 ABI
-its type should be dev_t but it is set to unsigned long int
-this is specific issue on mips/o32 ABI in glibc for details
-
-See
-https://sourceware.org/bugzilla/show_bug.cgi?id=3D17786
-
-currently the build fails on mips archirecture with type mismatches
-
-      Fixes
-      error[E0308]: mismatched types
-*        --> /usr/src/debug/python3-pyruvate/1.1.2-r0/cargo_home/bitbake/l=
ibsystemd-0.4.1/src/logging.rs:296:25
-          |
-      296 |                 device: stat.st_dev,
-          |                         ^^^^^^^^^^^ expected `u64`, found `u32`
-
-Drop this patch when libsystemd-rs crate bumps to 0.6.0+
-
-Upstream-Status: Backport [https://github.com/lucab/libsystemd-rs/pull/104]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/logging.rs | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/src/logging.rs b/src/logging.rs
-index a68c36a..6e374ae 100644
---- a/src/logging.rs
-+++ b/src/logging.rs
-@@ -292,7 +292,10 @@ impl JournalStream {
-     pub fn from_fd<F: AsRawFd>(fd: F) -> std::io::Result<Self> {
-         nix::sys::stat::fstat(fd.as_raw_fd())
-             .map(|stat| JournalStream {
-+                #[cfg(not(target_arch =3D "mips"))]
-                 device: stat.st_dev,
-+                #[cfg(target_arch =3D "mips")]
-+                device: stat.st_dev as u64,
-                 inode: stat.st_ino,
-             })
-             .map_err(std::io::Error::from)
---=20
-2.35.0
-
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-linu=
x.rs-Define-consts-for-rv32-architecture.patch b/meta-python/recipes-devtoo=
ls/python/python3-pyruvate/0001-linux.rs-Define-consts-for-rv32-architectur=
e.patch
deleted file mode 100644
index a2d4091a95..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-linux.rs-De=
fine-consts-for-rv32-architecture.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 3a3bd8475f93d54cb5bb62d239247fef2e03a733 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 5 Mar 2022 00:37:01 -0800
-Subject: [PATCH] linux.rs: Define consts for rv32 architecture
-
-Upstream-Status: Submitted [https://github.com/nix-rust/nix/pull/1669]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/sys/ioctl/linux.rs | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/sys/ioctl/linux.rs b/src/sys/ioctl/linux.rs
-index 68ebaba..08cd0c3 100644
---- a/src/sys/ioctl/linux.rs
-+++ b/src/sys/ioctl/linux.rs
-@@ -34,6 +34,7 @@ mod consts {
-           target_arch =3D "s390x",
-           target_arch =3D "x86_64",
-           target_arch =3D "aarch64",
-+          target_arch =3D "riscv32",
-           target_arch =3D "riscv64"))]
- mod consts {
-     #[doc(hidden)]
---=20
-2.35.1
-
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl=
-Define-O_LARGEFILE-for-riscv32.patch b/meta-python/recipes-devtools/python=
/python3-pyruvate/0001-musl-Define-O_LARGEFILE-for-riscv32.patch
deleted file mode 100644
index 621249c483..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl-Define=
-O_LARGEFILE-for-riscv32.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-From fdf98602ad20d06ebf65574541caac68ca421ac4 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 8 Apr 2023 09:19:53 -0700
-Subject: [PATCH] musl: Define O_LARGEFILE for riscv32
-
-Upstream-Status: Submitted [https://github.com/rust-lang/libc/pull/3191]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/unix/linux_like/linux/musl/b32/riscv32/mod.rs | 1 +
- 1 file changed, 1 insertion(+)
-
---- a/src/unix/linux_like/linux/musl/b32/riscv32/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/riscv32/mod.rs
-@@ -370,6 +370,7 @@ pub const __SIZEOF_PTHREAD_CONDATTR_T: u
- pub const __SIZEOF_PTHREAD_MUTEXATTR_T: usize =3D 4;
- pub const O_DIRECT: ::c_int =3D 16384;
- pub const O_DIRECTORY: ::c_int =3D 65536;
-+pub const O_LARGEFILE: ::c_int =3D 0o0100000;
- pub const O_NOFOLLOW: ::c_int =3D 131072;
- pub const MAP_HUGETLB: ::c_int =3D 262144;
- pub const MAP_LOCKED: ::c_int =3D 8192;
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl=
-Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch b/meta-python/recipes-devtools/=
python/python3-pyruvate/0001-musl-Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch
deleted file mode 100644
index e19b50d30d..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl-Define=
-SOCK_NONBLOCK-with-O_NONBLOCK.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-From f2b06fa4ea6ec9a33f8b269f0a1730a26276c5b0 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 8 Apr 2023 08:25:46 -0700
-Subject: [PATCH] musl: Define SOCK_NONBLOCK with O_NONBLOCK
-
-Much like glibc, these defines are same on musl [1] [2]
-therefore consolidate the definition in one place
-for SOCK_NONBLOCK
-
-[1] https://github.com/search?q=3Drepo%3Abminor%2Fmusl++%22%23define+SOCK_=
NONBLOCK%22&type=3Dcode
-[2] https://github.com/search?q=3Drepo%3Abminor%2Fmusl++%22%23define+O_NON=
BLOCK%22&type=3Dcode
-
-Upstream-Status: Submitted [https://github.com/rust-lang/libc/pull/3191]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/unix/linux_like/linux/musl/b32/arm/mod.rs  | 2 --
- src/unix/linux_like/linux/musl/b32/hexagon.rs  | 1 -
- src/unix/linux_like/linux/musl/b32/mips/mod.rs | 2 --
- src/unix/linux_like/linux/musl/b32/powerpc.rs  | 2 --
- src/unix/linux_like/linux/musl/b32/x86/mod.rs  | 2 --
- src/unix/linux_like/linux/musl/b64/mod.rs      | 2 --
- src/unix/linux_like/linux/musl/mod.rs          | 1 +
- 7 files changed, 1 insertion(+), 11 deletions(-)
-
---- a/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-@@ -311,8 +311,6 @@ pub const O_SYNC: ::c_int =3D 1052672;
- pub const O_RSYNC: ::c_int =3D 1052672;
- pub const O_DSYNC: ::c_int =3D 4096;
-=20
--pub const SOCK_NONBLOCK: ::c_int =3D 2048;
--
- pub const MAP_ANON: ::c_int =3D 0x0020;
- pub const MAP_GROWSDOWN: ::c_int =3D 0x0100;
- pub const MAP_DENYWRITE: ::c_int =3D 0x0800;
---- a/src/unix/linux_like/linux/musl/b32/hexagon.rs
-+++ b/src/unix/linux_like/linux/musl/b32/hexagon.rs
-@@ -295,7 +295,6 @@ pub const SIG_SETMASK: ::c_int =3D 2; // F
- pub const SIG_BLOCK: ::c_int =3D 0x000000;
- pub const SIG_UNBLOCK: ::c_int =3D 0x01;
- pub const SOCK_DGRAM: ::c_int =3D 2;
--pub const SOCK_NONBLOCK: ::c_int =3D 2048;
- pub const SOCK_SEQPACKET: ::c_int =3D 5;
- pub const SOCK_STREAM: ::c_int =3D 1;
- pub const SOL_CAIF: ::c_int =3D 278;
---- a/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-@@ -250,8 +250,6 @@ pub const O_SYNC: ::c_int =3D 0o40020;
- pub const O_RSYNC: ::c_int =3D 0o40020;
- pub const O_DSYNC: ::c_int =3D 0o020;
-=20
--pub const SOCK_NONBLOCK: ::c_int =3D 0o200;
--
- pub const MAP_ANON: ::c_int =3D 0x800;
- pub const MAP_GROWSDOWN: ::c_int =3D 0x1000;
- pub const MAP_DENYWRITE: ::c_int =3D 0x2000;
---- a/src/unix/linux_like/linux/musl/b32/powerpc.rs
-+++ b/src/unix/linux_like/linux/musl/b32/powerpc.rs
-@@ -243,8 +243,6 @@ pub const O_SYNC: ::c_int =3D 1052672;
- pub const O_RSYNC: ::c_int =3D 1052672;
- pub const O_DSYNC: ::c_int =3D 4096;
-=20
--pub const SOCK_NONBLOCK: ::c_int =3D 2048;
--
- pub const MAP_ANON: ::c_int =3D 0x0020;
- pub const MAP_GROWSDOWN: ::c_int =3D 0x0100;
- pub const MAP_DENYWRITE: ::c_int =3D 0x0800;
---- a/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-@@ -300,8 +300,6 @@ pub const O_SYNC: ::c_int =3D 1052672;
- pub const O_RSYNC: ::c_int =3D 1052672;
- pub const O_DSYNC: ::c_int =3D 4096;
-=20
--pub const SOCK_NONBLOCK: ::c_int =3D 2048;
--
- pub const MAP_ANON: ::c_int =3D 0x0020;
- pub const MAP_GROWSDOWN: ::c_int =3D 0x0100;
- pub const MAP_DENYWRITE: ::c_int =3D 0x0800;
---- a/src/unix/linux_like/linux/musl/b64/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b64/mod.rs
-@@ -133,8 +133,6 @@ s! {
- pub const __SIZEOF_PTHREAD_RWLOCK_T: usize =3D 56;
- pub const __SIZEOF_PTHREAD_MUTEX_T: usize =3D 40;
-=20
--pub const SOCK_NONBLOCK: ::c_int =3D 2048;
--
- pub const SOCK_SEQPACKET: ::c_int =3D 5;
-=20
- extern "C" {
---- a/src/unix/linux_like/linux/musl/mod.rs
-+++ b/src/unix/linux_like/linux/musl/mod.rs
-@@ -527,6 +527,7 @@ pub const POSIX_MADV_DONTNEED: ::c_int =3D
- pub const MAP_ANONYMOUS: ::c_int =3D MAP_ANON;
-=20
- pub const SOCK_DCCP: ::c_int =3D 6;
-+pub const SOCK_NONBLOCK: ::c_int =3D O_NONBLOCK;
- pub const SOCK_PACKET: ::c_int =3D 10;
-=20
- pub const SOMAXCONN: ::c_int =3D 128;
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl=
-Define-SOCK_SEQPACKET-in-common-place.patch b/meta-python/recipes-devtools=
/python/python3-pyruvate/0001-musl-Define-SOCK_SEQPACKET-in-common-place.pa=
tch
deleted file mode 100644
index 2da3a43154..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl-Define=
-SOCK_SEQPACKET-in-common-place.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-From e00da82cd46221bfb650895c9cea65082da66b4e Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 8 Apr 2023 09:25:31 -0700
-Subject: [PATCH] musl: Define SOCK_SEQPACKET in common place
-
-This define is not architecture specific in musl [1]
-
-[1] https://git.musl-libc.org/cgit/musl/tree/include/sys/socket.h#n90
-
-Upstream-Status: Submitted [https://github.com/rust-lang/libc/pull/3191]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/unix/linux_like/linux/musl/b32/arm/mod.rs  | 1 -
- src/unix/linux_like/linux/musl/b32/hexagon.rs  | 1 -
- src/unix/linux_like/linux/musl/b32/mips/mod.rs | 1 -
- src/unix/linux_like/linux/musl/b32/powerpc.rs  | 1 -
- src/unix/linux_like/linux/musl/b32/x86/mod.rs  | 1 -
- src/unix/linux_like/linux/musl/b64/mod.rs      | 2 --
- src/unix/linux_like/linux/musl/mod.rs          | 1 +
- 7 files changed, 1 insertion(+), 7 deletions(-)
-
---- a/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-@@ -324,7 +324,6 @@ pub const MAP_SYNC: ::c_int =3D 0x080000;
-=20
- pub const SOCK_STREAM: ::c_int =3D 1;
- pub const SOCK_DGRAM: ::c_int =3D 2;
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
-=20
- pub const EDEADLK: ::c_int =3D 35;
- pub const ENAMETOOLONG: ::c_int =3D 36;
---- a/src/unix/linux_like/linux/musl/b32/hexagon.rs
-+++ b/src/unix/linux_like/linux/musl/b32/hexagon.rs
-@@ -292,7 +292,6 @@ pub const SIG_SETMASK: ::c_int =3D 2; // F
- pub const SIG_BLOCK: ::c_int =3D 0x000000;
- pub const SIG_UNBLOCK: ::c_int =3D 0x01;
- pub const SOCK_DGRAM: ::c_int =3D 2;
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
- pub const SOCK_STREAM: ::c_int =3D 1;
- pub const SOL_CAIF: ::c_int =3D 278;
- pub const SOL_IUCV: ::c_int =3D 277;
---- a/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-@@ -348,7 +348,6 @@ pub const ERFKILL: ::c_int =3D 167;
-=20
- pub const SOCK_STREAM: ::c_int =3D 2;
- pub const SOCK_DGRAM: ::c_int =3D 1;
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
-=20
- pub const SA_ONSTACK: ::c_int =3D 0x08000000;
- pub const SA_SIGINFO: ::c_int =3D 8;
---- a/src/unix/linux_like/linux/musl/b32/powerpc.rs
-+++ b/src/unix/linux_like/linux/musl/b32/powerpc.rs
-@@ -255,7 +255,6 @@ pub const MAP_STACK: ::c_int =3D 0x020000;
-=20
- pub const SOCK_STREAM: ::c_int =3D 1;
- pub const SOCK_DGRAM: ::c_int =3D 2;
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
-=20
- pub const EDEADLK: ::c_int =3D 35;
- pub const ENAMETOOLONG: ::c_int =3D 36;
---- a/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-@@ -313,7 +313,6 @@ pub const MAP_SYNC: ::c_int =3D 0x080000;
-=20
- pub const SOCK_STREAM: ::c_int =3D 1;
- pub const SOCK_DGRAM: ::c_int =3D 2;
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
-=20
- pub const EDEADLK: ::c_int =3D 35;
- pub const ENAMETOOLONG: ::c_int =3D 36;
---- a/src/unix/linux_like/linux/musl/b64/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b64/mod.rs
-@@ -133,8 +133,6 @@ s! {
- pub const __SIZEOF_PTHREAD_RWLOCK_T: usize =3D 56;
- pub const __SIZEOF_PTHREAD_MUTEX_T: usize =3D 40;
-=20
--pub const SOCK_SEQPACKET: ::c_int =3D 5;
--
- extern "C" {
-     pub fn getrandom(buf: *mut ::c_void, buflen: ::size_t, flags: ::c_uin=
t) -> ::ssize_t;
- }
---- a/src/unix/linux_like/linux/musl/mod.rs
-+++ b/src/unix/linux_like/linux/musl/mod.rs
-@@ -530,6 +530,7 @@ pub const POSIX_MADV_DONTNEED: ::c_int =3D
-=20
- pub const MAP_ANONYMOUS: ::c_int =3D MAP_ANON;
-=20
-+pub const SOCK_SEQPACKET: ::c_int =3D 5;
- pub const SOCK_DCCP: ::c_int =3D 6;
- pub const SOCK_NONBLOCK: ::c_int =3D O_NONBLOCK;
- pub const SOCK_PACKET: ::c_int =3D 10;
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl=
-Move-F_OFD_GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch b/meta-python/recipe=
s-devtools/python/python3-pyruvate/0001-musl-Move-F_OFD_GETLK-F_OFD_SETLK-a=
nd-F_OFD_SETLKW-t.patch
deleted file mode 100644
index 9c93434e03..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl-Move-F=
_OFD_GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch
+++ /dev/null
@@ -1,140 +0,0 @@
-From e4f6d7b6d57e83633814c54d93dff292ed0e4609 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 8 Apr 2023 09:01:54 -0700
-Subject: [PATCH] musl: Move F_OFD_GETLK, F_OFD_SETLK and F_OFD_SETLKW to
- common location
-
-These defines are not architecture specific in musl [1] therefore move them
-to be common
-
-[1] https://git.musl-libc.org/cgit/musl/tree/include/fcntl.h#n48
-
-Upstream-Status: Submitted [https://github.com/rust-lang/libc/pull/3191]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/unix/linux_like/linux/musl/b32/arm/mod.rs     | 3 ---
- src/unix/linux_like/linux/musl/b32/hexagon.rs     | 3 ---
- src/unix/linux_like/linux/musl/b32/mips/mod.rs    | 3 ---
- src/unix/linux_like/linux/musl/b32/powerpc.rs     | 3 ---
- src/unix/linux_like/linux/musl/b32/x86/mod.rs     | 3 ---
- src/unix/linux_like/linux/musl/b64/aarch64/mod.rs | 3 ---
- src/unix/linux_like/linux/musl/b64/mips64.rs      | 3 ---
- src/unix/linux_like/linux/musl/mod.rs             | 4 ++++
- 8 files changed, 4 insertions(+), 21 deletions(-)
-
-diff --git a/src/unix/linux_like/linux/musl/b32/arm/mod.rs b/src/unix/linu=
x_like/linux/musl/b32/arm/mod.rs
-index c47fa2c4c..3c8978e4f 100644
---- a/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/arm/mod.rs
-@@ -451,9 +451,6 @@ pub const F_GETOWN: ::c_int =3D 9;
- pub const F_SETLK: ::c_int =3D 13;
- pub const F_SETLKW: ::c_int =3D 14;
- pub const F_SETOWN: ::c_int =3D 8;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const VEOF: usize =3D 4;
- pub const VEOL: usize =3D 11;
-diff --git a/src/unix/linux_like/linux/musl/b32/hexagon.rs b/src/unix/linu=
x_like/linux/musl/b32/hexagon.rs
-index f83d208d5..720c603da 100644
---- a/src/unix/linux_like/linux/musl/b32/hexagon.rs
-+++ b/src/unix/linux_like/linux/musl/b32/hexagon.rs
-@@ -225,9 +225,6 @@ pub const F_GETOWN_EX: ::c_int =3D 16;
- pub const F_GETSIG: ::c_int =3D 11;
- pub const F_LINUX_SPECIFIC_BASE: ::c_int =3D 1024;
- pub const FLUSHO: ::c_int =3D 4096;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
- pub const F_OWNER_PGRP: ::c_int =3D 2;
- pub const F_OWNER_PID: ::c_int =3D 1;
- pub const F_OWNER_TID: ::c_int =3D 0;
-diff --git a/src/unix/linux_like/linux/musl/b32/mips/mod.rs b/src/unix/lin=
ux_like/linux/musl/b32/mips/mod.rs
-index d09b8278e..69e20ce32 100644
---- a/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/mips/mod.rs
-@@ -388,9 +388,6 @@ pub const F_GETOWN: ::c_int =3D 23;
- pub const F_SETLK: ::c_int =3D 34;
- pub const F_SETLKW: ::c_int =3D 35;
- pub const F_SETOWN: ::c_int =3D 24;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const VEOF: usize =3D 16;
- pub const VEOL: usize =3D 17;
-diff --git a/src/unix/linux_like/linux/musl/b32/powerpc.rs b/src/unix/linu=
x_like/linux/musl/b32/powerpc.rs
-index 3b998329b..63bc9163d 100644
---- a/src/unix/linux_like/linux/musl/b32/powerpc.rs
-+++ b/src/unix/linux_like/linux/musl/b32/powerpc.rs
-@@ -384,9 +384,6 @@ pub const F_GETOWN: ::c_int =3D 9;
- pub const F_SETLK: ::c_int =3D 13;
- pub const F_SETLKW: ::c_int =3D 14;
- pub const F_SETOWN: ::c_int =3D 8;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const VEOF: usize =3D 4;
- pub const VEOL: usize =3D 6;
-diff --git a/src/unix/linux_like/linux/musl/b32/x86/mod.rs b/src/unix/linu=
x_like/linux/musl/b32/x86/mod.rs
-index c319b91b6..52ecf3c7e 100644
---- a/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/x86/mod.rs
-@@ -441,9 +441,6 @@ pub const F_GETOWN: ::c_int =3D 9;
- pub const F_SETLK: ::c_int =3D 13;
- pub const F_SETLKW: ::c_int =3D 14;
- pub const F_SETOWN: ::c_int =3D 8;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const VEOF: usize =3D 4;
- pub const VEOL: usize =3D 11;
-diff --git a/src/unix/linux_like/linux/musl/b64/aarch64/mod.rs b/src/unix/=
linux_like/linux/musl/b64/aarch64/mod.rs
-index 14b4bc6d6..522493ff3 100644
---- a/src/unix/linux_like/linux/musl/b64/aarch64/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b64/aarch64/mod.rs
-@@ -250,9 +250,6 @@ pub const F_GETOWN: ::c_int =3D 9;
- pub const F_SETLK: ::c_int =3D 6;
- pub const F_SETLKW: ::c_int =3D 7;
- pub const F_SETOWN: ::c_int =3D 8;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const VEOF: usize =3D 4;
-=20
-diff --git a/src/unix/linux_like/linux/musl/b64/mips64.rs b/src/unix/linux=
_like/linux/musl/b64/mips64.rs
-index 22ac91690..c7f041260 100644
---- a/src/unix/linux_like/linux/musl/b64/mips64.rs
-+++ b/src/unix/linux_like/linux/musl/b64/mips64.rs
-@@ -612,9 +612,6 @@ pub const F_GETOWN: ::c_int =3D 23;
- pub const F_SETOWN: ::c_int =3D 24;
- pub const F_SETLK: ::c_int =3D 6;
- pub const F_SETLKW: ::c_int =3D 7;
--pub const F_OFD_GETLK: ::c_int =3D 36;
--pub const F_OFD_SETLK: ::c_int =3D 37;
--pub const F_OFD_SETLKW: ::c_int =3D 38;
-=20
- pub const MCL_CURRENT: ::c_int =3D 0x0001;
- pub const MCL_FUTURE: ::c_int =3D 0x0002;
-diff --git a/src/unix/linux_like/linux/musl/mod.rs b/src/unix/linux_like/l=
inux/musl/mod.rs
-index 37a8ca2af..9a4fa7ca7 100644
---- a/src/unix/linux_like/linux/musl/mod.rs
-+++ b/src/unix/linux_like/linux/musl/mod.rs
-@@ -506,6 +506,10 @@ pub const ECOMM: ::c_int =3D 70;
- pub const EPROTO: ::c_int =3D 71;
- pub const EDOTDOT: ::c_int =3D 73;
-=20
-+pub const F_OFD_GETLK: ::c_int =3D 36;
-+pub const F_OFD_SETLK: ::c_int =3D 37;
-+pub const F_OFD_SETLKW: ::c_int =3D 38;
-+
- pub const F_RDLCK: ::c_int =3D 0;
- pub const F_WRLCK: ::c_int =3D 1;
- pub const F_UNLCK: ::c_int =3D 2;
---=20
-2.40.0
-
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl=
-riscv32-Define-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch b/meta-python/recipe=
s-devtools/python/python3-pyruvate/0001-musl-riscv32-Define-F_SETLK-F_SETLK=
W-and-fix-F_GETLK.patch
deleted file mode 100644
index 47969542c8..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate/0001-musl-riscv3=
2-Define-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From b87552c504b53a5e5df2438adfe24e35b0168aba Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 8 Apr 2023 08:51:02 -0700
-Subject: [PATCH] musl/riscv32: Define F_SETLK, F_SETLKW and fix F_GETLK
-
-F_SETLK and F_SETLKW were not defined therefore define them
-and F_GETLK value was not matching the musl port hence fixed
-
-Upstream-Status: Submitted [https://github.com/rust-lang/libc/pull/3191]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/unix/linux_like/linux/musl/b32/riscv32/mod.rs | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/src/unix/linux_like/linux/musl/b32/riscv32/mod.rs b/src/unix/=
linux_like/linux/musl/b32/riscv32/mod.rs
-index 9ce6a9fd3..e56ff4853 100644
---- a/src/unix/linux_like/linux/musl/b32/riscv32/mod.rs
-+++ b/src/unix/linux_like/linux/musl/b32/riscv32/mod.rs
-@@ -339,9 +339,11 @@ pub const POLLWRBAND: ::c_short =3D 512;
- pub const O_ASYNC: ::c_int =3D 8192;
- pub const O_NDELAY: ::c_int =3D 2048;
- pub const EFD_NONBLOCK: ::c_int =3D 2048;
--pub const F_GETLK: ::c_int =3D 5;
--pub const F_GETOWN: ::c_int =3D 9;
- pub const F_SETOWN: ::c_int =3D 8;
-+pub const F_GETOWN: ::c_int =3D 9;
-+pub const F_GETLK: ::c_int =3D 12;
-+pub const F_SETLK: ::c_int =3D 13;
-+pub const F_SETLKW: ::c_int =3D 14;
- pub const SFD_NONBLOCK: ::c_int =3D 2048;
- pub const TCSANOW: ::c_int =3D 0;
- pub const TCSADRAIN: ::c_int =3D 1;
---=20
-2.40.0
-
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate_1.2.1.bb =
b/meta-python/recipes-devtools/python/python3-pyruvate_1.2.1.bb
deleted file mode 100644
index e322d5abe3..0000000000
--- a/meta-python/recipes-devtools/python/python3-pyruvate_1.2.1.bb
+++ /dev/null
@@ -1,48 +0,0 @@
-SUMMARY =3D "WSGI server implemented in Rust."
-DESCRIPTION =3D "Pyruvate is a reasonably fast, multithreaded, non-blockin=
g \
-WSGI server implemented in Rust."
-HOMEPAGE =3D "https://gitlab.com/tschorr/pyruvate"
-BUGTRACKER =3D "https://gitlab.com/tschorr/pyruvate/-/issues"
-
-LICENSE =3D "GPL-2.0-only"
-LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3"
-
-SRC_URI +=3D "\
-    git://gitlab.com/tschorr/pyruvate.git;protocol=3Dhttps;branch=3Dmain \
-    file://0001-linux.rs-Define-consts-for-rv32-architecture.patch;patchdi=
r=3D${UNPACKDIR}/cargo_home/bitbake/nix-0.23.2/ \
-    file://0001-musl-Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch;patchdir=
=3D${UNPACKDIR}/cargo_home/bitbake/libc-0.2.138/ \
-    file://0001-musl-riscv32-Define-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch=
;patchdir=3D${UNPACKDIR}/cargo_home/bitbake/libc-0.2.138/ \
-    file://0001-musl-Move-F_OFD_GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch=
;patchdir=3D${UNPACKDIR}/cargo_home/bitbake/libc-0.2.138/ \
-    file://0001-musl-Define-O_LARGEFILE-for-riscv32.patch;patchdir=3D${UNP=
ACKDIR}/cargo_home/bitbake/libc-0.2.138/ \
-    file://0001-musl-Define-SOCK_SEQPACKET-in-common-place.patch;patchdir=
=3D${UNPACKDIR}/cargo_home/bitbake/libc-0.2.138/ \
-"
-SRCREV =3D "57db64c9f65ced05c71b8d786c1cedfaa2991597"
-
-SRC_URI:append:mips =3D " file://0001-check-for-mips-targets-for-stat.st_d=
ev-definitions.patch;patchdir=3D${UNPACKDIR}/cargo_home/bitbake/libsystemd-=
0.5.0/"
-
-
-inherit python_setuptools3_rust cargo-update-recipe-crates
-
-DEPENDS +=3D "python3-wheel-native"
-
-# crossbeam-* -> std::sync::atomic AtomicI64, AtomicU64
-# not supported on mips/powerpc with 32-bit pointers
-# https://doc.rust-lang.org/std/sync/atomic/#portability
-RUSTFLAGS:append:mips =3D " --cfg crossbeam_no_atomic_64"
-RUSTFLAGS:append:mipsel =3D " --cfg crossbeam_no_atomic_64"
-RUSTFLAGS:append:powerpc =3D " --cfg crossbeam_no_atomic_64"
-RUSTFLAGS:append:riscv32 =3D " --cfg crossbeam_no_atomic_64"
-
-require ${BPN}-crates.inc
-
-# The following configs & dependencies are from setuptools extras_require.
-# These dependencies are optional, hence can be controlled via PACKAGECONF=
IG.
-# The upstream names may not correspond exactly to bitbake package names.
-#
-# Uncomment this line to enable all the optional features.
-#PACKAGECONFIG ?=3D "test"
-PACKAGECONFIG[test] =3D ",,,python3-pytest python3-requests"
-
-# WARNING: the following rdepends are determined through basic analysis of=
 the
-# python sources, and might not be 100% accurate.
-RDEPENDS:${PN} +=3D "python3-core"
diff --git a/meta-python/recipes-devtools/python/python3-pyruvate_1.6.1.bb =
b/meta-python/recipes-devtools/python/python3-pyruvate_1.6.1.bb
new file mode 100644
index 0000000000..fa2e03f5f5
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyruvate_1.6.1.bb
@@ -0,0 +1,30 @@
+SUMMARY =3D "WSGI server implemented in Rust."
+DESCRIPTION =3D "Pyruvate is a reasonably fast, multithreaded, non-blockin=
g \
+WSGI server implemented in Rust."
+HOMEPAGE =3D "https://gitlab.com/tschorr/pyruvate"
+BUGTRACKER =3D "https://gitlab.com/tschorr/pyruvate/-/issues"
+
+LICENSE =3D "GPL-2.0-only"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3"
+
+SRC_URI +=3D "git://gitlab.com/tschorr/pyruvate.git;protocol=3Dhttps;branc=
h=3Dmain;tag=3D${PV}"
+SRCREV =3D "e478a71b785f8f2e8e71caebb5b6fe604203820e"
+
+inherit python_maturin cargo-update-recipe-crates
+
+require ${BPN}-crates.inc
+
+# src/lib.rs enables the unstable std mpmc_channel feature (upstream build=
s with nightly)
+export RUSTC_BOOTSTRAP =3D "1"
+
+# The following configs & dependencies are from setuptools extras_require.
+# These dependencies are optional, hence can be controlled via PACKAGECONF=
IG.
+# The upstream names may not correspond exactly to bitbake package names.
+#
+# Uncomment this line to enable all the optional features.
+#PACKAGECONFIG ?=3D "test"
+PACKAGECONFIG[test] =3D ",,,python3-pytest python3-requests"
+
+# WARNING: the following rdepends are determined through basic analysis of=
 the
+# python sources, and might not be 100% accurate.
+RDEPENDS:${PN} +=3D "python3-core"
