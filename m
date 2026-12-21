Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52137.1797866710279934115
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:25:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JJyQdp5z;
 spf=pass (domain: gmail.com, ip: 209.85.221.52, mailfrom: guifecha@gmail.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1577615f8f.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 07:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866709; x=1798471509; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib83GMoQ9gS7srlIRow3g5b/rLSXNhwsMS1Ihh/4R20=;
        b=JJyQdp5z/ds1LwdT3hFK5dsSLicb14YFTtA6ki0OwEOqUc3et3XjuLz+fxnNrWXDtr
         ZbbSMnOwuRjrsCwKU3yDbGVm1AoJR6c08hfjR5YHxvhKgCjxX5sbcmv1Sw4rxbLYLv1a
         uP0+CEw6DeBmNO80GjM/6rtN3E1PmZWWzTNWld+2BxPlel1AFOwx7rRFlELaI01YOMxx
         M+2ZcHRv0xTUAxEM+64kWhlZCvRX/+zgt/VMixzwlsXRipY7v0Hzuf4VQkZW+EpTA+aV
         PbB7hD5VAImTctE7ISJPt6WiWo++aGnDNRG/tfCAXfD4YpubFJDmIl+3dYqa0Bb8Rhb2
         hjEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866709; x=1798471509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib83GMoQ9gS7srlIRow3g5b/rLSXNhwsMS1Ihh/4R20=;
        b=tzTb0sO56mig0ktr471EfKGmmefLTx80Oua0KATz9wAxxVVQV/FfSF+5Oe1G6ZlCe+
         RXwZldZW44oydc4w4AsW6efbX/JjuL7Pt/ACHe+UHjCUgiXJbn9eKi0mk9w5YycTm+3W
         Jzl2/0c9htrGhoc6XSQCLXmGjy/nikhCwUprblj+B65qc9hgRMDKL+MzYX8tRkvVU7U3
         dU04CXzxcJg6QcrCX9CoyrRc3oyv+S8IHeGiXbFfmlqfo8LXEjVUm/DP+XkEi0Mflx5x
         Oa55/mxEY1WauAAInK/JGKfq6jfyimqnNXTrWZt0uYEsgP1z2sl3SED+g4qdrZsDFdLN
         owAg==
X-Gm-Message-State: AB4q+uGCBUp2KLSmJbi69F5S2qRt6oXXRvhmGVYzE5JXJ29g1Z9QmBxD
	FQ+F1je52jd/Ip7wjvdMWziF/cQyx+TK8B0gvnkE7MIfRDKZ1l3b0795eP8I+SLI
X-Gm-Gg: AZFdTZee5kFulBHp3Uc1IsKJbgxhvM/usySZQCJfShxem6U00KW5HoyPq+AI5FOaCnE
	D2JNIkVV+IUuW5QEhu1uxDdOH65X7J6OqTBKrHcqhs6KETXTRxmtGt8uays/+/k6h2P+1y9XzHF
	eh/A8jKoTT39Gwil68yA7QII++/gN2MSXBUyVy67X/tZyf/9BkaRezTKTW2tw34yES6yVb1eUlx
	YrR8IHrsUu+1kZb6W/pqpcICwbj/cFz93fiQzFNxIUbU6pr0QUk3RsN+SJUlW/0BOUcwxEidaOr
	2kGL0ZOjbM3MRz+NPCIdYzQZSqkDAcIHqxEjKocuWyNHwbUA5P107vzqPdgcfoVRZnrQ4hIJiKf
	Qc4g93bymcj37oiS5Hj0/H2Oy7gCwo/u3YPjd59ndyNvmK30S+eVij1Tj9z2MU0L436Zb97x+1q
	ppaDyvdcKIsr8P200OdA+MjVgw1iMPeDKuv6IXEaj8/4O/Iuwch1VmKEds28LRXatbs3BNSxVeN
	20hAkanRfu2R7174/9W1C6RvCSNWCwCfJBITJdvY0eTJLxHsDBS1y+ez7RVDIGzK/Li802Lpogt
	ah32NihbPZ0HBIrKXmR91WKDd+FNSSQwucIIMezXuVJlKP+Uz8tEsjVk4IP4TykJLix2OUvYDxX
	mPP/bFI/YAcqr0S9R3VZaAIeeUt8CFgQ=
X-Received: by 2002:a05:600c:440f:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdbb06ce77mr63227535e9.27.1797866708441;
        Mon, 21 Dec 2026 07:25:08 -0800 (PST)
Return-Path: <guifecha@gmail.com>
Received: from ctw-bre-004.bmw.criticaltechworks.com ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm213876385e9.2.2026.12.21.07.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:25:07 -0800 (PST)
From: guilhermegssantos <guifecha@gmail.com>
X-Google-Original-From: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
To: openembedded-devel@lists.openembedded.org
Cc: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
Subject: [meta-oe][PATCH] uutils-coreutils: drop duplicate crates from crates.inc
Date: Mon, 21 Dec 2026 15:25:04 +0000
Message-ID: <20261221152504.1075123-1-guilherme.gs.santos@ctw.bmwgroup.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 15:25:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134783
Content-Type: text/plain; charset="utf-8"

The generated crates.inc lists the crates of both Cargo.lock and
fuzz/Cargo.lock, so 170 crates appear twice in SRC_URI. The crate
fetcher stores each crate as <name>-<version>.crate in DL_DIR, so only
one of the entries is ever fetched. This is reported by the new
src-uri-bad check proposed for openembedded-core.

Regenerate crates.inc with 'bitbake -c update_crates uutils-coreutils'
using the fixed do_update_crates, which lists each crate only once. The
set of crates is unchanged.

AI-Generated: Uses GitHub Copilot (Claude Sonnet 5.5)
Signed-off-by: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
---
Depends on "classes/cargo-update-recipe-crates: list each crate only
once" and "insane: report crates listed more than once in SRC_URI",
sent to openembedded-core: https://lists.openembedded.org/g/openembedded-core/topic/patch_0_2_report_duplicate/122882436.

 .../uutils-coreutils-crates.inc               | 340 ------------------
 1 file changed, 340 deletions(-)

diff --git a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils-crates.inc b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils-crates.inc
index acc51e2ff7..20e9be3f94 100644
--- a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils-crates.inc
+++ b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils-crates.inc
@@ -708,389 +708,49 @@ SRC_URI[zmij-1.0.23.sha256sum] = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac8
 SRC_URI[zopfli-0.8.4.sha256sum] = "aaf7fc5d30c28483d93805c4a5e12b05bbb52407fa67c5f8bd552374cd01fb11"
 # from fuzz/Cargo.lock
 SRC_URI += " \
-    crate://crates.io/aho-corasick/1.1.5 \
-    crate://crates.io/anstream/1.0.0 \
-    crate://crates.io/anstyle/1.0.14 \
-    crate://crates.io/anstyle-parse/1.0.0 \
-    crate://crates.io/anstyle-query/1.1.5 \
-    crate://crates.io/anstyle-wincon/3.0.11 \
     crate://crates.io/arbitrary/1.4.2 \
-    crate://crates.io/arrayvec/0.7.8 \
-    crate://crates.io/autocfg/1.5.1 \
-    crate://crates.io/base64-simd/0.8.0 \
     crate://crates.io/bigdecimal/0.4.10 \
-    crate://crates.io/bit-set/0.8.0 \
-    crate://crates.io/bit-vec/0.8.0 \
     crate://crates.io/bitflags/1.3.2 \
-    crate://crates.io/bitflags/2.13.2 \
-    crate://crates.io/blake2b_simd/1.0.5 \
-    crate://crates.io/blake3/1.8.7 \
-    crate://crates.io/block-buffer/0.12.1 \
-    crate://crates.io/block2/0.6.2 \
-    crate://crates.io/bstr/1.13.1 \
-    crate://crates.io/bytecount/0.6.9 \
-    crate://crates.io/calendrical_calculations/0.2.4 \
-    crate://crates.io/cc/1.4.7 \
-    crate://crates.io/cfg-if/1.0.5 \
-    crate://crates.io/cfg_aliases/0.2.2 \
-    crate://crates.io/chacha20/0.10.2 \
     crate://crates.io/clap/4.6.7 \
-    crate://crates.io/clap_builder/4.6.7 \
-    crate://crates.io/clap_lex/1.1.1 \
-    crate://crates.io/colorchoice/1.0.5 \
-    crate://crates.io/console/0.16.6 \
-    crate://crates.io/constant_time_eq/0.4.2 \
-    crate://crates.io/core_maths/0.1.1 \
-    crate://crates.io/cpufeatures/0.3.1 \
-    crate://crates.io/crc-fast/1.10.0 \
-    crate://crates.io/crossbeam-deque/0.8.8 \
-    crate://crates.io/crossbeam-epoch/0.9.21 \
-    crate://crates.io/crossbeam-utils/0.8.23 \
-    crate://crates.io/crypto-common/0.1.7 \
-    crate://crates.io/crypto-common/0.2.2 \
     crate://crates.io/ctrlc/3.5.2 \
-    crate://crates.io/data-encoding/2.11.1 \
-    crate://crates.io/data-encoding-macro/0.1.21 \
-    crate://crates.io/data-encoding-macro-internal/0.1.19 \
     crate://crates.io/defmt/1.1.1 \
     crate://crates.io/defmt-macros/1.1.1 \
     crate://crates.io/defmt-parser/1.0.0 \
-    crate://crates.io/digest/0.10.7 \
-    crate://crates.io/digest/0.11.3 \
-    crate://crates.io/dispatch2/0.3.1 \
-    crate://crates.io/displaydoc/0.2.7 \
-    crate://crates.io/dunce/1.0.5 \
-    crate://crates.io/either/1.19.0 \
-    crate://crates.io/encode_unicode/1.0.0 \
-    crate://crates.io/errno/0.3.14 \
     crate://crates.io/fancy-regex/0.20.0 \
-    crate://crates.io/fastrand/2.5.0 \
-    crate://crates.io/find-msvc-tools/0.1.13 \
-    crate://crates.io/fixed_decimal/0.7.3 \
-    crate://crates.io/fluent/0.17.0 \
-    crate://crates.io/fluent-bundle/0.16.0 \
-    crate://crates.io/fluent-langneg/0.13.1 \
-    crate://crates.io/fluent-syntax/0.12.0 \
-    crate://crates.io/foldhash/0.2.0 \
-    crate://crates.io/generic-array/0.14.7 \
-    crate://crates.io/getrandom/0.4.3 \
-    crate://crates.io/glob/0.3.4 \
-    crate://crates.io/hex/0.4.3 \
-    crate://crates.io/hybrid-array/0.4.15 \
-    crate://crates.io/icu_calendar/2.4.0 \
-    crate://crates.io/icu_calendar_data/2.4.0 \
-    crate://crates.io/icu_collator/2.4.0 \
-    crate://crates.io/icu_collator_data/2.4.0 \
-    crate://crates.io/icu_collections/2.4.0 \
-    crate://crates.io/icu_datetime/2.4.0 \
-    crate://crates.io/icu_datetime_data/2.4.0 \
-    crate://crates.io/icu_decimal/2.4.0 \
-    crate://crates.io/icu_decimal_data/2.4.0 \
-    crate://crates.io/icu_locale/2.4.0 \
-    crate://crates.io/icu_locale_core/2.4.0 \
-    crate://crates.io/icu_locale_data/2.4.0 \
-    crate://crates.io/icu_locale_fallback/2.4.0 \
-    crate://crates.io/icu_locale_fallback_data/2.4.0 \
-    crate://crates.io/icu_normalizer/2.4.0 \
-    crate://crates.io/icu_normalizer_data/2.4.0 \
-    crate://crates.io/icu_pattern/0.5.1 \
-    crate://crates.io/icu_plurals/2.4.0 \
-    crate://crates.io/icu_plurals_data/2.4.0 \
-    crate://crates.io/icu_properties/2.4.0 \
-    crate://crates.io/icu_properties_data/2.4.0 \
-    crate://crates.io/icu_provider/2.4.0 \
-    crate://crates.io/icu_time/2.4.0 \
-    crate://crates.io/icu_time_data/2.4.0 \
-    crate://crates.io/intl-memoizer/0.5.3 \
-    crate://crates.io/intl_pluralrules/7.0.2 \
-    crate://crates.io/is_terminal_polyfill/1.70.2 \
-    crate://crates.io/itertools/0.15.0 \
     crate://crates.io/jiff/0.2.37 \
     crate://crates.io/jiff-core/0.1.1 \
     crate://crates.io/jiff-icu/0.2.2 \
     crate://crates.io/jiff-static/0.2.37 \
     crate://crates.io/jiff-tzdb/0.1.8 \
-    crate://crates.io/jiff-tzdb-platform/0.1.3 \
-    crate://crates.io/jobserver/0.1.35 \
-    crate://crates.io/keccak/0.2.2 \
-    crate://crates.io/libc/0.2.191 \
     crate://crates.io/libfuzzer-sys/0.4.13 \
-    crate://crates.io/libm/0.2.16 \
-    crate://crates.io/linux-raw-sys/0.12.1 \
-    crate://crates.io/litemap/0.8.3 \
-    crate://crates.io/log/0.4.34 \
-    crate://crates.io/md-5/0.11.0 \
-    crate://crates.io/memchr/2.8.3 \
-    crate://crates.io/nix/0.31.3 \
-    crate://crates.io/nom/8.0.0 \
-    crate://crates.io/num-bigint/0.4.8 \
-    crate://crates.io/num-integer/0.1.47 \
-    crate://crates.io/num-traits/0.2.19 \
-    crate://crates.io/objc2/0.6.4 \
-    crate://crates.io/objc2-encode/4.1.0 \
-    crate://crates.io/once_cell/1.21.4 \
-    crate://crates.io/once_cell_polyfill/1.70.2 \
-    crate://crates.io/os_display/0.1.4 \
-    crate://crates.io/outref/0.5.2 \
-    crate://crates.io/parse_datetime/0.17.0 \
-    crate://crates.io/portable-atomic/1.15.0 \
-    crate://crates.io/portable-atomic-util/0.2.8 \
-    crate://crates.io/potential_utf/0.1.6 \
-    crate://crates.io/proc-macro2/1.0.107 \
-    crate://crates.io/procfs/0.18.0 \
-    crate://crates.io/procfs-core/0.18.0 \
-    crate://crates.io/quote/1.0.47 \
-    crate://crates.io/r-efi/6.0.0 \
-    crate://crates.io/rand/0.10.4 \
-    crate://crates.io/rand_core/0.10.1 \
-    crate://crates.io/rayon/1.12.0 \
-    crate://crates.io/rayon-core/1.13.0 \
     crate://crates.io/regex-automata/0.4.18 \
     crate://crates.io/regex-syntax/0.8.11 \
-    crate://crates.io/rlimit/0.11.0 \
-    crate://crates.io/rustc-hash/2.1.3 \
-    crate://crates.io/rustix/1.1.6 \
-    crate://crates.io/self_cell/1.3.0 \
-    crate://crates.io/serde/1.0.229 \
-    crate://crates.io/serde_core/1.0.229 \
-    crate://crates.io/serde_derive/1.0.229 \
-    crate://crates.io/sha1/0.11.0 \
     crate://crates.io/sha2/0.11.0 \
-    crate://crates.io/sha3/0.12.0 \
-    crate://crates.io/shake/0.1.0 \
-    crate://crates.io/shlex/2.0.1 \
     crate://crates.io/similar/3.2.1 \
-    crate://crates.io/sm3/0.5.0 \
-    crate://crates.io/smallvec/1.16.1 \
-    crate://crates.io/spin/0.10.1 \
-    crate://crates.io/sponge-cursor/0.1.0 \
-    crate://crates.io/stable_deref_trait/1.2.1 \
-    crate://crates.io/strsim/0.11.1 \
-    crate://crates.io/syn/2.0.119 \
-    crate://crates.io/syn/3.0.10 \
-    crate://crates.io/synstructure/0.14.0 \
-    crate://crates.io/tempfile/3.27.0 \
-    crate://crates.io/terminal_size/0.4.4 \
     crate://crates.io/thiserror/2.0.20 \
     crate://crates.io/thiserror-impl/2.0.20 \
-    crate://crates.io/tinystr/0.8.5 \
-    crate://crates.io/type-map/0.5.1 \
-    crate://crates.io/typenum/1.20.1 \
-    crate://crates.io/unic-langid/0.9.6 \
-    crate://crates.io/unic-langid-impl/0.9.6 \
-    crate://crates.io/unicode-ident/1.0.26 \
     crate://crates.io/unicode-width/0.2.2 \
-    crate://crates.io/unit-prefix/0.5.2 \
-    crate://crates.io/utf16_iter/1.0.5 \
-    crate://crates.io/utf8_iter/1.0.4 \
-    crate://crates.io/utf8parse/0.2.2 \
-    crate://crates.io/version_check/0.9.5 \
-    crate://crates.io/vsimd/0.8.0 \
-    crate://crates.io/wild/2.2.1 \
-    crate://crates.io/windows-link/0.2.1 \
-    crate://crates.io/windows-sys/0.61.2 \
-    crate://crates.io/winnow/1.0.4 \
-    crate://crates.io/write16/1.0.0 \
-    crate://crates.io/writeable/0.6.4 \
-    crate://crates.io/yoke/0.8.4 \
-    crate://crates.io/yoke-derive/0.8.4 \
-    crate://crates.io/z85/3.0.7 \
-    crate://crates.io/zerofrom/0.1.8 \
-    crate://crates.io/zerofrom-derive/0.1.8 \
-    crate://crates.io/zerotrie/0.2.5 \
-    crate://crates.io/zerovec/0.11.9 \
-    crate://crates.io/zerovec-derive/0.11.7 \
 "
 
-SRC_URI[aho-corasick-1.1.5.sha256sum] = "c982642fa9e8606056828ee9a8505737230110bb1099153c79efe865c59d12ba"
-SRC_URI[anstream-1.0.0.sha256sum] = "824a212faf96e9acacdbd09febd34438f8f711fb84e09a8916013cd7815ca28d"
-SRC_URI[anstyle-1.0.14.sha256sum] = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
-SRC_URI[anstyle-parse-1.0.0.sha256sum] = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
-SRC_URI[anstyle-query-1.1.5.sha256sum] = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
-SRC_URI[anstyle-wincon-3.0.11.sha256sum] = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
 SRC_URI[arbitrary-1.4.2.sha256sum] = "c3d036a3c4ab069c7b410a2ce876bd74808d2d0888a82667669f8e783a898bf1"
-SRC_URI[arrayvec-0.7.8.sha256sum] = "d3fb67a6e08acf24fdeccbac2cb6ac4305825bd1f117462e0e6f2f193345ad56"
-SRC_URI[autocfg-1.5.1.sha256sum] = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
-SRC_URI[base64-simd-0.8.0.sha256sum] = "339abbe78e73178762e23bea9dfd08e697eb3f3301cd4be981c0f78ba5859195"
 SRC_URI[bigdecimal-0.4.10.sha256sum] = "4d6867f1565b3aad85681f1015055b087fcfd840d6aeee6eee7f2da317603695"
-SRC_URI[bit-set-0.8.0.sha256sum] = "08807e080ed7f9d5433fa9b275196cfc35414f66a0c79d864dc51a0d825231a3"
-SRC_URI[bit-vec-0.8.0.sha256sum] = "5e764a1d40d510daf35e07be9eb06e75770908c27d411ee6c92109c9840eaaf7"
 SRC_URI[bitflags-1.3.2.sha256sum] = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
-SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
-SRC_URI[blake2b_simd-1.0.5.sha256sum] = "3560a7b1951efe814fcd721938313adc56753ca39f4b23847d7e9a2402f5dbff"
-SRC_URI[blake3-1.8.7.sha256sum] = "6d9e454fc11f76977dc803893aff6304ed33d6a26efae8696573bea74baa27ae"
-SRC_URI[block-buffer-0.12.1.sha256sum] = "d2f6c7dbe95a6ed67ad9f18e57daf93a2f034c524b99fd2b76d18fdfeb6660aa"
-SRC_URI[block2-0.6.2.sha256sum] = "cdeb9d870516001442e364c5220d3574d2da8dc765554b4a617230d33fa58ef5"
-SRC_URI[bstr-1.13.1.sha256sum] = "6bb31b46c14244e20ee9984b11bf5c992b91fb6939fea616e3512c8baecdbe5f"
-SRC_URI[bytecount-0.6.9.sha256sum] = "175812e0be2bccb6abe50bb8d566126198344f707e304f45c648fd8f2cc0365e"
-SRC_URI[calendrical_calculations-0.2.4.sha256sum] = "5abbd6eeda6885048d357edc66748eea6e0268e3dd11f326fff5bd248d779c26"
-SRC_URI[cc-1.4.7.sha256sum] = "54413ede23c2daf518f35156dfde027feb2374004d63bd497f983c8db9c0e313"
-SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
-SRC_URI[cfg_aliases-0.2.2.sha256sum] = "f079e83a288787bcd14a6aea84cee5c87a67c5a3e660c30f557a3d24761b3527"
-SRC_URI[chacha20-0.10.2.sha256sum] = "65c35e4b699c7e15ccbe7ee35c005e4fc0a278d22238a2857e6ce2dadeda1b06"
 SRC_URI[clap-4.6.7.sha256sum] = "aa8876b300ab35ba921adea3dfd70157a46249b33f95c9084ae5709785478946"
-SRC_URI[clap_builder-4.6.7.sha256sum] = "ec0797fb7aeb1406c84efac526901f7ec3ead2124f946b494e72879d4b54704d"
-SRC_URI[clap_lex-1.1.1.sha256sum] = "1c133bc6a41be0d194c306b5506d15e6feeea7b1d6604bd3f8310dfb2ca96486"
-SRC_URI[colorchoice-1.0.5.sha256sum] = "1d07550c9036bf2ae0c684c4297d503f838287c83c53686d05370d0e139ae570"
-SRC_URI[console-0.16.6.sha256sum] = "e96a4956774c13c126a8b5af4daa79384f4d826534c95a02d76afb39e2ab64e3"
-SRC_URI[constant_time_eq-0.4.2.sha256sum] = "3d52eff69cd5e647efe296129160853a42795992097e8af39800e1060caeea9b"
-SRC_URI[core_maths-0.1.1.sha256sum] = "77745e017f5edba1a9c1d854f6f3a52dac8a12dd5af5d2f54aecf61e43d80d30"
-SRC_URI[cpufeatures-0.3.1.sha256sum] = "5ca28b0ae3115b884660db4118d803791fd6756b6e88f39c0f3f7859060d7566"
-SRC_URI[crc-fast-1.10.0.sha256sum] = "e75b2483e97a5a7da73ac68a05b629f9c53cff58d8ed1c77866079e18b00dba5"
-SRC_URI[crossbeam-deque-0.8.8.sha256sum] = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
-SRC_URI[crossbeam-epoch-0.9.21.sha256sum] = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
-SRC_URI[crossbeam-utils-0.8.23.sha256sum] = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
-SRC_URI[crypto-common-0.1.7.sha256sum] = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
-SRC_URI[crypto-common-0.2.2.sha256sum] = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
 SRC_URI[ctrlc-3.5.2.sha256sum] = "e0b1fab2ae45819af2d0731d60f2afe17227ebb1a1538a236da84c93e9a60162"
-SRC_URI[data-encoding-2.11.1.sha256sum] = "4583a4551df46e2792f82ceeac45e850d2e2d5debba0b91f102385cda5b11f06"
-SRC_URI[data-encoding-macro-0.1.21.sha256sum] = "c6a127ecbb3c4632e1525380e04c0c3fcf8dcb44d32a79ea290d8a36906edcd8"
-SRC_URI[data-encoding-macro-internal-0.1.19.sha256sum] = "c54e03a951783e8b327515db3f2a2fd0e3bed362a96b066f341ce66ed49b4ead"
 SRC_URI[defmt-1.1.1.sha256sum] = "e2953bfe4f93bbd20cc71198842756f77d161884c99ebbabc41d80231ded88d1"
 SRC_URI[defmt-macros-1.1.1.sha256sum] = "bad9c72e7ca2137e0dc3813245a0d282fd6daad32fd800af018306a9169b5fe8"
 SRC_URI[defmt-parser-1.0.0.sha256sum] = "10d60334b3b2e7c9d91ef8150abfb6fa4c1c39ebbcf4a81c2e346aad939fee3e"
-SRC_URI[digest-0.10.7.sha256sum] = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
-SRC_URI[digest-0.11.3.sha256sum] = "f1dd6dbb5841937940781866fa1281a1ff7bd3bf827091440879f9994983d5c2"
-SRC_URI[dispatch2-0.3.1.sha256sum] = "1e0e367e4e7da84520dedcac1901e4da967309406d1e51017ae1abfb97adbd38"
-SRC_URI[displaydoc-0.2.7.sha256sum] = "c6232dd377dcc64799954cbd3a9bb882e9cdc1308ccd87b1c098f1fb2eaf82a8"
-SRC_URI[dunce-1.0.5.sha256sum] = "92773504d58c093f6de2459af4af33faa518c13451eb8f2b5698ed3d36e7c813"
-SRC_URI[either-1.19.0.sha256sum] = "0e9c71c2167ca323c882b99918929403426e2373ea17242ff5653e0d5e1058be"
-SRC_URI[encode_unicode-1.0.0.sha256sum] = "34aa73646ffb006b8f5147f3dc182bd4bcb190227ce861fc4a4844bf8e3cb2c0"
-SRC_URI[errno-0.3.14.sha256sum] = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
 SRC_URI[fancy-regex-0.20.0.sha256sum] = "20ed7f62ce0ae0da1a8b93c3c7104ab7e0760a74491e097c701fff966e945390"
-SRC_URI[fastrand-2.5.0.sha256sum] = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
-SRC_URI[find-msvc-tools-0.1.13.sha256sum] = "ef25905e51abafe4dcea6c15fec58c57b601cdbd0ee53d22ea1d3016c587d39b"
-SRC_URI[fixed_decimal-0.7.3.sha256sum] = "2214fb00f669ee96bee5bb29dfb1ddabe058b2bc426817efc79afa03c9bc55ae"
-SRC_URI[fluent-0.17.0.sha256sum] = "8137a6d5a2c50d6b0ebfcb9aaa91a28154e0a70605f112d30cb0cd4a78670477"
-SRC_URI[fluent-bundle-0.16.0.sha256sum] = "01203cb8918f5711e73891b347816d932046f95f54207710bda99beaeb423bf4"
-SRC_URI[fluent-langneg-0.13.1.sha256sum] = "7eebbe59450baee8282d71676f3bfed5689aeab00b27545e83e5f14b1195e8b0"
-SRC_URI[fluent-syntax-0.12.0.sha256sum] = "54f0d287c53ffd184d04d8677f590f4ac5379785529e5e08b1c8083acdd5c198"
-SRC_URI[foldhash-0.2.0.sha256sum] = "77ce24cb58228fbb8aa041425bb1050850ac19177686ea6e0f41a70416f56fdb"
-SRC_URI[generic-array-0.14.7.sha256sum] = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
-SRC_URI[getrandom-0.4.3.sha256sum] = "300e883d756b2e4ec94e02791f39b04b522276138852cfc41d9fb7e904106099"
-SRC_URI[glob-0.3.4.sha256sum] = "e4eba85ea1d0a966a983acd07deee566e67395d2d96b6fb39e62b5a833f1eb0b"
-SRC_URI[hex-0.4.3.sha256sum] = "7f24254aa9a54b5c858eaee2f5bccdb46aaf0e486a595ed5fd8f86ba55232a70"
-SRC_URI[hybrid-array-0.4.15.sha256sum] = "27f864f10dfb56725ce5ce5472bc52252c8f93a4ab86327122cebf62c5f59a17"
-SRC_URI[icu_calendar-2.4.0.sha256sum] = "a68ffb801cc7acb8dcae62da7c692c47934698d2dd4f479ddee1eb442763dea1"
-SRC_URI[icu_calendar_data-2.4.0.sha256sum] = "514da54e79efa36b5976232d5b3d1d8ee1b47b19ab658f1b1ebe39221696c2d8"
-SRC_URI[icu_collator-2.4.0.sha256sum] = "24cb0205c419b2036da3f9082964905d6849b3f2130dd4a517940c45899a544b"
-SRC_URI[icu_collator_data-2.4.0.sha256sum] = "183f47e821a327661c1ebe152f61d5b6c2000010d228cadbbf226e0e2b8c2634"
-SRC_URI[icu_collections-2.4.0.sha256sum] = "fe090a42a0d3140fed8c63263ed1fecc02422cb2f4bfe55cd8de2de1b8e105dd"
-SRC_URI[icu_datetime-2.4.0.sha256sum] = "3c338aa7ebff734470e216a4196fa84b123a366cc786c445741b6f5647412c3c"
-SRC_URI[icu_datetime_data-2.4.0.sha256sum] = "4bddb757c2df1635453c4e8cb2d4ba7ad026e904893f29699315826c0951bbd9"
-SRC_URI[icu_decimal-2.4.0.sha256sum] = "1150ad5e272740670464934ee76facda43ef2e11f85c27b7ba76ccb33edf2d05"
-SRC_URI[icu_decimal_data-2.4.0.sha256sum] = "5595ab78370d48abd24a062f3db115d5108dd0b65634352036cae532aebb0df8"
-SRC_URI[icu_locale-2.4.0.sha256sum] = "fe8fa57bcddc15cb921582ee5259c5b77da39f946f188ca5213fad24d9241236"
-SRC_URI[icu_locale_core-2.4.0.sha256sum] = "25d29b57c17c6528d0dc4c2141cfa2d08200465acb537a3909c8b9b8a4a984c0"
-SRC_URI[icu_locale_data-2.4.0.sha256sum] = "a64014dac577a11d8d2cee48517c73c1984bd72ab11031e934269bd3cefb2ad9"
-SRC_URI[icu_locale_fallback-2.4.0.sha256sum] = "406e9ae5b95d8aa37db6293405931b766a6172d1848daee22d70eb44aa78a43c"
-SRC_URI[icu_locale_fallback_data-2.4.0.sha256sum] = "3632ebbd0c5c3637ba1a40bdf8288f2cb9d2268e73441a69d5fc73d7cfbaa87c"
-SRC_URI[icu_normalizer-2.4.0.sha256sum] = "404a3b8c486f205c87fe7f23ab6894d84a4ad76d6e4671ae1981ba7def87c599"
-SRC_URI[icu_normalizer_data-2.4.0.sha256sum] = "20f0088bfb7441f7a37fa0c9e20cb1e9cba1cac6b9ce8cd2a6dc44294f8e8cbc"
-SRC_URI[icu_pattern-0.5.1.sha256sum] = "bc43ce0e76ee8cb0482dc6e2dbb9b76278e8038f45daabf2a2877577e2ceb18f"
-SRC_URI[icu_plurals-2.4.0.sha256sum] = "2ef046647b445acf95ce0f8083fa292467d3df649959fa9a20f3f8abfd957c5d"
-SRC_URI[icu_plurals_data-2.4.0.sha256sum] = "d43ff7df2c1a1d41588a6ddcba354d513d4a3e10eec22c06fe56d13c12a848ea"
-SRC_URI[icu_properties-2.4.0.sha256sum] = "2ea83d991c56158f7cf898bf86436c1dfe7c07ee82fe88951f2695c9f37a379f"
-SRC_URI[icu_properties_data-2.4.0.sha256sum] = "b98f29af82d02b163fe50161388350e743bb3107cc8e8c2f7314cb505faddfcf"
-SRC_URI[icu_provider-2.4.0.sha256sum] = "413099315636c588ee8f011190b329b971a09a8fae9d157e01dcae8379468514"
-SRC_URI[icu_time-2.4.0.sha256sum] = "17d45ee651f21433b1c6352311f2ad9b5253c26be0e25d9a0869cb8247b8cfde"
-SRC_URI[icu_time_data-2.4.0.sha256sum] = "a6d7d711f44237fa9300406ab6e521148594056862343370b5df265a0d15c088"
-SRC_URI[intl-memoizer-0.5.3.sha256sum] = "310da2e345f5eb861e7a07ee182262e94975051db9e4223e909ba90f392f163f"
-SRC_URI[intl_pluralrules-7.0.2.sha256sum] = "078ea7b7c29a2b4df841a7f6ac8775ff6074020c6776d48491ce2268e068f972"
-SRC_URI[is_terminal_polyfill-1.70.2.sha256sum] = "a6cb138bb79a146c1bd460005623e142ef0181e3d0219cb493e02f7d08a35695"
-SRC_URI[itertools-0.15.0.sha256sum] = "8b4baf93f58d4425749ca49a51c50ebab072c5df6994d08fed93541c331481dc"
 SRC_URI[jiff-0.2.37.sha256sum] = "0ab1baf72f08796de0260609515130699b890ac25f30e610ad894bc5856cafdb"
 SRC_URI[jiff-core-0.1.1.sha256sum] = "5e52fe76043ccecc9005d2305ebaadf7d7fc0cc89ca6baa10a94d6bc68c7128c"
 SRC_URI[jiff-icu-0.2.2.sha256sum] = "0e67c2beaae8b10a82d849b9aabb698a43a682f32b17bcdc035d5ecadb44d646"
 SRC_URI[jiff-static-0.2.37.sha256sum] = "378268a1116ad67ae6228701118ac9f491d78fda38a40a1f1a9e1348de6f7212"
 SRC_URI[jiff-tzdb-0.1.8.sha256sum] = "142bd39932ad231f10513df9ab62661fead8719872150b7ad02a2df79f4e141e"
-SRC_URI[jiff-tzdb-platform-0.1.3.sha256sum] = "875a5a69ac2bab1a891711cf5eccbec1ce0341ea805560dcd90b7a2e925132e8"
-SRC_URI[jobserver-0.1.35.sha256sum] = "1c00acbd29eabad4a2392fa0e921c874934dbbf4194312ad20f04a0ed67a3cb3"
-SRC_URI[keccak-0.2.2.sha256sum] = "d8f198d1db720e4940b5a493201d199d9f24f568f8f746bd13706243a2f71598"
-SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[libfuzzer-sys-0.4.13.sha256sum] = "a9fd2f41a1cba099f79a0b6b6c35656cf7c03351a7bae8ff0f28f25270f929d2"
-SRC_URI[libm-0.2.16.sha256sum] = "b6d2cec3eae94f9f509c767b45932f1ada8350c4bdb85af2fcab4a3c14807981"
-SRC_URI[linux-raw-sys-0.12.1.sha256sum] = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
-SRC_URI[litemap-0.8.3.sha256sum] = "47d9d19d1d6efa0109d2f65ff4c85cddd50bd572e5a00127ab10987290bcefae"
-SRC_URI[log-0.4.34.sha256sum] = "f9f8bd3e56ce4dfc153cf470fffbfa98c7620958b312ca5c3a4b8d5181fd13c6"
-SRC_URI[md-5-0.11.0.sha256sum] = "69b6441f590336821bb897fb28fc622898ccceb1d6cea3fde5ea86b090c4de98"
-SRC_URI[memchr-2.8.3.sha256sum] = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
-SRC_URI[nix-0.31.3.sha256sum] = "cf20d2fde8ff38632c426f1165ed7436270b44f199fc55284c38276f9db47c3d"
-SRC_URI[nom-8.0.0.sha256sum] = "df9761775871bdef83bee530e60050f7e54b1105350d6884eb0fb4f46c2f9405"
-SRC_URI[num-bigint-0.4.8.sha256sum] = "c89e69e7e0f03bea5ef08013795c25018e101932225a656383bd384495ecc367"
-SRC_URI[num-integer-0.1.47.sha256sum] = "7ce2d95d4b3734dc35aa2f45e1aa22cd416814592a4f9d9205e11affd5b8e10b"
-SRC_URI[num-traits-0.2.19.sha256sum] = "071dfc062690e90b734c0b2273ce72ad0ffa95f0c74596bc250dcfd960262841"
-SRC_URI[objc2-0.6.4.sha256sum] = "3a12a8ed07aefc768292f076dc3ac8c48f3781c8f2d5851dd3d98950e8c5a89f"
-SRC_URI[objc2-encode-4.1.0.sha256sum] = "ef25abbcd74fb2609453eb695bd2f860d389e457f67dc17cafc8b8cbc89d0c33"
-SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
-SRC_URI[once_cell_polyfill-1.70.2.sha256sum] = "384b8ab6d37215f3c5301a95a4accb5d64aa607f1fcb26a11b5303878451b4fe"
-SRC_URI[os_display-0.1.4.sha256sum] = "ad5fd71b79026fb918650dde6d125000a233764f1c2f1659a1c71118e33ea08f"
-SRC_URI[outref-0.5.2.sha256sum] = "1a80800c0488c3a21695ea981a54918fbb37abf04f4d0720c453632255e2ff0e"
-SRC_URI[parse_datetime-0.17.0.sha256sum] = "cb51967a779ef73b125a243688e53e4bb2474f91cae72734ee5051e857fb2645"
-SRC_URI[portable-atomic-1.15.0.sha256sum] = "05c8b63e8d9609db387f0324918f81d68fe27748f084ef092fb35954d0539a85"
-SRC_URI[portable-atomic-util-0.2.8.sha256sum] = "10ab3eb7f3becc3a1cbc4f2c6f20267996cfc1a6467a873763411b136a122715"
-SRC_URI[potential_utf-0.1.6.sha256sum] = "d83eb9bc6d8e5cf568e7a1101d60ee05e81ed50ea106026f3d18deeb046d7661"
-SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
-SRC_URI[procfs-0.18.0.sha256sum] = "25485360a54d6861439d60facef26de713b1e126bf015ec8f98239467a2b82f7"
-SRC_URI[procfs-core-0.18.0.sha256sum] = "e6401bf7b6af22f78b563665d15a22e9aef27775b79b149a66ca022468a4e405"
-SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
-SRC_URI[r-efi-6.0.0.sha256sum] = "f8dcc9c7d52a811697d2151c701e0d08956f92b0e24136cf4cf27b57a6a0d9bf"
-SRC_URI[rand-0.10.4.sha256sum] = "8f6fa277c67e6ea590466f04c3fe82cb509f0864fe470643e5570de9514a9b11"
-SRC_URI[rand_core-0.10.1.sha256sum] = "63b8176103e19a2643978565ca18b50549f6101881c443590420e4dc998a3c69"
-SRC_URI[rayon-1.12.0.sha256sum] = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
-SRC_URI[rayon-core-1.13.0.sha256sum] = "22e18b0f0062d30d4230b2e85ff77fdfe4326feb054b9783a3460d8435c8ab91"
 SRC_URI[regex-automata-0.4.18.sha256sum] = "ad8553b9b26413251cbf30e620595c7a41b3887f03da04579c0e6b0d6a06b4b2"
 SRC_URI[regex-syntax-0.8.11.sha256sum] = "d6f6ff9a378485b298a5286656da665ba74413d36db0979633275d2e708145d4"
-SRC_URI[rlimit-0.11.0.sha256sum] = "f35ee2729c56bb610f6dba436bf78135f728b7373bdffae2ec815b2d3eb98cc3"
-SRC_URI[rustc-hash-2.1.3.sha256sum] = "6b1e7f9a428571be2dc5bc0505c13fb6bf936822b894ec87abf8a08a4e51742d"
-SRC_URI[rustix-1.1.6.sha256sum] = "e5e76742e5294153d4dde1207dbec5bdd81eef6fabdc0d2118babadabfd858aa"
-SRC_URI[self_cell-1.3.0.sha256sum] = "2ab42ca02749e120097e328d91d415325bdf43b1c72c4c8badf37375fe40a813"
-SRC_URI[serde-1.0.229.sha256sum] = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
-SRC_URI[serde_core-1.0.229.sha256sum] = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
-SRC_URI[serde_derive-1.0.229.sha256sum] = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
-SRC_URI[sha1-0.11.0.sha256sum] = "aacc4cc499359472b4abe1bf11d0b12e688af9a805fa5e3016f9a386dc2d0214"
 SRC_URI[sha2-0.11.0.sha256sum] = "446ba717509524cb3f22f17ecc096f10f4822d76ab5c0b9822c5f9c284e825f4"
-SRC_URI[sha3-0.12.0.sha256sum] = "bc9bad02c26382724b2d2692c6f179285e4b54eeecd7968f52a50059c3c11759"
-SRC_URI[shake-0.1.0.sha256sum] = "09057cb2149ad4cbd2da1e26b351f9a4c354219421229c69c3063e6f61947c4a"
-SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 SRC_URI[similar-3.2.1.sha256sum] = "d2f8bec09ae8fae0f4f265a4559a9334be3929d8504e9b536df0a41302bd1733"
-SRC_URI[sm3-0.5.0.sha256sum] = "da6a89ba31723d185fd7413b98c576a575f356d9b84729d8ecb6ead60000a5b6"
-SRC_URI[smallvec-1.16.1.sha256sum] = "ba467056f1b547ed52077911161fc86985becbc60e8e1857c8a144dab0def891"
-SRC_URI[spin-0.10.1.sha256sum] = "023a211cb3138dbc438680b32560ad89f699977624c9f8dbb95a47d5b4c07dd3"
-SRC_URI[sponge-cursor-0.1.0.sha256sum] = "3a0219bd7d979d58245a4f41f695e1ac9f8befdffadd7f61f1bae9e39abc6620"
-SRC_URI[stable_deref_trait-1.2.1.sha256sum] = "6ce2be8dc25455e1f91df71bfa12ad37d7af1092ae736f3a6cd0e37bc7810596"
-SRC_URI[strsim-0.11.1.sha256sum] = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
-SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
-SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
-SRC_URI[synstructure-0.14.0.sha256sum] = "901704edd0dfe137f1987838ee4f259e4e063c31371bdb423f7ae38ec6f77f02"
-SRC_URI[tempfile-3.27.0.sha256sum] = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
-SRC_URI[terminal_size-0.4.4.sha256sum] = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
 SRC_URI[thiserror-2.0.20.sha256sum] = "ec86235f5fcc2a73650310756d2ac5b138a5780bbbdfae3eeccec992c435ba4f"
 SRC_URI[thiserror-impl-2.0.20.sha256sum] = "bc04cd3e1236dd4a98afca4569f2deb3f120e5422a4023be2cb683f8486292af"
-SRC_URI[tinystr-0.8.5.sha256sum] = "abc840c238154d58f9e86b2792261edfde565a17696e1cda1a449de27979801a"
-SRC_URI[type-map-0.5.1.sha256sum] = "cb30dbbd9036155e74adad6812e9898d03ec374946234fbcebd5dfc7b9187b90"
-SRC_URI[typenum-1.20.1.sha256sum] = "b6f5e870be6c3b371b77fe0ee0bafb859fa4964b4404c27de1d380043c4dda20"
-SRC_URI[unic-langid-0.9.6.sha256sum] = "a28ba52c9b05311f4f6e62d5d9d46f094bd6e84cb8df7b3ef952748d752a7d05"
-SRC_URI[unic-langid-impl-0.9.6.sha256sum] = "dce1bf08044d4b7a94028c93786f8566047edc11110595914de93362559bc658"
-SRC_URI[unicode-ident-1.0.26.sha256sum] = "d245f478577f809a851594d02313b640fb437e0bb33866753cff937863096954"
 SRC_URI[unicode-width-0.2.2.sha256sum] = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
-SRC_URI[unit-prefix-0.5.2.sha256sum] = "81e544489bf3d8ef66c953931f56617f423cd4b5494be343d9b9d3dda037b9a3"
-SRC_URI[utf16_iter-1.0.5.sha256sum] = "c8232dd3cdaed5356e0f716d285e4b40b932ac434100fe9b7e0e8e935b9e6246"
-SRC_URI[utf8_iter-1.0.4.sha256sum] = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
-SRC_URI[utf8parse-0.2.2.sha256sum] = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
-SRC_URI[version_check-0.9.5.sha256sum] = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
-SRC_URI[vsimd-0.8.0.sha256sum] = "5c3082ca00d5a5ef149bb8b555a72ae84c9c59f7250f013ac822ac2e49b19c64"
-SRC_URI[wild-2.2.1.sha256sum] = "a3131afc8c575281e1e80f36ed6a092aa502c08b18ed7524e86fbbb12bb410e1"
-SRC_URI[windows-link-0.2.1.sha256sum] = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
-SRC_URI[windows-sys-0.61.2.sha256sum] = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
-SRC_URI[winnow-1.0.4.sha256sum] = "23b97319f7b8343df12cc98938e5c3eb436064524c8d2b4e30a1d3a36eecdf81"
-SRC_URI[write16-1.0.0.sha256sum] = "d1890f4022759daae28ed4fe62859b1236caebfc61ede2f63ed4e695f3f6d936"
-SRC_URI[writeable-0.6.4.sha256sum] = "3ad82d2a33cdc9674dc7465672f271e096168fcdbe0f799d9e6db8c5892679dc"
-SRC_URI[yoke-0.8.4.sha256sum] = "417ef3fcf6c300b7dbd25c85531a746931c02ad536f3cf4786ed1e88223340b3"
-SRC_URI[yoke-derive-0.8.4.sha256sum] = "ec8ebde2db3681e8c9980cc27822030e68752690ddfa9473e739aeb4dbde6d71"
-SRC_URI[z85-3.0.7.sha256sum] = "c6e61e59a957b7ccee15d2049f86e8bfd6f66968fcd88f018950662d9b86e675"
-SRC_URI[zerofrom-0.1.8.sha256sum] = "0ec05a11813ea801ff6d75110ad09cd0824ddba17dfe17128ea0d5f68e6c5272"
-SRC_URI[zerofrom-derive-0.1.8.sha256sum] = "f75b4683f6c7f45248d4d64056a24298c6281e0993356d7d1b4a1a962ef10d4a"
-SRC_URI[zerotrie-0.2.5.sha256sum] = "4ea269c3bd32f0a32c321907a2ae912ba6f4649bb0fc764a15627e99a7095a3f"
-SRC_URI[zerovec-0.11.9.sha256sum] = "f58a2799cfe9a1670c7ea8edbd52ef8edb93cb37a7f83bf31ba9e35d9dae6a40"
-SRC_URI[zerovec-derive-0.11.7.sha256sum] = "c3743ddbf47738d929cd1ae2e199d40d0162979dfe31aef8ae646d2bf00bf97a"
-- 
2.43.0

