Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28610.1796028528505310352
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eaYavyzi;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3863db981d4so14271350eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028528; x=1796633328; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDNzVVZNJiXAgOtGvwi7G9osfKUiosWL8TBedxKxa54=;
        b=eaYavyziB6Ti6maj90U3w+tf9LiElc1+eeiAdy9JkvMKUB+KtfltWDOs+usufcyfmZ
         baOaeb2k+R45eOk46jubpHeoHMPRoPwTydzPWHLOHehK3Arga7aAWTgv8VkTdHOUlBR+
         pfrQMzWwcUCwMuCNBl9hxfIindoWsafEmFgx6fT2IPkiYpl4BeRk5omTt05K0ozSHVdP
         gDwvahMQ3k/2y1k2poiH/dURkMA02dE4hNN59D13GqX6PmBfHys+H3n6XITQ//5TF5h2
         EWN9IdJsbjClfkUuKsZEQIx4952GUEH5IIcRFCagnHQk/dbbW5Ffdvan6d/NyQgi49RN
         kaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028528; x=1796633328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BDNzVVZNJiXAgOtGvwi7G9osfKUiosWL8TBedxKxa54=;
        b=eJjbKffHWMFu6CmKqzY6GwANkZfP1/h3nogyHU96eYVSKhmXG0Xf2JWwkQwHbL7vH/
         2DJaClT/NVLXoY+x9rTMhc/mV8phDczDdtQQN0ZhPGykwtHEIrhLHqhISc7pHOgqPM8c
         iMS8cAySvtm21Vu4i/E+dGLTTjLiEuIAsnY4s0/RZxVjt5aLb8eXcxZD6DoX6XFM3Ys7
         dkh2Wrr/uAgTlSfAbMN7AAXBeVhLd0HVJtZyVWYJD3LRMHytLO2G71xcd7bKvgBxQhOM
         bLKWpppCLMitQ9jRgVW48QsVJXv8AiHuOPViNMdebytih90eFheSM8yDShsOsRJYJFFw
         MFBA==
X-Gm-Message-State: APuU4Z8uJ0qtYMU9Of/q9tvj4+pFhgdn3V0iI3ZQ3Y/vL/iclP4/BL7h
	2olLvcPM+gwsdSBLOacu9QlgpZ4C5ZB/656Wkj7Qv6GAjdoH7gtOkZtUS/QPVkk9
X-Gm-Gg: AZFdTZfV2wnFBDlK7mfMtmrqkgJzmDaDkX9Z+stuu2Og3pV56eB4nKoJQiTn5oMQ+Dh
	AjPGTtx2W6XPV/hkgH8/+pP+M1ynmV52t6pfTYkS17iRqZJaz81IctHRwjjO5q//liSXkE9wXKN
	su4Ml2U0tzwSx/pghU9OEbphK7GryDFax7ijQv+u8/pC5G6W9ZqS7b5IJXLKyjfTHSe5Bd+DuIq
	NMMRH3WavY9WwHNhVVldjJsNwJbbvPQzA/w0j2r7WpM/n31I+YVjEZ5cPHpdEJb1hLmA8jlEDZ9
	EPcrvyuWxzEMPNr7liT2+yi5Ur7sQMCGp/WKTpAV8qxd08RnS7rBpkCqct09NWaxWg9ML95C/5j
	RrD1xu1DpHXBTGJvpk/obh3AlsD1Mh/PX+Nf/CBs1SPSczLuCACTnkvSCyoiU0EGBEKEyhFZPBg
	ZuU/5AoIPeQfIWCs+8W0wC29oR0fUUoeHmiUe9s+RJxXByJ7nHWL0PWH7y8Ur1r5brFcVHlFBjx
	ASRXhPdEKuEonJsPz2NRB5k525PZpMu9RMxeX9QnCw4EovFaBR0yBXL+egRqG/tgj4WkIgulpmX
	JdCnESwh1a/2FXpPH0DBosa9CHMAzbWDOxIX69edMtt5QEJQR8Ro3gJpGZjenF4NyFUsyQf3CUo
	7vXByy96JwkQGaQaLuvOuQNGJ0ZOgTi+1LHQJa7lSoFTwLYYnLtuSapkWeAa1XWuKCLD+/ciCOI
	nlwIXYrvd0KeT7g6GKfhn8XycVf+UfQb7XhLqDXKf+/zir+WwSchtYU0dVcr60KcNO3m/dDD/pQ
	xl+TL34D30JPcil2wfkyfgPLFpj3crhXhIPM0KQygMXqaOr8BG4m9Vt9LFZqpDimmaeg6Hm6a64
	ty5J
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr30500732eec.29.1796028527562;
        Mon, 30 Nov 2026 00:48:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 20/22] python3-cramjam: Add recipe
Date: Mon, 30 Nov 2026 00:48:19 -0800
Message-ID: <20261130084821.1501209-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133530
Content-Type: text/plain; charset="utf-8"

cramjam provides Python bindings to the Rust implementations of
snappy, lz4, bzip2, brotli, xz, zstd, gzip, zlib and deflate. It is
built with maturin; python-snappy 0.7 is a pure Python wrapper on top of
it.

Keep the debug info: both pyproject.toml and the cargo release profile
strip the module, which trips the already-stripped QA check.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-cramjam-crates.inc         | 258 ++++++++++++++++++
 .../python/python3-cramjam_2.14.0.bb          |  22 ++
 2 files changed, 280 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-cramjam-cra=
tes.inc
 create mode 100644 meta-python/recipes-devtools/python/python3-cramjam_2.1=
4.0.bb

diff --git a/meta-python/recipes-devtools/python/python3-cramjam-crates.inc=
 b/meta-python/recipes-devtools/python/python3-cramjam-crates.inc
new file mode 100644
index 0000000000..73837e99ce
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-cramjam-crates.inc
@@ -0,0 +1,258 @@
+# Autogenerated with 'bitbake -c update_crates python3-cramjam'
+
+# from Cargo.lock
+SRC_URI +=3D " \
+    crate://crates.io/adler2/2.0.1 \
+    crate://crates.io/alloc-no-stdlib/2.0.4 \
+    crate://crates.io/alloc-stdlib/0.2.2 \
+    crate://crates.io/anstream/0.6.18 \
+    crate://crates.io/anstyle/1.0.10 \
+    crate://crates.io/anstyle-parse/0.2.6 \
+    crate://crates.io/anstyle-query/1.1.2 \
+    crate://crates.io/anstyle-wincon/3.0.7 \
+    crate://crates.io/autocfg/1.4.0 \
+    crate://crates.io/bitflags/2.9.0 \
+    crate://crates.io/block-buffer/0.10.4 \
+    crate://crates.io/blosc2-rs/0.4.0+2.15.2 \
+    crate://crates.io/blosc2-sys/0.4.0+2.15.2 \
+    crate://crates.io/brotli/7.0.0 \
+    crate://crates.io/brotli/8.0.4 \
+    crate://crates.io/brotli-decompressor/4.0.2 \
+    crate://crates.io/brotli-decompressor/5.0.3 \
+    crate://crates.io/bumpalo/3.17.0 \
+    crate://crates.io/bzip2/0.5.2 \
+    crate://crates.io/bzip2-sys/0.1.13+1.0.8 \
+    crate://crates.io/cbindgen/0.27.0 \
+    crate://crates.io/cc/1.2.16 \
+    crate://crates.io/cfg-if/1.0.0 \
+    crate://crates.io/clap/4.5.31 \
+    crate://crates.io/clap_builder/4.5.31 \
+    crate://crates.io/clap_lex/0.7.4 \
+    crate://crates.io/cmake/0.1.54 \
+    crate://crates.io/colorchoice/1.0.3 \
+    crate://crates.io/copy_dir/0.1.3 \
+    crate://crates.io/cpufeatures/0.2.17 \
+    crate://crates.io/crc/3.3.0 \
+    crate://crates.io/crc-catalog/2.5.0 \
+    crate://crates.io/crc-fast/1.9.0 \
+    crate://crates.io/crc32fast/1.4.2 \
+    crate://crates.io/crypto-common/0.1.7 \
+    crate://crates.io/digest/0.10.7 \
+    crate://crates.io/equivalent/1.0.2 \
+    crate://crates.io/errno/0.3.10 \
+    crate://crates.io/fastrand/2.3.0 \
+    crate://crates.io/flate2/1.1.10 \
+    crate://crates.io/generic-array/0.14.7 \
+    crate://crates.io/getrandom/0.3.1 \
+    crate://crates.io/hashbrown/0.15.2 \
+    crate://crates.io/heck/0.4.1 \
+    crate://crates.io/heck/0.5.0 \
+    crate://crates.io/indexmap/2.7.1 \
+    crate://crates.io/is_terminal_polyfill/1.70.1 \
+    crate://crates.io/isal-rs/0.5.3+496255c \
+    crate://crates.io/isal-sys/0.5.3+496255c \
+    crate://crates.io/itoa/1.0.14 \
+    crate://crates.io/jobserver/0.1.32 \
+    crate://crates.io/libc/0.2.170 \
+    crate://crates.io/libcramjam/0.7.0 \
+    crate://crates.io/libcramjam/0.9.1 \
+    crate://crates.io/linux-raw-sys/0.4.15 \
+    crate://crates.io/lock_api/0.4.12 \
+    crate://crates.io/log/0.4.26 \
+    crate://crates.io/lz4/1.28.1 \
+    crate://crates.io/lz4-sys/1.11.1+lz4-1.10.0 \
+    crate://crates.io/lzma-sys/0.1.20 \
+    crate://crates.io/memchr/2.7.4 \
+    crate://crates.io/miniz_oxide/0.9.1 \
+    crate://crates.io/once_cell/1.21.4 \
+    crate://crates.io/parking_lot/0.12.3 \
+    crate://crates.io/parking_lot_core/0.9.10 \
+    crate://crates.io/pkg-config/0.3.31 \
+    crate://crates.io/portable-atomic/1.11.0 \
+    crate://crates.io/proc-macro2/1.0.93 \
+    crate://crates.io/pyo3/0.29.2 \
+    crate://crates.io/pyo3-build-config/0.29.2 \
+    crate://crates.io/pyo3-ffi/0.29.2 \
+    crate://crates.io/pyo3-macros/0.29.2 \
+    crate://crates.io/pyo3-macros-backend/0.29.2 \
+    crate://crates.io/quote/1.0.38 \
+    crate://crates.io/redox_syscall/0.5.9 \
+    crate://crates.io/rustix/0.38.44 \
+    crate://crates.io/rustversion/1.0.21 \
+    crate://crates.io/ryu/1.0.19 \
+    crate://crates.io/same-file/1.0.6 \
+    crate://crates.io/scopeguard/1.2.0 \
+    crate://crates.io/serde/1.0.218 \
+    crate://crates.io/serde_derive/1.0.218 \
+    crate://crates.io/serde_json/1.0.139 \
+    crate://crates.io/serde_spanned/0.6.8 \
+    crate://crates.io/sha2/0.10.9 \
+    crate://crates.io/shlex/1.3.0 \
+    crate://crates.io/simd-adler32/0.3.10 \
+    crate://crates.io/smallvec/1.14.0 \
+    crate://crates.io/snap/1.1.1 \
+    crate://crates.io/spin/0.10.1 \
+    crate://crates.io/strsim/0.11.1 \
+    crate://crates.io/syn/2.0.98 \
+    crate://crates.io/target-lexicon/0.13.5 \
+    crate://crates.io/tempfile/3.17.1 \
+    crate://crates.io/toml/0.8.20 \
+    crate://crates.io/toml_datetime/0.6.8 \
+    crate://crates.io/toml_edit/0.22.24 \
+    crate://crates.io/typenum/1.20.1 \
+    crate://crates.io/unicode-ident/1.0.17 \
+    crate://crates.io/utf8parse/0.2.2 \
+    crate://crates.io/version_check/0.9.5 \
+    crate://crates.io/walkdir/2.5.0 \
+    crate://crates.io/wasi/0.13.3+wasi-0.2.2 \
+    crate://crates.io/wasm-bindgen/0.2.100 \
+    crate://crates.io/wasm-bindgen-backend/0.2.100 \
+    crate://crates.io/wasm-bindgen-macro/0.2.100 \
+    crate://crates.io/wasm-bindgen-macro-support/0.2.100 \
+    crate://crates.io/wasm-bindgen-shared/0.2.100 \
+    crate://crates.io/winapi-util/0.1.9 \
+    crate://crates.io/windows-sys/0.59.0 \
+    crate://crates.io/windows-targets/0.52.6 \
+    crate://crates.io/windows_aarch64_gnullvm/0.52.6 \
+    crate://crates.io/windows_aarch64_msvc/0.52.6 \
+    crate://crates.io/windows_i686_gnu/0.52.6 \
+    crate://crates.io/windows_i686_gnullvm/0.52.6 \
+    crate://crates.io/windows_i686_msvc/0.52.6 \
+    crate://crates.io/windows_x86_64_gnu/0.52.6 \
+    crate://crates.io/windows_x86_64_gnullvm/0.52.6 \
+    crate://crates.io/windows_x86_64_msvc/0.52.6 \
+    crate://crates.io/winnow/0.7.3 \
+    crate://crates.io/wit-bindgen-rt/0.33.0 \
+    crate://crates.io/xz2/0.1.7 \
+    crate://crates.io/zlib-rs/0.6.8 \
+    crate://crates.io/zstd/0.13.3 \
+    crate://crates.io/zstd-safe/7.3.0 \
+    crate://crates.io/zstd-sys/2.1.0+zstd.1.5.7 \
+"
+
+SRC_URI[adler2-2.0.1.sha256sum] =3D "320119579fcad9c21884f5c4861d16174d0e0=
6250625266f50fe6898340abefa"
+SRC_URI[alloc-no-stdlib-2.0.4.sha256sum] =3D "cc7bb162ec39d46ab1ca8c77bf72=
e890535becd1751bb45f64c597edb4c8c6b3"
+SRC_URI[alloc-stdlib-0.2.2.sha256sum] =3D "94fb8275041c72129eb51b7d0322c29=
b8387a0386127718b096429201a5d6ece"
+SRC_URI[anstream-0.6.18.sha256sum] =3D "8acc5369981196006228e28809f761875c=
0327210a891e941f4c683b3a99529b"
+SRC_URI[anstyle-1.0.10.sha256sum] =3D "55cc3b69f167a1ef2e161439aa98aed94e6=
028e5f9a59be9a6ffb47aef1651f9"
+SRC_URI[anstyle-parse-0.2.6.sha256sum] =3D "3b2d16507662817a6a20a9ea92df66=
52ee4f94f914589377d69f3b21bc5798a9"
+SRC_URI[anstyle-query-1.1.2.sha256sum] =3D "79947af37f4177cfead1110013d678=
905c37501914fba0efea834c3fe9a8d60c"
+SRC_URI[anstyle-wincon-3.0.7.sha256sum] =3D "ca3534e77181a9cc07539ad51f214=
1fe32f6c3ffd4df76db8ad92346b003ae4e"
+SRC_URI[autocfg-1.4.0.sha256sum] =3D "ace50bade8e6234aa140d9a2f552bbee1db4=
d353f69b8217bc503490fc1a9f26"
+SRC_URI[bitflags-2.9.0.sha256sum] =3D "5c8214115b7bf84099f1309324e63141d4c=
5d7cc26862f97a0a857dbefe165bd"
+SRC_URI[block-buffer-0.10.4.sha256sum] =3D "3078c7629b62d3f0439517fa394996=
acacc5cbc91c5a20d8c658e77abd503a71"
+SRC_URI[blosc2-rs-0.4.0+2.15.2.sha256sum] =3D "a752bab53ac66bf6d49fafda48e=
56ee637ca496ab54be10f54f59a8698363cb3"
+SRC_URI[blosc2-sys-0.4.0+2.15.2.sha256sum] =3D "5a780fec12b1352d5d7d87858d=
192ecba0bd220310a35dacc18756fe58139871"
+SRC_URI[brotli-7.0.0.sha256sum] =3D "cc97b8f16f944bba54f0433f07e30be199b6d=
c2bd25937444bbad560bcea29bd"
+SRC_URI[brotli-8.0.4.sha256sum] =3D "5cc91aac060a7a1e25823bdccbfb6af1875b8=
8f17c6daac97894eed8207166b3"
+SRC_URI[brotli-decompressor-4.0.2.sha256sum] =3D "74fa05ad7d803d413eb83809=
83b092cbbaf9a85f151b871360e7b00cd7060b37"
+SRC_URI[brotli-decompressor-5.0.3.sha256sum] =3D "3a32acac15fe1967bc3986b2=
a6347dffc965602354ea6f450ad07e8bfd253583"
+SRC_URI[bumpalo-3.17.0.sha256sum] =3D "1628fb46dfa0b37568d12e5edd512553ecc=
f6a22a78e8bde00bb4aed84d5bdbf"
+SRC_URI[bzip2-0.5.2.sha256sum] =3D "49ecfb22d906f800d4fe833b6282cf4dc1c298=
f5057ca0b5445e5c209735ca47"
+SRC_URI[bzip2-sys-0.1.13+1.0.8.sha256sum] =3D "225bff33b2141874fe80d71e07d=
6eec4f85c5c216453dd96388240f96e1acc14"
+SRC_URI[cbindgen-0.27.0.sha256sum] =3D "3fce8dd7fcfcbf3a0a87d8f515194b49d6=
135acab73e18bd380d1d93bb1a15eb"
+SRC_URI[cc-1.2.16.sha256sum] =3D "be714c154be609ec7f5dad223a33bf1482fff904=
72de28f7362806e6d4832b8c"
+SRC_URI[cfg-if-1.0.0.sha256sum] =3D "baf1de4339761588bc0619e3cbc0120ee582e=
bb74b53b4efbf79117bd2da40fd"
+SRC_URI[clap-4.5.31.sha256sum] =3D "027bb0d98429ae334a8698531da7077bdf9064=
19543a35a55c2cb1b66437d767"
+SRC_URI[clap_builder-4.5.31.sha256sum] =3D "5589e0cba072e0f3d23791efac0fd8=
627b49c829c196a492e88168e6a669d863"
+SRC_URI[clap_lex-0.7.4.sha256sum] =3D "f46ad14479a25103f283c0f10005961cf08=
6d8dc42205bb44c46ac563475dca6"
+SRC_URI[cmake-0.1.54.sha256sum] =3D "e7caa3f9de89ddbe2c607f4101924c5abec80=
3763ae9534e4f4d7d8f84aa81f0"
+SRC_URI[colorchoice-1.0.3.sha256sum] =3D "5b63caa9aa9397e2d9480a9b13673856=
c78d8ac123288526c37d7839f2a86990"
+SRC_URI[copy_dir-0.1.3.sha256sum] =3D "543d1dd138ef086e2ff05e3a48cf9da045d=
a2033d16f8538fd76b86cd49b2ca3"
+SRC_URI[cpufeatures-0.2.17.sha256sum] =3D "59ed5838eebb26a2bb2e58f6d5b5316=
989ae9d08bab10e0e6d103e656d1b0280"
+SRC_URI[crc-3.3.0.sha256sum] =3D "9710d3b3739c2e349eb44fe848ad0b7c8cb1e42b=
d87ee49371df2f7acaf3e675"
+SRC_URI[crc-catalog-2.5.0.sha256sum] =3D "217698eaf96b4a3f0bc4f3662aaa55bd=
f913cd54d7204591faa790070c6d0853"
+SRC_URI[crc-fast-1.9.0.sha256sum] =3D "2fd92aca2c6001b1bf5ba0ff84ee74ec850=
1b52bbef0cac80bf25a6c1d87a83d"
+SRC_URI[crc32fast-1.4.2.sha256sum] =3D "a97769d94ddab943e4510d138150169a27=
58b5ef3eb191a9ee688de3e23ef7b3"
+SRC_URI[crypto-common-0.1.7.sha256sum] =3D "78c8292055d1c1df0cce5d180393dc=
8cce0abec0a7102adb6c7b1eef6016d60a"
+SRC_URI[digest-0.10.7.sha256sum] =3D "9ed9a281f7bc9b7576e61468ba615a66a5c8=
cfdff42420a70aa82701a3b1e292"
+SRC_URI[equivalent-1.0.2.sha256sum] =3D "877a4ace8713b0bcf2a4e7eec82529c02=
9f1d0619886d18145fea96c3ffe5c0f"
+SRC_URI[errno-0.3.10.sha256sum] =3D "33d852cb9b869c2a9b3df2f71a3074817f01e=
1844f839a144f5fcef059a4eb5d"
+SRC_URI[fastrand-2.3.0.sha256sum] =3D "37909eebbb50d72f9059c3b6d82c0463f2f=
f062c9e95845c43a6c9c0355411be"
+SRC_URI[flate2-1.1.10.sha256sum] =3D "6e634e2e0ebac1ee034020da1ca582e17ffe=
4e0f5e985823721e168928136dcb"
+SRC_URI[generic-array-0.14.7.sha256sum] =3D "85649ca51fd72272d7821adaf274a=
d91c288277713d9c18820d8499a7ff69e9a"
+SRC_URI[getrandom-0.3.1.sha256sum] =3D "43a49c392881ce6d5c3b8cb70f98717b7c=
07aabbdff06687b9030dbfbe2725f8"
+SRC_URI[hashbrown-0.15.2.sha256sum] =3D "bf151400ff0baff5465007dd2f3e717f3=
fe502074ca563069ce3a6629d07b289"
+SRC_URI[heck-0.4.1.sha256sum] =3D "95505c38b4572b2d910cecb0281560f54b440a1=
9336cbbcb27bf6ce6adc6f5a8"
+SRC_URI[heck-0.5.0.sha256sum] =3D "2304e00983f87ffb38b55b444b5e3b60a884b5d=
30c0fca7d82fe33449bbe55ea"
+SRC_URI[indexmap-2.7.1.sha256sum] =3D "8c9c992b02b5b4c94ea26e32fe5bccb7aa7=
d9f390ab5c1221ff895bc7ea8b652"
+SRC_URI[is_terminal_polyfill-1.70.1.sha256sum] =3D "7943c866cc5cd64cbc25b2=
e01621d07fa8eb2a1a23160ee81ce38704e97b8ecf"
+SRC_URI[isal-rs-0.5.3+496255c.sha256sum] =3D "4ec7734f9db7ef4c18bac0e94210=
aaa717c149b168e076ff681a56b342fca9ed"
+SRC_URI[isal-sys-0.5.3+496255c.sha256sum] =3D "aefc9239959a60eaba201ccdd99=
897b5270be98d01f561c2166f5e3343e5a29b"
+SRC_URI[itoa-1.0.14.sha256sum] =3D "d75a2a4b1b190afb6f5425f10f6a8f959d2ea0=
b9c2b1d79553551850539e4674"
+SRC_URI[jobserver-0.1.32.sha256sum] =3D "48d1dbcbbeb6a7fec7e059840aa538bd6=
2aaccf972c7346c4d9d2059312853d0"
+SRC_URI[libc-0.2.170.sha256sum] =3D "875b3680cb2f8f71bdcf9a30f38d48282f5d3=
c95cbf9b3fa57269bb5d5c06828"
+SRC_URI[libcramjam-0.7.0.sha256sum] =3D "0d47c04e9aaf198d40b6f5c21dc541f09=
42fa61ed2e98fef893945d2699bbc28"
+SRC_URI[libcramjam-0.9.1.sha256sum] =3D "fed6283449aca00875945db516fe81ae7=
018cb773eb979701919886b87e1a861"
+SRC_URI[linux-raw-sys-0.4.15.sha256sum] =3D "d26c52dbd32dccf2d10cac7725f8e=
ae5296885fb5703b261f7d0a0739ec807ab"
+SRC_URI[lock_api-0.4.12.sha256sum] =3D "07af8b9cdd281b7915f413fa73f29ebd5d=
55d0d3f0155584dade1ff18cea1b17"
+SRC_URI[log-0.4.26.sha256sum] =3D "30bde2b3dc3671ae49d8e2e9f044c7c005836e7=
a023ee57cffa25ab82764bb9e"
+SRC_URI[lz4-1.28.1.sha256sum] =3D "a20b523e860d03443e98350ceaac5e71c6ba89a=
ea7d960769ec3ce37f4de5af4"
+SRC_URI[lz4-sys-1.11.1+lz4-1.10.0.sha256sum] =3D "6bd8c0d6c6ed0cd30b365288=
6bb8711dc4bb01d637a68105a3d5158039b418e6"
+SRC_URI[lzma-sys-0.1.20.sha256sum] =3D "5fda04ab3764e6cde78b9974eec4f779ac=
aba7c4e84b36eca3cf77c581b85d27"
+SRC_URI[memchr-2.7.4.sha256sum] =3D "78ca9ab1a0babb1e7d5695e3530886289c18c=
f2f87ec19a575a0abdce112e3a3"
+SRC_URI[miniz_oxide-0.9.1.sha256sum] =3D "b63fbc4a50860e98e7b2aa7804ded1db=
5cbc3aff9193adaff57a6931bf7c4b4c"
+SRC_URI[once_cell-1.21.4.sha256sum] =3D "9f7c3e4beb33f85d45ae3e3a179218570=
6c8e16d043238c593331cc7cd313b50"
+SRC_URI[parking_lot-0.12.3.sha256sum] =3D "f1bf18183cf54e8d6059647fc306364=
6a1801cf30896933ec2311622cc4b9a27"
+SRC_URI[parking_lot_core-0.9.10.sha256sum] =3D "1e401f977ab385c9e4e3ab3062=
7d6f26d00e2c73eef317493c4ec6d468726cf8"
+SRC_URI[pkg-config-0.3.31.sha256sum] =3D "953ec861398dccce10c670dfeaf3ec49=
11ca479e9c02154b3a215178c5f566f2"
+SRC_URI[portable-atomic-1.11.0.sha256sum] =3D "350e9b48cbc6b0e028b0473b114=
454c6316e57336ee184ceab6e53f72c178b3e"
+SRC_URI[proc-macro2-1.0.93.sha256sum] =3D "60946a68e5f9d28b0dc1c21bb8a97ee=
7d018a8b322fa57838ba31cc878e22d99"
+SRC_URI[pyo3-0.29.2.sha256sum] =3D "4688ddedf473e32662b9b067670129a8afb8c1=
8e351482c70d62ba4a88171e8b"
+SRC_URI[pyo3-build-config-0.29.2.sha256sum] =3D "f41027e41b4bd03f6e60f9f41=
7fe24a6341a6bb744edd62b6f709f2a52ea30e9"
+SRC_URI[pyo3-ffi-0.29.2.sha256sum] =3D "e591a95526fead067432c3b3a33fc74770=
b87b1e04e73671090d9c2055a2b327"
+SRC_URI[pyo3-macros-0.29.2.sha256sum] =3D "73225868fc1cd84eef2c3c230ddb912=
73bf1de46aeb8a4248da76d32a0924a1c"
+SRC_URI[pyo3-macros-backend-0.29.2.sha256sum] =3D "571575aa3749fa6216757dd=
47d2a3e7ef360f329a40f0666a9fbd14889024952"
+SRC_URI[quote-1.0.38.sha256sum] =3D "0e4dccaaaf89514f546c693ddc140f729f958=
c247918a13380cccc6078391acc"
+SRC_URI[redox_syscall-0.5.9.sha256sum] =3D "82b568323e98e49e2a0899dcee453d=
d679fae22d69adf9b11dd508d1549b7e2f"
+SRC_URI[rustix-0.38.44.sha256sum] =3D "fdb5bc1ae2baa591800df16c9ca78619bf6=
5c0488b41b96ccec5d11220d8c154"
+SRC_URI[rustversion-1.0.21.sha256sum] =3D "8a0d197bd2c9dc6e53b84da9556a69b=
a4cdfab8619eb41a8bd1cc2027a0f6b1d"
+SRC_URI[ryu-1.0.19.sha256sum] =3D "6ea1a2d0a644769cc99faa24c3ad26b379b786f=
e7c36fd3c546254801650e6dd"
+SRC_URI[same-file-1.0.6.sha256sum] =3D "93fc1dc3aaa9bfed95e02e6eadabb4baf7=
e3078b0bd1b4d7b6b0b68378900502"
+SRC_URI[scopeguard-1.2.0.sha256sum] =3D "94143f37725109f92c262ed2cf5e59bce=
7498c01bcc1502d7b9afe439a4e9f49"
+SRC_URI[serde-1.0.218.sha256sum] =3D "e8dfc9d19bdbf6d17e22319da49161d5d010=
8e4188e8b680aef6299eed22df60"
+SRC_URI[serde_derive-1.0.218.sha256sum] =3D "f09503e191f4e797cb8aac08e9a4a=
4695c5edf6a2e70e376d961ddd5c969f82b"
+SRC_URI[serde_json-1.0.139.sha256sum] =3D "44f86c3acccc9c65b153fe1b85a3be0=
7fe5515274ec9f0653b4a0875731c72a6"
+SRC_URI[serde_spanned-0.6.8.sha256sum] =3D "87607cb1398ed59d48732e575a4c28=
a7a8ebf2454b964fe3f224f2afc07909e1"
+SRC_URI[sha2-0.10.9.sha256sum] =3D "a7507d819769d01a365ab707794a4084392c82=
4f54a7a6a7862f8c3d0892b283"
+SRC_URI[shlex-1.3.0.sha256sum] =3D "0fda2ff0d084019ba4d7c6f371c95d8fd75ce3=
524c3cb8fb653a3023f6323e64"
+SRC_URI[simd-adler32-0.3.10.sha256sum] =3D "3a219298ac11a56ea9a6d212004482=
4d6f01aeb034955e7af7bc16858527deea"
+SRC_URI[smallvec-1.14.0.sha256sum] =3D "7fcf8323ef1faaee30a44a340193b1ac68=
14fd9b7b4e88e9d4519a3e4abe1cfd"
+SRC_URI[snap-1.1.1.sha256sum] =3D "1b6b67fb9a61334225b5b790716f609cd58395f=
895b3fe8b328786812a40bc3b"
+SRC_URI[spin-0.10.1.sha256sum] =3D "023a211cb3138dbc438680b32560ad89f69997=
7624c9f8dbb95a47d5b4c07dd3"
+SRC_URI[strsim-0.11.1.sha256sum] =3D "7da8b5736845d9f2fcb837ea5d9e2628564b=
3b043a70948a3f0b778838c5fb4f"
+SRC_URI[syn-2.0.98.sha256sum] =3D "36147f1a48ae0ec2b5b3bc5b537d267457555a1=
0dc06f3dbc8cb11ba3006d3b1"
+SRC_URI[target-lexicon-0.13.5.sha256sum] =3D "adb6935a6f5c20170eeceb1a3835=
a49e12e19d792f6dd344ccc76a985ca5a6ca"
+SRC_URI[tempfile-3.17.1.sha256sum] =3D "22e5a0acb1f3f55f65cc4a866c361b2fb2=
a0ff6366785ae6fbb5f85df07ba230"
+SRC_URI[toml-0.8.20.sha256sum] =3D "cd87a5cdd6ffab733b2f74bc4fd7ee5fff6634=
124999ac278c35fc78c6120148"
+SRC_URI[toml_datetime-0.6.8.sha256sum] =3D "0dd7358ecb8fc2f8d014bf86f6f638=
ce72ba252a2c3a2572f2a795f1d23efb41"
+SRC_URI[toml_edit-0.22.24.sha256sum] =3D "17b4795ff5edd201c7cd6dca065ae599=
72ce77d1b80fa0a84d94950ece7d1474"
+SRC_URI[typenum-1.20.1.sha256sum] =3D "b6f5e870be6c3b371b77fe0ee0bafb859fa=
4964b4404c27de1d380043c4dda20"
+SRC_URI[unicode-ident-1.0.17.sha256sum] =3D "00e2473a93778eb0bad35909dff6a=
10d28e63f792f16ed15e404fca9d5eeedbe"
+SRC_URI[utf8parse-0.2.2.sha256sum] =3D "06abde3611657adf66d383f00b093d7fae=
cc7fa57071cce2578660c9f1010821"
+SRC_URI[version_check-0.9.5.sha256sum] =3D "0b928f33d975fc6ad9f86c8f283853=
ad26bdd5b10b7f1542aa2fa15e2289105a"
+SRC_URI[walkdir-2.5.0.sha256sum] =3D "29790946404f91d9c5d06f9874efddea1dc0=
6c5efe94541a7d6863108e3a5e4b"
+SRC_URI[wasi-0.13.3+wasi-0.2.2.sha256sum] =3D "26816d2e1a4a36a2940b96c5296=
ce403917633dff8f3440e9b236ed6f6bacad2"
+SRC_URI[wasm-bindgen-0.2.100.sha256sum] =3D "1edc8929d7499fc4e8f0be2262a24=
1556cfc54a0bea223790e71446f2aab1ef5"
+SRC_URI[wasm-bindgen-backend-0.2.100.sha256sum] =3D "2f0a0651a5c2bc21487bd=
e11ee802ccaf4c51935d0d3d42a6101f98161700bc6"
+SRC_URI[wasm-bindgen-macro-0.2.100.sha256sum] =3D "7fe63fc6d09ed3792bd0897=
b314f53de8e16568c2b3f7982f468c0bf9bd0b407"
+SRC_URI[wasm-bindgen-macro-support-0.2.100.sha256sum] =3D "8ae87ea40c9f689=
fc23f209965b6fb8a99ad69aeeb0231408be24920604395de"
+SRC_URI[wasm-bindgen-shared-0.2.100.sha256sum] =3D "1a05d73b933a847d6cccdd=
a8f838a22ff101ad9bf93e33684f39c1f5f0eece3d"
+SRC_URI[winapi-util-0.1.9.sha256sum] =3D "cf221c93e13a30d793f7645a0e7762c5=
5d169dbb0a49671918a2319d289b10bb"
+SRC_URI[windows-sys-0.59.0.sha256sum] =3D "1e38bc4d79ed67fd075bcc251a1c39b=
32a1776bbe92e5bef1f0bf1f8c531853b"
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
+SRC_URI[winnow-0.7.3.sha256sum] =3D "0e7f4ea97f6f78012141bcdb6a216b2609f09=
79ada50b20ca5b52dde2eac2bb1"
+SRC_URI[wit-bindgen-rt-0.33.0.sha256sum] =3D "3268f3d866458b787f390cf61f4b=
bb563b922d091359f9608842999eaee3943c"
+SRC_URI[xz2-0.1.7.sha256sum] =3D "388c44dc09d76f1536602ead6d325eb532f5c122=
f17782bd57fb47baeeb767e2"
+SRC_URI[zlib-rs-0.6.8.sha256sum] =3D "b268e58e7c693d7c271f93ffc4ba3b380412=
554231c85bf61ca7af91042a4112"
+SRC_URI[zstd-0.13.3.sha256sum] =3D "e91ee311a569c327171651566e07972200e76f=
cfe2242a4fa446149a3881c08a"
+SRC_URI[zstd-safe-7.3.0.sha256sum] =3D "64d80649ab6db9d9f6f9c80a40becd948e=
da4714a0a5ac8c4d157a32231c7882"
+SRC_URI[zstd-sys-2.1.0+zstd.1.5.7.sha256sum] =3D "0ef0a8027ec3ee71300ab3bc=
bcd0393f434aa72b91ca6d635a39941deae8eea0"
diff --git a/meta-python/recipes-devtools/python/python3-cramjam_2.14.0.bb =
b/meta-python/recipes-devtools/python/python3-cramjam_2.14.0.bb
new file mode 100644
index 0000000000..4706864675
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-cramjam_2.14.0.bb
@@ -0,0 +1,22 @@
+SUMMARY =3D "Python bindings to compression algorithms in Rust"
+DESCRIPTION =3D "cramjam provides thin Python bindings to the Rust \
+implementations of snappy, lz4, bzip2, brotli, xz, zstd, gzip, zlib and \
+deflate compression."
+HOMEPAGE =3D "https://github.com/milesgranger/cramjam"
+LICENSE =3D "MIT"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Da73b65c6322eb0466b467634152cb7b=
e"
+
+SRC_URI[sha256sum] =3D "050095380dc01a7f3dc2b8bcd9de2cbf4a208a8aab32301c76=
0ea3c280d641bd"
+
+require ${BPN}-crates.inc
+
+inherit pypi python_maturin cargo-update-recipe-crates pkgconfig
+
+# Keep the debug info (maturin and the cargo release profile both strip);
+# OE strips the module itself
+do_configure:prepend() {
+    sed -i 's/^strip =3D true$/strip =3D false/' ${S}/pyproject.toml
+}
+export CARGO_PROFILE_RELEASE_STRIP =3D "false"
+
+BBCLASSEXTEND =3D "native nativesdk"
