Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12580.1796634900745866820
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lJX5QDeI;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5377842eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634900; x=1797239700; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QjS/z4Z7KH6dfKjMsh2OfyDiztg5HZ+TF3G+dVYJ3o=;
        b=lJX5QDeIoOQaq7+Jl4/9j0NCVHqEoPUDHKk2gm7gwr38RQfExm4kDxYt64uEyvz8OR
         5O2W17l9aDoC3b34UPV8mWQJQCDpw2wS/RUyoPalDMR/yzFV+RLcKV2kJ6RAnwBsUJex
         Xv9JN/0up7UrHFU87BUjl8mfEecT5Egy9/d9X3yZ2ePQ8Dfrzi9aJIlrBBwA1uy3KRYg
         w1qmRkVtNxYO06UzmTiooCdG7bT4kqRctqDL53z/ZIPJoZHXCSUyJTWPR/9BQD03RuBZ
         flS2cgQIUosS3yS5Z8zubBwYP/is+TToMvDdteOvrJFlbBk75NWLm3/NRvyo5lbbv718
         9WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634900; x=1797239700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QjS/z4Z7KH6dfKjMsh2OfyDiztg5HZ+TF3G+dVYJ3o=;
        b=czsfUN/GI2CxSWGYlFN0N9c/OvL29UDzpfv21EY4iyiZLxP+vA6HZTFt7f4hJcb9iN
         bm9UAA1pTaXU4wmzfGNUBlHCzPUdcOwmh820edeDRZYaRZsloWh8GEg2gMVZh74Uf8SE
         uU5WOrtMSYT5tHDDnj1EOCXZiIGCB4gJbyToOFc6OuP6LwOaTup4moYTGv+w/qulAoyH
         /3x3ciclPKWAc/aJX6WuKTroHFJSIM9OKRy2XCS5GcMWl5LnQKassuB1XwTW/rjO8PUd
         vc0OZHxfl+ac0Adkt+91PTzMb+crs/cag25JRpQw/Na89tLx0I4XaxiDlL1tM8aRaFMG
         KS6g==
X-Gm-Message-State: AB4q+uHZ0QbwvNW1PN2DQZ/M9lGZUeMoBZoRyUtEM0kfL74nVdXRTssq
	HZ5OZ7leHaPKgPp+QFfEoZbkOjvoYs3hANK001F6fVnc0Ox2bp15C9JW6Tk2v/On+h0=
X-Gm-Gg: AZFdTZcDKU2fFzW6MvZlKfN7E/Chp6Mg+GtQUiYgUL/sxQ71BolqizST4mgG3Vhex1z
	QRz/0LEfJ6wQquuop24gkP/eIRr1VQz/MpnIWaRg5cj80QGK8ItOfc3s65TpXq5sDc6OtZwRUDS
	uomQLI9KYeOElAsXlWZWDvcdFCyqFWxXxBTnIMREkIaWQCaMWe5wflVHvoQjs8jQeOoopD1CLo7
	dLVqMThYvs+plbjPcCg0QFCDVP7nEddpdiG12MTwIWmZfNfBVPMWa+zolZ9UzX5X/LZBE4D884x
	oRRV3CzFp303nxn0uvTXMzcuhoH3FNLMkXVZNdmvN9h9tRAzW8emrOjj7I+WB8zN3GCdlY7vGNA
	R00HSvUZgXTKjp0ouDcDTfXzH4Qah6jbhZpInv9j+abD5WGCus6TBLkGw7cCEh3gYCN8HAgN5XS
	wgYIkhJLijdC+17lYLaz4iP6WxkdLtuen1gjHIT1uEjjPji2OnKulCuTb2rKvu99eFiCLZjd1Wa
	zed1FfEXCNtXNsNCv9zEim/2TuN4TLrzbn0Q3yQEp1Wqd5LPWfxlF6wV0uq5cK1c2BcaG7Bd7rH
	cs9j1jg6uWubtGbLsWWndWepBmJEx9s6mZbHVt+JVN13FyuZ2Vf0lmf7edd0HuuIyQQtQtMk2We
	kZ3XNbahkcXoIJV9cfeS6SSFqiM8O05u0MTom1mK+1B6Kgqs37pVyHoul2a+wqVsgZzkckuUuJe
	soOjyGkgPVZzpqYvEJ/UV5cds9Ybdlm+eVbhp1G4gsQzZNqtgysuyieVNQcNtQd732Do7RJ7s36
	CE2lZ6nh2+xNhkoe15lEJxFcWl2PeYFAz8q0u2802vD5pflnIslTo3EQ23QC4eg0rikFGZnLW/r
	ESir/FvFxVfjS77F4BofNDXEjQ==
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr11109659eec.14.1796634900144;
        Mon, 07 Dec 2026 01:15:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 6/8] python3-termcolor: Upgrade 3.3.0 -> 3.4.0
Date: Mon,  7 Dec 2026 01:14:51 -0800
Message-ID: <20261207091453.3768259-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134189
Content-Type: text/plain; charset="utf-8"

- colour and attribute codes are available as strings and functions
  (e.g. f"{green}{bold}text{reset}", green(bold(...)))
- RGB colours are validated as 3-tuples of 0-255
- Python 3.10 support dropped, Python 3.16 added; lazy imports on 3.15+

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-termcolor_3.3.0.bb => python3-termcolor_3.4.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-termcolor_3.3.0.bb => python3-termcolor_3.4.0.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-termcolor_3.3.0.bb b/meta-python/recipes-devtools/python/python3-termcolor_3.4.0.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-termcolor_3.3.0.bb
rename to meta-python/recipes-devtools/python/python3-termcolor_3.4.0.bb
index 2d0f4bf630..5a7edb2193 100644
--- a/meta-python/recipes-devtools/python/python3-termcolor_3.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-termcolor_3.4.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING.txt;md5=e5f5f7c9b280511f124dba5dda3d180e"
 
 inherit pypi python_hatchling
 
-SRC_URI[sha256sum] = "348871ca648ec6a9a983a13ab626c0acce02f515b9e1983332b17af7979521c5"
+SRC_URI[sha256sum] = "06089fbd67abe6b4b3547771a2119880ddec0da03b2649c4462d2b9a94b05af5"
 
 DEPENDS += " \
 	python3-toml-native \
