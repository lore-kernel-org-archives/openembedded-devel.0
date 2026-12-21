Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51243.1797864967799324238
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=b7OLZ+//;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5589562c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864967; x=1798469767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cZxNYsBs3AAzR1yZFCpuYqVArrq2RC0I1mIk8jnaAu4=;
        b=b7OLZ+//mw7JwbrGxaba+o4hTO2979Y8qkvvtp/oENjd6JVGTJ3p4opfQETXWzMqll
         +RhZM37tO+qjVUzrwxHriq3Vw0lPysYCqRY6HvOJNsKW9jEcRud7KEXcbCDzSvJS1hSQ
         F0kUjB2CVx6uK1kHVIciTyIQUAVzSzyVnLOIuhBKjjXgk644LYTiWAIohnhZs3f6hhhA
         TaDbBKZeIN5ydMf0u9bozViLFNEZDaE7LtiJHKLXtugY+8rGLkc4ILK6wYLb6r7Ma2cA
         DqzfZRGu8kJESKDFWIL86G/oiz/aSXkX8IvIeAH0JU0UuoJj0dJVgZRh/X+fNwXn62Us
         +Wfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864967; x=1798469767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cZxNYsBs3AAzR1yZFCpuYqVArrq2RC0I1mIk8jnaAu4=;
        b=KXfxt4elLHWpHcFFHG3tixMtS0xZ+AcmV1w1L8JpThUWNZ19f/3ZNsvS0CTPt6S008
         Oug7ZhZhzArU9OP9SYA8uF6zyc9sqOARtKlVcq5raeXQNR8xiywaP0Wcl6H+C5qZqUtl
         19AeC5Ah6u3D0yTZL/zGSXKRjjHSkmT5yt05VWihY9uremaCuVcJoASpd/xRFLzUGrJN
         vS6Z/g3cdeH88lPrOPPI2zlLNx+QeBwtYrSkwRAfdTc0Nkq0rGANp579HvPFVj1s5b35
         H78L6NIxSTVXNuQKjgxa9UNP0qbZXLgYtf2Y8wU/0sfftnR0iDLoiLuixg5KPj30EkEX
         wi6g==
X-Gm-Message-State: AB4q+uFRw4ZVQyoc5bq3+gNE4MjmxKjTP2oePyA7QaTaRAseKu8l18R5
	A5g56c5AdOZJ5A2weod8QuYMAhlTfbl9k7N+Aqb4/x46sReLK+gdCgm0JwR8Kv75o7tOEQCp
X-Gm-Gg: AZFdTZcwip2NpQFmDlFKcMDe20j/TtQ7uomsGyMa5g6LzuCXxadzlfQs7Q3IMnztY/c
	LOty/GMlegey+NIyeztagVsXRLZLtuXG+fZleud/qZlpA6KP5bqa0BBuGzsIuSrnouIXQZg4pk+
	LaNUpvgifNyJMimis67rwhK7Dc+KelEhjIpYH4Y/XrEMwPjWWLl6YvoG2kMzI2oqGLQFmbGX3zL
	ocgww1uTo2O8m8Y7LxYwrj9wq+m1pWsGj0LZDvQunVBRWYitFQViEkr9zBB9GKgBfBg/ObIV/Mj
	P9wuBArOBMQbZP3L95ePBXUBqOq8/LtNkboxq+2aCNSMv1/13Hmy68tjcpPA/t4JQJbtD/nhsxy
	Kebsr22p/sVt1Z//hWB0oB2w6rxJipeKPo851bXDQ2mSpX7xB8HaPrD2lkShX7uniiahRAW7lMb
	UooDQsN0n2VvSgHQXTMhii+3vtHh8/uESvtyGPrvod38uGMOxJ+Itv1c4n4G84BgBxLeIQ26/GK
	PN94tXMZtq071gcUp+Nn+uX9TuRL3JeRJ0JXk1TmmVpTUkKYTR/mjWPy2f5g5/xj7BRRans0ZPx
	/FVapMcLuO7HKfP8yMI/tRJIuP/R/GxqdJXb0aPaFzOeZLCGsEru1PuUuxLbuRISTMl2JayJ4OZ
	bOssCRQl+/3SAXFV2JBJ5Q47S/6gks8G57z5JfoHhjiBfBDvgbnCgzLWdnbWWgzal/Kk6IMK3QM
	c4SVVvFgtdv45eS1Mf/zYWwpUionh3cbCPEY6ukF+9BwkygF9VPz7X05bFEqBDP52VW6/nQLbTH
	nCMqymdfY2qqOL7Y26li5ZLY2BalZ4V6ni74ivP7J7ym9XNDW/oPBfpLvgCTrWMhrTzPk8oH23z
	QRD9bilZ4GgvogBP3Kc7rqdTNQ==
X-Received: by 2002:a05:7022:b191:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1c14e40a652mr6797135c88.5.1797864966895;
        Mon, 21 Dec 2026 06:56:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm24253124c88.9.2026.12.21.06.56.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH 2/2] libuvc: Upgrade 0.0.9 -> 0.0.10
Date: Mon, 21 Dec 2026 06:56:03 -0800
Message-ID: <20261221145603.4042725-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145603.4042725-1-khem.raj@oss.qualcomm.com>
References: <20261221145603.4042725-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134774
Content-Type: text/plain; charset="utf-8"

Behaviour and API changes:
- Device power mode constants now use the UVC spec values (0 and 1);
  uvc_get_power_mode() masks the read-only flags and is deprecated in
  favour of the new uvc_get_power_mode_bitmap()
- Typed control getters/setters, uvc_get_ctrl_len() and
  uvc_set_power_mode() return UVC_ERROR_IO on short transfers and
  UVC_ERROR_NOT_SUPPORTED when the unit is missing, instead of a byte
  count or a NULL dereference
- CMake 3.21 is now required; new LIBUVC_INSTALL option (default ON)

Fixes and features:
- Cameras with VideoStreaming descriptors after the endpoint, UVC 1.5
  cameras with an encoding unit, "Y8  " GRAY8 GUID alias
- uvc_any2bgr() decodes MJPEG; uvc_frame_t.source is set
- Off-by-four size checks in the frame-based parser, short status
  packet reads, frame buffer and descriptor leaks, streaming after
  reopening a device

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libuvc/{libuvc_0.0.9.bb => libuvc_0.0.10.bb}               | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/libuvc/{libuvc_0.0.9.bb => libuvc_0.0.10.bb} (81%)

diff --git a/meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.9.bb b/meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.10.bb
similarity index 81%
rename from meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.9.bb
rename to meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.10.bb
index ddab31eeb0..1f7617de36 100644
--- a/meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.9.bb
+++ b/meta-multimedia/recipes-multimedia/libuvc/libuvc_0.0.10.bb
@@ -8,7 +8,8 @@ DEPENDS = "libusb"
 
 SRC_URI = "git://github.com/libuvc/libuvc.git;branch=master;protocol=https;tag=v${PV}"
 
-SRCREV = "448d78b9aa4f54172c1ca5b5d1b4a6b9b93f7957"
+SRCREV = "0cdcd62f93e4f37bdce5ebd729cd7fcabc402f24"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 inherit cmake pkgconfig
 
