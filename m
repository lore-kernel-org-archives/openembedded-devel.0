Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8639.1798599028223562739
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=k9pWKAfJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so13119226eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599027; x=1799203827; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7qUSDTQ7uYA5uk8GQYaVJ9GlgqSqfWubFQ/ij9x4sY=;
        b=k9pWKAfJBtEuftTn7w98YOiYFyJLoCC6638JC2IckinOdXh54H34EA+WQRJvwHrSBB
         Ms+i4cX2Z9ETqkmwqL5RWyuO1SYb2L2fCQPPRIzhDpNT7auPfTo0QnYEw0KHw3coLQ2m
         +6DPdJsTty+6Dvez27qvYaBZz0oyOhpJ1k0F6C3NB4ceA8+QWvM3AFoszcZ1v8/+SMmQ
         hu9AdRy4HOAFWLhJSUd9jctfDlNUxnyqdsgSLRHxiyz0ac46QT734lvnKEZbnW2QLU87
         3K8IASDRtE9W+EWFLJ6pbS2wy8FI2Y+EwDi6hllWv2hfjmOo4njfAF+etzmXvPcBjvtO
         YuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599027; x=1799203827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/7qUSDTQ7uYA5uk8GQYaVJ9GlgqSqfWubFQ/ij9x4sY=;
        b=Y1YbKKK39jD4dGTRlNgkKP0oFvmcnef7YOFG47ZjFP71qwsrrGPTwjEO2rxL4/J3AK
         /oYRX0biP5VU/AePe/i11sC7pXKZa0rJ4I/6lGMFtZgNZ7q7r4oBbEzsMdft/AA7AVkn
         25Zk22ni495cBc8Ao8P1JS4jSjTVRXx5o5NKhgTu0Vhm3qJpZ9dCZ9YaURFN87hcShar
         juQS2+HBFucR7xiNRelEuViif23K2bD3xOxOtoBJMqm19HcjZEj/hpa0B7zFL2CkA6nj
         pvzWIxyj9RjZqY9X9KY6A7ViXf73jzakj6zEt18cB8/pPTFmdWvc2bbSzTwL3RcgV2ad
         YxPA==
X-Gm-Message-State: AB4q+uGUS7bWibYdgz6Lek+/snUrgb+TAockFbqCzacwjJ0Oa/wUAo8F
	ysG6GiasJMw58Uy2y5zvnt9y9ZoMaLWxvT66CkKyb4Kd022bkMEZlDTtCVP/At5jn1A=
X-Gm-Gg: AZFdTZePH4yJh/swZXU/0C9Gfwuy+Fr2K6mqH+0EcQP9XEGkzLzEuYn+gkSodmHQGIh
	NE6PtxL+qLZ0lx1cKMaS269J1pHuE7b9wQLjOSc7zXhGu54yQeIVb8wr5HWb6bn8agRxJVlxDp6
	9CuXxpA2MyAXUq9ePLkL56bWni/WP8rhugD7Xue5wqBqGwNbDbHOInUI3fQSsU3K0cMSKLD4Bdj
	6OWAJp2bFVTtTgKDlX1MOc34uPGwUezEono/BAiIhuOe6ISmL86i6rx9DliQZhcmBBG+C5muf2t
	PQDR1jBlWFBFPZK4vnFeVPyi4hx2SPJVroUCvPv5qdrLr65/t3uROtn2BpfVhFCn8CcHuCxEktd
	9evHKPasKz4dHQddW/EpsopDYYfUvVuUjLmhBkaQKktLItif43CAog6LTvauxrWDDPJgG89OXKE
	o2wefEwNYUK3F4hH6pv/azwDhtSATe8Xa44YJmTc6thnQIgOjZf7LPgEDRyhYDBX9Yhjdfeqds+
	WPBlRTZRAN34kXGyQxpKXs5rvObsGHXCobFS2miLLj/j+x2/nezPCBVQDw3pNe01PV1qv6xGInI
	q7nXTHw2MhVXD/CfKLjapE6Lgh0PuWDhicOjCceiPDp9cO9lXNwJ7ahQTulipTd4He9c6EO2HoW
	Ro7O6DN0XPwTjcgo7BtwfRt1czGwqzdE5kb0UrikcoCOeHg94Dc6ekUNlKumevbeNewZ8Vmpr7L
	YkJt9aJKTPyrsjVGFfNmpwiow+dN8A3frgUTQXqvISIw1kKbbD4lXWenO4Dmb62/z57NLeMFhAU
	fSZg3QD0k8KLRQQp5/ylQnyvFFUPgq1rialFvWb1azmrYznDVi+ks3BDq+R9VYgCakMC4gG5246
	4LxSm643DdlnPOdcQw==
X-Received: by 2002:a05:693c:88c2:20b0:38d:539e:c21b with SMTP id 5a478bee46e88-38d539eca03mr9849327eec.7.1798599027210;
        Tue, 29 Dec 2026 18:50:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm78368277eec.0.2026.12.29.18.50.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-gnome][PATCH] gimp: Depend on openjpeg for the jpeg2000 PACKAGECONFIG
Date: Tue, 29 Dec 2026 18:50:25 -0800
Message-ID: <20261230025025.66713-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135153
Content-Type: text/plain; charset="utf-8"

GIMP 3 reads and writes JPEG 2000 files with OpenJPEG: meson.build looks
for libopenjp2 and does not use jasper at all. The jpeg2000 option still
listed jasper, so configure only succeeded because another dependency
happened to bring openjpeg into the sysroot.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-gnome/recipes-gimp/gimp/gimp_3.2.8.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gimp/gimp/gimp_3.2.8.bb b/meta-gnome/recipes-gimp/gimp/gimp_3.2.8.bb
index abc0583778..1dbb8d7ba5 100644
--- a/meta-gnome/recipes-gimp/gimp/gimp_3.2.8.bb
+++ b/meta-gnome/recipes-gimp/gimp/gimp_3.2.8.bb
@@ -77,7 +77,7 @@ PACKAGECONFIG[ghostscript] = "-Dghostscript=enabled,-Dghostscript=disabled,ghost
 PACKAGECONFIG[gudev] = "-Dgudev=enabled,-Dgudev=disabled,libgudev"
 PACKAGECONFIG[heif] = "-Dheif=enabled,-Dheif=disabled,libheif"
 PACKAGECONFIG[javascript] = "-Djavascript=enabled,-Djavascript=disabled,,gjs"
-PACKAGECONFIG[jpeg2000] = "-Djpeg2000=enabled,-Djpeg2000=disabled,jasper"
+PACKAGECONFIG[jpeg2000] = "-Djpeg2000=enabled,-Djpeg2000=disabled,openjpeg"
 PACKAGECONFIG[jpeg-xl] = "-Djpeg-xl=enabled,-Djpeg-xl=disabled,libjxl"
 PACKAGECONFIG[libunwind] = "-Dlibunwind=true,-Dlibunwind=false,libunwind"
 PACKAGECONFIG[libbacktrace] = "-Dlibbacktrace=true,-Dlibbacktrace=false,libbacktrace"
