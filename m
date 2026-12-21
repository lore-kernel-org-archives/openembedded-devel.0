Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51528.1797864971311660364
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FXAqPFDj;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10489145eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864971; x=1798469771; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qtT8gkhbXrBVGSOP0TKlar3/jOlX7GYBkJTE7YoTMWI=;
        b=FXAqPFDjtD0Es1AKUQwpUH857T+Tb2jPyuwyS9MrL3WKaNa3c04LnqYov5Qq2hT/hN
         mnKeHvjSECmlpMWCpLhwsjCpAataFxkE6FCRtgUKEsDO0YUte9WqFimWUEAkVnu5pL4X
         +NmyniF63jZAYabTcuXkCybOJSyihBViIVwYKl/ObV3h1ReGZ7c7snizZ4fh8GQGUr5Q
         uHHmi3oKe6orDGWHlhCtLGfhV8Lf+HIFaKDdH22nXeWbrah6U12qmMapUmBt+ZL3Jean
         HqfEM67R06GyfPsEUfBPhV6TnBKmYcTeFKF0c8fBPiycr6FM4wwSeCYiRQgJKHoeIkkG
         aJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864971; x=1798469771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qtT8gkhbXrBVGSOP0TKlar3/jOlX7GYBkJTE7YoTMWI=;
        b=K4vvrFsd9ApowCOaJMnkkXKALOhAVymsR1IypPspsBUTKj6fVLculeOCd0FhHf3OUS
         MSewrY4imEBR//QLC4fGAPC9KIuahpcs+DXWIlcIHcL5Z3xxGyociMeKLvY7bOrxeChX
         eAr3oOyK0pDBkwrwJZLn9hKrgTf9EspcY8rfl+EKDYjrmOZaUzJ7IQIgJzDPQKy3SwFS
         W6x4QY1dU+3e+9oxbBWc4sJp930Y8jqyyzr5hjysmnS011ORYN2SBAgGdbmQbN3KpYjv
         nMmsfxyFLIiY4mx7YJ0OgEWxdQfdv3w9D6b419l3UPoA54ezIe9P2toeawwgp7IbdY8T
         BgrQ==
X-Gm-Message-State: AB4q+uEjsoHDxBq45Q22raIUgqcQQ0rrXut3W9Sg97gu+VmlRApqynTU
	ZCIOu5ltRqtHJGT+EZLjpqT51kyrHUyH2k+S2domruwb0CPEMZImLIzoUqe2/F1D9YjWQwpY
X-Gm-Gg: AZFdTZe5p8llgYhILLak6y/5DTFxG5b9KAcs78X9uOFjEO6VVP3S5t1hDPsBq65hpE+
	8sJbDJZrF9Au8RX55R1nCLQNWSujiafoRAeBccT68XmjwStpqBiUl/Lq3n1IvtNGrkVgDg/XOkl
	u6OIlD1AU2m0XRPUwT2z9xxRAlNZvF8H4agZgABGl++jCgZqlj93Rc4CUoRaruXIZrov8+8ahQK
	PO2WhBK+R26U0WCUyURXd8/bNgcusJVdCCvUtXz8RgbHt6VZILwLaH8p/B297JS6nMJAVmPYmXu
	jxfFu84/GRnDdVZpsWNAV1Kn1y8Ez2TRDbm4BGajWYUl9hXa0mICJc2GUETofdvJZ/JxeKyUmMA
	5IUxKMdcBRVNtiWp4RrSb4IXm4FEAsR9ZHNElLt2N4NimkpULMtpVw2zkXaiYUXSlOfppvzGmwP
	wiYCIoMbQU6oRTFRQFM1pSyaAVMmg+Otulw7eqqoU7+KxXsOCpzvCqIcoCFaoFnMUra3ZtdVeb6
	K7Y/J9Fg+SxZ25PEz4isH4QwXZTeMbUKm30fISptkQCCqrwnyMkxuSi1cfG1KBOaZ0PeOY3c/KJ
	thhWAQwhZtPuJcf81mxaxJsWLIDXctHRMtwLSOf+IN2/sDTbtxLp2LqWQVdY2F+NBL6gH13pM/H
	MHaTUdziDicWg/GKvBHUWsED9M9scYUKAD1SYJAqE/5A0ancls/e7QK/ps5YXzpfhQl8JScaZW1
	f8R3nrgV7tUm/PELpzbza4bGb2hwz+6o2MD7nNnSQIYcdBuTTK2Npvaez/W4C7f4KoLXvALG5AG
	sbDALD65bpNvyKcN3ohcDBkhPw4ENVx2tmM4nUvO85MLcs49ey0UTQGrv/TggjBQDLuG9zV5pYq
	QYmZldmLuJU3pliQw9k3s8k8C7PkY8XjQd1iFGzXugIHVF8=
X-Received: by 2002:a05:7300:6da0:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a9cf76674mr10277503eec.15.1797864970497;
        Mon, 21 Dec 2026 06:56:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm24349362eec.0.2026.12.21.06.56.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 2/2] ngtcp2: Upgrade 1.26.0 -> 1.27.0
Date: Mon, 21 Dec 2026 06:56:07 -0800
Message-ID: <20261221145607.4042757-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145607.4042757-1-khem.raj@oss.qualcomm.com>
References: <20261221145607.4042757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134777
Content-Type: text/plain; charset="utf-8"

- qlog output follows the latest working group draft
- New NGTCP2_WRITE_STREAM_FLAG_ALLOW_TAIL_SPLIT_MERGE flag and
  NGTCP2_ERR_EXCESSIVE_LOAD error code; BBR updates
- Robustness: limit frame retransmissions, CRYPTO vectors and NEW_TOKEN
  frames, enforce encryption limits during the handshake and on
  ACK-only paths, verify the CID in the preferred address
- Fixes for connection migration, stalls after path validation failure,
  a picotls invalid free on the server, PING deadlock, a performance
  regression from bad app-limited detection, and pointer arithmetic

Still needs nghttp3 >= 1.18.0 for the examples. Add
UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb b/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
index a11b510d10..7a3cfa5cf2 100644
--- a/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
+++ b/meta-networking/recipes-protocols/ngtcp2/ngtcp2_1.27.0.bb
@@ -6,7 +6,8 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=de0966c8ff4f62661a3da92967a75434"
 
 SRC_URI = "gitsm://github.com/ngtcp2/ngtcp2;protocol=https;branch=main;tag=v${PV} \
            "
-SRCREV = "6a22a4d7a111f6b52391910e40ad3681a09cfb9c"
+SRCREV = "7e02290f4b90f7986eb7ff298e90e0cd30e10403"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "brotli libev nghttp3"
 
