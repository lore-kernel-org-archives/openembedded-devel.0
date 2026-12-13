Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49607.1797142142955422845
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kL+nsKaB;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3343825eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142142; x=1797746942; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qe+dNh/olDAVhKfGYUuV67Oej6Ux7z4X8zeBmKDZUlE=;
        b=kL+nsKaB30WYPdk4tBU8kXRsvARAjurvuSRCO3v0nW+JJk2bnYWGCFy0TiUTaCbXwv
         9CJFEFTDYQgiOfSKEZZmFkjnsc4OXSbK+6BiYT2Ni8KYxryMuG+2fxfZO4ol4OQ96/Ca
         LSV0aSNetM1riI2llvlqHYQ/eWNvb35fE7/xZ5keADUyRPrZGTF4p4/1hwvfZ/us0HXV
         VjBNYy7XH7D7+YVS7QJIVvigmyZbv2OVOMYMuav2W+d0eG3QzsKRiVY+QuEHm/pugFTW
         vuZgYdA4TpJyRN/CmvJ6/3PLFKVjQhhjZfWC+2DWK9ELTUMcl16ImRjHLH8VG6VlJoaD
         U/jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142142; x=1797746942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qe+dNh/olDAVhKfGYUuV67Oej6Ux7z4X8zeBmKDZUlE=;
        b=k5VLuoqaq4iNcVpfm4SLIXSJ51gbsiAZgm0EAyi/cv3Ia1TWpLxIDZQKNAyJPcI2TL
         qmidbS7qIS6JDv5KkLXTYHLB+vdn5bJnl+9sPJmF5yoXJDqNn/8W68H6dox9ai+8BXIH
         OgjZXAVMKoa7J7ryM4xH4fm7aAFFRJli8VY/PJVKUwpk0xJjxlQbgYJw3JwDep4bjGgB
         e7AiDzSJ3uTL/EdTXbpeAy8+VN43047lZx41M4m2ohowLrYqJRYZ2uHkbIyBq6jU84LU
         XcNEjs6U2zimgYTdgeK331uqX3v/fckKx/OeKQlo5F5GrwoxU7v4IgH++WP7l3wvqnjN
         O8nQ==
X-Gm-Message-State: AB4q+uG5bCVJrDGUjHIoYu/+JkbbEe90PIg9mrsBi6GsOPbK+Ug2xcf8
	2iCqq8EZKfQm0me+t3pU/e3hIvDeuDYulKZ2j2TGuovIVx/NZNcOVCBs1JBS23Y1MMg=
X-Gm-Gg: AZFdTZcTD4PGajeOfUhN4ttT6unCdgl8sN040s8iWpJogBsAbiL2rmrEgmMcPKsq16T
	viXP+tgtvOBNvbEI6ygGVUNE28Futmw+n531MYxiW9BOTkzZ5kccA5LwAqk9DdcaCrHYaaAEzGq
	83z6V6ifgmKYluMh+lF1kIcOcNQDxFEc8BtPVKqZVoyFH3L3mmAG6lwZ8G1c51W9oOg0Z6qE8qI
	+JlDwQSfygJK8WATRqw1p/rW4VglcwdXHkqbo2eSNBwQ3WP1rlbFMTsj4cAbvzjrYhN+jd/Wl10
	St8dYwfYWzAEbEtunGSnfbUIzX3646bUywKMODKKR3gKiLwpahUqQC01v3eKp3XM/pn/cRv1e/+
	hvU385Vg//W3my9957tJTIlCHbPVXEjD8bSU8TxM9TpV3q6UEgxhMQe18OWHQUmAs6LgPrAEPkX
	nZlWcZimRb5/lXpeiWGZlIC9f4owUIwHlUZZQnQFf60FztSdU9aPgHvo3OImde1HZGNcSeIS1Mt
	FPpk8/oP0Vsm8to/jyod4rqLi17wiCusiacgvyxc2w0sl3pmlnv4HscwKArasQt5ItkIEz1mfx7
	urqrnDOcWP73Uy10ZkIrY+wsaStcOWDn3PQh65prunNkUp8HDFgAtnwACh7Ele02KmiaK4bcZv7
	9frPtCeurQRliAPoVqEHyiXvtdETz0TEaurEnOQj2ctHGTs2wxt/2MP+pAd5cJDJgO4geljj3H2
	CThB4iGPD95WjtlYMFhzB3oP455gO1fuWCm8EFIDwjVPuc9CP9jsOzFD061iKc7M3DQtqHERxYZ
	gur7NkmVlYZYuIeAP39Z+LYoD891GXQvekYd6Imw0NJAY8/8SyjJnKY3ifEYokQT62XUfDcX3nR
	sTgAy36dUZg9UlsBuXWS/hn/0Q==
X-Received: by 2002:a05:7300:dc0d:b0:389:9662:df38 with SMTP id 5a478bee46e88-389fc804e18mr3094958eec.5.1797142142299;
        Sat, 12 Dec 2026 22:09:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/7] python3-engineio: Upgrade 4.15.2 -> 4.15.3
Date: Sat, 12 Dec 2026 22:08:53 -0800
Message-ID: <20261213060859.1403123-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134400
Content-Type: text/plain; charset="utf-8"

Prevent 'Session is disconnected' errors in the log and do not allow
directory traversal for static files on Windows.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-engineio_4.15.2.bb => python3-engineio_4.15.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-engineio_4.15.2.bb => python3-engineio_4.15.3.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb b/meta-python/recipes-devtools/python/python3-engineio_4.15.3.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb
rename to meta-python/recipes-devtools/python/python3-engineio_4.15.3.bb
index e65f4764ea..5ae98da027 100644
--- a/meta-python/recipes-devtools/python/python3-engineio_4.15.2.bb
+++ b/meta-python/recipes-devtools/python/python3-engineio_4.15.3.bb
@@ -20,4 +20,4 @@ RDEPENDS:${PN} += " \
 	python3-threading \
 "
 
-SRC_URI[sha256sum] = "e0e3e5229cc0caa586a97099c30ee9a547458b4ebae4635f72a6e171c82ab491"
+SRC_URI[sha256sum] = "c68ffc88051cefa525ba86a075397c58d49c3a447fc776ff4cd46ab54669b4e1"
