Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3894.1796409173537066535
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nbWx99BA;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so2556893c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409173; x=1797013973; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2iHgszI5iFnOzNXu2g/5pnW6IVzJpZeDocChMM8KLnE=;
        b=nbWx99BAK/IziPACa469uGiArTEWiZ5CA6/OkQdzXpD2Vm1pprxYtdcZS1jmilzMZZ
         oqlUE95APPaPzNJ7Bs08S8untMDIekQcppRQrWPdDB6LXyjdYhhr1u/FEXLq8ZDOusko
         tiCebtfUaLgYHQ9CzSfZ1Q8MkpZJZQCFFJmjQnJ39MFGZUUT3GmA5qz6Zjab5hEC0zcP
         Ng/AZBEU16n7OPwgEkISIE9yuO7PBcsE9U/imISmij1kfmmMmOjCOKhKFn4bwi7C/fPn
         8M4J8VUuCVbnZpUz80nuNOV9YKmsy3Iua1kJSArfmbtXvNYej30mffT4Os5a4ekBQEyn
         w8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409173; x=1797013973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2iHgszI5iFnOzNXu2g/5pnW6IVzJpZeDocChMM8KLnE=;
        b=NmQ3SJHzx+SdvvenheA9CLUN5qBeIt4RYknkXaQkp1cQvA4LNU7GiLu2pFAvY6ct2P
         qN5j9b8640mbVBdgYv8RkGPZr/48UzNTwW+JQyXD3V8jFEpq9I62LHTUhtR3/kE3NIzn
         L32UAMOr7+h5l9dEZGb+5DecFnNHPgZwKVc+CKNhP4IxPU+HyPGkIx/ua9SU2RamxciP
         lxWRjK/rkplo/twlLIvBoYEF+mFZm2Am13simcpOwXUBogxqMJGQinD+k38qPwfpm967
         te5tXDUaHmlhTWRTWAXype20v7aNWGIH8K2pnwQUcO9fJUdQXZohYxxm44WwmnuawKDP
         hGcQ==
X-Gm-Message-State: APuU4Z+xKU2DgHkdlf4JIDfABnr16o3EZK+n2a2c7YJ8RJij3yTpFJ6p
	lu+6PoDBD/Bq+/UEwwSglK6wZjoIxdb3pkMQNSMyj9I36+NvOf1ZKbopPhHkxxJ0
X-Gm-Gg: AZFdTZf1lCcBnPGWQ0lEflV9vvc32NQ/IGfBFpJqkbuAViGdpE332UN1TnnLJ1P6mw5
	6ikt0MAWV6+CadxgKeKoFjOX5Amuw2vN8QTiCJqE3Jen06ng4HmpBf3j3YW+RUE+Tcggpju/P8E
	sy4/cbk1b1QfE3g5DW0D1pSQM0Uzww2iVI3tIYbOcWbbrWrLMRh+3kLTrku2UAlOoNxUdzks8Tb
	jJpy5Euzsr6jS9Np7JhFgkpeZlIRnBNomEQ8A1po8/90eo9cL7cYQ9TygoSZg6s5sCp3AxaF59O
	QB0sWP9V+gd7j9xMSAgYgRb0iU0s+XKqyY/sOJ0QpyMfKaIt4eZxqpbbQCOnuezlsyxbjRgZtUE
	hyoWlput1km/ULFg58Z2QMzlW4T/YKknTAxJXG/u+xkSiPqeiw1hhsWEjJ611htDorclCKI3CnO
	WJ71eiEDQf7ZCMnFiW/9Oa+sdlmKaBd7k4YlQdiftL51BygJppf+j77VCd++ZWfXbZfHN/AgE2Z
	EX7BWJU2Rgh0OROZT2u2KpuUixNs8FbLoovSkgF5TTlypW5hpEJRPb50U8Lzee6iN2Ti5nXI3ko
	gOzGlnMbzcvuNxe1m6UyzDpDLZSpnFb/3SBa5bM9Sw00iT1qml4k66KKboNdJUFgeUutJcU5ipP
	wxB04QTTjyJZOu0lX/cegpk25zmiZ3RkvS55PqREyl1jzh08TdodGhAG54/k3dgS8hKV9NGKRAA
	V3TTRPTFjLHAH4mI4A8UdFlV4RsM0NO/aYCGC8wTFNOs3rMy+ojnUfkauG3v+Rdxjoo+4SW4kSb
	XI6iSz3H/+Y5baBhE3VnE6nCsTiVTdTQhi73rC/ywDfNat2teFtlAtwoIr34Ps0qxXXRSalFxeX
	4pRt
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr2760041c88.0.1796409172839;
        Fri, 04 Dec 2026 10:32:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/18] python3-faker: Upgrade 40.63.0 -> 40.69.0
Date: Fri,  4 Dec 2026 10:32:34 -0800
Message-ID: <20261204183246.546189-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134072
Content-Type: text/plain; charset="utf-8"

Reseed the shared Random in forked child processes. Locale fixes:
valid ko_KR resident registration numbers, es_ES ISBNs, nl_NL VAT IDs,
zh_CN credit card owner names, and real dates in cs_CZ and sk_SK birth
numbers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-faker_40.63.0.bb => python3-faker_40.69.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-faker_40.63.0.bb => python3-faker_40.69.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-faker_40.63.0.bb b/meta-python/recipes-devtools/python/python3-faker_40.69.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-faker_40.63.0.bb
rename to meta-python/recipes-devtools/python/python3-faker_40.69.0.bb
index b1d283a42d..1cf24708ea 100644
--- a/meta-python/recipes-devtools/python/python3-faker_40.63.0.bb
+++ b/meta-python/recipes-devtools/python/python3-faker_40.69.0.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/joke2k/faker"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=53360c4126f7d03b63cb79b0dab9e9e1"
 
-SRC_URI[sha256sum] = "6c5a09bfb17b3a5fa29f349a2ea86ec5af959df95ec71adc831268adfccc9d62"
+SRC_URI[sha256sum] = "1ccba55ab7fcdd47cff18d9e6454130e700b3785c2d4723d66c8180e4883665e"
 
 inherit pypi setuptools3 ptest-python-pytest
 
