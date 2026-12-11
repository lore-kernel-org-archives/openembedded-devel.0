Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7035.1796974413393144195
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qCzHS8Fj;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so835596eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974413; x=1797579213; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMTro6WcAWp3VSjeWfajJccjKNLrs8wpPHm8Ww3+NUU=;
        b=qCzHS8Fjy3Rr9Ycc6a/TSDDLCqZME8/mCOJnlu4tOwDaQHQX4F3fZEHvIAE4lpOb/4
         oTNAUqZPsYFEJ89l9ENr9NazZfqTDadMaS/xf5jeHTXdnbNGPr7x/Qk+VQncB8Cm+Edw
         Yob4cJ8PpQVjxxuJxmVN3KfFyZnGXow7xXzPQVuE0o4s4ME6YemyvAJDzuzYCd76t2lO
         +s4cJA/ZdzV02xmnPMRhANPZfk4lnhIamIf2Bi53w3ukn5XDqZ8Sqel0vDFnMen3SJao
         5M781Zriumm8SF7D8FjWUYlovk4uL+ayxkW4VVS+Lws7crJbHJIcPsWBwd7vnn9ZLpYg
         QOHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974413; x=1797579213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMTro6WcAWp3VSjeWfajJccjKNLrs8wpPHm8Ww3+NUU=;
        b=ceEUtXrOjhfZ09h3+4AH3bO3GdTDM2bVDEK4Tdy4uXuwtgbHGqbvMdGWHdx6mued1y
         WZDDmUlVWDwFpYN8ZyaJfICIayWzc9XBtX2q0ClVdZu8ny1VvPfCz0/sndSI9BGUMaR3
         6JDsfSCtw8ji1x3PGDhx+To48SWo1axfL6z4jCDs3Lmm8a+nN20D5whG+FXQSXZ7ZJ2i
         gH2SI2tRgaekmioZ/+oBVscgQohCq2/TvV7ye9cn6IUew+uBXIA7YdUEUreMdOJCzmUE
         FZ2S8MwTO3vCXpyHBYTvCiRn6wNhKWQVU2SRKo4DR7WYu7CIOMxg7kjf0P93I74SuenV
         SqJg==
X-Gm-Message-State: AB4q+uFsWHO9NbCbG6pY36ESpCxLmRyWXInwcvNEFUM5ixdoyTC5OJjG
	D9zZtvQmjVDGZUGEMkMly7sQGca1AMoFiLvhagaxIfcQ8csu7K8yejHpFv+ZDSfbf2C5Vw==
X-Gm-Gg: AZFdTZfJIjggxYEdNYNsakO0iXSKwWbTuuliWUz17k+B6uCLhoBXzhTOgfKJZonCRnQ
	O5CMfQ6xrodq3c6B4cN6O2eXQmxbnzhyUGEdg+6NL3ZhRGdog06y/2fpp8HZpJt9Ynv1Zm5WmqR
	yxncvsgpA3RUso8m2sFeUS5uAuynrxioPRIfd3sET1gwSgTxYUzt2JB3HptIVlYYBko/fCtZzoE
	KSbok+eX2UYUoAtblHBcXZwY8d60Qfz4S9+e3j7ETZHrEB+XJRjLGnq04oUBGhoVwuB5AtDg55w
	pAa2Oi/ZKiOCm3yzPOxR60LT5JyAAq1jS7bCACEyFyVTfD2iq2d803xwl6I0Mho0rHILC6sMUjw
	8H5xWXxzRIVHxxBwBfAMmtwNeyq8wIXKG/iLLKoy4etT3xUuFMGx9VnpWsSu6Nc7EVaR5oDa9yM
	tOuo/5t7GmpvF+qQDoSmzOR6sC1hMcEZ1aoSiIozX8XIyyJATV61HndMn1HcOdtsCvVArS/AuW2
	TAwGw5H9+xSJemrMhuVVdr+G6WoyYBvdL+GitSWN9lra1NAffQo2k8SwfvqPtXFQMGwvZPJa6dt
	Wac3D0LNDurQyivYiixnvutQOhSde2IsKV+UJLRYVI+OXx17oOAh9H/sZ+X4opiToP2ruLjQ+tK
	4iSTV6njlavaRcc11/fTyUB740rK8LK874AmAEyoLiXaj9UHju+en/2g8DoOFA7s1n/fIzVZkYu
	7ezg8s2VUrGGCM1Vc5IdifMq9epIYklNQriv9UA+e8+h6/arxtDLdnE00kSyDuxfW/4ZJxrxRjl
	lwJ2hW1tYlbjUznOXAK+yzWYfAibb6Of81s1k541ncjlVOCbOKMDb/JN5flOY/MuPH6u/oIOW3y
	2rOom/gyNhG38f2yrnIrZJ1RmQ==
X-Received: by 2002:a05:7300:430b:b0:386:b526:24d1 with SMTP id 5a478bee46e88-389e35db75amr1592146eec.9.1796974412578;
        Thu, 10 Dec 2026 23:33:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/5] librust-cxx: Upgrade 1.0.205 -> 1.0.206
Date: Thu, 10 Dec 2026 23:33:25 -0800
Message-ID: <20261211073327.2956022-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
References: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134326
Content-Type: text/plain; charset="utf-8"

- fix the dependency on a yanked version of serde

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../librust-cxx/librust-cxx-crates.inc        | 136 +++++++++---------
 ...-cxx_1.0.205.bb => librust-cxx_1.0.206.bb} |   2 +-
 2 files changed, 69 insertions(+), 69 deletions(-)
 rename meta-oe/recipes-devtools/librust-cxx/{librust-cxx_1.0.205.bb => librust-cxx_1.0.206.bb} (93%)

diff --git a/meta-oe/recipes-devtools/librust-cxx/librust-cxx-crates.inc b/meta-oe/recipes-devtools/librust-cxx/librust-cxx-crates.inc
index 34c7dfc963..25718a93bb 100644
--- a/meta-oe/recipes-devtools/librust-cxx/librust-cxx-crates.inc
+++ b/meta-oe/recipes-devtools/librust-cxx/librust-cxx-crates.inc
@@ -2,125 +2,125 @@
 
 # from Cargo.lock
 SRC_URI += " \
-    crate://crates.io/anstyle/1.0.14 \
+    crate://crates.io/anstyle/1.0.15 \
     crate://crates.io/bitflags/2.13.2 \
-    crate://crates.io/cc/1.7.0 \
+    crate://crates.io/cc/1.13.0 \
     crate://crates.io/cfg-if/1.0.5 \
-    crate://crates.io/clap/4.6.7 \
-    crate://crates.io/clap_builder/4.6.7 \
-    crate://crates.io/clap_lex/1.1.1 \
+    crate://crates.io/clap/4.6.10 \
+    crate://crates.io/clap_builder/4.6.10 \
+    crate://crates.io/clap_lex/1.1.2 \
     crate://crates.io/codespan-reporting/0.13.1 \
-    crate://crates.io/cxx-build/1.0.205 \
-    crate://crates.io/cxx-gen/0.7.205 \
+    crate://crates.io/cxx-build/1.0.206 \
+    crate://crates.io/cxx-gen/0.7.206 \
     crate://crates.io/cxx-test-suite/0.0.1 \
-    crate://crates.io/cxxbridge-cmd/1.0.205 \
-    crate://crates.io/cxxbridge-flags/1.0.205 \
-    crate://crates.io/cxxbridge-macro/1.0.205 \
+    crate://crates.io/cxxbridge-cmd/1.0.206 \
+    crate://crates.io/cxxbridge-flags/1.0.206 \
+    crate://crates.io/cxxbridge-macro/1.0.206 \
     crate://crates.io/dissimilar/1.0.11 \
-    crate://crates.io/equivalent/1.0.2 \
-    crate://crates.io/errno/0.3.14 \
+    crate://crates.io/equivalent/1.0.3 \
+    crate://crates.io/errno/0.3.15 \
     crate://crates.io/fastrand/2.5.0 \
-    crate://crates.io/find-msvc-tools/0.1.14 \
+    crate://crates.io/find-msvc-tools/0.1.17 \
     crate://crates.io/foldhash/0.2.0 \
-    crate://crates.io/getrandom/0.4.3 \
+    crate://crates.io/getrandom/0.4.4 \
     crate://crates.io/glob/0.3.4 \
-    crate://crates.io/hashbrown/0.17.1 \
+    crate://crates.io/hashbrown/0.17.2 \
     crate://crates.io/indexmap/2.14.2 \
     crate://crates.io/indoc/2.0.8 \
-    crate://crates.io/itoa/1.0.18 \
-    crate://crates.io/libc/0.2.190 \
+    crate://crates.io/itoa/1.0.19 \
+    crate://crates.io/libc/0.2.191 \
     crate://crates.io/link-cplusplus/1.0.12 \
     crate://crates.io/linux-raw-sys/0.12.1 \
-    crate://crates.io/memchr/2.8.3 \
+    crate://crates.io/memchr/2.8.4 \
     crate://crates.io/once_cell/1.21.4 \
     crate://crates.io/proc-macro2/1.0.107 \
     crate://crates.io/quote/1.0.47 \
-    crate://crates.io/r-efi/6.0.0 \
-    crate://crates.io/rustix/1.1.5 \
+    crate://crates.io/r-efi/7.2.0 \
+    crate://crates.io/rustix/1.1.6 \
     crate://crates.io/rustversion/1.0.23 \
     crate://crates.io/scratch/1.0.9 \
-    crate://crates.io/serde/1.0.229 \
-    crate://crates.io/serde_core/1.0.229 \
-    crate://crates.io/serde_derive/1.0.229 \
-    crate://crates.io/serde_json/1.0.152 \
-    crate://crates.io/serde_spanned/1.1.2 \
+    crate://crates.io/serde/1.0.230 \
+    crate://crates.io/serde_core/1.0.230 \
+    crate://crates.io/serde_derive/1.0.230 \
+    crate://crates.io/serde_json/1.0.157 \
+    crate://crates.io/serde_spanned/1.1.3 \
     crate://crates.io/shlex/2.0.1 \
     crate://crates.io/strsim/0.11.1 \
-    crate://crates.io/syn/3.0.7 \
+    crate://crates.io/syn/3.0.10 \
     crate://crates.io/target-tuple/1.0.2 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/termcolor/1.4.1 \
-    crate://crates.io/toml/1.1.8+spec-1.1.0 \
-    crate://crates.io/toml_datetime/1.1.2+spec-1.1.0 \
-    crate://crates.io/toml_parser/1.1.5+spec-1.1.0 \
-    crate://crates.io/toml_writer/1.1.3+spec-1.1.0 \
-    crate://crates.io/trybuild/1.0.122 \
-    crate://crates.io/unicode-ident/1.0.26 \
-    crate://crates.io/unicode-width/0.2.2 \
+    crate://crates.io/toml/1.2.3+spec-1.1.0 \
+    crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 \
+    crate://crates.io/toml_parser/1.1.7+spec-1.1.0 \
+    crate://crates.io/toml_writer/1.2.0+spec-1.1.0 \
+    crate://crates.io/trybuild/1.0.127 \
+    crate://crates.io/unicode-ident/1.0.27 \
+    crate://crates.io/unicode-width/0.2.3 \
     crate://crates.io/winapi-util/0.1.11 \
     crate://crates.io/windows-link/0.2.1 \
     crate://crates.io/windows-sys/0.61.2 \
-    crate://crates.io/winnow/1.0.4 \
+    crate://crates.io/winnow/1.0.5 \
     crate://crates.io/zmij/1.0.23 \
 "
 
-SRC_URI[anstyle-1.0.14.sha256sum] = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
+SRC_URI[anstyle-1.0.15.sha256sum] = "6c7a9e344b352bef7873e51ff425c2f90d5aa2a252db2b84289c93ff30beb3d7"
 SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
-SRC_URI[cc-1.7.0.sha256sum] = "50a649af8a827553c29fb0cb4bd4a6f1a0dd695bd3232b9bc98bd9c8a3ffbb8b"
+SRC_URI[cc-1.13.0.sha256sum] = "53b4e5299ae8fd0d9e848f3efafd5b4feed729b8c731df9d62375cb1efdc3f4e"
 SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
-SRC_URI[clap-4.6.7.sha256sum] = "aa8876b300ab35ba921adea3dfd70157a46249b33f95c9084ae5709785478946"
-SRC_URI[clap_builder-4.6.7.sha256sum] = "ec0797fb7aeb1406c84efac526901f7ec3ead2124f946b494e72879d4b54704d"
-SRC_URI[clap_lex-1.1.1.sha256sum] = "1c133bc6a41be0d194c306b5506d15e6feeea7b1d6604bd3f8310dfb2ca96486"
+SRC_URI[clap-4.6.10.sha256sum] = "50066ca966813ca8957ee15361752f19424a8ff620dbe9c8993d9f99d99b04b3"
+SRC_URI[clap_builder-4.6.10.sha256sum] = "a0ed97c96ef4efb3cc84e09fa388df4463e7cc3224ec38d7b1d9e45749333590"
+SRC_URI[clap_lex-1.1.2.sha256sum] = "e0921b3876b3a1df8a1c9f912e7f94342458022c2e84288015893d83c4d62a79"
 SRC_URI[codespan-reporting-0.13.1.sha256sum] = "af491d569909a7e4dee0ad7db7f5341fef5c614d5b8ec8cf765732aba3cff681"
-SRC_URI[cxx-build-1.0.205.sha256sum] = "bbc2ac76997619d2d888b58ad79488f1c835de41ca4dd3dd7082acf4ecb0a50f"
-SRC_URI[cxx-gen-0.7.205.sha256sum] = "157db3fc21feec4fc9917861635d04fd7a3c4ae9ee3957bb0dc2a96b678e7b87"
+SRC_URI[cxx-build-1.0.206.sha256sum] = "5529851d3b5cbc6490674021b297194860a4333fcb3a46210887495aeaee5ddc"
+SRC_URI[cxx-gen-0.7.206.sha256sum] = "9a659d573b1c5936b5e2c593b37c02b6d7ec6a94bc24b8035ccb8f412bd43b47"
 SRC_URI[cxx-test-suite-0.0.1.sha256sum] = "2a0a413bcefc6b37668d9eae784f5fe11232343e11101f1d1834163a509610e7"
-SRC_URI[cxxbridge-cmd-1.0.205.sha256sum] = "54a486ed16a3f2a053fe7f5b98db4c1a59846a23e8cb9e49f9d1bd48830d51a2"
-SRC_URI[cxxbridge-flags-1.0.205.sha256sum] = "c72569be94e2283764d334cd285980b747dbe221e27e315484eb6bcd93fa808a"
-SRC_URI[cxxbridge-macro-1.0.205.sha256sum] = "423e795284a7f7b3f843c956a5322c4bc497b60c2dd1a6339da10313cb18d575"
+SRC_URI[cxxbridge-cmd-1.0.206.sha256sum] = "878b55344f1a9882f9d28f0bf1fb063a2b9269d8ed4789f1891d560099f9a2b4"
+SRC_URI[cxxbridge-flags-1.0.206.sha256sum] = "b17ec548326d34cff2108f04691d385e3c4b9c2ac5ed07b6dd965e2acf470c3c"
+SRC_URI[cxxbridge-macro-1.0.206.sha256sum] = "c62f81fe0e8a827b807e0381d3ce65fcf4f624971af4eb0cdb964cfb92468faa"
 SRC_URI[dissimilar-1.0.11.sha256sum] = "aeda16ab4059c5fd2a83f2b9c9e9c981327b18aa8e3b313f7e6563799d4f093e"
-SRC_URI[equivalent-1.0.2.sha256sum] = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619886d18145fea96c3ffe5c0f"
-SRC_URI[errno-0.3.14.sha256sum] = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
+SRC_URI[equivalent-1.0.3.sha256sum] = "00d174d5400e5e8fd687ad1049e2f578285fa914201b1af7e8b112a4546bd826"
+SRC_URI[errno-0.3.15.sha256sum] = "e35d6e78f4cebb90e51d543db8fe41528851d6deeef6ef21ebd4bfdc1e784776"
 SRC_URI[fastrand-2.5.0.sha256sum] = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
-SRC_URI[find-msvc-tools-0.1.14.sha256sum] = "aedcfb3409746eddb02b9e19ebda1c3394f759a152e48ee875a0844d1b955484"
+SRC_URI[find-msvc-tools-0.1.17.sha256sum] = "f35b0b9b788e7109a8eb0607f5c8a13495edee3ef8e246f60f0664a7cd25b277"
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
-SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
+SRC_URI[getrandom-0.4.4.sha256sum] = "5f75376cdd048a779756122d303fbc591883b726d51683b0d6f681990d188f3f"
 SRC_URI[glob-0.3.4.sha256sum] = "e4eba85ea1d0a966a983acd07deee566e67395d2d96b6fb39e62b5a833f1eb0b"
-SRC_URI[hashbrown-0.17.1.sha256sum] = "ed5909b6e89a2db4456e54cd5f673791d7eca6732202bbf2a9cc504fe2f9b84a"
+SRC_URI[hashbrown-0.17.2.sha256sum] = "735eaa21a6a5ffb2e84362faaeb90c05ba8e19797ca30428478cb6ea3a4921bc"
 SRC_URI[indexmap-2.14.2.sha256sum] = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
 SRC_URI[indoc-2.0.8.sha256sum] = "a37b2691796cffeb8a8cd305ac66e65841559f147f4e63231d0eafa4db5384d1"
-SRC_URI[itoa-1.0.18.sha256sum] = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
-SRC_URI[libc-0.2.190.sha256sum] = "ce5d3ddc6d3fa000eb1536d85e147bfe31aacaba692ed6a876f95cb7c855be78"
+SRC_URI[itoa-1.0.19.sha256sum] = "3bd1574e617a9a6c1f8f8181bd7e841e1f20e4277607ef28945765188d6284d4"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[link-cplusplus-1.0.12.sha256sum] = "7f78c730aaa7d0b9336a299029ea49f9ee53b0ed06e9202e8cb7db9bae7b8c82"
 SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
-SRC_URI[memchr-2.8.3.sha256sum] = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
+SRC_URI[memchr-2.8.4.sha256sum] = "4566d79b1fa17cb1520b5ec00f8d8865b2121b8e2e27a6ebbac504f45d86eb36"
 SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
 SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
-SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
-SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
+SRC_URI[r-efi-7.2.0.sha256sum] = "985ede7b27e96936c369ba18787c9178af0ef38d130792fc88e936242a7071c4"
+SRC_URI[rustix-1.1.6.sha256sum] = "e5e76742e5294153d4dde1207dbec5bdd81eef6fabdc0d2118babadabfd858aa"
 SRC_URI[rustversion-1.0.23.sha256sum] = "cf54715a573b99ac80df0bc206da022bcd442c974952c7b9720069370852e21f"
 SRC_URI[scratch-1.0.9.sha256sum] = "d68f2ec51b097e4c1a75b681a8bec621909b5e91f15bb7b840c4f2f7b01148b2"
-SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
-SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
-SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
-SRC_URI[serde_json-1.0.152.sha256sum] = "1741ab7a6cc54a03a89b5d563ed60075c277d9e3cfa73ad0c1f23f23974703c6"
-SRC_URI[serde_spanned-1.1.2.sha256sum] = "4e7523beb55eece201a2356bee0bbca0d1ab466c14c07703b2e0ee6d42cb0c2c"
+SRC_URI[serde-1.0.230.sha256sum] = "8437a8b4601ee770ce0c773480d21c760ee62f8fd64acfa662c4ab70a984f7a9"
+SRC_URI[serde_core-1.0.230.sha256sum] = "10d1b8f4d9b0d838d1d99669695e4f1624eee663c864b8082bf19e9ee97d9d28"
+SRC_URI[serde_derive-1.0.230.sha256sum] = "b0ae7ca74a3d1f19b1f0505dd53c9be96d8f4b54175516764124da7422cfb85e"
+SRC_URI[serde_json-1.0.157.sha256sum] = "debc07d7854b58dfc9e9b75c1ed833dbc8fa7e5a1458fc0c7e33d217567eb9cc"
+SRC_URI[serde_spanned-1.1.3.sha256sum] = "9c187e0a369471c550af028cba56d4f4fa2a489ad28151ae95a4d340a2a8b782"
 SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
-SRC_URI[syn-3.0.7.sha256sum] = "d62a2e0561533f2ca2561d0cf27fd9fedb640a1bf2616ff5d5c80d99017faadc"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
 SRC_URI[target-tuple-1.0.2.sha256sum] = "876fef147edbcbddc8ac5cbbba92c7b86519e314e86638596c09673b2ed01e7f"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[termcolor-1.4.1.sha256sum] = "06794f8f6c5c898b3275aebefa6b8a1cb24cd2c6c79397ab15774837a0bc5755"
-SRC_URI[toml-1.1.8+spec-1.1.0.sha256sum] = "20489e00e4d8741d6be680764cc12e270655e375a20d1011e844a9c3379e678d"
-SRC_URI[toml_datetime-1.1.2+spec-1.1.0.sha256sum] = "2b86d767906c6c42421dcba507eb9d203e779497710a47782a224bb871653053"
-SRC_URI[toml_parser-1.1.5+spec-1.1.0.sha256sum] = "baa693a8032d7e1cada7d0041e96126df243179ff061456783ac7f12bda4744c"
-SRC_URI[toml_writer-1.1.3+spec-1.1.0.sha256sum] = "06bdbd8cfc056b8d2e2e85f29b56a3bdbecb527cef81eb39e3e7b98af4652770"
-SRC_URI[trybuild-1.0.122.sha256sum] = "62db9c92d704393fbf2132041720cc80b689f2d3f28521015c2ac866223c11b8"
-SRC_URI[unicode-ident-1.0.26.sha256sum] = "d245f478577f809a851594d02313b640fb437e0bb33866753cff937863096954"
-SRC_URI[unicode-width-0.2.2.sha256sum] = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
+SRC_URI[toml-1.2.3+spec-1.1.0.sha256sum] = "26b1f26e9485c1fa43ee89fe76e9f3fb9e2e52bb227f8594b4d687496b83d073"
+SRC_URI[toml_datetime-1.1.3+spec-1.1.0.sha256sum] = "173f25c883cd2176a2d8212155638c0a60d484a9d84546d270866f40f56b6e49"
+SRC_URI[toml_parser-1.1.7+spec-1.1.0.sha256sum] = "0bb28d6e049a9766c3bd91a8326e6179f5b132dec87906bb97018ef7a2f3431a"
+SRC_URI[toml_writer-1.2.0+spec-1.1.0.sha256sum] = "009dbb7700f11c55ef83aebbe4c0e9cf1f1ac0844bd8d6f00dc38f302026e13a"
+SRC_URI[trybuild-1.0.127.sha256sum] = "4cffd62fb9c4de6cf29d1245b175a02a0e758731e63dec0eaaf25c5ad78fe259"
+SRC_URI[unicode-ident-1.0.27.sha256sum] = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
+SRC_URI[unicode-width-0.2.3.sha256sum] = "ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557"
 SRC_URI[winapi-util-0.1.11.sha256sum] = "c2a7b1c03c876122aa43f3020e6c3c3ee5c05081c9a00739faf7503aeba10d22"
 SRC_URI[windows-link-0.2.1.sha256sum] = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
 SRC_URI[windows-sys-0.61.2.sha256sum] = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
-SRC_URI[winnow-1.0.4.sha256sum] = "23b97319f7b8343df12cc98938e5c3eb436064524c8d2b4e30a1d3a36eecdf81"
+SRC_URI[winnow-1.0.5.sha256sum] = "8c3b93199df0ab874cdf0c6a94f0a0dc3423fe41f1cafb62b8bd7b1deb277aef"
 SRC_URI[zmij-1.0.23.sha256sum] = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac83319345b1b44ccfc1b"
diff --git a/meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.205.bb b/meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.206.bb
similarity index 93%
rename from meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.205.bb
rename to meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.206.bb
index 7a2788cb83..a0a7dc417b 100644
--- a/meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.205.bb
+++ b/meta-oe/recipes-devtools/librust-cxx/librust-cxx_1.0.206.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = " \
 "
 
 SRC_URI = "crate://crates.io/cxx/${PV};name=cxx"
-SRC_URI[cxx.sha256sum] = "c8a02bfeba9074b2bbb39492c9b0908ec854f455a3cccdcde7a1de55e2315e40"
+SRC_URI[cxx.sha256sum] = "e19ec635c6449d7e7eb7cd21c5ffe4d500a5197e7c3458914313375e298712e7"
 
 S = "${CARGO_VENDORING_DIRECTORY}/cxx-${PV}"
 
