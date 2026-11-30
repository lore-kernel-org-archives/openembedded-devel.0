Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28717.1796028417781945853
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nIjrl08u;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7102933b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028417; x=1796633217; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KmS5PhljVU8vOJ+rWsFXs/IzNmxQNlUP7OB1vy1LZI=;
        b=nIjrl08uDSTySMhBmtCrDWvKHp7FyXdx/Fk/mjchfSdsAGdIPsCL8BrFBKzM3IT9OS
         XMk+tv3EwCA6m/q6q3P+tP0d04PKc/UqRz5XV7VrGPJ5VZT7WeZlpOoFWvv1KlBfaZfl
         UJcD/o3o6r6p5qpvcxCr6HIrUo1xXdlNgjg+Njs4imzqx4xOFT0YmgxpBw0nWmJ7btNx
         EcVq6GowprbtDM56DG2/7PZKmPZ+otnuO8KSV2nz1JI8SAn+y3ygspMl2Ficx8cqRx61
         0N5X1D8eBN4HpwILC/ijKeGpkPzD6piUBGIz6GLDwAUHzM9oyN+X5UUzJsbKQLsrb3da
         ZXaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028417; x=1796633217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KmS5PhljVU8vOJ+rWsFXs/IzNmxQNlUP7OB1vy1LZI=;
        b=xJ5wHzrY30vJud1tpvoE0dUUplEh72W6IXOWB7V21x90Z6BPA/T8D6InkRbqZej6O1
         XbSbYV0fUP2kuRFSMV9EfMyqSLFNla33vUAbN2zaXjJ5dnE74Ps+VMCfNwl4otzvSQKu
         01LNkdiyP2masXQO6Jg+0H15BNIwP5H5LbUHIjyBB23egXbxkFmyHUplzzEcldTE7NJ5
         E9bKBR5PIyEZUrEPz4OTO80LhfA+vo1144c4ztfcecxTlLBCkT2gvxADh5//JO757b6B
         /3/cJ+z0cCfZ2g78tHZSQ4xcnwpMN0uDlzlDUFbd2Tt05xdhgufQDHALCCUX71wQbHoz
         XOQA==
X-Gm-Message-State: APuU4Z8LHi7WjXJi9LY6A1PQ3UISCntnt8jA97hR0Vr8NL1RnDEoOeTv
	WIYqD+fl6iR7sotC9Rl4MHjqGNasbqWq76IHTKFIxUKHeohIndhJc/nIWDlHtevx
X-Gm-Gg: AZFdTZdgk6pqhOHvmlNj2dCtNGWYfxzqSZUmWQngZXbee9/O3Y3Bi4AwzFOfxagItih
	wIioy1OgNykKItYmog1NH0C9EblFAMJFuiuTOFg7zAjcpawBeJu6zbJUwT+EuVMKKa4ryt5V1yb
	peIXzsDH8FGTRRrV4SuJCiPtQB+O46ViwaoH2ChUGqFME5qr2faAhh0715xUzfn15gVePS1R23v
	kXXzgOgfBUY7Slmlex7ZZ09whO94d0+Z684+qXr0dm+0KU+pApu8DOvt+RK/48UHllrvkuyMbE0
	oAr8nMRqXRoOWhuweyL4h2Dhi7X8W2xh2pA2pU0n80j8T8z2yAwqW4vi12pxLdq5HHvigVYLoM+
	/Ufj/tlK41ylxUdn9EGzWm2EWrmz2UObsXENGhep9wAZ40lnd/n1bm61/uBn3c2ZJYuQCkyW8UL
	BZVWChSh0E3Ik06V/Lv4L4nywCGP8fGbm9wipZsfaEp2voOnJo0uV6qZiQv96eA7yzUbVvfjFjz
	NoF0Xda/E8NUsRENhIUCdGV4X34yXTdegFC/qzSMUfqKel+HRY7sRGQHqekaRNc4urzq16NeRv8
	pvF+De3ubITDPR0fyPvdj+HQAiL6JiZH8dj4UzFHT7Z4IEIJXdhSJuTCRNF9RQtB3Nm2whXmiyY
	TJ8lhaG0brL52VVwQg5RtcsFqWYgHELK4zcrzx+VEWlV7JO5JqclnT+vu7zQbn+np59TSjQsokO
	4IDLxeMp/bgg3PwFLAzsHXZD332QVzCVrr1ntvgC2wDIwflUzf7orAyvx0c8VcyzxFjK6Fd18qQ
	jd8a+Qw+W8iFtgMEO/2U6a3jLlicS4PRxKYirKz9l1E/fACohfp55VIQOLNG/t8RnDxZTZERhEv
	vqyupCAvBV1ZCbmVZ+sivvE+Jw==
X-Received: by 2002:a05:6a00:b80c:b0:873:f7a4:433f with SMTP id d2e1a72fcca58-8c87beac95dmr31790847b3a.26.1796028417072;
        Mon, 30 Nov 2026 00:46:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 10/72] pdfio: upgrade 1.6.6 -> 1.6.7
Date: Mon, 30 Nov 2026 00:45:41 -0800
Message-ID: <20261130084643.1500716-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133447
Content-Type: text/plain; charset="utf-8"

- Security fix for PNG tRNS chunk processing (GHSA-556p-f65h-4xv2).
- Fix copying of null values in arrays and dictionaries.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-printing/pdfio/{pdfio_1.6.6.bb =3D> pdfio_1.6.7.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-printing/pdfio/{pdfio_1.6.6.bb =3D> pdfio_1.6.7.bb}=
 (90%)

diff --git a/meta-oe/recipes-printing/pdfio/pdfio_1.6.6.bb b/meta-oe/recipe=
s-printing/pdfio/pdfio_1.6.7.bb
similarity index 90%
rename from meta-oe/recipes-printing/pdfio/pdfio_1.6.6.bb
rename to meta-oe/recipes-printing/pdfio/pdfio_1.6.7.bb
index 4858b009a1..749acae3c0 100644
--- a/meta-oe/recipes-printing/pdfio/pdfio_1.6.6.bb
+++ b/meta-oe/recipes-printing/pdfio/pdfio_1.6.7.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3b83ef96387f1465=
5fc854ddc3c6bd57 \
 DEPENDS =3D "zlib"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] =3D "be9790ff2e9f0b7052fca8e96f2fdb6ebac903910e7ed8e2d1=
de4b1e55a40a23"
+SRC_URI[sha256sum] =3D "4ca478ed8399ec0176b7cb849fd9c368305f357a985d44301d=
669170496e432a"
=20
 GITHUB_BASE_URI =3D "https://github.com/michaelrsweet/pdfio/releases"
=20
