Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4825.1798097490222358741
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tWpTFJ44;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1581419c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097490; x=1798702290; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mRrSjjbbeXrTYfYaSRGXraOGySnox5GiXrV1tjq3fHU=;
        b=tWpTFJ44PoZZEq6aaXjM54S0fH69IDx24KrPDn1E3UNna4dQ9SCr3oDJ0aR6tfEOCY
         JzT3M06LO1vz0ocsIVHs7A0Qxf1k5Y9y6bLZjDTMAiX9GEPPMnMdWcePGr5wv7hoc+6N
         8ssCZv4vHGVmlW2HT1SC12KRD9OAhkFU87ntb/KWx/PgUEujcPe83lrazwARbm2M2H5a
         wGmxdTsKFCAx/EW5JliI6FPHk8MnSgXpxERtFTBAV/cPfC2e5crnzmtowPqGOakjGZ9A
         WHEfTgLMg15Tr02//op+nWtM6XTM9hTzthpH7C6xSxVUH6UA7KW5Ls6fOnxrZhx973am
         Zt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097490; x=1798702290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mRrSjjbbeXrTYfYaSRGXraOGySnox5GiXrV1tjq3fHU=;
        b=prNu4Yokc868mc/8UUz1U+rfJpga4iIqDgClAaXNfyNFtlsPnjnIeBE7QIEl88ytNe
         nQ6p0vwW8LpdwBkvEPbbC0a0vEV/O5UvzZ0wQK3PBgWBXOPgO+4XcDuiOIOVBeq4L9Mv
         H+d3SBkQvEKFt7lxRfFXIqJpv5zjJR/9TleDjgqjFOa5kG+57QInvMxN5MU742n7Byk7
         o+wmyQ3XG86sh0JrqRfTfRNgSYPqjGKNeB+is33RxAr0tObVpdOjZ93vJnWCdXm+uNpP
         3+W605xI4fbonuL4mMVQYAYX59b4vMVsF7xutLcjybynthvEXD356D+KiAibT85KjfZX
         YCDg==
X-Gm-Message-State: AB4q+uGEbhf5zvROU/t3QQ0Gi6thG5dGvbBDkiwYepL2x75yY3XT0QF8
	C+9Z52rbV6XbYIBUr8Y7iSqF7DczT6f34Y5jZKs673usZHfGKZVDUhYaF8w5rR1vtWsZlQ89
X-Gm-Gg: AZFdTZfY2i5cs2D2+V+DAIf4T2H/zRpJj8rbNrWYKEgEwM6suJP9fNKMDLlce/ocMBO
	T5SI3AhTxz5nIO52d8eHMC/zumGf83uzdzXk3Zp2Gn2u7ZWDlmGZM1X/vpbSwc5InYUYVR4HQk1
	Y0mSOKHQW/xa3pK7tV2jTfBaUP1kFR4YiSBystXICus3k0yZ24wtNCu+5JMqneBJJrNWc+0uyjH
	FyNRepr8wE03Snzr4GGMSN5BsSM+xEIaD3r4ZsnHeHgRWZ03L2W/DhabgLdpFf/nuibrVeURz9o
	3k3FZmLPom6IYN1z3PVCGm3B01LudEKyPljwJH2mc/toVZmrxAlpeD7Kvwmr76ehMn/CIBSENTB
	exoUSrQ4+Ds0zSpZtH5U6WG1N7KOPBK/NdR8fTpFJs/E2WMpSlptZnQ2JlqXqJGLwE1203MGrWO
	QTU3HZHUsx7ICGIpFT6TPL2PcR6O5OmwCIqR5EF73qzQ8XKtTvlzYug+j39cRK9ALjcsB61/KfU
	64fm5BM4tQ3zd+ic4bn8UCKU1QUHtyJhVOQ1PMHqlojSFdtMW42i31buLhZfIi+9pjjUL2kSFuw
	/WpyRlktd1/TapSFddxgiAyR+2hK1y+aIhXteJVq3mJsmymLVuZO5YFVvO3uvcOqUqAqE8O05VQ
	E2A8OEfEHJ8sy1G8yf3SzMOGQCTe/uaKM3r341b9Qd1ypj7FwcHqRXDfakgvIHea+NBXxl/UZqI
	6zBuoNj+wB3cee4XblDZCCK+6F9Uhi869WUMWekzZHUF/9TBmyiVuZgSGn7FEQQf8rpQFi7gA4n
	W+XQAo3Edg75+bQyHouDY6H7GimUQ5HhuKJMj2v1mQRD2YZnLRkjfNETMP0LYec56rOTxF2ZAqu
	CMgBnG3fTwdCOKYim/XGSPavlw==
X-Received: by 2002:a05:701b:450c:20b0:1b7:79d2:99d9 with SMTP id a92af1059eb24-1c9b818888fmr7751210c88.18.1798097489570;
        Wed, 23 Dec 2026 23:31:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm47076871c88.14.2026.12.23.23.31.27
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 2/4] wireshark: upgrade 4.6.10 -> 4.6.11
Date: Wed, 23 Dec 2026 23:31:20 -0800
Message-ID: <20261224073122.706847-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134992
Content-Type: text/plain; charset="utf-8"

Security fix release: fixes 17 vulnerabilities (wnpa-sec-2026-150 to
wnpa-sec-2026-166, CVE-2026-152830..CVE-2026-152845 and
CVE-2026-153957):
- crashes, infinite loops and memory leaks in many protocol dissectors
  (XMPP, TCPCL, ESP, SPDY, IMF, SMPP, ...)
- memory exhaustion in the TTL file parser
- code execution through the Export Objects dialog "Preview" feature
- NTLM credential leak in the Capture File Properties dialog on Windows

No new protocols or features.

Release notes:
https://www.wireshark.org/docs/relnotes/wireshark-4.6.11.html

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb} (98%)

diff --git a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb b/meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
similarity index 98%
rename from meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
rename to meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
index 5dd610a45d..8ddc4eee1e 100644
--- a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
+++ b/meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
@@ -31,7 +31,7 @@ SRC_URI:append:class-native = " file://0001-don-t-look-for-iconv.h-for-native-bu
 
 UPSTREAM_CHECK_URI = "https://1.as.dl.wireshark.org/src/all-versions"
 
-SRC_URI[sha256sum] = "268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd"
+SRC_URI[sha256sum] = "e6a0bc60dea54c49454b2b9eba3098410f5a36885660a93a6eecbc9296223cca"
 
 PE = "1"
 
