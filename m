Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17158.1797695889298910040
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Un/48nDN;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso377873eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695889; x=1798300689; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NI9oDZgq6+b0Ei4fMXQJYv3Z4XUIEAPNmaMN8/7QOAA=;
        b=Un/48nDNQNcgrBU4sakB5iKtYXSiswcnXTH+gcB3AkIXtbXd0TZG2F85jDPHmfsHob
         ksyuQnPPkdG1p5eer//EPOr48soEo5LFIaUilJ5j9Bq5nZQKAZJXzINimMvHO9K6G23T
         ohJYSPk7HzyPylr2VolWKslO/aa56Bera0Azm+LWvaN7nS0byi5+hrjp9yYl7zmIo7r9
         ggBV9Wqb71Qmjvid9XIH5tEcRYUFnfNhqDjIItarX5FHREG87AJUPkBYJD9Hmxl3lnDd
         X5EpjPkbwC34hhHAodCE1oc/SkJADyHvejJ1sFfNPneDDU1SKP2hW2XiNuFYG3zTXDkU
         ESGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695889; x=1798300689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NI9oDZgq6+b0Ei4fMXQJYv3Z4XUIEAPNmaMN8/7QOAA=;
        b=x4k1pry6DM6nzMYjQywIKpySVoxKI4HoTjxLqL0Qt5LV7o9qR+9DUc97wX4zS5xrcU
         Epl1HbgTl0/Pj/UZN3rQVed9S+sEkQo9hybQ4lypHWvK2PRGCjffwMIhk/4MZSki9hSa
         7ZxmqnS4OHG5/5vRz63m8nurpop4b5gGDhnTtX+arkJ1y3t33d1bbrTxvSOnrScyCW/o
         aS10RPmKcjdDFqhMZZM7Tf4UVcGxbIPxXoW4S0NFGasYoVN2LPWUnHjp0IM/53oHF0sV
         AFua1/+/EyB0/pke02P/OdOQdCHzeV7AAzT4HCXDAcHdFrGjc5YzUoLnQS5AGzfNF9/T
         NntA==
X-Gm-Message-State: AB4q+uFCyDg7MErQB3Z5G1zbkABWt8zKDZlCSd6GXBgpO2frqC0hmCxe
	CL2m+QfNCJoAq+tNNjguBii5yIjnMH1Lk6o59eMAVowr1b8mXnpWo1P6fbhdYibHldI=
X-Gm-Gg: AZFdTZc7TO1V5xNkSBeumqZ+1TuKjKVGCDVrMEQdSonNe0ekMKLfCNO3K4uMyGd7cSQ
	V/sj2+S7k1cBtCWx8BUbTs3FQ6lw1ZXqO6FKl1ekdeUDwb/1ckYDQxO9TlXMDiuk6VSCS89qcpl
	JEsN6Zb28oBINyCwY5SJwdwkVocK08mEvtBIyHoD4YnFegEnh4h2MADf0qxGe15LSDkNZwg8u4+
	J2wHC6Ne8xR+Jm0bdBKH8c9ZM5Fpxwkn0dnD15O5Kpuy92QCvv3Y571uK9RPtkGV83mvV07WXmM
	TrgZZueaGJXa/Ysoz9drR6ryw+bbshgcEQGqK4f1Uc8z0orzgW8zdTURlWx1svxifAQGeI7yNuI
	ivWqSf+EJKWTp0CUtzS+ID8bWKJv5jHItsRcZgbYwZj+agPZIj8Azrzu3wZBbE5pLzYoPmv1jDa
	W5fMwqSeQHtERGDFbtKmx/moiPFKOw6f2BgaEaFUIDcz+n5jGNSEgWU0kZ+X+ShNBpVRaaW6DGX
	WiKbqOPayMez01Relt4jld9SG9f6CAwJlEeee5ceGUCZcOsTUiE6SU8PdbQcuEtWyr+2KVFx5i9
	1ODyvRogik3v5yAScSnn2+MVZYvZd3jyEpHE9JstAgUGlztTSAyd9MORDHl00F3gz+RhKkmAfuq
	1AWxZp/pdTm5uzIKm07aaHRPjKADGCrqUaKJy6B43aHGm4txL30erBw3oUBjhvrVG63oTpchRq0
	F6iaxcJR1v4cyyDqOyGsqA9ONd924FKwokLtNxQ27t2jeUpCUxJjRhySx5+lLI0WXd62+nA+kV5
	2UYfq8ztOwD1JcWiDGwv4beVn5Zc4DI3k0hzUDKwUM0YE0DEfxsN4U4cO3NkucfcuTeparzStE6
	xQir63cLf6k8K0K0dnHqY+rXIw==
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1728545eec.28.1797695888624;
        Sat, 19 Dec 2026 07:58:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/13] python3-scikit-build-core: Upgrade 1.2.0 -> 1.2.1
Date: Sat, 19 Dec 2026 07:57:53 -0800
Message-ID: <20261219155757.423015-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134722
Content-Type: text/plain; charset="utf-8"

- Fix overrides with if.cmake-wheel = false.
- File API: ignore non-JSON backups when picking the CMake reply index,
  keep errors from unsupported toolchain queries.
- Wheels are written with lower peak memory (streamed members, RECORD
  hashes computed while writing).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...t-build-core_1.2.0.bb => python3-scikit-build-core_1.2.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-scikit-build-core_1.2.0.bb => python3-scikit-build-core_1.2.1.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb b/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.1.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb
rename to meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.1.bb
index 04bb40fbc7..a6f1127a1c 100644
--- a/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.1.bb
@@ -11,6 +11,6 @@ SRC_URI += " \
 	file://0001-Find-cmake-from-PATH-instead-of-CMAKE_BIN_DIR.patch \
 	file://0001-src-scikit_build_core-Don-t-use-module.patch \
 "
-SRC_URI[sha256sum] = "03ee1bc2e82c238fa175a805444f9d1587e0e36fd55243b14486c970d8601826"
+SRC_URI[sha256sum] = "551b512ec95dcaf83d9b7cbdbf75f3c48a32f957a0c276a278acbe026c1639d3"
 
 BBCLASSEXTEND = "native nativesdk"
