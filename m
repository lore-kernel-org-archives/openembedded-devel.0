Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10302.1797657138977185893
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QI1HIKrR;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso3585586eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657138; x=1798261938; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMDTK3XlmaWerbxxspSDSvmhRCPMJFZkQ9rzdB5MYNc=;
        b=QI1HIKrR0tIk3nsodiGJZpjlQW7sqQUKe4DsMJ0oQQmJW3M5IUpYYJCyDm5QJqukZX
         TOyYAZ7vMsV+/feUgEn2E/qfNfN5pQohQvLluNnTCUyXc81Gh977Y+X+7asbB1g1U/Ll
         3OELbLgqmz0AsHLUav/ssRrz8QES2qTugPDWsqM/rxD0XcsCKLokMy66YeGSlIgYqUzT
         KyTWb2BpMt1sLDA9hwQTSdVbZ47PICeWMh3ltBX+iB7CiI+Kjfe6dUuihUbZssdogiD+
         f8ijoVW6nATGTe6Fmc8+j1vFpfh20WnsNKBU48zEqfEEtEiw9yUTk/VjB0MDdzXRDL8R
         z5cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657138; x=1798261938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMDTK3XlmaWerbxxspSDSvmhRCPMJFZkQ9rzdB5MYNc=;
        b=wPaJH4+32T5PVtwnRLz680jk6wSLBTTtaWgTrTql1WhKSrX+lXzmRcim3yi1i2g2Ny
         tfazqCQkLBs4QESmFuhfWQhmY1C0vzMp9V+lb02SJ1mg9FewaCEjzt+6H6CaOmkrtg0a
         Hx0ui03VcpDK0mMsoocB2gLEssgChNCzavhz3AcBwxfFLULC8HIPiCsAHmiO0+duG42A
         vNZ9+OgcvrKyyHePQiSUkVZ3beYHrUirkbWYbSBcRFFBXyTyswKqixAdsbFuUSyKiA+L
         j7B/ddX4SV+HjJ9Ofre9iNV9hAMa4D51p7NUTOq91gZm+gpA+aAD7CnlxzRPU95lXcT7
         1A0A==
X-Gm-Message-State: AB4q+uFjNEX+AI54PowzNNT5s+rOA7osiUVXlNvcSX5lMF8ob6l70Cun
	SFjLQEd2sG5lq6v8pOG7T2vm+/P6p1lOtMrMxtig+wN5dO6rNsUIwVKe+VtdhQyQ5T8=
X-Gm-Gg: AZFdTZcAaN6AcN62WNcwQNUEyuMsrU2/C9zGCefRnrw90pY0rONdiPOJW3j15fUFAdM
	fj5oK+wgfoxdZW263O0uUb4pRFohL/hqunPkMhLxQgFAHHZr41yASTOLlBPXn29jyrnsJgxZudL
	CPW6xoqyK9z+PM+9Ga6D/6VEYLWoarWaunSuh1E7ojEsyja7kMnbxjKyUrmNQHOEoPDD8zcliWp
	j/EHqKUawW1OgGXONg4zTblMRCjygbr1n1Fz8EyLwncohVISj2g8u7LwV4IZOUkNRP0a1KGQg6e
	vEybJuMUOjW136e7mTqABdr0XF0/OwdF63/9DZTDla8QCDFRQRheAE14rBBcmY6hVogIWlvjfQq
	dxmIpImBWx+8aUiDo3bMFG2+VoM/CZGy1yj5HZB/bPOm5rzunUWz0UypkR119w6acl3wj65ZKIt
	+xoNiGPxHeiRULRFDRZphGz7tHTsv+yF2L5QRRFyrNwyqY+rDDFn0uHyIXARB/QqQryj0dKhg2q
	giuH12ZvXDRd4Y6d3xJC+/mlM1VVQVDOS7cysFfFpGMMoYz7vP5Xpv3Gld4e5DZL0loJN6V09d/
	mx/oMkgyV2CfN+TNYGFeC8CHe+80tuP1h9vXiO1gODT4FB8qyGyZVBtKtfValzfp6uVLUYEKadK
	lUlTNjkKg058jCimRqt4D3I82iaZLJjMLHhVO6+bH6alfdBpciqhH0MeMI3pOfCZ6VvcBr+Ias1
	M9Or4t+SCVTkrkWHfmcZZhecYyCUEDhHnmUIGzqUtaUtX+RbCAbhO10YFfuBocukhodXbhROgKs
	mx7AX1sdySwHoAfs2YDMzbDYow1YTcKPulKD6zNB/2Hf3amDO2b9I81Wdpcgsy2vzfDDHVNXcv2
	ZygpNWhQNNhnMxUv9Pb492sKlw==
X-Received: by 2002:a05:7300:f692:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38a9a32f075mr1218174eec.10.1797657138236;
        Fri, 18 Dec 2026 21:12:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 32/32] python3-ruff: Upgrade 0.17.7 -> 0.17.8
Date: Fri, 18 Dec 2026 21:11:44 -0800
Message-ID: <20261219051144.75146-33-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134699
Content-Type: text/plain; charset="utf-8"

- Preview: categories of 224 rules updated, several more rules enabled
  by default in preview; C413/C419 split.
- Fixes: stale lexer errors and implicit parentheses when re-lexing a
  logical line, comment stability before mapping captures, elif
  TYPE_CHECKING blocks, parenthesized operands in complex match
  patterns, UP040/UP046/UP047 with unpacked TypeVar keywords.
- Performance: avoid quadratic comment placement.

python3-ruff-crates.inc regenerated.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-ruff-crates.inc            | 74 ++++++++++---------
 ...-ruff_0.17.7.bb => python3-ruff_0.17.8.bb} |  2 +-
 2 files changed, 39 insertions(+), 37 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-ruff_0.17.7.bb => python3-ruff_0.17.8.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-ruff-crates.inc b/meta-python/recipes-devtools/python/python3-ruff-crates.inc
index 779f6a29de..b474285629 100644
--- a/meta-python/recipes-devtools/python/python3-ruff-crates.inc
+++ b/meta-python/recipes-devtools/python/python3-ruff-crates.inc
@@ -20,7 +20,7 @@ SRC_URI += " \
     crate://crates.io/anyhow/1.0.104 \
     crate://crates.io/approx/0.5.1 \
     crate://crates.io/ar_archive_writer/0.5.3 \
-    crate://crates.io/arc-swap/1.9.4 \
+    crate://crates.io/arc-swap/1.9.5 \
     crate://crates.io/argfile/1.0.0 \
     crate://crates.io/arrayvec/0.7.8 \
     crate://crates.io/assert_fs/1.1.4 \
@@ -45,8 +45,8 @@ SRC_URI += " \
     crate://crates.io/castaway/0.2.4 \
     crate://crates.io/cc/1.2.65 \
     crate://crates.io/cfg-if/1.0.4 \
-    crate://crates.io/cfg_aliases/0.2.1 \
-    crate://crates.io/chacha20/0.10.0 \
+    crate://crates.io/cfg_aliases/0.2.2 \
+    crate://crates.io/chacha20/0.10.2 \
     crate://crates.io/char_str/0.0.5 \
     crate://crates.io/ciborium/0.2.2 \
     crate://crates.io/ciborium-io/0.2.2 \
@@ -174,11 +174,11 @@ SRC_URI += " \
     crate://crates.io/itertools/0.14.0 \
     crate://crates.io/itertools/0.15.0 \
     crate://crates.io/itoa/1.0.15 \
-    crate://crates.io/jiff/0.2.41 \
-    crate://crates.io/jiff-core/0.1.8 \
-    crate://crates.io/jiff-static/0.2.41 \
-    crate://crates.io/jiff-tzdb/0.1.4 \
-    crate://crates.io/jiff-tzdb-platform/0.1.3 \
+    crate://crates.io/jiff/1.0.0 \
+    crate://crates.io/jiff-core/1.0.0 \
+    crate://crates.io/jiff-static/1.0.0 \
+    crate://crates.io/jiff-tzdb/1.0.0 \
+    crate://crates.io/jiff-tzdb-platform/1.0.0 \
     crate://crates.io/jobserver/0.1.34 \
     crate://crates.io/jod-thread/1.0.0 \
     crate://crates.io/js-sys/0.3.100 \
@@ -214,6 +214,7 @@ SRC_URI += " \
     crate://crates.io/munge_macro/0.4.7 \
     crate://crates.io/natord/1.0.9 \
     crate://crates.io/nix/0.31.3 \
+    crate://crates.io/nix/0.32.0 \
     crate://crates.io/nom/7.1.3 \
     crate://crates.io/normalize-line-endings/0.3.0 \
     crate://crates.io/notify/8.2.2 \
@@ -261,7 +262,7 @@ SRC_URI += " \
     crate://crates.io/phf_shared/0.11.3 \
     crate://crates.io/phf_shared/0.13.1 \
     crate://crates.io/phf_shared/0.14.0 \
-    crate://crates.io/pin-project-lite/0.2.16 \
+    crate://crates.io/pin-project-lite/0.2.19 \
     crate://crates.io/pkg-config/0.3.32 \
     crate://crates.io/portable-atomic/1.13.1 \
     crate://crates.io/portable-atomic-util/0.2.4 \
@@ -286,7 +287,7 @@ SRC_URI += " \
     crate://crates.io/radium/0.7.0 \
     crate://crates.io/rancor/0.1.1 \
     crate://crates.io/rand/0.8.8 \
-    crate://crates.io/rand/0.10.3 \
+    crate://crates.io/rand/0.10.4 \
     crate://crates.io/rand_core/0.6.4 \
     crate://crates.io/rand_core/0.10.0 \
     crate://crates.io/rayon/1.12.0 \
@@ -310,19 +311,19 @@ SRC_URI += " \
     crate://crates.io/rustix/1.1.5 \
     crate://crates.io/rustversion/1.0.22 \
     crate://crates.io/ryu/1.0.20 \
-    crate://crates.io/salsa/0.28.7 \
-    crate://crates.io/salsa-macro-rules/0.28.7 \
-    crate://crates.io/salsa-macros/0.28.7 \
+    crate://crates.io/salsa/0.29.0 \
+    crate://crates.io/salsa-macro-rules/0.29.0 \
+    crate://crates.io/salsa-macros/0.29.0 \
     crate://crates.io/same-file/1.0.6 \
     crate://crates.io/schemars/1.2.3 \
     crate://crates.io/schemars_derive/1.2.3 \
     crate://crates.io/scopeguard/1.2.0 \
     crate://crates.io/seahash/4.1.0 \
     crate://crates.io/semver/1.0.27 \
-    crate://crates.io/serde/1.0.229 \
+    crate://crates.io/serde/1.0.228 \
     crate://crates.io/serde-wasm-bindgen/0.6.5 \
-    crate://crates.io/serde_core/1.0.229 \
-    crate://crates.io/serde_derive/1.0.229 \
+    crate://crates.io/serde_core/1.0.228 \
+    crate://crates.io/serde_derive/1.0.228 \
     crate://crates.io/serde_derive_internals/0.30.0 \
     crate://crates.io/serde_json/1.0.154 \
     crate://crates.io/serde_spanned/1.1.3 \
@@ -349,7 +350,7 @@ SRC_URI += " \
     crate://crates.io/strum_macros/0.28.0 \
     crate://crates.io/supports-hyperlinks/3.2.0 \
     crate://crates.io/syn/2.0.119 \
-    crate://crates.io/syn/3.0.9 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/synstructure/0.13.2 \
     crate://crates.io/synstructure/0.14.0 \
     crate://crates.io/tap/1.0.1 \
@@ -479,7 +480,7 @@ SRC_URI += " \
     crate://crates.io/zerotrie/0.2.5 \
     crate://crates.io/zerovec/0.11.9 \
     crate://crates.io/zerovec-derive/0.11.7 \
-    crate://crates.io/zip/9.5.1 \
+    crate://crates.io/zip/9.6.0 \
     crate://crates.io/zlib-rs/0.5.5 \
     crate://crates.io/zmij/1.0.10 \
     crate://crates.io/zstd/0.14.3 \
@@ -505,7 +506,7 @@ SRC_URI[anstyle-wincon-3.0.10.sha256sum] = "3e0633414522a32ffaac8ac6cc8f748e090c
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
 SRC_URI[approx-0.5.1.sha256sum] = "cab112f0a86d568ea0e627cc1d6be74a1e9cd55214684db5561995f6dad897c6"
 SRC_URI[ar_archive_writer-0.5.3.sha256sum] = "73cd58deff2140a0a8eae87e417bd01db68a33e148aa93d1e8cd837e55e312b6"
-SRC_URI[arc-swap-1.9.4.sha256sum] = "db4c94f57a570fce5d381be3289b3f79aef6332d72948fe82ab5772e423ccf92"
+SRC_URI[arc-swap-1.9.5.sha256sum] = "84a22b5d51209f6de83d37a0b33d320acb8da88823e42a94c075140708f032a5"
 SRC_URI[argfile-1.0.0.sha256sum] = "99489a733dea0d2930bfa59c243146a8513ce7b0991b9d006647687cc61f53e7"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[assert_fs-1.1.4.sha256sum] = "6ecf5c70ca07b7f80220bce936f0556a960ca6fb00fc2bd4125b5e581b218137"
@@ -530,8 +531,8 @@ SRC_URI[cast-0.3.0.sha256sum] = "37b2a672a2cb129a2e41c10b1224bb368f9f37a2b16b612
 SRC_URI[castaway-0.2.4.sha256sum] = "dec551ab6e7578819132c713a93c022a05d60159dc86e7a7050223577484c55a"
 SRC_URI[cc-1.2.65.sha256sum] = "e228eec9be7c17ccb640b59b36a5cd805ea2a564a4c5e162c2f659fea30d3b96"
 SRC_URI[cfg-if-1.0.4.sha256sum] = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
-SRC_URI[cfg_aliases-0.2.1.sha256sum] = "613afe47fcd5fac7ccf1db93babcb082c5994d996f20b8b159f2ad1658eb5724"
-SRC_URI[chacha20-0.10.0.sha256sum] = "6f8d983286843e49675a4b7a2d174efe136dc93a18d69130dd18198a6c167601"
+SRC_URI[cfg_aliases-0.2.2.sha256sum] = "f079e83a288787bcd14a6aea84cee5c87a67c5a3e660c30f557a3d24761b3527"
+SRC_URI[chacha20-0.10.2.sha256sum] = "65c35e4b699c7e15ccbe7ee35c005e4fc0a278d22238a2857e6ce2dadeda1b06"
 SRC_URI[char_str-0.0.5.sha256sum] = "243d126bb3dd2afb1cd119791c13ce9b3f9614d2856bd3ac1a52ccb884e9045b"
 SRC_URI[ciborium-0.2.2.sha256sum] = "42e69ffd6f0917f5c029256a24d0161db17cea3997d185db0d35926308770f0e"
 SRC_URI[ciborium-io-0.2.2.sha256sum] = "05afea1e0a06c9be33d539b876f1ce3692f4afea2cb41f740e7743225ed1c757"
@@ -659,11 +660,11 @@ SRC_URI[itertools-0.13.0.sha256sum] = "413ee7dfc52ee1a4949ceeb7dbc8a33f2d6c08819
 SRC_URI[itertools-0.14.0.sha256sum] = "2b192c782037fadd9cfa75548310488aabdbf3d2da73885b31bd0abd03351285"
 SRC_URI[itertools-0.15.0.sha256sum] = "8b4baf93f58d4425749ca49a51c50ebab072c5df6994d08fed93541c331481dc"
 SRC_URI[itoa-1.0.15.sha256sum] = "4a5f13b858c8d314ee3e8f639011f7ccefe71f97f96e50151fb991f267928e2c"
-SRC_URI[jiff-0.2.41.sha256sum] = "fcefdcefac59ac8f8401852e3427d55610481fc41e6625c39bac62d2d771623a"
-SRC_URI[jiff-core-0.1.8.sha256sum] = "e599b80292e597019b8b3e392de3f4bea2959ddfb8c7dff60e035e9e311a2c1b"
-SRC_URI[jiff-static-0.2.41.sha256sum] = "203edf9b0ce4083ec8fbf4adc823eac89768ea994b4953fc0dab1b90083234dd"
-SRC_URI[jiff-tzdb-0.1.4.sha256sum] = "c1283705eb0a21404d2bfd6eef2a7593d240bc42a0bdb39db0ad6fa2ec026524"
-SRC_URI[jiff-tzdb-platform-0.1.3.sha256sum] = "875a5a69ac2bab1a891711cf5eccbec1ce0341ea805560dcd90b7a2e925132e8"
+SRC_URI[jiff-1.0.0.sha256sum] = "9cc767b5763de45e810109520123bb2829a653f3a7ed9be40b2bc4f81158f595"
+SRC_URI[jiff-core-1.0.0.sha256sum] = "894f7ac42105f584100691b3bf6e6b92dd12fcfa225f6c397f95c8a94b47b68f"
+SRC_URI[jiff-static-1.0.0.sha256sum] = "955491488dc99b572ea6d67b172dcd98787d00744b1fb44a5689b4e6413695a6"
+SRC_URI[jiff-tzdb-1.0.0.sha256sum] = "12e71a1b68a875a44a33bb7a1dd84392cb77145a3367a552a3cfe6a4f5cf3afc"
+SRC_URI[jiff-tzdb-platform-1.0.0.sha256sum] = "dc65b284afcfa8f6cf189c7274c805505314a7ab975c60e1f548bff56525420e"
 SRC_URI[jobserver-0.1.34.sha256sum] = "9afb3de4395d6b3e67a780b6de64b51c978ecf11cb9a462c66be7d4ca9039d33"
 SRC_URI[jod-thread-1.0.0.sha256sum] = "a037eddb7d28de1d0fc42411f501b53b75838d313908078d6698d064f3029b24"
 SRC_URI[js-sys-0.3.100.sha256sum] = "f2025f20d7a4fa7785846e7b63d10a76d3f1cee98ee5cb79ea59703f95e42162"
@@ -699,6 +700,7 @@ SRC_URI[munge-0.4.7.sha256sum] = "5e17401f259eba956ca16491461b6e8f72913a0a114e39
 SRC_URI[munge_macro-0.4.7.sha256sum] = "4568f25ccbd45ab5d5603dc34318c1ec56b117531781260002151b8530a9f931"
 SRC_URI[natord-1.0.9.sha256sum] = "308d96db8debc727c3fd9744aac51751243420e46edf401010908da7f8d5e57c"
 SRC_URI[nix-0.31.3.sha256sum] = "cf20d2fde8ff38632c426f1165ed7436270b44f199fc55284c38276f9db47c3d"
+SRC_URI[nix-0.32.0.sha256sum] = "77730ed34f01f4990cb2ea67fec715ecebc6fab9a6396cf83c5529b13f581bdc"
 SRC_URI[nom-7.1.3.sha256sum] = "d273983c5a657a70a3e8f2a01329822f3b8c8172b73826411a55751e404a0a4a"
 SRC_URI[normalize-line-endings-0.3.0.sha256sum] = "61807f77802ff30975e01f4f071c8ba10c022052f98b3294119f3e615d13e5be"
 SRC_URI[notify-8.2.2.sha256sum] = "c41a04a5f59df9322cc657286dd2d79f90816119b22c5f847607c850110205ab"
@@ -746,7 +748,7 @@ SRC_URI[phf_generator-0.14.0.sha256sum] = "aeb62e0959d5a1bebc965f4d15d9e2b7cea00
 SRC_URI[phf_shared-0.11.3.sha256sum] = "67eabc2ef2a60eb7faa00097bd1ffdb5bd28e62bf39990626a582201b7a754e5"
 SRC_URI[phf_shared-0.13.1.sha256sum] = "e57fef6bc5981e38c2ce2d63bfa546861309f875b8a75f092d1d54ae2d64f266"
 SRC_URI[phf_shared-0.14.0.sha256sum] = "c6fd9027e2d9319be6349febd1db4e8d02aa544921200c9b777720ac34a3aa89"
-SRC_URI[pin-project-lite-0.2.16.sha256sum] = "3b3cff922bd51709b605d9ead9aa71031d81447142d828eb4a6eba76fe619f9b"
+SRC_URI[pin-project-lite-0.2.19.sha256sum] = "f120c8d5021b34abd2f2ffd7ee96687cbcd6c54a3e68d86b6169f4a5cd480ffe"
 SRC_URI[pkg-config-0.3.32.sha256sum] = "7edddbd0b52d732b21ad9a5fab5c704c14cd949e5e9a1ec5929a24fded1b904c"
 SRC_URI[portable-atomic-1.13.1.sha256sum] = "c33a9471896f1c69cecef8d20cbe2f7accd12527ce60845ff44c153bb2a21b49"
 SRC_URI[portable-atomic-util-0.2.4.sha256sum] = "d8a2f0d8d040d7848a709caf78912debcc3f33ee4b3cac47d73d1e1069e83507"
@@ -771,7 +773,7 @@ SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136
 SRC_URI[radium-0.7.0.sha256sum] = "dc33ff2d4973d518d823d61aa239014831e521c75da58e3df4840d3f47749d09"
 SRC_URI[rancor-0.1.1.sha256sum] = "a063ea72381527c2a0561da9c80000ef822bdd7c3241b1cc1b12100e3df081ee"
 SRC_URI[rand-0.8.8.sha256sum] = "e058c7de0b26af77780c769414d6257830bb240f3c38477dbc2c16e5f54d6d4c"
-SRC_URI[rand-0.10.3.sha256sum] = "65c9fb96cbc91e3478eaae79a69fcd3f1ae4ad052e471fe6732fff548984b4af"
+SRC_URI[rand-0.10.4.sha256sum] = "8f6fa277c67e6ea590466f04c3fe82cb509f0864fe470643e5570de9514a9b11"
 SRC_URI[rand_core-0.6.4.sha256sum] = "ec0be4795e2f6a28069bec0b5ff3e2ac9bafc99e6a9a7dc3547996c5c816922c"
 SRC_URI[rand_core-0.10.0.sha256sum] = "0c8d0fd677905edcbeedbf2edb6494d676f0e98d54d5cf9bda0b061cb8fb8aba"
 SRC_URI[rayon-1.12.0.sha256sum] = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
@@ -795,19 +797,19 @@ SRC_URI[rustc-stable-hash-0.1.2.sha256sum] = "781442f29170c5c93b7185ad559492601a
 SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
 SRC_URI[rustversion-1.0.22.sha256sum] = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
 SRC_URI[ryu-1.0.20.sha256sum] = "28d3b2b1366ec20994f1fd18c3c594f05c5dd4bc44d8bb0c1c632c8d6829481f"
-SRC_URI[salsa-0.28.7.sha256sum] = "bd5148601955971930fd37496e45eb2edc0be3e2281b9d8d63eead691ce8914b"
-SRC_URI[salsa-macro-rules-0.28.7.sha256sum] = "3cb73471a56622d81575f106a5da1c807d5d01b0e48ac31196dd1becfe8ec976"
-SRC_URI[salsa-macros-0.28.7.sha256sum] = "4eee1f33b33ff39441c4d5487e442fd7347b0505030ee69b1bb7c79c2a6a1d79"
+SRC_URI[salsa-0.29.0.sha256sum] = "9843d333573a320f84e919104645308e096fb1baa25338880e37074f9eace430"
+SRC_URI[salsa-macro-rules-0.29.0.sha256sum] = "c74e0dacdaa3b612aca7e9ea86d281fd8ac70c780199f7dc90833ccf85acc353"
+SRC_URI[salsa-macros-0.29.0.sha256sum] = "e9e2f7463b4cc9ad89004b8eccdc195960ed65a68605858a9f40ba0438311c62"
 SRC_URI[same-file-1.0.6.sha256sum] = "93fc1dc3aaa9bfed95e02e6eadabb4baf7e3078b0bd1b4d7b6b0b68378900502"
 SRC_URI[schemars-1.2.3.sha256sum] = "ab508826f74a77ca9d5aba6ff19b522583ee3eaf28a19384ff3d0e5835fadf6e"
 SRC_URI[schemars_derive-1.2.3.sha256sum] = "e1c3a92094fa7d61aa124645844facb6b554dfc797136d0f5fd1f890e2bffc69"
 SRC_URI[scopeguard-1.2.0.sha256sum] = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
 SRC_URI[seahash-4.1.0.sha256sum] = "1c107b6f4780854c8b126e228ea8869f4d7b71260f962fefb57b996b8959ba6b"
 SRC_URI[semver-1.0.27.sha256sum] = "d767eb0aabc880b29956c35734170f26ed551a859dbd361d140cdbeca61ab1e2"
-SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
+SRC_URI[serde-1.0.228.sha256sum] = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
 SRC_URI[serde-wasm-bindgen-0.6.5.sha256sum] = "8302e169f0eddcc139c70f139d19d6467353af16f9fce27e8c30158036a1e16b"
-SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
-SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
+SRC_URI[serde_core-1.0.228.sha256sum] = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+SRC_URI[serde_derive-1.0.228.sha256sum] = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
 SRC_URI[serde_derive_internals-0.30.0.sha256sum] = "f852137cce035d6a4df67ccce505ff6b3e9fd3a10e3e52b24dc71e650bb1a9bd"
 SRC_URI[serde_json-1.0.154.sha256sum] = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
 SRC_URI[serde_spanned-1.1.3.sha256sum] = "9c187e0a369471c550af028cba56d4f4fa2a489ad28151ae95a4d340a2a8b782"
@@ -834,7 +836,7 @@ SRC_URI[strum-0.28.0.sha256sum] = "9628de9b8791db39ceda2b119bbe13134770b56c138ec
 SRC_URI[strum_macros-0.28.0.sha256sum] = "ab85eea0270ee17587ed4156089e10b9e6880ee688791d45a905f5b1ca36f664"
 SRC_URI[supports-hyperlinks-3.2.0.sha256sum] = "e396b6523b11ccb83120b115a0b7366de372751aa6edf19844dfb13a6af97e91"
 SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
-SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
 SRC_URI[synstructure-0.13.2.sha256sum] = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
 SRC_URI[synstructure-0.14.0.sha256sum] = "901704edd0dfe137f1987838ee4f259e4e063c31371bdb423f7ae38ec6f77f02"
 SRC_URI[tap-1.0.1.sha256sum] = "55937e1799185b12863d447f42597ed69d9928686b8d88a1df17376a097d8369"
@@ -964,7 +966,7 @@ SRC_URI[zeroize_derive-1.5.0.sha256sum] = "3c50655cbb0fe3fc43170059e702f1ce5e19b
 SRC_URI[zerotrie-0.2.5.sha256sum] = "4ea269c3bd32f0a32c321907a2ae912ba6f4649bb0fc764a15627e99a7095a3f"
 SRC_URI[zerovec-0.11.9.sha256sum] = "f58a2799cfe9a1670c7ea8edbd52ef8edb93cb37a7f83bf31ba9e35d9dae6a40"
 SRC_URI[zerovec-derive-0.11.7.sha256sum] = "c3743ddbf47738d929cd1ae2e199d40d0162979dfe31aef8ae646d2bf00bf97a"
-SRC_URI[zip-9.5.1.sha256sum] = "e3476fd497ac8af5b1ec7b51acab7bef380f7e8dd8e0487595bafd839417a302"
+SRC_URI[zip-9.6.0.sha256sum] = "80cc68510ea7553c30a69c732de5278e94183f68765af6c642dbccefd6ec777e"
 SRC_URI[zlib-rs-0.5.5.sha256sum] = "40990edd51aae2c2b6907af74ffb635029d5788228222c4bb811e9351c0caad3"
 SRC_URI[zmij-1.0.10.sha256sum] = "30e0d8dffbae3d840f64bda38e28391faef673a7b5a6017840f2a106c8145868"
 SRC_URI[zstd-0.14.3.sha256sum] = "db3ae9bf90af6e40197bef767eeefc46ad6397420fe873830bd85e5fbbfb3c70"
diff --git a/meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb b/meta-python/recipes-devtools/python/python3-ruff_0.17.8.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb
rename to meta-python/recipes-devtools/python/python3-ruff_0.17.8.bb
index 8abcd82ef3..4dac0a4280 100644
--- a/meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb
+++ b/meta-python/recipes-devtools/python/python3-ruff_0.17.8.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=19057c2215ccf662f711c875578dba81"
 
 SRC_URI += "file://0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch"
 
-SRC_URI[sha256sum] = "74362b58b8ddc34a6f7072b338e2d03022c4469debaad8a9b8079fe8ee73cc8c"
+SRC_URI[sha256sum] = "8e95a0096bebf3ac5d6eb70e10ec8c72be80d33591d6edd1c5c6bc999650f248"
 
 inherit pypi python_maturin cargo-update-recipe-crates
 
