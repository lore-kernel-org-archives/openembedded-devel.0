Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12340.1798908062846127288
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R5TVG3Zb;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso21105754eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908062; x=1799512862; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0WcRrrYNG8+slcerRzx2NZtfQ/JsufhaPSLGStNJESA=;
        b=R5TVG3ZbZdwyfBveKvpP2j/VdPs33RVCGafjndNaIK8C2wWWQg+1dzssDtTU27BTGu
         FSZdcF6D4P+MrSYMp9zru43FDsMBDet9mq/vGd9eT1FiJvTjqUDo8dNwRhx6I4aR5Qv3
         WqtHdgJ4GJQKnn64JslimN+G28qS4U9qfCylXclhJZTkn7DLzgzGcmnuLsx2y6sh8I4E
         mIyZB5/ZuIBiQI/YsPPIS93aogx3YaYPkc01DLiQduvHX0Pu5Jo7EVxBuWNRjxDcqG/R
         Gn9hTI/OhMHh4XHxK5UAbEeaJgx/Bx7v3OKugutKBfeEWsxwFKx0TgNO/sN+g2rNjAXR
         TpDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908062; x=1799512862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0WcRrrYNG8+slcerRzx2NZtfQ/JsufhaPSLGStNJESA=;
        b=xYUEU6HWRdxghljjwdVb9QEc2o7JvQO2a20o/rNCCBbj+q8FfCUM7UBYTh7Fzbs0wJ
         nUJ7VscbyE9ysgjYTZS7YVPYh46Sn3O8tX+m/OcwhcAxYtyDwoYGw2VoPqLHKPWPPOmh
         bnngbKZnCczMfrLi+d1eIceXDJiilVdWl279y8G7+TpFhlnMSM2G971o+2ODSvdtBSMW
         ey6dHf8Ua68gxzRxacf84cLJOZpdaIG6OO7G1fhhjXHyCYwMYZICVN2F6Qr0HnMXXAnP
         CMenLUICQm6z86tsVbXBesNAYyETtgkSpEaNl6gck/v3h1IJctf+4mcC/YO8hvoiI9od
         D31Q==
X-Gm-Message-State: AB4q+uFLkXkL112foFEgaoCz1rC4aRmr8Xu49BtMCfSct7NZPKeOb/eH
	8WYV00RsDNcpvhlTFv7ZLWL6swMRFbCE5zjO2WZ8GbPJlsYJ9Ax4B86aNdpNECr5MCk=
X-Gm-Gg: AZFdTZfCUhBv8ZP8S73FKpei30Zb/qJHvrxyxpImTYZq41cJhTYg+8o7w2o/2xWSkSo
	pteRCIXff5pZXdsO4EgUb3c/jVCKBKFQZi2wyeHOCmeWoSbLaF5QkK9Ylp+8SAjmFh0aiHRk6CG
	zMF+kVIOVPUrOFwZeLiqKG9RICPAoCyKFJ3FhYAcr+KrNO7Yp232EHvwm5QGA1C8kSO50er+IOL
	ET5mupP3J2EFcFZ/vMIf6dP7XWIhABdxxJYgbOH4nJlJrWz7w8j6dHQzgL89yIEQa7jbA4p2SpJ
	n2rPfoFNldN1fR8OR1CN+BcOth7Dj8S8sIpcolEvqouBbP9Ttw1D7oFpnPfSLbo9BWX/nc+rP9V
	T1T+6Q1lwl+zzNnJGg1Gzxcn0gYHHD/0qZNmCoXnfz3utoRoABO/dHpOCWzuwek/AN87/6bKGgm
	uILQ0D9yXe0xzd+3jivRcFiCmSSR2Urmb5X50BQ6/MziiEHeQ+Q6cKq+khsEFtzYf4Zq8NkthU1
	EL/f7xMtWrXDqWFAwtID4/DiP9dt76i8kY37nA37QLlg4dPedhgMa78g1G6OlLvrDN9Bz1ftdjt
	hsyN1p/CxRNjsIdscOwCWsMLG60dxLz7nJ5G6v+HQVRAxvW3AOR4+qeRIMDxdhUaN48L/DT3njt
	ERT1jzEVH4I7CKA748WlSLidHMDrqwurMZFdd9Vlpt24PNNG056gw1lAXihrQFRRuqPT4zv9ibf
	Z0Sgu7mpEQ4SqJr2ibgcDB+oPveq6/RD1LnJ8ZXSh1zHth86jF3SOkpQL4BNL01X+TKNNT02mYe
	VvPvS/p3f9mG/eWvwGmLMzDgq2hmhsUdOMw+p4FP9v8bnyjk0kOeHPWA2jM8dROsYmB3LvT2Wh2
	+5c13tZ7/emvENTca4SrdtiI3k9ykQ2D8zvEwjQ/ON1UPJ6U
X-Received: by 2002:a05:701a:cbd6:10b0:16c:3408:760b with SMTP id a92af1059eb24-1de410ab049mr13972335c88.32.1798908062024;
        Sat, 02 Jan 2027 08:41:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.41.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/5] python3-fastnumbers: Upgrade 5.2.0 -> 5.3.1
Date: Sat,  2 Jan 2027 08:40:55 -0800
Message-ID: <20270102164058.3684578-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
References: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135272
Content-Type: text/plain; charset="utf-8"

- Can run without the GIL on free-threaded CPython.
- New options: allow_unicode_chars, overflow, underflow and
  apply_sign_on_replace.
- The try_* functions use __int__ and __float__ of user-defined objects.
- try_real(coerce=True) and try_forceint return an integer for huge
  numbers and zero for tiny ones, instead of overflowing first.
- Reject a 0b, 0o or 0x prefix combined with an underscore in base 10,
  int("0b1_0") returned 10.
- Fix reference leaks and NULL items with map=list.
- Needs Python 3.10 and C++20.

License-Update: copyright years updated
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-fastnumbers_5.2.0.bb => python3-fastnumbers_5.3.1.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-fastnumbers_5.2.0.bb => python3-fastnumbers_5.3.1.bb} (73%)

diff --git a/meta-python/recipes-devtools/python/python3-fastnumbers_5.2.0.bb b/meta-python/recipes-devtools/python/python3-fastnumbers_5.3.1.bb
similarity index 73%
rename from meta-python/recipes-devtools/python/python3-fastnumbers_5.2.0.bb
rename to meta-python/recipes-devtools/python/python3-fastnumbers_5.3.1.bb
index d067e44938..a915d637bf 100644
--- a/meta-python/recipes-devtools/python/python3-fastnumbers_5.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastnumbers_5.3.1.bb
@@ -1,11 +1,11 @@
 SUMMARY = "Super-fast and clean conversions to numbers."
 SECTION = "devel/python"
 LICENSE = "MIT"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=d32431d1b650010945da4e078011c8fa"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=8e9d9b514e28767edbfab2c472f69f31"
 
 
 SRC_URI += "file://0001-parser-avoid-undefined-double-to-long-conversion-in-.patch"
-SRC_URI[sha256sum] = "07266a2fca9e08eeb5a6c70be4c8db3637db9b930ea5198facbbb9b0b31d4d03"
+SRC_URI[sha256sum] = "9685565bb0662cfe7b02254eb11da661cf7df68a12c69583a643821cb8bdf902"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
