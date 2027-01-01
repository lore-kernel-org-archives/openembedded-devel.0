Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2377.1798801785340196171
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 03:09:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V0AOe9tK;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11616719c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801785; x=1799406585; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tl6yCkogvGr5LMy/AtjtbIDZaMMoVt8MhzcVwZoXc1k=;
        b=V0AOe9tK6AQxb96AU6TNFxWDZkx110kcTHe+fmOJ3KdvboBx97yAbOwA0SjPuFs6Ah
         05yk/pVUpQ8LEQyGNZHupT0kULAqRKKDGqBcI2Zk+n7wXHyV4OZSOtiP4WnWKRxZ4hr/
         lRnAjPnwwyd0+vzacc6DW6s+Nl0uraqAu50wrg+W23Z4lBcJUSU03PPPL5UAIa8Bufr3
         O8yicGByU485XX9NggqDDaxzD93c62EWm1EDbjXqzrZ4gq4Tb8NKTUEjJQPlqiFxrFMq
         ocZr6m946rRMUDqJbCqy9Mwsrq/IOSnAQJjBVliP1T1EUqtMOH+3nVEhVYKIN4Di/MrX
         QYRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801785; x=1799406585;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tl6yCkogvGr5LMy/AtjtbIDZaMMoVt8MhzcVwZoXc1k=;
        b=adCgswMY8Zh6b8b9ka67UMiyv7uiJQIiDMsB9UrSYS8I7MmV8Q7OQaJu4pU+Ch1xm4
         wRzAJe1vyDzaOiCKJdnto8042a8NsIRcozCa6dHcGkVhqyQcNr+d7U6ityLtZPUDOpLw
         0eADnWIjF85QNiefa/HUduaeYCjKrTxe58OGnxuvIO5bdqpeRjL2gyKlroZ5Cxy5KsGb
         khIVQJYnWPfKc4gEqEvSlTvZQ7/vjeNPmKetW2LMxidmmANnV/SXTz2QU5UosZyo3o8r
         GCkAE+R4vnShuvQE2FUKMV1WmIKYGEwfNYDcS4LHTntv28nP7/UtHbBGrD15ElPCV59v
         j3qQ==
X-Gm-Message-State: AB4q+uFdW6uoJUE59yZ/Krqhb8Wn7tKZ0ZFPIeEEtw5AHNEN3/8a/DQJ
	yLj+0Y8IJ25I6v8i66ogzzuGdp8+5fIJuPlfTSICQ9bgfBQBNOxj1LbLqItKWAL19MA=
X-Gm-Gg: AZFdTZeBQydLit2rRTaCtBJN7M/xncQt4NaI2K8IKimRTYhQUFb86mWyP7Kj7Xa5doX
	5PWs0jpfqSH2UyLL/BKzrsy88jKbPlyqs/Ys6PyEyv4Tf3ZdPSSfNtKG7rbl8XNoyL13/oQyHdN
	sBU67s8GZaIX0fWs2svmqGlvfrbS8UcKK12KqqthHl0XaDQVabzELtLR+kEVZw1+N2MtQe/68ed
	bY/626YnXDkdv9JWkz3OoFexY40G6tGRPSKtonI3U5Fq8PrRplwpDL9Vb0x2YvNQs3gGsV8thMy
	cQe8tzNtHnbMKavcGH6vqOKvkWnyoNS7dOREWKmZGwYHMLIeQW5Pt3OLuO3Elmdw4KhVYi6du/A
	y9EPVMDQ0OhjGQrNwOeFdCaDFwPh9RQrKBj/cHCSOykPNdcjtiPtTDRPchTG1ERWCaXqeMvCzK7
	LRSsZf0RwaVUyP1ajAeg1aKhKAVhTFLIwFtGf9LUNZZHbbrDN3mhI/0+WcQSkotnO1+zDZ0pjT1
	dnZX07Hzwxer4kRcIfdoPVi0oDd/3j+Bc+T5DIWwNMukVirv+KXGuacgF/yxIgq7YuT4wBVSKZI
	C7HcScdAOdhjYbtebSn7RoaAV9odTiuRs32ow1jxnjQPGTd7luBmEbOjPq0af6Tdh+HgGDC39Q4
	7wmsG5LF1kPsbL9X6e5P/Uv56GwE/PuV17tPtfLfeRYe1y3/OMiX79d8QImmLF6vGtLCU7o+okI
	+69hlIB0zd7XESShnPvSrGdgAQCYdtdrLB6cZOzEMW/38HvfhOgWVTcLJq72WNsS5zwdjqYox3J
	JYHiv7Yk6O2JLaMWPJOb8Plx++ikVErSy/+2ywgLeYSP4nMc5La06HBuDnILBgIXoO5sGu/FJGV
	DqAiUCra6MbSu8/n1J0f4na25w==
X-Received: by 2002:a05:701b:450a:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1e086428ea7mr7475926c88.18.1798801784308;
        Fri, 01 Jan 2027 03:09:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm119148686c88.5.2027.01.01.03.09.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:09:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-webserver][PATCH] hiawatha: Update checksum for the re-rolled 12.5 tarball
Date: Fri,  1 Jan 2027 03:09:42 -0800
Message-ID: <20270101110942.2152001-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 11:09:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135256
Content-Type: text/plain; charset="utf-8"

Upstream replaced hiawatha-12.5.tar.gz again on 2026-12-29, so fetching
it from there fails the checksum. The only change is in src/http.c: the
search for the end of the request URI now also stops at a newline.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb b/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
index 66fb9c8225..b849d9c1d9 100644
--- a/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
+++ b/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
@@ -12,7 +12,7 @@ SRC_URI = "https://hiawatha.leisink.net/files/download/hiawatha-${PV}.tar.gz \
            file://hiawatha.service \
           "
 
-SRC_URI[sha256sum] = "4535e5591c4da4284cf787f094f8126a0b4e6b01e1182ff0c8c0a50f42ee837f"
+SRC_URI[sha256sum] = "33d0cf667dcb5157616f9fc6a8d5c60fc94db062ac75ff822eb18a13644dcd7d"
 UPSTREAM_CHECK_URI = "https://hiawatha.leisink.net/files/download/"
 UPSTREAM_CHECK_REGEX = "hiawatha-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
