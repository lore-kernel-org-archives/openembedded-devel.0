Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3749.1796409172858282973
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VOw9Dgr8;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1427180c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409172; x=1797013972; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HN/DkjPkFaxELfBaXXXF1YgjYQDNtpw7pGE/4EwNgs=;
        b=VOw9Dgr8sWNxnq9zQy2ZY/lYDwkzaiSf7NB3RehZZt2Ycsnn2wrHfRf99/DbIcxw2u
         ecACML2sWsI2prY19K/eER3HB53ZBPAY3H/mFCbA4nW92m6c98ZUrnY1pIumc/PFTb4I
         6Dhex0HgBDdRTyGBVm7tQUNSdHy21WGjMCdcet3GdxCGDd58TAGZmD4tGMTEtVU4/A5z
         6GpF5JrbKoF9ju14R4ECW7gUPWmJcv1F9Q8tFiestrZBEnm2pDxFzzlh7tZXoIbakgvU
         huQ1r/JsT9TCk4wY+EqmMyZCZcNnwTVKiMrhvlUfCk4r/qFOFSPA+bI4qOp6ERcR7Txz
         MkAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409172; x=1797013972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HN/DkjPkFaxELfBaXXXF1YgjYQDNtpw7pGE/4EwNgs=;
        b=uxsbAxo7iz5vSeSo61Sk0T7PpkTOheb7kD7thb+B6x8AJbaet3HXABZpV8qdjb5Afw
         RDc26PgRJi3qUOq1etmyeu5CSNdBwN4ysXF/7rcvposSn5MP+2fE7pb1w3ksyH6/Dzuq
         4KPXb/2xlpDDw6CPGs31AA8vF7McjqwdzLWYdidw4mwB9joxhnscBZeSISfM1jDFMZjJ
         zQf6pdb1UsuTXnmoQf6yQzzoSCBISv0cGrjiyCwoLsyN48bpKIO+hO6FyfKfaxe2oTtr
         JvpaFxbUelBoYOIDBD2Bh9DlUXoKjlwF15J2mcPA/5GRH9Y70MZWS9DiwXAJfMWnuQsN
         6rNQ==
X-Gm-Message-State: APuU4Z9axKwtKqTsYA0arBTPBt7WEUQXdO/vQQQY883hn8sVisZAPMH7
	VcU0v8gNN9XcpnGEAF3Gm4DLdpLcKEBOOMOVorUVoRjyoNUe62kooTAHc2/ywjjS
X-Gm-Gg: AZFdTZfy+WYlca8wm70TXF0sIniuPmEGTPbWcQy6ZiHPyUGf3MXzfs0j6c0ePst9Fv0
	OfuQJyUkC2fRiASN+4H8FDhVYBWiv+TmcvITIMtBYlsCKlnHWjihRo6qox95ZwRmt5NCHCggXon
	eq0gYbLXJkCnp7Q0HjbEk80XStPnJZrYU5wkWkTXdUZRv0bKZK0+73TwU4NhT76aPmV/h8oM1FE
	aGTElMwcRNNa9uRSolC1n63ccxk8X5/HVLXlcecYenY+kvcAkVEUIKL4S8CTiXUch3J7+wVx/Ye
	D1JysAluTrc0NF8Tb6Ngab22Rek6iqrkQaR/DcW9zq39ELXf9eCG50gOb+0BSkxKgXqb4/Tgf0f
	JsXypCclaUcEWt7qUyISl6cuk/9unGJeA2FnzlFXxxKCKn2Ci/iRz3TbRDddoHTd99jjCssYhUF
	LO6IsPWaMeGxsraM7++D6j81lgYmxRwLDOtfa7ctEBTZSKodsy5l/cLMdeW08ojBFpA3wALFx4B
	kToOzMlWyYO/CiTc/aFQBH2stds9AVNXLK4mnYmZcyKlJtojwIqcDY+NVa5tByy/Xap//xSNC03
	emwqqHGIx6N1NmEE7LH8MhvJrdfrwSGbUVj7NaRdScXf0vbt103L3d9aYah8RJaxgp9QEU3dAoo
	Am8YM0aPfDz+ebZXl7rfT6l9JE+T0UvQT4Fo4f3yU4Rlnxo7DAXCpdOqILH9gwrRRaYeO78pQkQ
	OVlXAmUJ1LUoSmblcn4jBjLJtYgN/8YLg0t8xqTTkXNEOPSz+X80O0E8K/21WGR6jXA4tulWWrd
	BIwha+VSKzXCnryu8dOG/9qBPCIVN59Z33+6P1S6dUR0HCm8y3wHa1mdpXg7WOqIn1CV3QT4Zw5
	OFLq
X-Received: by 2002:a05:701b:2704:b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5d7125d62mr2602111c88.22.1796409171963;
        Fri, 04 Dec 2026 10:32:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/18] python3-engineio: Upgrade 4.15.1 -> 4.15.2
Date: Fri,  4 Dec 2026 10:32:33 -0800
Message-ID: <20261204183246.546189-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134071
Content-Type: text/plain; charset="utf-8"

Fixes an indentation error; no other changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-engineio_4.15.1.bb => python3-engineio_4.15.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-engineio_4.15.1.bb => python3-engineio_4.15.2.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-engineio_4.15.1.bb b/meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-engineio_4.15.1.bb
rename to meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb
index bed536229c..e65f4764ea 100644
--- a/meta-python/recipes-devtools/python/python3-engineio_4.15.1.bb
+++ b/meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb
@@ -20,4 +20,4 @@ RDEPENDS:${PN} += " \
 	python3-threading \
 "
 
-SRC_URI[sha256sum] = "1a412e798a90c64fabe7b20798939ae6d4a03f34da8a33d5a21a25a8bbbc3612"
+SRC_URI[sha256sum] = "e0e3e5229cc0caa586a97099c30ee9a547458b4ebae4635f72a6e171c82ab491"
