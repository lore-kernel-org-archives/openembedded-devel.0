Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28567.1796028467241041878
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tyJSJGIu;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7103350b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028466; x=1796633266; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feOpGeb8oLf9w0z0XwVoa7qBZAj2kfFUPsLgqnE3Vb8=;
        b=tyJSJGIuEuIv+VsSgkm2KghDzu6fY8sYhnfsdvUzBVzSjJDVRBnB4twbInuYXTL0sp
         BJo5N+sN7vYXt/EPay8VxTMWnUceatGFF8DERCwRbGGJ3zplIE0d2KTaO5Bc4nlXc8Lq
         KddWACXrPjqGoBwBBT4Zv0Ui9NApQqY4s3Lic4Wecy0JHw+ZHgjZQr1frcjGrhS4Om3T
         SdcbGkOsqMAQmJmIJESnira0p4L/lreoNgoNhVSEsPNrTodv4md/2kyIR3jyCIUWLTmI
         sgP9ZpcgyUt5bxwf7jkmiHfkpUds+ucuOG1K1j7fd+TbjvjtxYnmPIPHZVbv2YnLMDx9
         Qw7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028466; x=1796633266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feOpGeb8oLf9w0z0XwVoa7qBZAj2kfFUPsLgqnE3Vb8=;
        b=Cy5KnyO8sAicHQPBPEdTNkjYbdXGuUrlXJZyNvynEMTE2ZSIcvWP7yXFZC49fQFsRq
         lIIPePuuIIde73ynGTIi6MS+YbnbStYpMjogK+15iGT7KWew/4f5doRFFOyP0RHR2fuC
         tDPagykqaLNRTF835nnfA3Cjaowc20ZjRBI5PYNls1eY/FAX4OsluFzkNnnKa6I6GqCi
         xlRl3/FTbT+rlIgyjfj5+KEO/IGpWPLrmo+0OTa51VzWptTW1t9tfRA0/yo/dGQ2NKTM
         DY75j4jan1bqNzt80j3qU7ZuPnVnBPHMbu4s9wvE7SEYV2/VZvW5oK2G7CVDOwgBCxV/
         HoUw==
X-Gm-Message-State: APuU4Z+BcX4+8XbynLP84sT+zfzKMG37p6I+39J33nEZjp1KMXG/mmSU
	qLxBLA59vqBCYYQNHsdhGyZFi9+GJBnoMnZw03H0IxjSppC1VMm0NwN1ftrx3NUu
X-Gm-Gg: AZFdTZfIttOsuBQ07j6rJ4XL75iH0af/n2FgxpTN+qjxEt4/7Eio1NZ9PJknXXGoNhF
	Ec4Xp0kurd1JAWVQ7TJvObmQ31Rxben3ixO0J81PiR1iEaxeSh+CznF9DCq7KCHZmGqCl5R/TvO
	f6rghOGbx9Vlah5gcsHycRF6xg8gplbsOD1kdiNtuMJlnNiUfn/CW0Op70fZa6q4yI4CEjY+v/5
	6cPUHCcT3z/Tg69ed9dskGpuGyH6XwUwS1+ONLFfh3LK5E9wa/zouZ6yvFXfljX5+ozPlaAWn9f
	mHUYK0JfN8iyeVE8xIR61SmBLykaqrKYOoRuMnSU3F6eZiDVd1g/yzG5spbku4ix+awATI/yk7Q
	jabT6BjxiRMXWAXh+u09+SBZ9v3wpY8KwmImthG8KhrORLUGPVVcL8mpUmsgUvE5pPWSXF0e0A2
	B0qzoqqOPRXG5XwqgeqUHAKeCa9vYjOd0dgNi3fti5tfGGpQpRcGq91uW1mxlBVf+Fq8bzssc/e
	AYAiPgc4DmGm6lCrQ8zPIV/oX2behR/uJvGGdHZMvJkRwesd9Xq1xX8X7KO+OBM740958xm+BZu
	SuyDdWRLq4r3tPmEJed2d0XJ+SKfbZW6QiAbBoDB0gcK1qpuHWUkJ7ijBCszJCyNs414ylz6v1C
	zxfpwYIVp9CLuI+IQ3Ir1yoG+IaOBcUdwTuzWXUUgheLLqU4bLIH7iEUokYnwNmAPRMNuR8+rm+
	5wWi9bCZkVQNId1QTjAMvd620nDCR+Tlxx4h7m1mJI0nmmwJ3eOmBRDX/4QJbsvogPpb9G6gfHL
	Bnce4OPqPrJHwdFNajndCufgs/ckbFmzPrF2CDpfqsJxePxlTO+IEK638udTtK2fXhHKaxHIqxz
	jTg61Q==
X-Received: by 2002:a05:6a00:2987:b0:8b5:efad:d088 with SMTP id d2e1a72fcca58-8c87b4efa13mr30909498b3a.9.1796028466384;
        Mon, 30 Nov 2026 00:47:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 60/72] ripgrep: Upgrade 15.2.0 -> 16.0.0
Date: Mon, 30 Nov 2026 00:46:31 -0800
Message-ID: <20261130084643.1500716-61-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133497
Content-Type: text/plain; charset="utf-8"

A major version that is mostly bug fixes and minor performance work,
with a few new features:
- --in/--in0 read the files to search from a line or NUL delimited list.
- -G/--glob-not negates a glob without the leading '!'.
- RIPGREP_THREADS sets the default thread count (-j still wins).
- --max-bytes limits the bytes searched per file, POSIX character
  classes work in bracket expressions, and nushell completions are
  generated.
- Fixes stripping of Unix path prefixes and keeps reading ignore files
  after invalid UTF-8 lines.

The minimum Rust version is now 1.96 (oe-core has 1.100). Regenerate
ripgrep-crates.inc with bitbake -c update_crates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ripgrep/ripgrep-crates.inc                | 158 ++++++++++--------
 .../{ripgrep_15.2.0.bb =3D> ripgrep_16.0.0.bb}  |   2 +-
 2 files changed, 85 insertions(+), 75 deletions(-)
 rename meta-oe/recipes-extended/ripgrep/{ripgrep_15.2.0.bb =3D> ripgrep_16=
.0.0.bb} (87%)

diff --git a/meta-oe/recipes-extended/ripgrep/ripgrep-crates.inc b/meta-oe/=
recipes-extended/ripgrep/ripgrep-crates.inc
index 57f1c7021f..97fb17f32f 100644
--- a/meta-oe/recipes-extended/ripgrep/ripgrep-crates.inc
+++ b/meta-oe/recipes-extended/ripgrep/ripgrep-crates.inc
@@ -2,110 +2,120 @@
=20
 # from Cargo.lock
 SRC_URI +=3D " \
-    crate://crates.io/aho-corasick/1.1.4 \
-    crate://crates.io/anyhow/1.0.103 \
-    crate://crates.io/bstr/1.13.0 \
-    crate://crates.io/cc/1.2.67 \
-    crate://crates.io/cfg-if/1.0.4 \
-    crate://crates.io/crossbeam-deque/0.8.7 \
-    crate://crates.io/crossbeam-epoch/0.9.20 \
-    crate://crates.io/crossbeam-utils/0.8.22 \
-    crate://crates.io/encoding_rs/0.8.35 \
-    crate://crates.io/encoding_rs_io/0.1.7 \
-    crate://crates.io/find-msvc-tools/0.1.9 \
+    crate://crates.io/aho-corasick/1.1.5 \
+    crate://crates.io/anyhow/1.0.104 \
+    crate://crates.io/bstr/1.14.0 \
+    crate://crates.io/cc/1.11.3 \
+    crate://crates.io/cfg-if/1.0.5 \
+    crate://crates.io/core_detect/1.0.0 \
+    crate://crates.io/crossbeam-deque/0.8.8 \
+    crate://crates.io/crossbeam-epoch/0.9.21 \
+    crate://crates.io/crossbeam-utils/0.8.23 \
+    crate://crates.io/encoding_rs/0.8.44 \
+    crate://crates.io/encoding_rs_io/0.1.8 \
+    crate://crates.io/find-msvc-tools/0.1.15 \
     crate://crates.io/getrandom/0.4.3 \
-    crate://crates.io/globset/0.4.19 \
-    crate://crates.io/grep/0.4.1 \
-    crate://crates.io/grep-cli/0.1.12 \
-    crate://crates.io/grep-matcher/0.1.9 \
-    crate://crates.io/grep-pcre2/0.1.10 \
-    crate://crates.io/grep-printer/0.3.1 \
-    crate://crates.io/grep-regex/0.1.14 \
-    crate://crates.io/grep-searcher/0.1.17 \
-    crate://crates.io/ignore/0.4.29 \
-    crate://crates.io/itoa/1.0.18 \
+    crate://crates.io/globset/0.4.22 \
+    crate://crates.io/grep/0.4.2 \
+    crate://crates.io/grep-cli/0.1.13 \
+    crate://crates.io/grep-matcher/0.1.10 \
+    crate://crates.io/grep-pcre2/0.1.11 \
+    crate://crates.io/grep-printer/0.3.2 \
+    crate://crates.io/grep-regex/0.1.15 \
+    crate://crates.io/grep-searcher/0.1.18 \
+    crate://crates.io/ignore/0.4.35 \
+    crate://crates.io/itoa/1.0.19 \
     crate://crates.io/jobserver/0.1.35 \
     crate://crates.io/lexopt/0.3.2 \
-    crate://crates.io/libc/0.2.186 \
-    crate://crates.io/log/0.4.33 \
+    crate://crates.io/libc/0.2.191 \
+    crate://crates.io/log/0.4.35 \
     crate://crates.io/memchr/2.8.3 \
-    crate://crates.io/memmap2/0.9.11 \
+    crate://crates.io/memmap2/0.9.12 \
+    crate://crates.io/multiversion_no_op/1.0.0 \
     crate://crates.io/pcre2/0.2.11 \
     crate://crates.io/pcre2-sys/0.2.10 \
-    crate://crates.io/pkg-config/0.3.33 \
-    crate://crates.io/proc-macro2/1.0.106 \
-    crate://crates.io/quote/1.0.46 \
+    crate://crates.io/pkg-config/0.3.34 \
+    crate://crates.io/proc-macro2/1.0.107 \
+    crate://crates.io/quote/1.0.47 \
     crate://crates.io/r-efi/6.0.0 \
-    crate://crates.io/regex-automata/0.4.15 \
-    crate://crates.io/regex-syntax/0.8.11 \
+    crate://crates.io/regex-automata/0.4.19 \
+    crate://crates.io/regex-syntax/0.8.12 \
+    crate://crates.io/rustversion/1.0.23 \
     crate://crates.io/same-file/1.0.6 \
-    crate://crates.io/serde/1.0.228 \
-    crate://crates.io/serde_core/1.0.228 \
-    crate://crates.io/serde_derive/1.0.228 \
-    crate://crates.io/serde_json/1.0.150 \
+    crate://crates.io/scopeguard/1.2.0 \
+    crate://crates.io/serde/1.0.229 \
+    crate://crates.io/serde_core/1.0.229 \
+    crate://crates.io/serde_derive/1.0.229 \
+    crate://crates.io/serde_json/1.0.154 \
     crate://crates.io/shlex/2.0.1 \
-    crate://crates.io/syn/2.0.119 \
+    crate://crates.io/simdutf8/0.1.5 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/termcolor/1.4.1 \
-    crate://crates.io/textwrap/0.16.2 \
+    crate://crates.io/textwrap/0.16.4 \
     crate://crates.io/tikv-jemalloc-sys/0.7.1+5.3.1-0-g81034ce1f1373e37dc8=
65038e1bc8eeecf559ce8 \
     crate://crates.io/tikv-jemallocator/0.7.0 \
-    crate://crates.io/unicode-ident/1.0.24 \
-    crate://crates.io/walkdir/2.5.0 \
+    crate://crates.io/unicode-ident/1.0.27 \
+    crate://crates.io/walkdir/2.5.1 \
     crate://crates.io/winapi-util/0.1.11 \
     crate://crates.io/windows-link/0.2.1 \
     crate://crates.io/windows-sys/0.61.2 \
     crate://crates.io/zmij/1.0.23 \
 "
=20
-SRC_URI[aho-corasick-1.1.4.sha256sum] =3D "ddd31a130427c27518df266943a5308=
ed92d4b226cc639f5a8f1002816174301"
-SRC_URI[anyhow-1.0.103.sha256sum] =3D "2a4385e2e34eb35d6b3efe798b9eb880969=
25d87726c0798709bf56d9ed84af3"
-SRC_URI[bstr-1.13.0.sha256sum] =3D "1f7dc094d718f2e1c1559ad110e27eeaae14a5=
465d3d56dd6dbd793079fbd530"
-SRC_URI[cc-1.2.67.sha256sum] =3D "e17dd265a7d0f31ef544e1b20e03add05d3b45b4=
91b633b10d67145d2acc1a38"
-SRC_URI[cfg-if-1.0.4.sha256sum] =3D "9330f8b2ff13f34540b44e946ef3511182572=
7b38d33286ef986142615121801"
-SRC_URI[crossbeam-deque-0.8.7.sha256sum] =3D "5181e0de7b61eb03a81e347d6dd8=
797bae9da5146707b51077e2d71a54ec0ceb"
-SRC_URI[crossbeam-epoch-0.9.20.sha256sum] =3D "2d6914041f254d6e9176c01941b=
21115dcfb7089e55135a35411081bd106ef3f"
-SRC_URI[crossbeam-utils-0.8.22.sha256sum] =3D "61803da095bee82a81bb1a452ec=
c25d3b2f1416d1897eb86430c6159ef717c17"
-SRC_URI[encoding_rs-0.8.35.sha256sum] =3D "75030f3c4f45dafd7586dd6780965a8=
c7e8e285a5ecb86713e63a79c5b2766f3"
-SRC_URI[encoding_rs_io-0.1.7.sha256sum] =3D "1cc3c5651fb62ab8aa3103998dade=
57efdd028544bd300516baa31840c252a83"
-SRC_URI[find-msvc-tools-0.1.9.sha256sum] =3D "5baebc0774151f905a1a2cc41989=
300b1e6fbb29aff0ceffa1064fdd3088d582"
+SRC_URI[aho-corasick-1.1.5.sha256sum] =3D "c982642fa9e8606056828ee9a850573=
7230110bb1099153c79efe865c59d12ba"
+SRC_URI[anyhow-1.0.104.sha256sum] =3D "330a5ed07fa54e4702c9d6c4174f74427fc=
0ef6e214bbd677ae50a5099946470"
+SRC_URI[bstr-1.14.0.sha256sum] =3D "a680398c10c7bc0488067c4612226ea905a85f=
607134b69f3068d505d58c4214"
+SRC_URI[cc-1.11.3.sha256sum] =3D "02f0e023adb368345ce0ca6cdfc0f24a06554468=
d0e8503e14a0841de79bfa69"
+SRC_URI[cfg-if-1.0.5.sha256sum] =3D "4e7648175b45a9a48536d676f68d918270699=
102aa8dab5496df06904c914600"
+SRC_URI[core_detect-1.0.0.sha256sum] =3D "7f8f80099a98041a3d1622845c271458=
a2d73e688351bf3cb999266764b81d48"
+SRC_URI[crossbeam-deque-0.8.8.sha256sum] =3D "622f3fc73690be383c7214310406=
f28a90e6edeadc3cea882f9d71e495b9711a"
+SRC_URI[crossbeam-epoch-0.9.21.sha256sum] =3D "dc74980687109a3b14c72fd4581=
07bf0baa1da1a1a805e178d15501ba9b86d9d"
+SRC_URI[crossbeam-utils-0.8.23.sha256sum] =3D "a31eee39dddec8330830986fcd7=
625edb5a24ec90ea038215273bbc3adb08ac6"
+SRC_URI[encoding_rs-0.8.44.sha256sum] =3D "89253175e704ab869b04f9db224d386=
30e0211a53841a79181deae0889e169f5"
+SRC_URI[encoding_rs_io-0.1.8.sha256sum] =3D "fba3fe847045ecff794b9c138293a=
80db914678c453ad63fbf0c6a9eb6e00b22"
+SRC_URI[find-msvc-tools-0.1.15.sha256sum] =3D "1c66915cc5391097de7a2b0b972=
e8505aa33c0df401fd3a6811dbdb32881ba48"
 SRC_URI[getrandom-0.4.3.sha256sum] =3D "300e883d756b2e4ec94e02791f39b04b52=
2276138852cfc41d9fb7e904106099"
-SRC_URI[globset-0.4.19.sha256sum] =3D "e47d37d2ae4464254884b60ab7071be2b87=
6a9c35b696bd018ddcc76847309cd"
-SRC_URI[grep-0.4.1.sha256sum] =3D "309217bc53e2c691c314389c7fa91f9cd1a998c=
da19e25544ea47d94103880c3"
-SRC_URI[grep-cli-0.1.12.sha256sum] =3D "cf32d263c5d5cc2a23ce587097f5ddafdb=
188492ba2e6fb638eaccdc22453631"
-SRC_URI[grep-matcher-0.1.9.sha256sum] =3D "f9417543f4870fc8f1c8e1af870afae=
2431007626d9e703fce6471c468d33847"
-SRC_URI[grep-pcre2-0.1.10.sha256sum] =3D "b752bb6f57dd3716e55b63a33ca05b58=
25c3d66cd427468874a5564af6ca365c"
-SRC_URI[grep-printer-0.3.1.sha256sum] =3D "fd76035e87871f51c1ee5b793e32122=
b3ccf9c692662d9622ef1686ff5321acb"
-SRC_URI[grep-regex-0.1.14.sha256sum] =3D "0ce0c256c3ad82bcc07b812c15a45ec1=
d398122e8e15124f96695234db7112ef"
-SRC_URI[grep-searcher-0.1.17.sha256sum] =3D "72348823a0eafc4bc2e9051064f28=
b5b42cc100b571b3a35d67918d711efcbc6"
-SRC_URI[ignore-0.4.29.sha256sum] =3D "d4ffa3a0547a138e59ddd6fa3b7c672ed47e=
6ad6a3cd177984ff1116aa5ba742"
-SRC_URI[itoa-1.0.18.sha256sum] =3D "8f42a60cbdf9a97f5d2305f08a87dc4e09308d=
1276d28c869c684d7777685682"
+SRC_URI[globset-0.4.22.sha256sum] =3D "71217a07f20b48b4938c14203b77b610f8a=
7fa6762c3f75394a10c5f31e5aee0"
+SRC_URI[grep-0.4.2.sha256sum] =3D "7847bfe48686bcafb5c8fa5605e49c781a714d4=
4c53433e18192ddc2801d4b18"
+SRC_URI[grep-cli-0.1.13.sha256sum] =3D "5cce66b0ac99aa1248484f94a40c1fd991=
ed33add0b3bd6949e808ae21f418ca"
+SRC_URI[grep-matcher-0.1.10.sha256sum] =3D "2749f3ee57cd8e3ec525b1e7767303=
128ee83bd19b3ea2e878e3be793f6484c3"
+SRC_URI[grep-pcre2-0.1.11.sha256sum] =3D "f210ac28798ad325aeafa0b6021e9594=
0b1c7c707f1149433a3cf64a2820b97d"
+SRC_URI[grep-printer-0.3.2.sha256sum] =3D "e148af16ed31893495bae2ccb7caf8f=
ab26f50f7244a491fca9f9233dedf3619"
+SRC_URI[grep-regex-0.1.15.sha256sum] =3D "a0697a1fa79c8bcd1c86afa18d736196=
3e80bc47f0b6e75c24d420ad3aadcc07"
+SRC_URI[grep-searcher-0.1.18.sha256sum] =3D "10863a5777b86c61ef2b19bd5f34b=
9983d5093af1758c7f88036e88c3134bf28"
+SRC_URI[ignore-0.4.35.sha256sum] =3D "df0a7d5f105e76bda602bed0a44af048542d=
3c9af12ec35aaf16f106c6f34270"
+SRC_URI[itoa-1.0.19.sha256sum] =3D "3bd1574e617a9a6c1f8f8181bd7e841e1f20e4=
277607ef28945765188d6284d4"
 SRC_URI[jobserver-0.1.35.sha256sum] =3D "1c00acbd29eabad4a2392fa0e921c8749=
34dbbf4194312ad20f04a0ed67a3cb3"
 SRC_URI[lexopt-0.3.2.sha256sum] =3D "803ec87c9cfb29b9d2633f20cba1f488db3fd=
53f2158b1024cbefb47ba05d413"
-SRC_URI[libc-0.2.186.sha256sum] =3D "68ab91017fe16c622486840e4c83c9a37afef=
f978bd239b5293d61ece587de66"
-SRC_URI[log-0.4.33.sha256sum] =3D "0ceec5bc11778974d1bcb055b18002eba7f4b35=
18b6a0081b3af5f21666da9ad"
+SRC_URI[libc-0.2.191.sha256sum] =3D "65cd87c9a6d60536580b316ad985726104730=
a5151c99845f2490428ef91240a"
+SRC_URI[log-0.4.35.sha256sum] =3D "5d15f86d12da44cd8d4ec3c73984537eb7f4cad=
cb9776a575a0a8a05ca11005c"
 SRC_URI[memchr-2.8.3.sha256sum] =3D "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4=
beb022d3b367256b91b87513d98"
-SRC_URI[memmap2-0.9.11.sha256sum] =3D "d1219ed1b7f229ee7104d281dd01d6802fe=
28bb6e95d292942c4daacdeb798c0"
+SRC_URI[memmap2-0.9.12.sha256sum] =3D "6b0ca1155a9ecc25aa12e8313a119f32edf=
0255fea2f44839c4ac0a12b2ac157"
+SRC_URI[multiversion_no_op-1.0.0.sha256sum] =3D "743fb55ba31b18fb1ecef6bdc=
9aa2743314978ac084044301a7eee33fb99a20d"
 SRC_URI[pcre2-0.2.11.sha256sum] =3D "9e970b0fcce0c7ee6ef662744ff711f21ccd6=
f11b7cf03cd187a80e89797fc67"
 SRC_URI[pcre2-sys-0.2.10.sha256sum] =3D "18b9073c1a2549bd409bf4a32c94d903b=
b1a09bf845bc306ae148897fa0760a4"
-SRC_URI[pkg-config-0.3.33.sha256sum] =3D "19f132c84eca552bf34cab8ec81f1c1d=
cc229b811638f9d283dceabe58c5569e"
-SRC_URI[proc-macro2-1.0.106.sha256sum] =3D "8fd00f0bb2e90d81d1044c2b32617f=
68fcb9fa3bb7640c23e9c748e53fb30934"
-SRC_URI[quote-1.0.46.sha256sum] =3D "dfbc457d0c7a0759a614551b11a6409e5951f=
6c7537be1f1b7682b9ae9230368"
+SRC_URI[pkg-config-0.3.34.sha256sum] =3D "f6b464fbc74e149a392436b17d523f76=
9e057cb6877f6a5c4618bc6f11800548"
+SRC_URI[proc-macro2-1.0.107.sha256sum] =3D "985e7ec9bb745e6ce6535b544d84d6=
cd6f7ad8bd711c398938ae983b91a766d9"
+SRC_URI[quote-1.0.47.sha256sum] =3D "1fbf4db142a473a8d80c26bbf18454ed458bf=
8d26c8219c331daecfdbd079001"
 SRC_URI[r-efi-6.0.0.sha256sum] =3D "f8dcc9c7d52a811697d2151c701e0d08956f92=
b0e24136cf4cf27b57a6a0d9bf"
-SRC_URI[regex-automata-0.4.15.sha256sum] =3D "1f388202e4b80542a0921078cc23=
b6333bcf1409c1e3f86404cae4766a6131db"
-SRC_URI[regex-syntax-0.8.11.sha256sum] =3D "d6f6ff9a378485b298a5286656da66=
5ba74413d36db0979633275d2e708145d4"
+SRC_URI[regex-automata-0.4.19.sha256sum] =3D "41d60ef07df457506a0a1a207311=
2eb4aae5733dbd2813c3da77d1b0fd441158"
+SRC_URI[regex-syntax-0.8.12.sha256sum] =3D "d902046e6a28a1e4c3cab97258a0ce=
11e994903f01c2d97a9447a0b3df85f4f6"
+SRC_URI[rustversion-1.0.23.sha256sum] =3D "cf54715a573b99ac80df0bc206da022=
bcd442c974952c7b9720069370852e21f"
 SRC_URI[same-file-1.0.6.sha256sum] =3D "93fc1dc3aaa9bfed95e02e6eadabb4baf7=
e3078b0bd1b4d7b6b0b68378900502"
-SRC_URI[serde-1.0.228.sha256sum] =3D "9a8e94ea7f378bd32cbbd37198a4a9143618=
0c5bb472411e48b5ec2e2124ae9e"
-SRC_URI[serde_core-1.0.228.sha256sum] =3D "41d385c7d4ca58e59fc732af25c3983=
b67ac852c1a25000afe1175de458b67ad"
-SRC_URI[serde_derive-1.0.228.sha256sum] =3D "d540f220d3187173da220f885ab66=
608367b6574e925011a9353e4badda91d79"
-SRC_URI[serde_json-1.0.150.sha256sum] =3D "e8014e44b4736ed0538adeecded0fce=
2a272f22dc9578a7eb6b2d9993c74cfb9"
+SRC_URI[scopeguard-1.2.0.sha256sum] =3D "94143f37725109f92c262ed2cf5e59bce=
7498c01bcc1502d7b9afe439a4e9f49"
+SRC_URI[serde-1.0.229.sha256sum] =3D "4148590afebada386688f18773da617792bf=
2ef03ffc1e4cbd2b1d45b023e0ba"
+SRC_URI[serde_core-1.0.229.sha256sum] =3D "67dca2c9c51e58a4791a4b1ed58308b=
39c64224d349a935ab5039aa360942a48"
+SRC_URI[serde_derive-1.0.229.sha256sum] =3D "e7a5d71263a5a7d47b41f6b3f06ba=
276f10cc18b0931f1799f710578e2309348"
+SRC_URI[serde_json-1.0.154.sha256sum] =3D "e7e9cc8b1b85264074fbcc02a88680c=
4096b1e47df8f739dceb03bf482f04bd6"
 SRC_URI[shlex-2.0.1.sha256sum] =3D "f8fadd59c855ef2080decdef8ff161eb6661b8=
6933c9d82e5ba29dc602a55aba"
-SRC_URI[syn-2.0.119.sha256sum] =3D "872831b642d1a07999a962a351ed35b955ea2c=
fc8f3862091e2a240a84f17297"
+SRC_URI[simdutf8-0.1.5.sha256sum] =3D "e3a9fe34e3e7a50316060351f37187a3f54=
6bce95496156754b601a5fa71b76e"
+SRC_URI[syn-3.0.10.sha256sum] =3D "4ae9ccbea3a7b0b09443036490c8f34a8b1b760=
fd345e5c0dae0aac718faea79"
 SRC_URI[termcolor-1.4.1.sha256sum] =3D "06794f8f6c5c898b3275aebefa6b8a1cb2=
4cd2c6c79397ab15774837a0bc5755"
-SRC_URI[textwrap-0.16.2.sha256sum] =3D "c13547615a44dc9c452a8a534638acdf07=
120d4b6847c8178705da06306a3057"
+SRC_URI[textwrap-0.16.4.sha256sum] =3D "6ecfad6c3abc80a577f2b91c1e412ee57e=
7a060d430b553c1b0c940974ebcd49"
 SRC_URI[tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeec=
f559ce8.sha256sum] =3D "1a2825c78386b4ae0314074867860ba9577875de945f05992c3=
8815cbec327f0"
 SRC_URI[tikv-jemallocator-0.7.0.sha256sum] =3D "249f09e49ab1609436f34c776e=
84231bead18d6a955f119f939bdc1d847561bd"
-SRC_URI[unicode-ident-1.0.24.sha256sum] =3D "e6e4313cd5fcd3dad5cafa179702e=
2b244f760991f45397d14d4ebf38247da75"
-SRC_URI[walkdir-2.5.0.sha256sum] =3D "29790946404f91d9c5d06f9874efddea1dc0=
6c5efe94541a7d6863108e3a5e4b"
+SRC_URI[unicode-ident-1.0.27.sha256sum] =3D "a2c754d6c33795a1c324727428e5a=
7dedb5b06195f9890bdbcba760d3e246563"
+SRC_URI[walkdir-2.5.1.sha256sum] =3D "b42e295b7452c4604982280d8586001fcad9=
b8b201cac67bca9771e7a7475403"
 SRC_URI[winapi-util-0.1.11.sha256sum] =3D "c2a7b1c03c876122aa43f3020e6c3c3=
ee5c05081c9a00739faf7503aeba10d22"
 SRC_URI[windows-link-0.2.1.sha256sum] =3D "f0805222e57f7521d6a62e36fa9163b=
c891acd422f971defe97d64e70d0a4fe5"
 SRC_URI[windows-sys-0.61.2.sha256sum] =3D "ae137229bcbd6cdf0f7b80a31df6176=
6145077ddf49416a728b02cb3921ff3fc"
diff --git a/meta-oe/recipes-extended/ripgrep/ripgrep_15.2.0.bb b/meta-oe/r=
ecipes-extended/ripgrep/ripgrep_16.0.0.bb
similarity index 87%
rename from meta-oe/recipes-extended/ripgrep/ripgrep_15.2.0.bb
rename to meta-oe/recipes-extended/ripgrep/ripgrep_16.0.0.bb
index 6f109fc065..81c7c90a9c 100644
--- a/meta-oe/recipes-extended/ripgrep/ripgrep_15.2.0.bb
+++ b/meta-oe/recipes-extended/ripgrep/ripgrep_16.0.0.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D " \
 "
=20
 SRC_URI =3D "crate://crates.io/ripgrep/${PV};name=3Dripgrep"
-SRC_URI[ripgrep.sha256sum] =3D "a30750b6d0743bfdd2656ebbaf4555aa278c43144b=
84bc389bcbfa399485ec71"
+SRC_URI[ripgrep.sha256sum] =3D "bc0622e53bb9c097500ebbd2db7f00e4ec332cd1a2=
432cad3f127ee21655f41b"
 S =3D "${CARGO_VENDORING_DIRECTORY}/ripgrep-${PV}"
=20
 inherit cargo cargo-update-recipe-crates
