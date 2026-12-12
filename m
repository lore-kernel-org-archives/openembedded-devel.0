Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32501.1797073488038723559
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hDr7CAwd;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so2639034eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073487; x=1797678287; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hoM9pAASAIKHsdUAPod9vSQphjnzfRWOVojW4Ts1vM=;
        b=hDr7CAwdcIIhS6/bCGhZaj4bYY0mX0LWzQ7EPcXyqu57vDWylLTlbHCmP1Gxfnl5sL
         fTYtwtlIhD0NBx2rGSFRspXOeRj2Bm14ovubq7RCKp3GQvSEHO7Iw511RfsLNhbGMZ2o
         99lflQaUlhzVu88kQUpqLmyNN+9ULxQ51HQXj/Hor8arFPQUxY4EWXEbCagZ9wAwYFuq
         +BNg351Xm5EsOFM0TnAoFjUIVGkMxH9Bf6o+1Cn5y+toV6KmTxjUyO9b8ZQje3jdGmzX
         HiTUZ4qAsrPDLJlQdlc8ur1dPaPXlzXcGc28RdmIDqq9FbBISc5iaV/PnuEljIV5rq86
         iVaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073487; x=1797678287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hoM9pAASAIKHsdUAPod9vSQphjnzfRWOVojW4Ts1vM=;
        b=0knkCyac6ibyVsqTpxAW900mI1lxa2/73b4W+0Mf1HHvcRK3M1RsCF09vFy0BnxXHP
         pucb4/vP6wuuxi6jRlmzHkU7y5MKo9hPAosRZTR7Gl/qJ7RN8cn2Z8I8H5f1fVKbKNqN
         nb2M2JNbbjQo1lMRHV3AmOxA3CSKVn23lwLiX/RbVrQesrkx9Ijgryv36olxzOMnAjw+
         M3lTL6cD3Jn1EvbPCDlCKSXlkDUPjnHd/aLJQYG5ONpQF1PWcPdGB6SxlYdJzdapdxkB
         erwxOm1TxWqyu3NOLJ6sP5t8P6O6hodKdYlAK3goNFgmv3VVnVX0WC1+wn/mFYuJDsEn
         DtFA==
X-Gm-Message-State: AB4q+uFzrOnR9EKqjN8SsTZ241mUnJlHy3iCbUpodaI2V4CTQ5uhQogY
	EvogafGyfBzYuyb3veV4LdD5XEX9xj76pq1eDKKheOotDNmQLsD7lkkBGb3TiuppY90=
X-Gm-Gg: AZFdTZfnzdyx1UNU30aW23QcBieb9TpO2CmMC/CEzlGOLViQqM5tc1c9AYsZG/sMDTi
	UhXlDqjIlh1rYWFnTVT/a54nmojnPslavsFYQweB6xZf2tNvHY+MKt86x8gIoV1fz4iPdJQl1VW
	hrIrnkfr539lk1n6YEaDxKN30gMUPMA2jxIWd0CBR0iQRF5AgbvK/oxU4wI8jqy9XkVcxTvfzE4
	N33uPdNykVJZXidQZ+qOT16ueHP+Tlt0+Zox07jTXMo2zpzucdRuSIl6fJ2Gr0Ju743oq+LUZyO
	r6QrkjD9qAjnWSWxgpN0vMxmZkD/+uqmc6qeeXhISBLU+djFu7toTsspmDqUEGRerkhuFVotnOn
	bLSGnjxUl8b3fIKcr7oilcftsz9DPGcqgMwjwV0fxuJ0vkGgumsdSOD0oI/Iq1vRwQgh3Xda3jg
	yIn4tVpWppga5I1+AgNMAeRp4TPkJs/RYuB5X4CAgrEmBkBmroaDRUtX30nA3Ti8HsiGV05NZh9
	prMe3awTbTpRrcTujbN4CC1CIT2bYGYGerQ1sGYPsL6SGAoQIT5FYQ30y2u98JNyG3jM2cPWLhy
	IHnIuPeHkE30r16LCuHv7N8WoWwryaeMcr5ZgbbKgcedHpw+jfMqPO0W5A6QsqB1NPkjomb496g
	qrmZ2PSAreHQYCzrIOpxePK8QQ90bzPFyP/8SxdJdieoV+pQzlBzy9mDHvljA5/8IYPuVrcsAmv
	h35VrxAqiV9JLMb4xuLkXbGqFIRaKoqiACYDdZQ4kCO55wOKNSx2gEGM9gL6DHmIw91ccNAN9g8
	rfBHaxCYsDlTuzN3wINbuWDrtatZDSAMnYnMe26je+H6wc6RkT7d5LtrMOX0Wf/dfbtSzbyLJhP
	MLGShK8CXR1qKDrTDd0spWbwNg==
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr588776eec.4.1797073486871;
        Sat, 12 Dec 2026 03:04:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 14/16] python3-ruff: Upgrade 0.17.6 -> 0.17.7
Date: Sat, 12 Dec 2026 03:04:29 -0800
Message-ID: <20261212110431.3650968-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134379
Content-Type: text/plain; charset="utf-8"

- preview: PEP 723 inline script configuration, empty-percent-format-cell,
  indent-width in E111/E114
- escape diagnostic messages and paths in GitHub Actions and Azure Pipelines
  output
- fix unpacking operands in Python 3.15 dict comprehensions and generators
- rescan after a file event queue overflow in ruff check --watch

Crates regenerated with update_crates.
Refresh the portable-atomic AtomicU64 patch for 0.17.7.

License-Update: Copyright lines for Astral Software Inc. and OpenAI added to
LICENSE; still MIT
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-ruff-crates.inc            | 206 ++++++++----------
 ...e-atomic-for-AtomicU64-on-targets-wi.patch |  35 ++-
 ...-ruff_0.17.6.bb => python3-ruff_0.17.7.bb} |   4 +-
 3 files changed, 109 insertions(+), 136 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-ruff_0.17.6.bb => python3-ruff_0.17.7.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-ruff-crates.inc b/meta-python/recipes-devtools/python/python3-ruff-crates.inc
index 3ad4689653..779f6a29de 100644
--- a/meta-python/recipes-devtools/python/python3-ruff-crates.inc
+++ b/meta-python/recipes-devtools/python/python3-ruff-crates.inc
@@ -15,18 +15,16 @@ SRC_URI += " \
     crate://crates.io/anstyle-parse/0.2.7 \
     crate://crates.io/anstyle-parse/1.0.0 \
     crate://crates.io/anstyle-query/1.1.4 \
-    crate://crates.io/anstyle-svg/0.1.11 \
+    crate://crates.io/anstyle-svg/1.1.1 \
     crate://crates.io/anstyle-wincon/3.0.10 \
     crate://crates.io/anyhow/1.0.104 \
     crate://crates.io/approx/0.5.1 \
     crate://crates.io/ar_archive_writer/0.5.3 \
-    crate://crates.io/arc-swap/1.9.3 \
+    crate://crates.io/arc-swap/1.9.4 \
     crate://crates.io/argfile/1.0.0 \
     crate://crates.io/arrayvec/0.7.8 \
     crate://crates.io/assert_fs/1.1.4 \
     crate://crates.io/async-trait/0.1.89 \
-    crate://crates.io/attribute-derive/0.11.0 \
-    crate://crates.io/attribute-derive-macro/0.11.0 \
     crate://crates.io/autocfg/1.5.0 \
     crate://crates.io/bit-set/0.8.0 \
     crate://crates.io/bit-vec/0.8.0 \
@@ -49,7 +47,7 @@ SRC_URI += " \
     crate://crates.io/cfg-if/1.0.4 \
     crate://crates.io/cfg_aliases/0.2.1 \
     crate://crates.io/chacha20/0.10.0 \
-    crate://crates.io/char_str/0.0.4 \
+    crate://crates.io/char_str/0.0.5 \
     crate://crates.io/ciborium/0.2.2 \
     crate://crates.io/ciborium-io/0.2.2 \
     crate://crates.io/ciborium-ll/0.2.2 \
@@ -67,7 +65,6 @@ SRC_URI += " \
     crate://crates.io/codspeed-divan-compat/6.0.0 \
     crate://crates.io/codspeed-divan-compat-macros/6.0.0 \
     crate://crates.io/codspeed-divan-compat-walltime/6.0.0 \
-    crate://crates.io/collection_literals/1.0.2 \
     crate://crates.io/colorchoice/1.0.4 \
     crate://crates.io/colored/3.1.1 \
     crate://crates.io/compact_str/0.10.0 \
@@ -96,9 +93,6 @@ SRC_URI += " \
     crate://crates.io/ctrlc/3.5.2 \
     crate://crates.io/dashmap/6.2.1 \
     crate://crates.io/datatest-stable/0.3.3 \
-    crate://crates.io/defmt/1.1.0 \
-    crate://crates.io/defmt-macros/1.1.0 \
-    crate://crates.io/defmt-parser/1.0.0 \
     crate://crates.io/diff/0.1.13 \
     crate://crates.io/difflib/0.4.0 \
     crate://crates.io/digest/0.10.7 \
@@ -128,20 +122,19 @@ SRC_URI += " \
     crate://crates.io/foldhash/0.2.0 \
     crate://crates.io/form_urlencoded/1.2.2 \
     crate://crates.io/fs-err/3.3.0 \
-    crate://crates.io/fsevent-sys/4.1.0 \
     crate://crates.io/funty/2.0.0 \
     crate://crates.io/futures-core/0.3.32 \
     crate://crates.io/futures-task/0.3.32 \
     crate://crates.io/futures-util/0.3.32 \
     crate://crates.io/gen-lsp-types/0.11.0 \
     crate://crates.io/generic-array/0.14.7 \
-    crate://crates.io/get-size-derive2/0.11.1 \
-    crate://crates.io/get-size2/0.11.1 \
+    crate://crates.io/get-size-derive2/0.12.0 \
+    crate://crates.io/get-size2/0.12.0 \
     crate://crates.io/getrandom/0.2.16 \
     crate://crates.io/getrandom/0.3.4 \
     crate://crates.io/getrandom/0.4.2 \
     crate://crates.io/glob/0.3.4 \
-    crate://crates.io/globset/0.4.20 \
+    crate://crates.io/globset/0.4.21 \
     crate://crates.io/globwalk/0.9.1 \
     crate://crates.io/half/2.6.0 \
     crate://crates.io/hashbrown/0.14.5 \
@@ -151,17 +144,17 @@ SRC_URI += " \
     crate://crates.io/heck/0.5.0 \
     crate://crates.io/hermit-abi/0.5.2 \
     crate://crates.io/html-escape/0.2.13 \
-    crate://crates.io/icu_collections/2.3.0 \
-    crate://crates.io/icu_locale_core/2.3.0 \
-    crate://crates.io/icu_normalizer/2.3.0 \
-    crate://crates.io/icu_normalizer_data/2.3.0 \
-    crate://crates.io/icu_properties/2.3.0 \
-    crate://crates.io/icu_properties_data/2.3.0 \
-    crate://crates.io/icu_provider/2.3.1 \
+    crate://crates.io/icu_collections/2.4.0 \
+    crate://crates.io/icu_locale_core/2.4.0 \
+    crate://crates.io/icu_normalizer/2.4.0 \
+    crate://crates.io/icu_normalizer_data/2.4.0 \
+    crate://crates.io/icu_properties/2.4.0 \
+    crate://crates.io/icu_properties_data/2.4.0 \
+    crate://crates.io/icu_provider/2.4.0 \
     crate://crates.io/id-arena/2.3.0 \
     crate://crates.io/idna/1.1.0 \
     crate://crates.io/idna_adapter/1.2.1 \
-    crate://crates.io/ignore/0.4.33 \
+    crate://crates.io/ignore/0.4.34 \
     crate://crates.io/imara-diff/0.2.0 \
     crate://crates.io/imperative/1.0.7 \
     crate://crates.io/indexmap/2.14.2 \
@@ -171,7 +164,6 @@ SRC_URI += " \
     crate://crates.io/inotify-sys/0.1.5 \
     crate://crates.io/insta/1.49.0 \
     crate://crates.io/insta-cmd/0.7.0 \
-    crate://crates.io/interpolator/0.5.0 \
     crate://crates.io/intrusive-collections/0.10.1 \
     crate://crates.io/inventory/0.3.24 \
     crate://crates.io/is-macro/0.3.8 \
@@ -182,9 +174,9 @@ SRC_URI += " \
     crate://crates.io/itertools/0.14.0 \
     crate://crates.io/itertools/0.15.0 \
     crate://crates.io/itoa/1.0.15 \
-    crate://crates.io/jiff/0.2.38 \
-    crate://crates.io/jiff-core/0.1.0 \
-    crate://crates.io/jiff-static/0.2.38 \
+    crate://crates.io/jiff/0.2.41 \
+    crate://crates.io/jiff-core/0.1.8 \
+    crate://crates.io/jiff-static/0.2.41 \
     crate://crates.io/jiff-tzdb/0.1.4 \
     crate://crates.io/jiff-tzdb-platform/0.1.3 \
     crate://crates.io/jobserver/0.1.34 \
@@ -205,10 +197,9 @@ SRC_URI += " \
     crate://crates.io/linux-raw-sys/0.12.1 \
     crate://crates.io/litemap/0.8.0 \
     crate://crates.io/lock_api/0.4.14 \
-    crate://crates.io/log/0.4.34 \
+    crate://crates.io/lock_api/0.5.0 \
+    crate://crates.io/log/0.4.35 \
     crate://crates.io/lsp-server/0.10.0 \
-    crate://crates.io/manyhow/0.14.1 \
-    crate://crates.io/manyhow-macros/0.14.1 \
     crate://crates.io/markdown/1.0.0 \
     crate://crates.io/matchers/0.2.0 \
     crate://crates.io/matchit/0.9.2 \
@@ -225,11 +216,13 @@ SRC_URI += " \
     crate://crates.io/nix/0.31.3 \
     crate://crates.io/nom/7.1.3 \
     crate://crates.io/normalize-line-endings/0.3.0 \
-    crate://crates.io/notify/8.2.0 \
+    crate://crates.io/notify/8.2.2 \
     crate://crates.io/notify-types/2.0.0 \
     crate://crates.io/nu-ansi-term/0.50.1 \
     crate://crates.io/num-traits/0.2.19 \
     crate://crates.io/objc2/0.6.3 \
+    crate://crates.io/objc2-core-foundation/0.3.2 \
+    crate://crates.io/objc2-core-services/0.3.2 \
     crate://crates.io/objc2-encode/4.1.0 \
     crate://crates.io/object/0.39.1 \
     crate://crates.io/once_cell/1.21.4 \
@@ -240,8 +233,9 @@ SRC_URI += " \
     crate://crates.io/os_pipe/1.2.2 \
     crate://crates.io/os_str_bytes/7.1.1 \
     crate://crates.io/page_size/0.6.0 \
-    crate://crates.io/parking_lot/0.12.5 \
+    crate://crates.io/parking_lot/0.13.0 \
     crate://crates.io/parking_lot_core/0.9.12 \
+    crate://crates.io/parking_lot_core/0.10.0 \
     crate://crates.io/paste/1.0.15 \
     crate://crates.io/path-absolutize/4.0.1 \
     crate://crates.io/path-dedot/4.0.1 \
@@ -278,20 +272,15 @@ SRC_URI += " \
     crate://crates.io/pretty_assertions/1.4.1 \
     crate://crates.io/prettyplease/0.2.37 \
     crate://crates.io/proc-macro-crate/3.5.0 \
-    crate://crates.io/proc-macro-error-attr2/2.0.0 \
-    crate://crates.io/proc-macro-error2/2.0.1 \
-    crate://crates.io/proc-macro-utils/0.10.0 \
     crate://crates.io/proc-macro2/1.0.107 \
     crate://crates.io/psm/0.1.32 \
     crate://crates.io/ptr_meta/0.3.1 \
     crate://crates.io/ptr_meta_derive/0.3.1 \
     crate://crates.io/pyproject-toml/0.13.7 \
-    crate://crates.io/quick-xml/0.41.0 \
+    crate://crates.io/quick-xml/0.42.0 \
     crate://crates.io/quickcheck/1.1.0 \
     crate://crates.io/quickcheck_macros/1.2.0 \
     crate://crates.io/quote/1.0.47 \
-    crate://crates.io/quote-use/0.9.0 \
-    crate://crates.io/quote-use-macros/0.9.0 \
     crate://crates.io/r-efi/5.3.0 \
     crate://crates.io/r-efi/6.0.0 \
     crate://crates.io/radium/0.7.0 \
@@ -303,6 +292,7 @@ SRC_URI += " \
     crate://crates.io/rayon/1.12.0 \
     crate://crates.io/rayon-core/1.13.0 \
     crate://crates.io/redox_syscall/0.5.17 \
+    crate://crates.io/redox_syscall/0.9.5 \
     crate://crates.io/redox_users/0.5.2 \
     crate://crates.io/ref-cast/1.0.25 \
     crate://crates.io/ref-cast-impl/1.0.25 \
@@ -320,9 +310,9 @@ SRC_URI += " \
     crate://crates.io/rustix/1.1.5 \
     crate://crates.io/rustversion/1.0.22 \
     crate://crates.io/ryu/1.0.20 \
-    crate://crates.io/salsa/0.28.5 \
-    crate://crates.io/salsa-macro-rules/0.28.5 \
-    crate://crates.io/salsa-macros/0.28.5 \
+    crate://crates.io/salsa/0.28.7 \
+    crate://crates.io/salsa-macro-rules/0.28.7 \
+    crate://crates.io/salsa-macros/0.28.7 \
     crate://crates.io/same-file/1.0.6 \
     crate://crates.io/schemars/1.2.3 \
     crate://crates.io/schemars_derive/1.2.3 \
@@ -335,7 +325,7 @@ SRC_URI += " \
     crate://crates.io/serde_derive/1.0.229 \
     crate://crates.io/serde_derive_internals/0.30.0 \
     crate://crates.io/serde_json/1.0.154 \
-    crate://crates.io/serde_spanned/1.1.2 \
+    crate://crates.io/serde_spanned/1.1.3 \
     crate://crates.io/serde_test/1.0.177 \
     crate://crates.io/sha2/0.10.9 \
     crate://crates.io/sharded-slab/0.1.7 \
@@ -343,12 +333,12 @@ SRC_URI += " \
     crate://crates.io/shlex/2.0.1 \
     crate://crates.io/simdutf8/0.1.5 \
     crate://crates.io/similar/2.7.0 \
-    crate://crates.io/similar/3.2.0 \
+    crate://crates.io/similar/3.2.1 \
     crate://crates.io/siphasher/1.0.1 \
     crate://crates.io/slab/0.4.12 \
-    crate://crates.io/smallvec/1.16.3 \
-    crate://crates.io/snapbox/1.0.0 \
-    crate://crates.io/snapbox-macros/1.0.0 \
+    crate://crates.io/smallvec/1.16.5 \
+    crate://crates.io/snapbox/1.2.2 \
+    crate://crates.io/snapbox-macros/1.1.0 \
     crate://crates.io/stable_deref_trait/1.2.0 \
     crate://crates.io/stacker/0.1.25 \
     crate://crates.io/static_assertions/1.1.0 \
@@ -361,14 +351,15 @@ SRC_URI += " \
     crate://crates.io/syn/2.0.119 \
     crate://crates.io/syn/3.0.9 \
     crate://crates.io/synstructure/0.13.2 \
+    crate://crates.io/synstructure/0.14.0 \
     crate://crates.io/tap/1.0.1 \
     crate://crates.io/tempfile/3.27.0 \
     crate://crates.io/terminal_size/0.4.4 \
     crate://crates.io/terminfo/0.9.0 \
     crate://crates.io/termtree/0.5.1 \
-    crate://crates.io/test-case/3.4.0 \
-    crate://crates.io/test-case-core/3.4.0 \
-    crate://crates.io/test-case-macros/3.4.0 \
+    crate://crates.io/test-case/3.4.1 \
+    crate://crates.io/test-case-core/3.4.1 \
+    crate://crates.io/test-case-macros/3.4.1 \
     crate://crates.io/thin-vec/0.2.21 \
     crate://crates.io/thiserror/1.0.69 \
     crate://crates.io/thiserror/2.0.21 \
@@ -377,17 +368,17 @@ SRC_URI += " \
     crate://crates.io/thread_local/1.1.9 \
     crate://crates.io/tikv-jemalloc-sys/0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7 \
     crate://crates.io/tikv-jemallocator/0.6.1 \
-    crate://crates.io/tinystr/0.8.4 \
+    crate://crates.io/tinystr/0.8.5 \
     crate://crates.io/tinytemplate/1.2.1 \
     crate://crates.io/tinyvec/1.10.0 \
     crate://crates.io/tinyvec_macros/0.1.1 \
     crate://crates.io/toml/0.9.12+spec-1.1.0 \
-    crate://crates.io/toml/1.1.8+spec-1.1.0 \
+    crate://crates.io/toml/1.2.1+spec-1.1.0 \
     crate://crates.io/toml_datetime/0.7.5+spec-1.1.0 \
-    crate://crates.io/toml_datetime/1.1.2+spec-1.1.0 \
+    crate://crates.io/toml_datetime/1.1.3+spec-1.1.0 \
     crate://crates.io/toml_edit/0.25.12+spec-1.1.0 \
     crate://crates.io/toml_parser/1.1.5+spec-1.1.0 \
-    crate://crates.io/toml_writer/1.1.3+spec-1.1.0 \
+    crate://crates.io/toml_writer/1.2.0+spec-1.1.0 \
     crate://crates.io/tracing/0.1.44 \
     crate://crates.io/tracing-attributes/0.1.31 \
     crate://crates.io/tracing-core/0.1.36 \
@@ -412,7 +403,7 @@ SRC_URI += " \
     crate://crates.io/utf8-width/0.1.7 \
     crate://crates.io/utf8_iter/1.0.4 \
     crate://crates.io/utf8parse/0.2.2 \
-    crate://crates.io/uuid/1.28.0 \
+    crate://crates.io/uuid/1.29.2 \
     crate://crates.io/valuable/0.1.1 \
     crate://crates.io/version-ranges/0.1.1 \
     crate://crates.io/version_check/0.9.5 \
@@ -479,15 +470,15 @@ SRC_URI += " \
     crate://crates.io/writeable/0.6.4 \
     crate://crates.io/wyz/0.5.1 \
     crate://crates.io/yansi/1.0.1 \
-    crate://crates.io/yoke/0.8.3 \
-    crate://crates.io/yoke-derive/0.8.2 \
+    crate://crates.io/yoke/0.8.4 \
+    crate://crates.io/yoke-derive/0.8.4 \
     crate://crates.io/zerofrom/0.1.6 \
     crate://crates.io/zerofrom-derive/0.1.6 \
     crate://crates.io/zeroize/1.9.1 \
     crate://crates.io/zeroize_derive/1.5.0 \
     crate://crates.io/zerotrie/0.2.5 \
-    crate://crates.io/zerovec/0.11.8 \
-    crate://crates.io/zerovec-derive/0.11.6 \
+    crate://crates.io/zerovec/0.11.9 \
+    crate://crates.io/zerovec-derive/0.11.7 \
     crate://crates.io/zip/9.5.1 \
     crate://crates.io/zlib-rs/0.5.5 \
     crate://crates.io/zmij/1.0.10 \
@@ -509,18 +500,16 @@ SRC_URI[anstyle-lossy-1.1.4.sha256sum] = "04d3a5dc826f84d0ea11882bb8054ff7f3d482
 SRC_URI[anstyle-parse-0.2.7.sha256sum] = "4e7644824f0aa2c7b9384579234ef10eb7efb6a0deb83f9630a49594dd9c15c2"
 SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
 SRC_URI[anstyle-query-1.1.4.sha256sum] = "9e231f6134f61b71076a3eab506c379d4f36122f2af15a9ff04415ea4c3339e2"
-SRC_URI[anstyle-svg-0.1.11.sha256sum] = "26b9ec8c976eada1b0f9747a3d7cc4eae3bef10613e443746e7487f26c872fde"
+SRC_URI[anstyle-svg-1.1.1.sha256sum] = "ab68e0b71ea68eb6b399ffe1957f26330aeed91f5e578d442a1c2f3df69f6ec1"
 SRC_URI[anstyle-wincon-3.0.10.sha256sum] = "3e0633414522a32ffaac8ac6cc8f748e090c5717661fddeea04219e2344f5f2a"
 SRC_URI[anyhow-1.0.104.sha256sum] = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
 SRC_URI[approx-0.5.1.sha256sum] = "cab112f0a86d568ea0e627cc1d6be74a1e9cd55214684db5561995f6dad897c6"
 SRC_URI[ar_archive_writer-0.5.3.sha256sum] = "73cd58deff2140a0a8eae87e417bd01db68a33e148aa93d1e8cd837e55e312b6"
-SRC_URI[arc-swap-1.9.3.sha256sum] = "380962b3d93b99642e50b9febf72c071e97e8b32d86eae9cf4ef582bb960ae6e"
+SRC_URI[arc-swap-1.9.4.sha256sum] = "db4c94f57a570fce5d381be3289b3f79aef6332d72948fe82ab5772e423ccf92"
 SRC_URI[argfile-1.0.0.sha256sum] = "99489a733dea0d2930bfa59c243146a8513ce7b0991b9d006647687cc61f53e7"
 SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
 SRC_URI[assert_fs-1.1.4.sha256sum] = "6ecf5c70ca07b7f80220bce936f0556a960ca6fb00fc2bd4125b5e581b218137"
 SRC_URI[async-trait-0.1.89.sha256sum] = "9035ad2d096bed7955a320ee7e2230574d28fd3c3a0f186cbea1ff3c7eed5dbb"
-SRC_URI[attribute-derive-0.11.0.sha256sum] = "d2f9ef7a68684657ce9da341c934c73b63df7a3585a61e366d84c84ed5d3d167"
-SRC_URI[attribute-derive-macro-0.11.0.sha256sum] = "300d426e5e73549125bb8e4649bdd5508f82c94ddf898fb0517246e71dfb8e98"
 SRC_URI[autocfg-1.5.0.sha256sum] = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
 SRC_URI[bit-set-0.8.0.sha256sum] = "08807e080ed7f9d5433fa9b275196cfc35414f66a0c79d864dc51a0d825231a3"
 SRC_URI[bit-vec-0.8.0.sha256sum] = "5e764a1d40d510daf35e07be9eb06e75770908c27d411ee6c92109c9840eaaf7"
@@ -543,7 +532,7 @@ SRC_URI[cc-1.2.65.sha256sum] = "e228eec9be7c17ccb640b59b36a5cd805ea2a564a4c5e162
 SRC_URI[cfg-if-1.0.4.sha256sum] = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
 SRC_URI[cfg_aliases-0.2.1.sha256sum] = "613afe47fcd5fac7ccf1db93babcb082c5994d996f20b8b159f2ad1658eb5724"
 SRC_URI[chacha20-0.10.0.sha256sum] = "6f8d983286843e49675a4b7a2d174efe136dc93a18d69130dd18198a6c167601"
-SRC_URI[char_str-0.0.4.sha256sum] = "c9cba78a5abb515610e10af297615434b019755b5d7be14e559ff5340dff50c4"
+SRC_URI[char_str-0.0.5.sha256sum] = "243d126bb3dd2afb1cd119791c13ce9b3f9614d2856bd3ac1a52ccb884e9045b"
 SRC_URI[ciborium-0.2.2.sha256sum] = "42e69ffd6f0917f5c029256a24d0161db17cea3997d185db0d35926308770f0e"
 SRC_URI[ciborium-io-0.2.2.sha256sum] = "05afea1e0a06c9be33d539b876f1ce3692f4afea2cb41f740e7743225ed1c757"
 SRC_URI[ciborium-ll-0.2.2.sha256sum] = "57663b653d948a338bfb3eeba9bb2fd5fcfaecb9e199e87e1eda4d9e8b240fd9"
@@ -561,7 +550,6 @@ SRC_URI[codspeed-criterion-compat-walltime-6.0.0.sha256sum] = "af785573a72d17af6
 SRC_URI[codspeed-divan-compat-6.0.0.sha256sum] = "cc7e48c4e555e60b894144b14df1e893a7317b9f4000b1492ace3041479b12cc"
 SRC_URI[codspeed-divan-compat-macros-6.0.0.sha256sum] = "1eb62a7a8d4cc6b79b18dcbac670b3202f4c8c901ca8ea701ab42190f0b14799"
 SRC_URI[codspeed-divan-compat-walltime-6.0.0.sha256sum] = "15c4e77a97571b6214b976cee7e2a564215d0a5bee9520a3cdab86106d0b31a3"
-SRC_URI[collection_literals-1.0.2.sha256sum] = "26b3f65b8fb8e88ba339f7d23a390fe1b0896217da05e2a66c584c9b29a91df8"
 SRC_URI[colorchoice-1.0.4.sha256sum] = "b05b61dc5112cbb17e4b6cd61790d9845d13888356391624cbe7e41efeac1e75"
 SRC_URI[colored-3.1.1.sha256sum] = "faf9468729b8cbcea668e36183cb69d317348c2e08e994829fb56ebfdfbaac34"
 SRC_URI[compact_str-0.10.0.sha256sum] = "79fcda08c33bb58b97008b2cdada6622500e949e060f5913361763121abd2416"
@@ -590,9 +578,6 @@ SRC_URI[csv-core-0.1.12.sha256sum] = "7d02f3b0da4c6504f86e9cd789d8dbafab48c2321b
 SRC_URI[ctrlc-3.5.2.sha256sum] = "e0b1fab2ae45819af2d0731d60f2afe17227ebb1a1538a236da84c93e9a60162"
 SRC_URI[dashmap-6.2.1.sha256sum] = "e6361d5c062261c78a176addb82d4c821ae42bed6089de0e12603cd25de2059c"
 SRC_URI[datatest-stable-0.3.3.sha256sum] = "a867d7322eb69cf3a68a5426387a25b45cb3b9c5ee41023ee6cea92e2afadd82"
-SRC_URI[defmt-1.1.0.sha256sum] = "a6e524506490a1953d237cb87b1cfc1e46f88c18f10a22dfe0f507dc6bfc7f7f"
-SRC_URI[defmt-macros-1.1.0.sha256sum] = "f0a27770e9c8f719a79d8b638281f4d828f77d8fd61e0bd94451b9b85e576a0b"
-SRC_URI[defmt-parser-1.0.0.sha256sum] = "10d60334b3b2e7c9d91ef8150abfb6fa4c1c39ebbcf4a81c2e346aad939fee3e"
 SRC_URI[diff-0.1.13.sha256sum] = "56254986775e3233ffa9c4d7d3faaf6d36a2c09d30b20687e9f88bc8bafc16c8"
 SRC_URI[difflib-0.4.0.sha256sum] = "6184e33543162437515c2e2b48714794e37845ec9851711914eec9d308f6ebe8"
 SRC_URI[digest-0.10.7.sha256sum] = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
@@ -622,20 +607,19 @@ SRC_URI[foldhash-0.1.5.sha256sum] = "d9c4f5dac5e15c24eb999c26181a6ca40b39fe946cb
 SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
 SRC_URI[form_urlencoded-1.2.2.sha256sum] = "cb4cb245038516f5f85277875cdaa4f7d2c9a0fa0468de06ed190163b1581fcf"
 SRC_URI[fs-err-3.3.0.sha256sum] = "73fde052dbfc920003cfd2c8e2c6e6d4cc7c1091538c3a24226cec0665ab08c0"
-SRC_URI[fsevent-sys-4.1.0.sha256sum] = "76ee7a02da4d231650c7cea31349b889be2f45ddb3ef3032d2ec8185f6313fd2"
 SRC_URI[funty-2.0.0.sha256sum] = "e6d5a32815ae3f33302d95fdcb2ce17862f8c65363dcfd29360480ba1001fc9c"
 SRC_URI[futures-core-0.3.32.sha256sum] = "7e3450815272ef58cec6d564423f6e755e25379b217b0bc688e295ba24df6b1d"
 SRC_URI[futures-task-0.3.32.sha256sum] = "037711b3d59c33004d3856fbdc83b99d4ff37a24768fa1be9ce3538a1cde4393"
 SRC_URI[futures-util-0.3.32.sha256sum] = "389ca41296e6190b48053de0321d02a77f32f8a5d2461dd38762c0593805c6d6"
 SRC_URI[gen-lsp-types-0.11.0.sha256sum] = "b64887ac3a8083427ae935a7296db876871582cd57eac077564f8bc18fa49116"
 SRC_URI[generic-array-0.14.7.sha256sum] = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
-SRC_URI[get-size-derive2-0.11.1.sha256sum] = "28f0daa179069133df60523e0f59d0a6bd2d3db9ccae01b630896d269c4a802e"
-SRC_URI[get-size2-0.11.1.sha256sum] = "050a5d07359ebfac7f0b74916d94cfa30575e45fdc7e9bfbb0f76d5d4203325a"
+SRC_URI[get-size-derive2-0.12.0.sha256sum] = "2007cfbb1e24ca59586d844b97b3985b7939290a2d42a2214980ba49468136ab"
+SRC_URI[get-size2-0.12.0.sha256sum] = "0612c70bfddc3e0bbdc94256fcaa93234a31a428a4982e13072c92315a725356"
 SRC_URI[getrandom-0.2.16.sha256sum] = "335ff9f135e4384c8150d6f27c6daed433577f86b4750418338c01a1a2528592"
 SRC_URI[getrandom-0.3.4.sha256sum] = "899def5c37c4fd7b2664648c28120ecec138e4d395b459e5ca34f9cce2dd77fd"
 SRC_URI[getrandom-0.4.2.sha256sum] = "0de51e6874e94e7bf76d726fc5d13ba782deca734ff60d5bb2fb2607c7406555"
 SRC_URI[glob-0.3.4.sha256sum] = "e4eba85ea1d0a966a983acd07deee566e67395d2d96b6fb39e62b5a833f1eb0b"
-SRC_URI[globset-0.4.20.sha256sum] = "07c34a9410465b45bd9787443bc7370f37735bad04b0f0cd57ff1a3186c98988"
+SRC_URI[globset-0.4.21.sha256sum] = "f98b0d85522dc0a824cfebbc9594ff4a9b289c568bea0370319dfbdf20ccdd2d"
 SRC_URI[globwalk-0.9.1.sha256sum] = "0bf760ebf69878d9fd8f110c89703d90ce35095324d1f1edcb595c63945ee757"
 SRC_URI[half-2.6.0.sha256sum] = "459196ed295495a68f7d7fe1d84f6c4b7ff0e21fe3017b2f283c6fac3ad803c9"
 SRC_URI[hashbrown-0.14.5.sha256sum] = "e5274423e17b7c9fc20b6e7e208532f9b19825d82dfd615708b70edd83df41f1"
@@ -645,17 +629,17 @@ SRC_URI[hashlink-0.12.0.sha256sum] = "a5081f264ed7adee96ea4b4778b6bb9da0a7228b08
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
 SRC_URI[hermit-abi-0.5.2.sha256sum] = "fc0fef456e4baa96da950455cd02c081ca953b141298e41db3fc7e36b1da849c"
 SRC_URI[html-escape-0.2.13.sha256sum] = "6d1ad449764d627e22bfd7cd5e8868264fc9236e07c752972b4080cd351cb476"
-SRC_URI[icu_collections-2.3.0.sha256sum] = "fa68d21081c4a05d5a901a1c62add574c77048b6a1c67be3b50ce0b60d4ca513"
-SRC_URI[icu_locale_core-2.3.0.sha256sum] = "d56e28588da92eee5c3201a6eff33fabdd49b62269c8938d4ff050ce4d900deb"
-SRC_URI[icu_normalizer-2.3.0.sha256sum] = "12f9cf5f235641ed274641dd81c3f28d870e276763d0797aeeab72317b1c646f"
-SRC_URI[icu_normalizer_data-2.3.0.sha256sum] = "1563da1ed3e0b3bf3d74c9b85917ac9c56464d2f57242270c09c9e752f8021a0"
-SRC_URI[icu_properties-2.3.0.sha256sum] = "7e7ca276ad3145661a65914e6daf131ca5120cd3dcee8f8f3214b8875184a148"
-SRC_URI[icu_properties_data-2.3.0.sha256sum] = "e590f038c1464a96894fd6d10127e90a8be4509f56ff7ecef851b15cee0b7caa"
-SRC_URI[icu_provider-2.3.1.sha256sum] = "d27bbb9d3abbefac45d55f647c9de1d44aafcd1186eb91879afef17c396c3e73"
+SRC_URI[icu_collections-2.4.0.sha256sum] = "fe090a42a0d3140fed8c63263ed1fecc02422cb2f4bfe55cd8de2de1b8e105dd"
+SRC_URI[icu_locale_core-2.4.0.sha256sum] = "25d29b57c17c6528d0dc4c2141cfa2d08200465acb537a3909c8b9b8a4a984c0"
+SRC_URI[icu_normalizer-2.4.0.sha256sum] = "404a3b8c486f205c87fe7f23ab6894d84a4ad76d6e4671ae1981ba7def87c599"
+SRC_URI[icu_normalizer_data-2.4.0.sha256sum] = "20f0088bfb7441f7a37fa0c9e20cb1e9cba1cac6b9ce8cd2a6dc44294f8e8cbc"
+SRC_URI[icu_properties-2.4.0.sha256sum] = "2ea83d991c56158f7cf898bf86436c1dfe7c07ee82fe88951f2695c9f37a379f"
+SRC_URI[icu_properties_data-2.4.0.sha256sum] = "b98f29af82d02b163fe50161388350e743bb3107cc8e8c2f7314cb505faddfcf"
+SRC_URI[icu_provider-2.4.0.sha256sum] = "413099315636c588ee8f011190b329b971a09a8fae9d157e01dcae8379468514"
 SRC_URI[id-arena-2.3.0.sha256sum] = "3d3067d79b975e8844ca9eb072e16b31c3c1c36928edf9c6789548c524d0d954"
 SRC_URI[idna-1.1.0.sha256sum] = "3b0875f23caa03898994f6ddc501886a45c7d3d62d04d2d90788d47be1b1e4de"
 SRC_URI[idna_adapter-1.2.1.sha256sum] = "3acae9609540aa318d1bc588455225fb2085b9ed0c4f6bd0d9d5bcd86f1a0344"
-SRC_URI[ignore-0.4.33.sha256sum] = "00b69833ed729dc5aa7d19541d96d6cf8e9137194207a04916d658e43168402f"
+SRC_URI[ignore-0.4.34.sha256sum] = "484be5657551d7868d67587df967fb4fcbe9d266a761cc855aaa148fda0b3cc7"
 SRC_URI[imara-diff-0.2.0.sha256sum] = "2f01d462f766df78ab820dd06f5eb700233c51f0f4c2e846520eaf4ba6aa5c5c"
 SRC_URI[imperative-1.0.7.sha256sum] = "35e1d0bd9c575c52e59aad8e122a11786e852a154678d0c86e9e243d55273970"
 SRC_URI[indexmap-2.14.2.sha256sum] = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
@@ -665,7 +649,6 @@ SRC_URI[inotify-0.11.0.sha256sum] = "f37dccff2791ab604f9babef0ba14fbe0be30bd368d
 SRC_URI[inotify-sys-0.1.5.sha256sum] = "e05c02b5e89bff3b946cedeca278abc628fe811e604f027c45a8aa3cf793d0eb"
 SRC_URI[insta-1.49.0.sha256sum] = "b67d3d2e287e4b86c10b3f3b641033d1f89b74bdb39d05f34952e2b9a6fe21cd"
 SRC_URI[insta-cmd-0.7.0.sha256sum] = "bffdf4af1db390cf0401535d7c1303cd079a074d28d8473b026fdb6559c41403"
-SRC_URI[interpolator-0.5.0.sha256sum] = "71dd52191aae121e8611f1e8dc3e324dd0dd1dee1e6dd91d10ee07a3cfb4d9d8"
 SRC_URI[intrusive-collections-0.10.1.sha256sum] = "80e165935eba36cb526af8389effd2005a741adcbb6ed32106cc68e3f7b92960"
 SRC_URI[inventory-0.3.24.sha256sum] = "a4f0c30c76f2f4ccee3fe55a2435f691ca00c0e4bd87abe4f4a851b1d4dac39b"
 SRC_URI[is-macro-0.3.8.sha256sum] = "8267aa6001e25494f3015f9663bbd88a18240c74483afa5f0934a1b3e4c388e9"
@@ -676,9 +659,9 @@ SRC_URI[itertools-0.13.0.sha256sum] = "413ee7dfc52ee1a4949ceeb7dbc8a33f2d6c08819
 SRC_URI[itertools-0.14.0.sha256sum] = "2b192c782037fadd9cfa75548310488aabdbf3d2da73885b31bd0abd03351285"
 SRC_URI[itertools-0.15.0.sha256sum] = "8b4baf93f58d4425749ca49a51c50ebab072c5df6994d08fed93541c331481dc"
 SRC_URI[itoa-1.0.15.sha256sum] = "4a5f13b858c8d314ee3e8f639011f7ccefe71f97f96e50151fb991f267928e2c"
-SRC_URI[jiff-0.2.38.sha256sum] = "b2b005715dcbeb0089a3c0dab99f2ff1cc3b2525323552703d648585d342a383"
-SRC_URI[jiff-core-0.1.0.sha256sum] = "7feca88439efe53da3754500c1851dedf3cb36c524dd5cf8225cc0794de95d09"
-SRC_URI[jiff-static-0.2.38.sha256sum] = "2cc9817253cf7c7ee4684451bd327e88d6f3658014e54a29198625590650695c"
+SRC_URI[jiff-0.2.41.sha256sum] = "fcefdcefac59ac8f8401852e3427d55610481fc41e6625c39bac62d2d771623a"
+SRC_URI[jiff-core-0.1.8.sha256sum] = "e599b80292e597019b8b3e392de3f4bea2959ddfb8c7dff60e035e9e311a2c1b"
+SRC_URI[jiff-static-0.2.41.sha256sum] = "203edf9b0ce4083ec8fbf4adc823eac89768ea994b4953fc0dab1b90083234dd"
 SRC_URI[jiff-tzdb-0.1.4.sha256sum] = "c1283705eb0a21404d2bfd6eef2a7593d240bc42a0bdb39db0ad6fa2ec026524"
 SRC_URI[jiff-tzdb-platform-0.1.3.sha256sum] = "875a5a69ac2bab1a891711cf5eccbec1ce0341ea805560dcd90b7a2e925132e8"
 SRC_URI[jobserver-0.1.34.sha256sum] = "9afb3de4395d6b3e67a780b6de64b51c978ecf11cb9a462c66be7d4ca9039d33"
@@ -699,10 +682,9 @@ SRC_URI[libz-rs-sys-0.5.5.sha256sum] = "c10501e7805cee23da17c7790e59df2870c0d404
 SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
 SRC_URI[litemap-0.8.0.sha256sum] = "241eaef5fd12c88705a01fc1066c48c4b36e0dd4377dcdc7ec3942cea7a69956"
 SRC_URI[lock_api-0.4.14.sha256sum] = "224399e74b87b5f3557511d98dff8b14089b3dadafcab6bb93eab67d3aace965"
-SRC_URI[log-0.4.34.sha256sum] = "f9f8bd3e56ce4dfc153cf470fffbfa98c7620958b312ca5c3a4b8d5181fd13c6"
+SRC_URI[lock_api-0.5.0.sha256sum] = "65d91b22da179613dcf4d6ec8349563f52a363f6849e03b00dd0a185ec4a59af"
+SRC_URI[log-0.4.35.sha256sum] = "5d15f86d12da44cd8d4ec3c73984537eb7f4cadcb9776a575a0a8a05ca11005c"
 SRC_URI[lsp-server-0.10.0.sha256sum] = "3ee25a31f2e571e426eef2896179450cafc7e2f5be00d8a93b1c2d21c0ff7656"
-SRC_URI[manyhow-0.14.1.sha256sum] = "f1704b073316272a6785b70599f91f73b49022c2e290b065591ee6b9109ed8c7"
-SRC_URI[manyhow-macros-0.14.1.sha256sum] = "31601db71f1f5fb6f831a18aa3052d13a62528ee4f2cba7e8c9a5e258d953725"
 SRC_URI[markdown-1.0.0.sha256sum] = "a5cab8f2cadc416a82d2e783a1946388b31654d391d1c7d92cc1f03e295b1deb"
 SRC_URI[matchers-0.2.0.sha256sum] = "d1525a2a28c7f4fa0fc98bb91ae755d1e2d1505079e05539e35bc876b5d65ae9"
 SRC_URI[matchit-0.9.2.sha256sum] = "8863b587001c1b9a8a4e36008cebc6b3612cb1226fe2de94858e06092687b608"
@@ -719,11 +701,13 @@ SRC_URI[natord-1.0.9.sha256sum] = "308d96db8debc727c3fd9744aac51751243420e46edf4
 SRC_URI[nix-0.31.3.sha256sum] = "cf20d2fde8ff38632c426f1165ed7436270b44f199fc55284c38276f9db47c3d"
 SRC_URI[nom-7.1.3.sha256sum] = "d273983c5a657a70a3e8f2a01329822f3b8c8172b73826411a55751e404a0a4a"
 SRC_URI[normalize-line-endings-0.3.0.sha256sum] = "61807f77802ff30975e01f4f071c8ba10c022052f98b3294119f3e615d13e5be"
-SRC_URI[notify-8.2.0.sha256sum] = "4d3d07927151ff8575b7087f245456e549fea62edf0ec4e565a5ee50c8402bc3"
+SRC_URI[notify-8.2.2.sha256sum] = "c41a04a5f59df9322cc657286dd2d79f90816119b22c5f847607c850110205ab"
 SRC_URI[notify-types-2.0.0.sha256sum] = "5e0826a989adedc2a244799e823aece04662b66609d96af8dff7ac6df9a8925d"
 SRC_URI[nu-ansi-term-0.50.1.sha256sum] = "d4a28e057d01f97e61255210fcff094d74ed0466038633e95017f5beb68e4399"
 SRC_URI[num-traits-0.2.19.sha256sum] = "071dfc062690e90b734c0b2273ce72ad0ffa95f0c74596bc250dcfd960262841"
 SRC_URI[objc2-0.6.3.sha256sum] = "b7c2599ce0ec54857b29ce62166b0ed9b4f6f1a70ccc9a71165b6154caca8c05"
+SRC_URI[objc2-core-foundation-0.3.2.sha256sum] = "2a180dd8642fa45cdb7dd721cd4c11b1cadd4929ce112ebd8b9f5803cc79d536"
+SRC_URI[objc2-core-services-0.3.2.sha256sum] = "583300ad934cba24ff5292aee751ecc070f7ca6b39a574cc21b7b5e588e06a0b"
 SRC_URI[objc2-encode-4.1.0.sha256sum] = "ef25abbcd74fb2609453eb695bd2f860d389e457f67dc17cafc8b8cbc89d0c33"
 SRC_URI[object-0.39.1.sha256sum] = "2e5a6c098c7a3b6547378093f5cc30bc54fd361ce711e05293a5cc589562739b"
 SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
@@ -734,8 +718,9 @@ SRC_URI[ordermap-1.2.2.sha256sum] = "16a756ddcdeb6c0efc8927bdf0ed112885815a35ba3
 SRC_URI[os_pipe-1.2.2.sha256sum] = "db335f4760b14ead6290116f2427bf33a14d4f0617d49f78a246de10c1831224"
 SRC_URI[os_str_bytes-7.1.1.sha256sum] = "63eceb7b5d757011a87d08eb2123db15d87fb0c281f65d101ce30a1e96c3ad5c"
 SRC_URI[page_size-0.6.0.sha256sum] = "30d5b2194ed13191c1999ae0704b7839fb18384fa22e49b57eeaa97d79ce40da"
-SRC_URI[parking_lot-0.12.5.sha256sum] = "93857453250e3077bd71ff98b6a65ea6621a19bb0f559a85248955ac12c45a1a"
+SRC_URI[parking_lot-0.13.0.sha256sum] = "a9cf937ca4e1d0b7578784559063422fc39ae7c5a00f02471f2614d5486fd226"
 SRC_URI[parking_lot_core-0.9.12.sha256sum] = "2621685985a2ebf1c516881c026032ac7deafcda1a2c9b7850dc81e3dfcb64c1"
+SRC_URI[parking_lot_core-0.10.0.sha256sum] = "9cfff060068cc18aa7815010fcaf80c68c7fb9e85fc7f5c0f9bf142c21d19826"
 SRC_URI[paste-1.0.15.sha256sum] = "57c0d7b74b563b49d38dae00a0c37d4d6de9b432382b2892f0574ddcae73fd0a"
 SRC_URI[path-absolutize-4.0.1.sha256sum] = "f808742975794703469f67a28dd14b1d1009a1743c18b0353b4b951dbb0068ad"
 SRC_URI[path-dedot-4.0.1.sha256sum] = "03351d0f1c066c114015408dc6a3e101f080fc03ef9d8d799aa58ec760cac5a6"
@@ -772,20 +757,15 @@ SRC_URI[predicates-tree-1.0.13.sha256sum] = "d0de1b847b39c8131db0467e9df1ff60e6d
 SRC_URI[pretty_assertions-1.4.1.sha256sum] = "3ae130e2f271fbc2ac3a40fb1d07180839cdbbe443c7a27e1e3c13c5cac0116d"
 SRC_URI[prettyplease-0.2.37.sha256sum] = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
 SRC_URI[proc-macro-crate-3.5.0.sha256sum] = "e67ba7e9b2b56446f1d419b1d807906278ffa1a658a8a5d8a39dcb1f5a78614f"
-SRC_URI[proc-macro-error-attr2-2.0.0.sha256sum] = "96de42df36bb9bba5542fe9f1a054b8cc87e172759a1868aa05c1f3acc89dfc5"
-SRC_URI[proc-macro-error2-2.0.1.sha256sum] = "11ec05c52be0a07b08061f7dd003e7d7092e0472bc731b4af7bb1ef876109802"
-SRC_URI[proc-macro-utils-0.10.0.sha256sum] = "eeaf08a13de400bc215877b5bdc088f241b12eb42f0a548d3390dc1c56bb7071"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
 SRC_URI[psm-0.1.32.sha256sum] = "4dcd034599e63b970727f70d79e02d62390a4a84f7c6b827c27c46d5ac3fa622"
 SRC_URI[ptr_meta-0.3.1.sha256sum] = "0b9a0cf95a1196af61d4f1cbdab967179516d9a4a4312af1f31948f8f6224a79"
 SRC_URI[ptr_meta_derive-0.3.1.sha256sum] = "7347867d0a7e1208d93b46767be83e2b8f978c3dad35f775ac8d8847551d6fe1"
 SRC_URI[pyproject-toml-0.13.7.sha256sum] = "f6d755483ad14b49e76713b52285235461a5b4f73f17612353e11a5de36a5fd2"
-SRC_URI[quick-xml-0.41.0.sha256sum] = "e660451e55124f798a69a5af3f49ccfbefbd41910eefd25caf2393e1f3473ec1"
+SRC_URI[quick-xml-0.42.0.sha256sum] = "41b1177fdf999d2321d3fb46ff47159d9c1fb9ad66a4879f8c50a0b504615e9b"
 SRC_URI[quickcheck-1.1.0.sha256sum] = "95c589f335db0f6aaa168a7cd27b1fc6920f5e1470c804f814d9cd6e62a0f70b"
 SRC_URI[quickcheck_macros-1.2.0.sha256sum] = "a9a28b8493dd664c8b171dd944da82d933f7d456b829bfb236738e1fe06c5ba4"
 SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
-SRC_URI[quote-use-0.9.0.sha256sum] = "48356e493823dc3c1d7e9fc7b3ff204ecec48afbdd718fc4134091b88eb63f3d"
-SRC_URI[quote-use-macros-0.9.0.sha256sum] = "8cf1c5de6a7cc231c71e03c77aa4c7019097859ea7029156b54d2894a8430704"
 SRC_URI[r-efi-5.3.0.sha256sum] = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
 SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
 SRC_URI[radium-0.7.0.sha256sum] = "dc33ff2d4973d518d823d61aa239014831e521c75da58e3df4840d3f47749d09"
@@ -797,6 +777,7 @@ SRC_URI[rand_core-0.10.0.sha256sum] = "0c8d0fd677905edcbeedbf2edb6494d676f0e98d5
 SRC_URI[rayon-1.12.0.sha256sum] = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
 SRC_URI[rayon-core-1.13.0.sha256sum] = "22e18b0f0062d30d4230b2e85ff77fdfe4326feb054b9783a3460d8435c8ab91"
 SRC_URI[redox_syscall-0.5.17.sha256sum] = "5407465600fb0548f1442edf71dd20683c6ed326200ace4b1ef0763521bb3b77"
+SRC_URI[redox_syscall-0.9.5.sha256sum] = "580c875845b41ecb1564ad1ae4703044cef774145e3d7a94dc2b3fa7c97868fd"
 SRC_URI[redox_users-0.5.2.sha256sum] = "a4e608c6638b9c18977b00b475ac1f28d14e84b27d8d42f70e0bf1e3dec127ac"
 SRC_URI[ref-cast-1.0.25.sha256sum] = "f354300ae66f76f1c85c5f84693f0ce81d747e2c3f21a45fef496d89c960bf7d"
 SRC_URI[ref-cast-impl-1.0.25.sha256sum] = "b7186006dcb21920990093f30e3dea63b7d6e977bf1256be20c3563a5db070da"
@@ -814,9 +795,9 @@ SRC_URI[rustc-stable-hash-0.1.2.sha256sum] = "781442f29170c5c93b7185ad559492601a
 SRC_URI[rustix-1.1.5.sha256sum] = "891efababe418670775f199f0d233d84843c227a0949a883ce15b37c78d6629d"
 SRC_URI[rustversion-1.0.22.sha256sum] = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
 SRC_URI[ryu-1.0.20.sha256sum] = "28d3b2b1366ec20994f1fd18c3c594f05c5dd4bc44d8bb0c1c632c8d6829481f"
-SRC_URI[salsa-0.28.5.sha256sum] = "27d2e6e19e39591cd99c01ac4141544b4d012cfd0831348629b8187fa9fe6d34"
-SRC_URI[salsa-macro-rules-0.28.5.sha256sum] = "baf90a551c38f25ed8489111d3d5827aa18e1b85963f5e6a298505b1d1e2cb7e"
-SRC_URI[salsa-macros-0.28.5.sha256sum] = "69dd77f86ec10e72e314f4ddf7c44c8d349e73cdff1aad524ba9668603fb0549"
+SRC_URI[salsa-0.28.7.sha256sum] = "bd5148601955971930fd37496e45eb2edc0be3e2281b9d8d63eead691ce8914b"
+SRC_URI[salsa-macro-rules-0.28.7.sha256sum] = "3cb73471a56622d81575f106a5da1c807d5d01b0e48ac31196dd1becfe8ec976"
+SRC_URI[salsa-macros-0.28.7.sha256sum] = "4eee1f33b33ff39441c4d5487e442fd7347b0505030ee69b1bb7c79c2a6a1d79"
 SRC_URI[same-file-1.0.6.sha256sum] = "93fc1dc3aaa9bfed95e02e6eadabb4baf7e3078b0bd1b4d7b6b0b68378900502"
 SRC_URI[schemars-1.2.3.sha256sum] = "ab508826f74a77ca9d5aba6ff19b522583ee3eaf28a19384ff3d0e5835fadf6e"
 SRC_URI[schemars_derive-1.2.3.sha256sum] = "e1c3a92094fa7d61aa124645844facb6b554dfc797136d0f5fd1f890e2bffc69"
@@ -829,7 +810,7 @@ SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224
 SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 SRC_URI[serde_derive_internals-0.30.0.sha256sum] = "f852137cce035d6a4df67ccce505ff6b3e9fd3a10e3e52b24dc71e650bb1a9bd"
 SRC_URI[serde_json-1.0.154.sha256sum] = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
-SRC_URI[serde_spanned-1.1.2.sha256sum] = "4e7523beb55eece201a2356bee0bbca0d1ab466c14c07703b2e0ee6d42cb0c2c"
+SRC_URI[serde_spanned-1.1.3.sha256sum] = "9c187e0a369471c550af028cba56d4f4fa2a489ad28151ae95a4d340a2a8b782"
 SRC_URI[serde_test-1.0.177.sha256sum] = "7f901ee573cab6b3060453d2d5f0bae4e6d628c23c0a962ff9b5f1d7c8d4f1ed"
 SRC_URI[sha2-0.10.9.sha256sum] = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
 SRC_URI[sharded-slab-0.1.7.sha256sum] = "f40ca3c46823713e0d4209592e8d6e826aa57e928f09752619fc696c499637f6"
@@ -837,12 +818,12 @@ SRC_URI[shellexpand-3.1.2.sha256sum] = "32824fab5e16e6c4d86dc1ba84489390419a39f9
 SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 SRC_URI[simdutf8-0.1.5.sha256sum] = "e3a9fe34e3e7a50316060351f37187a3f546bce95496156754b601a5fa71b76e"
 SRC_URI[similar-2.7.0.sha256sum] = "bbbb5d9659141646ae647b42fe094daf6c6192d1620870b449d9557f748b2daa"
-SRC_URI[similar-3.2.0.sha256sum] = "4f66ca1f7aca2474dc10c942eb22feffc897735f54cd1db90138c2fddb490987"
+SRC_URI[similar-3.2.1.sha256sum] = "d2f8bec09ae8fae0f4f265a4559a9334be3929d8504e9b536df0a41302bd1733"
 SRC_URI[siphasher-1.0.1.sha256sum] = "56199f7ddabf13fe5074ce809e7d3f42b42ae711800501b5b16ea82ad029c39d"
 SRC_URI[slab-0.4.12.sha256sum] = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
-SRC_URI[smallvec-1.16.3.sha256sum] = "5b3dc8af474f516a851ff4bd12db780f948b9250ad37211e4eec0bccea54e01b"
-SRC_URI[snapbox-1.0.0.sha256sum] = "71d70a71b68054cbe88708f77abfc4bd2daf75028f8f55f4f1cff63565df89ea"
-SRC_URI[snapbox-macros-1.0.0.sha256sum] = "d248cef42e1456ab2f7149c0376985351b7d849ea9ad2a957bf15ddfebf1fdf9"
+SRC_URI[smallvec-1.16.5.sha256sum] = "149309498a5f7334b12ddae0cad8aba81ce785fe91755068867e017cf98fee46"
+SRC_URI[snapbox-1.2.2.sha256sum] = "8de56eb4784a2c5c1efede55a0f06fbf481bc12b42b355b9525c15db1e3581a8"
+SRC_URI[snapbox-macros-1.1.0.sha256sum] = "ed4a172e483585ebbc7c7f7d1705ca7e3f94f606ed78caa14805673189fd5455"
 SRC_URI[stable_deref_trait-1.2.0.sha256sum] = "a8f112729512f8e442d81f95a8a7ddf2b7c6b8a1a6f509a95864142b30cab2d3"
 SRC_URI[stacker-0.1.25.sha256sum] = "707f49d46706bacf8a2b00d51dace3f9de527c13eec3778f570c411f89e69967"
 SRC_URI[static_assertions-1.1.0.sha256sum] = "a2eb9349b6444b326872e140eb1cf5e7c522154d69e7a0ffb0fb81c06b37543f"
@@ -855,14 +836,15 @@ SRC_URI[supports-hyperlinks-3.2.0.sha256sum] = "e396b6523b11ccb83120b115a0b7366d
 SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
 SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 SRC_URI[synstructure-0.13.2.sha256sum] = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
+SRC_URI[synstructure-0.14.0.sha256sum] = "901704edd0dfe137f1987838ee4f259e4e063c31371bdb423f7ae38ec6f77f02"
 SRC_URI[tap-1.0.1.sha256sum] = "55937e1799185b12863d447f42597ed69d9928686b8d88a1df17376a097d8369"
 SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
 SRC_URI[terminal_size-0.4.4.sha256sum] = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
 SRC_URI[terminfo-0.9.0.sha256sum] = "d4ea810f0692f9f51b382fff5893887bb4580f5fa246fde546e0b13e7fcee662"
 SRC_URI[termtree-0.5.1.sha256sum] = "8f50febec83f5ee1df3015341d8bd429f2d1cc62bcba7ea2076759d315084683"
-SRC_URI[test-case-3.4.0.sha256sum] = "124953e7f67cb0b2fcfb87e899e4ae5a64fb68e2e160767933cc67b646fb0042"
-SRC_URI[test-case-core-3.4.0.sha256sum] = "bd097615b407247e102046ba34426bb594923ab3554cf0f3cdfed050f1a5a3e8"
-SRC_URI[test-case-macros-3.4.0.sha256sum] = "f4ce35ece947bccac166e1ded639133827a953f69a48ba134d17f91108333082"
+SRC_URI[test-case-3.4.1.sha256sum] = "ae6e80608d2037173d7d59a09089d249e43352c182f6dde6b00d138bcb7cfdbe"
+SRC_URI[test-case-core-3.4.1.sha256sum] = "29b8e1f65819001927b8cdcbb5560f2428212f2e5ab5684e3c6815a4d80e72db"
+SRC_URI[test-case-macros-3.4.1.sha256sum] = "802d6165a14df1598b7290a8c546df402940d3cfbe82d15c0fd35de176771693"
 SRC_URI[thin-vec-0.2.21.sha256sum] = "d6a4b9ba8738cb4a4f399d37e266becfd475e75eb73425b87a05a2f2039ba63e"
 SRC_URI[thiserror-1.0.69.sha256sum] = "b6aaf5339b578ea85b50e080feb250a3e8ae8cfcdff9a461c9ec2904bc923f52"
 SRC_URI[thiserror-2.0.21.sha256sum] = "09e52cb86a36cede5cb101bf8908837b3e4c6e5e59fe7fd85c23fb56200d189e"
@@ -871,17 +853,17 @@ SRC_URI[thiserror-impl-2.0.21.sha256sum] = "fe5197923287db20a58125f0bc85c062f7f2
 SRC_URI[thread_local-1.1.9.sha256sum] = "f60246a4944f24f6e018aa17cdeffb7818b76356965d03b07d6a9886e8962185"
 SRC_URI[tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7.sha256sum] = "cd8aa5b2ab86a2cefa406d889139c162cbb230092f7d1d7cbc1716405d852a3b"
 SRC_URI[tikv-jemallocator-0.6.1.sha256sum] = "0359b4327f954e0567e69fb191cf1436617748813819c94b8cd4a431422d053a"
-SRC_URI[tinystr-0.8.4.sha256sum] = "b1e27c91459209c2986af3dcf603a5a74a4368754ce37414f59acc971167f643"
+SRC_URI[tinystr-0.8.5.sha256sum] = "abc840c238154d58f9e86b2792261edfde565a17696e1cda1a449de27979801a"
 SRC_URI[tinytemplate-1.2.1.sha256sum] = "be4d6b5f19ff7664e8c98d03e2139cb510db9b0a60b55f8e8709b689d939b6bc"
 SRC_URI[tinyvec-1.10.0.sha256sum] = "bfa5fdc3bce6191a1dbc8c02d5c8bffcf557bafa17c124c5264a458f1b0613fa"
 SRC_URI[tinyvec_macros-0.1.1.sha256sum] = "1f3ccbac311fea05f86f61904b462b55fb3df8837a366dfc601a0161d0532f20"
 SRC_URI[toml-0.9.12+spec-1.1.0.sha256sum] = "cf92845e79fc2e2def6a5d828f0801e29a2f8acc037becc5ab08595c7d5e9863"
-SRC_URI[toml-1.1.8+spec-1.1.0.sha256sum] = "20489e00e4d8741d6be680764cc12e270655e375a20d1011e844a9c3379e678d"
+SRC_URI[toml-1.2.1+spec-1.1.0.sha256sum] = "d5755c51863cdac711f1956baf8eb9588e060755f7d3c4c979e70ea1e1f32cd7"
 SRC_URI[toml_datetime-0.7.5+spec-1.1.0.sha256sum] = "92e1cfed4a3038bc5a127e35a2d360f145e1f4b971b551a2ba5fd7aedf7e1347"
-SRC_URI[toml_datetime-1.1.2+spec-1.1.0.sha256sum] = "2b86d767906c6c42421dcba507eb9d203e779497710a47782a224bb871653053"
+SRC_URI[toml_datetime-1.1.3+spec-1.1.0.sha256sum] = "173f25c883cd2176a2d8212155638c0a60d484a9d84546d270866f40f56b6e49"
 SRC_URI[toml_edit-0.25.12+spec-1.1.0.sha256sum] = "d2153edc6955a6c354fad8f5efd38b6a8769bdccf9fe50f8e1329f81b0baa5d7"
 SRC_URI[toml_parser-1.1.5+spec-1.1.0.sha256sum] = "baa693a8032d7e1cada7d0041e96126df243179ff061456783ac7f12bda4744c"
-SRC_URI[toml_writer-1.1.3+spec-1.1.0.sha256sum] = "06bdbd8cfc056b8d2e2e85f29b56a3bdbecb527cef81eb39e3e7b98af4652770"
+SRC_URI[toml_writer-1.2.0+spec-1.1.0.sha256sum] = "009dbb7700f11c55ef83aebbe4c0e9cf1f1ac0844bd8d6f00dc38f302026e13a"
 SRC_URI[tracing-0.1.44.sha256sum] = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
 SRC_URI[tracing-attributes-0.1.31.sha256sum] = "7490cfa5ec963746568740651ac6781f701c9c5ea257c58e057f3ba8cf69e8da"
 SRC_URI[tracing-core-0.1.36.sha256sum] = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
@@ -906,7 +888,7 @@ SRC_URI[urlencoding-2.1.3.sha256sum] = "daf8dba3b7eb870caf1ddeed7bc9d2a049f3cfdf
 SRC_URI[utf8-width-0.1.7.sha256sum] = "86bd8d4e895da8537e5315b8254664e6b769c4ff3db18321b297a1e7004392e3"
 SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
 SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
-SRC_URI[uuid-1.28.0.sha256sum] = "7cc1186384beb7dd8eedea376413fd654937285ea6c9cfbb928dc3043ea4b606"
+SRC_URI[uuid-1.29.2.sha256sum] = "bed99139f7dac9b5cfe5f17be4d66dc7079a34dee1d74bcc77217119240e267c"
 SRC_URI[valuable-0.1.1.sha256sum] = "ba73ea9cf16a25df0c8caa16c51acb937d5712a8429db78a3ee29d5dcacd3a65"
 SRC_URI[version-ranges-0.1.1.sha256sum] = "f8d079415ceb2be83fc355adbadafe401307d5c309c7e6ade6638e6f9f42f42d"
 SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
@@ -973,15 +955,15 @@ SRC_URI[wit-parser-0.244.0.sha256sum] = "ecc8ac4bc1dc3381b7f59c34f00b67e18f910c2
 SRC_URI[writeable-0.6.4.sha256sum] = "3ad82d2a33cdc9674dc7465672f271e096168fcdbe0f799d9e6db8c5892679dc"
 SRC_URI[wyz-0.5.1.sha256sum] = "05f360fc0b24296329c78fda852a1e9ae82de9cf7b27dae4b7f62f118f77b9ed"
 SRC_URI[yansi-1.0.1.sha256sum] = "cfe53a6657fd280eaa890a3bc59152892ffa3e30101319d168b781ed6529b049"
-SRC_URI[yoke-0.8.3.sha256sum] = "709fe23a0424b6a435d82152b1bd3fdfb0833487d5fa90d05d42762a9891fef5"
-SRC_URI[yoke-derive-0.8.2.sha256sum] = "de844c262c8848816172cef550288e7dc6c7b7814b4ee56b3e1553f275f1858e"
+SRC_URI[yoke-0.8.4.sha256sum] = "417ef3fcf6c300b7dbd25c85531a746931c02ad536f3cf4786ed1e88223340b3"
+SRC_URI[yoke-derive-0.8.4.sha256sum] = "ec8ebde2db3681e8c9980cc27822030e68752690ddfa9473e739aeb4dbde6d71"
 SRC_URI[zerofrom-0.1.6.sha256sum] = "50cc42e0333e05660c3587f3bf9d0478688e15d870fab3346451ce7f8c9fbea5"
 SRC_URI[zerofrom-derive-0.1.6.sha256sum] = "d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502"
 SRC_URI[zeroize-1.9.1.sha256sum] = "e13084392c5e4bc371903e2935a5eaeed24905a7511356b883835e18a78f6879"
 SRC_URI[zeroize_derive-1.5.0.sha256sum] = "3c50655cbb0fe3fc43170059e702f1ce5e19b84cec58dc87b037a09935c2f328"
 SRC_URI[zerotrie-0.2.5.sha256sum] = "4ea269c3bd32f0a32c321907a2ae912ba6f4649bb0fc764a15627e99a7095a3f"
-SRC_URI[zerovec-0.11.8.sha256sum] = "bb0464e17806c1d976d5cba29399c7f08e516e279e2ba493f63123b5fca67dd8"
-SRC_URI[zerovec-derive-0.11.6.sha256sum] = "34df6fc39dbd26ddc9c10e6a2984476e13acce22e64e4487636ef494369225da"
+SRC_URI[zerovec-0.11.9.sha256sum] = "f58a2799cfe9a1670c7ea8edbd52ef8edb93cb37a7f83bf31ba9e35d9dae6a40"
+SRC_URI[zerovec-derive-0.11.7.sha256sum] = "c3743ddbf47738d929cd1ae2e199d40d0162979dfe31aef8ae646d2bf00bf97a"
 SRC_URI[zip-9.5.1.sha256sum] = "e3476fd497ac8af5b1ec7b51acab7bef380f7e8dd8e0487595bafd839417a302"
 SRC_URI[zlib-rs-0.5.5.sha256sum] = "40990edd51aae2c2b6907af74ffb635029d5788228222c4bb811e9351c0caad3"
 SRC_URI[zmij-1.0.10.sha256sum] = "30e0d8dffbae3d840f64bda38e28391faef673a7b5a6017840f2a106c8145868"
diff --git a/meta-python/recipes-devtools/python/python3-ruff/0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch b/meta-python/recipes-devtools/python/python3-ruff/0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch
index 6e9fe41696..9d43c003e3 100644
--- a/meta-python/recipes-devtools/python/python3-ruff/0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch
+++ b/meta-python/recipes-devtools/python/python3-ruff/0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch
@@ -29,12 +29,9 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  crates/ruff/Cargo.toml   |  3 +++
  crates/ruff/src/cache.rs | 57 +++++++++++++++++++++++++++++++++++++---
  4 files changed, 58 insertions(+), 4 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 43b0266..f7c0158 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -3110,6 +3110,7 @@ dependencies = [
+@@ -2936,6 +2936,7 @@
   "mimalloc",
   "notify",
   "path-absolutize",
@@ -42,11 +39,9 @@ index 43b0266..f7c0158 100644
   "rayon",
   "regex",
   "rkyv",
-diff --git a/Cargo.toml b/Cargo.toml
-index 7a42c8d..9aa4468 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -173,6 +173,7 @@ pathdiff = { version = "0.2.1", default-features = false }
+@@ -174,6 +174,7 @@
  phf = { version = "0.14.0", default-features = false }
  phf_codegen = { version = "0.14.0", default-features = false }
  pep440_rs = { version = "0.7.1", default-features = false }
@@ -54,11 +49,9 @@ index 7a42c8d..9aa4468 100644
  pretty_assertions = { version = "1.3.0", default-features = false, features = ["std"] }
  proc-macro2 = { version = "1.0.79", default-features = false, features = ["proc-macro"] }
  pyproject-toml = { version = "0.13.4", default-features = false }
-diff --git a/crates/ruff/Cargo.toml b/crates/ruff/Cargo.toml
-index 4977246..db86580 100644
 --- a/crates/ruff/Cargo.toml
 +++ b/crates/ruff/Cargo.toml
-@@ -77,6 +77,9 @@ tikv-jemallocator = { workspace = true }
+@@ -77,6 +77,9 @@
  [target.'cfg(target_os = "windows")'.dependencies]
  mimalloc = { workspace = true }
  
@@ -68,11 +61,9 @@ index 4977246..db86580 100644
  [dev-dependencies]
  # Enable test rules during development
  ruff_linter = { workspace = true, features = ["clap", "test-rules"] }
-diff --git a/crates/ruff/src/cache.rs b/crates/ruff/src/cache.rs
-index 94ca467..3fca85e 100644
 --- a/crates/ruff/src/cache.rs
 +++ b/crates/ruff/src/cache.rs
-@@ -4,7 +4,9 @@ use std::hash::Hasher;
+@@ -4,7 +4,9 @@
  use std::io::{self, Write};
  use std::path::{Path, PathBuf};
  use std::sync::Mutex;
@@ -83,9 +74,9 @@ index 94ca467..3fca85e 100644
  use std::time::{Duration, SystemTime};
  
  use anyhow::{Context, Result};
-@@ -23,6 +25,10 @@ use ruff_macros::CacheKey;
- use ruff_workspace::Settings;
- use ruff_workspace::resolver::Resolver;
+@@ -28,6 +30,10 @@
+ 
+ use crate::args::ConfigArguments;
  
 +// `std` only provides `AtomicU64` on targets with 64-bit atomics.
 +#[cfg(not(target_has_atomic = "64"))]
@@ -94,7 +85,7 @@ index 94ca467..3fca85e 100644
  /// [`Path`] that is relative to the package root in [`PackageCache`].
  pub(crate) type RelativePath = Path;
  /// [`PathBuf`] that is relative to the package root in [`PackageCache`].
-@@ -341,12 +347,56 @@ pub(crate) struct FileCache {
+@@ -385,12 +391,56 @@
      ///
      /// Represented as the number of milliseconds since Unix epoch. This will
      /// break in 1970 + ~584 years (~2554).
@@ -152,7 +143,7 @@ index 94ca467..3fca85e 100644
  impl FileCache {
      /// Return whether or not the file in the cache was linted and found to have no diagnostics.
      pub(crate) fn linted(&self) -> bool {
-@@ -503,7 +553,6 @@ mod tests {
+@@ -547,7 +597,6 @@
      use std::io;
      use std::io::Write;
      use std::path::{Path, PathBuf};
@@ -160,12 +151,12 @@ index 94ca467..3fca85e 100644
      use std::time::SystemTime;
  
      use anyhow::Result;
-@@ -522,7 +571,7 @@ mod tests {
-     use ruff_workspace::Settings;
+@@ -571,7 +620,7 @@
+     use crate::args::ConfigArguments;
  
      use crate::cache::{self, ChangeData, FileCache, FileCacheData, FileCacheKey};
--    use crate::cache::{Cache, RelativePathBuf};
-+    use crate::cache::{AtomicU64, Cache, RelativePathBuf};
+-    use crate::cache::{Cache, RelativePathBuf, ScriptCacheMode};
++    use crate::cache::{AtomicU64, Cache, RelativePathBuf, ScriptCacheMode};
      use crate::commands::format::{FormatCommandError, FormatMode, FormatResult, format_path};
      use crate::diagnostics::{Diagnostics, lint_path};
  
diff --git a/meta-python/recipes-devtools/python/python3-ruff_0.17.6.bb b/meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-ruff_0.17.6.bb
rename to meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb
index 7c727e9ba6..8abcd82ef3 100644
--- a/meta-python/recipes-devtools/python/python3-ruff_0.17.6.bb
+++ b/meta-python/recipes-devtools/python/python3-ruff_0.17.7.bb
@@ -2,11 +2,11 @@ DESCRIPTION = "An extremely fast Python linter and code formatter, written in Ru
 SUMMARY = "An extremely fast Python linter and code formatter"
 HOMEPAGE = "https://docs.astral.sh/ruff/"
 LICENSE = "MIT"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=e679ca4f742cbfa29ab6a499529c2d39"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=19057c2215ccf662f711c875578dba81"
 
 SRC_URI += "file://0001-ruff-Use-portable-atomic-for-AtomicU64-on-targets-wi.patch"
 
-SRC_URI[sha256sum] = "2b04276561331300325040bdca21460770029ec574d4c479099e39e8ad1ed43c"
+SRC_URI[sha256sum] = "74362b58b8ddc34a6f7072b338e2d03022c4469debaad8a9b8079fe8ee73cc8c"
 
 inherit pypi python_maturin cargo-update-recipe-crates
 
