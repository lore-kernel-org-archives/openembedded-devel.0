Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.492.1796519033410371888
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sFbj0aP6;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3128991eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519033; x=1797123833; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0+k1Ewt+SF3ATZGaTy4WhPbvVGApoMFqYuj9XdpZIk=;
        b=sFbj0aP6zIgqdomNnTSYlH0zatapQD+UsWMdQwUjRRVA9vESrJ1IXiB4f+K9TThfqq
         9D2id3oitMoLEq7bQeOco24G15VM9FJAMy0tyV9PwwQGDBt2JJ0U4AkVPlsJ2kJhyHxj
         Rx5OPF/h2WWc/kramEMXOU0cZ0Gr9C2FQOry2lFPJuNmAefGixIq4RZ/tpd55VBPXX/l
         0UQ3w0XFfd1OabhEEn9yG+mVmi3iIL17IPsCZum13/Z/N4IRUIQ+IzR7KavWAMDDSVh6
         F5PEp/1yxsoxPg8FHc8PFTK29YWeBkbe7EEIFvk6KT6YfKXzfIl43cd5j9IFSkXRBkgu
         IJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519033; x=1797123833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0+k1Ewt+SF3ATZGaTy4WhPbvVGApoMFqYuj9XdpZIk=;
        b=I17gIMI6do5jyiDeWYhwJ6M++eUXRYhKp7tDDKmfQq1LnPfJeL+9wdacZojHARCjkE
         kTzXo0CJOT8EVbteJKZqqJgLTjU2cwp+5VSBKuoL283bZfjGNbiL4NRviAVNFL3gYk4q
         qtAJGo0Pr0iuSGZsKn3sBR9NFJ7o0KT2ZteBmFsbP9vZtcmUqa3K/nUcu5KZEyz2egBH
         O72xLVFmcFq6jveNPz74sVneGbgc3gcNXuXVvkzyjTsYwxE3VBAP8klt/ts4RWA9Jf5C
         KvdMIZaKtknWldsLBya/PqNU+d9mmXsNYakACnX+eEL3tJPtw1ZYQCrkiTbB0/eOgGRM
         wUKw==
X-Gm-Message-State: APuU4Z9bcnB7YNwZ4lD+rfssHQEaflICHF3Tc6YjShkEsTi6Q16V34hx
	LysDwb4fvBf/TFMGUoHo6irvtrZD3KkIjqZaYe3429lJl57fqDFYd9BADnsBTT+h42t/Wg==
X-Gm-Gg: AZFdTZfLXd/ogY8gnQX82y4hHCZt3j7TCTIi2gXSc5CNMqJd/rwgNvYodjvNe/hCp3c
	ZJ/EGNf4GfP8Lgbw0aaykRb7s30QRWPdoOsRX12AOAng1DMjTVxg9NzyrKyCHR0siyvNUx4wnBD
	r+yVcsyuKtNaLYTgUVmeABAd7xpyYPSWiOyHaMRX7/oSsiFJY3vrNRDZyFBj71Gn32SJOTltx02
	RxJXyFoeb04xI6rlBNRrRFs/aA1k47eDgIzZ6gkKYCsCx8dD11h6m3CtjIForyZcpjChsBMgoUm
	0svSBgghhTGHP5Ex/oY9ydvt1hegkZlvkPQYG+KG9IajR384UGndLMdL2+nxwbfLRqoCzTug3sZ
	NDb9sSQGpxdNDcdJmCTe6ua09Me8uOtWZ1az8wuO9UsZkT9mC/r1qjinUJdUqxJ3x1rjKCFSS/p
	pkPY7GKfo+RmqM/xp/UNLtZnIBttz2Bl8pz3d0m0rpuFNDfdFQY35a3IzA65W1EcPs1ez8xbllY
	8eVAu2GIjqp9ibJHt4JFR/XRv9mvjnCp9LIwgBWhQBGXYn1kUjRycjVNx+ezsk5y/1YUs6888wD
	fI16L++LxpSB56kVTNhsIo1N1oaNugc2rcwczk7PFxO4DRBIVPYmI0tc57vxvcrpnxKkDFYUA1v
	/L3NMVZ+lylMeerkefhjlJJswPJKEmk41/vSmhCVumMT7t1yocA6IIcqcgsbDMKGVmGC2CpChid
	f5SRmTQiK7RzXmY8bd4UustNDM8RjPfXOSCTXTy+YZKgkv4/HLwP5hQOmRnxvBlh6wCbmhGykFm
	lhNl8tCJUJFfwTV3l2nV6GDN3ikISO+srmJ6XlJiFyCvFtJOBXf4gBk9CF9nHSxR2VTFA3WTKtN
	82OE
X-Received: by 2002:a05:693c:69d8:b0:387:435c:c223 with SMTP id 5a478bee46e88-3875218f94cmr6120800eec.32.1796519032503;
        Sat, 05 Dec 2026 17:03:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/9] python3-pikepdf: Upgrade 10.18.3 -> 10.18.4
Date: Sat,  5 Dec 2026 17:03:41 -0800
Message-ID: <20261206010345.1254213-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134122
Content-Type: text/plain; charset="utf-8"

- Fix a ValueError reading outline items that have both /Dest and /A;
  /Dest is used and /A ignored with a warning (strict=True raises)
- open_metadata() no longer drops unedited Document Info entries when the
  PDF has no XMP metadata
- TextField.max_length finds inherited /MaxLen and validates it
- PdfImage supports /Separation colour spaces and default /Decode arrays
  for /Separation and /DeviceN images
- Fix a rare crash reading list or mapping items changed concurrently

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.18.3.bb => python3-pikepdf_10.18.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.3.bb => python3-pikepdf_10.18.4.bb} (96%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb
similarity index 96%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb
index 0b83253956..2bed39aabc 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.4.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "c62ffdbbbfe8739272fe1158e9f13c403acb53e468425a479fc925781c11f63a"
+SRC_URI[sha256sum] = "897b3644dc7931f9575fb98489a5f1c225e23be4862d88db95b9f1fc252f985e"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
