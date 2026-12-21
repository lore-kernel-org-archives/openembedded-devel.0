Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51238.1797864961334086183
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q37MkGRa;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so10779919c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864961; x=1798469761; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrfrdLcSTEYmlffeQFD35Gr7I3MBRbcpovMCMMOWBk4=;
        b=Q37MkGRaFHbIwLPd6ex/GknoZwa4mdai9SrkIUE0T5zEOZ9Q3mQKYO3QfL4VaNbwQB
         joUphZ6qHLHKSlsZrOliPOSaEmX2OesyovXzOZVFWm9DQT1YFCLU0Ysy8q2vXqGIVe5P
         XC21Zu+KpCPnrrYkpoI4sG4XBHzfM+LowiJJJKwptON+PG5fkmbZj/aCZa4Zm2J6DNG7
         3P7/2QRiUuHhOgbXFAHX4dXGOEQKESy19/d6oJhyxqRDOlPxq6ibvIXwznKY7XkWUykC
         LZXUOHeUKQkW/6yzWnyrmCCq/KeXu+ovGJ2lyPtOKRRdyp2AGLX9jt1JcsJrtYkONZKC
         ra3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864961; x=1798469761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrfrdLcSTEYmlffeQFD35Gr7I3MBRbcpovMCMMOWBk4=;
        b=BcOgfGoHc/Oksh1Lw9qDP7Lh3O0GQ8+SJQj8tmjlJFbRDIM0mfNyABatAhGm0nIeLp
         JA1M9Om64N2PvvtS5AZbSw4hJ9Dl3ZsszQWajvBT3olwOYUwUg7rbhSSMHAx5RWhb0OA
         hDpdkzZlYkWAHxTeAx7SvfKLBuSvxqAwwGP4XiBfaHIexxSEh5MN7/dgO7jU7JoqKRVV
         HgihyA1nTMDHLv6D3rRw1uhr5VFndzI1KQrfQP+SoLLWGzF6WeKCXguxWAtS8Nq8qVDj
         vmyvsohJjVj8IZ3+hNI7IvbspQRd/oBhOAYa5pnHn0VJqJXWVxlnN94jiMt0OchGu0/h
         91xQ==
X-Gm-Message-State: AB4q+uFGv/GFmIg/TwInVe+ZcXPVQR8/G43QKjnyYhD9NJbc1ojFPvAV
	bsJbC3UFNVIpv4F7YLKDm7Ifn/aWWVLbR9vhQYY2VQ2mOUalqcu/T7eJcmUquMZD8WX+uQaI
X-Gm-Gg: AZFdTZeB8+zk8DPFHDk1+C8yLyMWxIJ7l9rOZZxb3zqUvDH0sktlG9z5T+uwQEewJ9f
	SUsQHIAjOH8SU9slx42vlH/KGv3+UEOPdz+yK8mIW0rl2pcPCggiilr2HJVV33ukMB9tGTIheBc
	G7s4K+Mjq6FuybmTmvl1yC/N2rw1FzA9b4kkc9/mAdjIIEwmdhABFdiw1/xP5xI7GF5AaKhgUSh
	TS5I2solj8oxN29zfmpLRKdMaPUbAHlOCYyrBPIl+K9foMLAU0c0G36LBG3jCnfvHkGyBXjXkHN
	BQCWvpYuN+IvtNzaq9L7cVjrWIo5ljI/h98wdoAjT7nhy03mtFN9INeyyn8Ex4xBaLfahgcXaf6
	nUbIjeoJR75XTZdCXxTXLdiHOunPBH+HamyrLFonQ1VNVVw3m2RX9rB55wHSI6ZEWUo1Ui9D9xk
	5tTZDw+vP21pTu1pRYDMh6lCpgvFE9rRubUQhbdh2uWKPAu7LzdJ1H/hPSCGuVcmrPLrK7D/CcU
	LNSzl9xGGCMh4Ujz9ULvGCePvkgknD4rOAFPIZ20HCfFy2D2uk2r/AYzXpZX9JZy2Yq5G+GWON2
	nPT722O17MCEqgPPAcKyXRZOZXGJQmY/fccEtRpLBVdOxl0abHqdT94/rSShnM52ry+vph29vrY
	4prBThXRiRlKsbWbNPs1O3gOhDOOae1/12c2fybQOqOW5unSJAVCE2zeQMS+lj9vIbtD96bXi6f
	vhCopDLBK1N1CEFwaoqJC5HLgRXB95pdWMlawLwJL3yoSKcogLCcb1zu/vjcWwV35DLhtt0cxTS
	3vhnq+j8ncPeadtS/C8ryoWvtuliWb7grKlfI34i9tGLpqBeODaIpN3S6o9/gGD0mYFQlKI8mN5
	XS/qCqVLFONcVXAjl9PfLr5BdQ==
X-Received: by 2002:a05:7301:5f82:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38a9cf769f1mr11151222eec.13.1797864960671;
        Mon, 21 Dec 2026 06:56:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.56.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 5/8] libcbor: Upgrade 0.15.1 -> 0.15.2
Date: Mon, 21 Dec 2026 06:55:51 -0800
Message-ID: <20261221145554.4042684-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134768
Content-Type: text/plain; charset="utf-8"

- Security: heap buffer overflow in indefinite arrays, maps and strings
  when built with CBOR_BUFFER_GROWTH below 2 (GHSA-jjp4-73pq-ppx9; the
  default of 2 is not affected); configure now rejects such values
- cbor_load leaves read and error.position set on empty input, and no
  longer counts header length bytes toward the preallocation budget
- Fix linking DEBUG clients against non-DEBUG builds
- Escape control characters, DEL and backslashes in cbor_describe output

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libcbor/{libcbor_0.15.1.bb => libcbor_0.15.2.bb}           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.15.1.bb => libcbor_0.15.2.bb} (79%)

diff --git a/meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb b/meta-oe/recipes-extended/libcbor/libcbor_0.15.2.bb
similarity index 79%
rename from meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb
rename to meta-oe/recipes-extended/libcbor/libcbor_0.15.2.bb
index 7f07ae65ff..da16243519 100755
--- a/meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb
+++ b/meta-oe/recipes-extended/libcbor/libcbor_0.15.2.bb
@@ -6,7 +6,8 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=53e9bdfc4dfb4dfe40cd444d3554000b"
 
 SRC_URI = "git://github.com/PJK/libcbor.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "c93dd003c7460b19cef70404e466b236927934c3"
+SRCREV = "159421e6d116eec67e0eb7150940c27767298f37"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake
 
