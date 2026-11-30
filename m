Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28612.1796028530051147138
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H6LCa7FO;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386cf1041cdso9001307eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028529; x=1796633329; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icdTUsV8exc2rWAnM2hYFe4oS4nMmZBqlHy4vLSu35M=;
        b=H6LCa7FOanWT541DAzB9dUkK+LGFP3xN9m6TDUta8/HjSFtdpkrs6kj0ekWr1SXVIC
         nZ4u9APg8a0tVgI4q9hwZLK7IfoSbWk2Z08H1pmsBqZ3TgYYn9s62ZggZIEkv6Bg7UoO
         7MMFWPvV/CdezXayLrs+9Y3G3bKp292JPdxkjETJb9WSMwpRAryUd72xUNGl4X+WYAAM
         irx8mCS8o2Z6dGSkJ2ZMZW7OzaTVl7CHaQNTxcpc6CqF3GubImmHrRaE/yv8ro8Jkqgc
         xGH7kkdr6qufwqkv/+TsJ2dyyV1LMSi4m5zy6mRcqS7nMXkdNzosZF6ztP97OTZGXiHa
         17dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028529; x=1796633329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=icdTUsV8exc2rWAnM2hYFe4oS4nMmZBqlHy4vLSu35M=;
        b=FJzCgyvTMv+8p0hZYhvV0B0C7RI3GlDzG8QZfjCv13crXzMrLXkgXfF3W3tS/3jgWw
         dQHehpHx2YZ9ShY8rMlHB2ifK8OcCnDjyUyzsTSAFWL4XivrGwcobFaQ9J69un/A1KQZ
         cPPPPkAiiir1L5HhRZN/lHstnLJvpGLCGYBXQdoLAN2PwZ0HtHo/V1bsi6KZhome30U0
         CKV6fpqLbTfBnd98yVz0VAupgFz9nafom3AJTS39dNcbNGfvvH/OySpqJPvo+6ZHkson
         W9K24dn++edXOEuAx9QfvCT+qD0HOD5mLIMmYHpF6xt+2MOivHjTuW4FNXZYOxqWofYE
         Pbow==
X-Gm-Message-State: APuU4Z9EBwgb04GPiVqjPhmMudQfju1XdqCd+z+J32J6PBSa3ED+8jZn
	KBtjD/dpygterkWERNY6Pdd3WchArIRtMgM93KY/h5UwBOpZw8hF50dUXNGahycc
X-Gm-Gg: AZFdTZfhMEzefd+0wjEeBOPIfnmPQNKUjw90kI7hhgw9fFGI9JN3icuqXTL8u2X+ggO
	TPPlDXqVMX4uim2rM/fuVDSJR5n+yPxjtXRFDU8xq2ifP6os14JusCRPIOQExK5nn/9Aef9kGcY
	Umrp0T+xdQYGfIy3NHgCtQO3StJrJGHqIzuWpL77Jgat7h0eUjUElAhn6UwBCCc0jYTfFnWGD19
	ILq1LgsPtYPwwQF3LjS+skIcGIMpi4UNr2aM2pCYrVCcFXJerlVroizxooXjp+70O8WPUEV2jdr
	2b73yyTwLKSfWb9xvDjGrOpF+H5hRqu7WAuQfJQtIpROimnj7s77bX5FoBXHV7Y/Knw5ALz+AX1
	vOzlqhFte1mARZ+f+MLrMOkF1TwyuIbjyN78HBsbtIlDxOYTPAIA6bPNDZZkGPk52zxEeGBxrPJ
	zPJ4gekJoaz1bx3t8GbIkKsKucmz9bcdPIfcQXjIlUUcrgWd5sugDBSQY1yg3faBPPSIkuQpnlK
	nP6MzwQ+dUthyGL/cuohmFgRx+RKQ/NOFM8EA1GCzfK+Vg9xh52xnkF7+U01lsLuwJet1H79HC5
	yep6x+pTQeEnhaykLAoBqJNT55PUlcZocJybuE1GcuoXmNHF/RhRQpxMcMDHUida//Mj7iFQnlj
	km3QA2XnKeWIOYicT7SK+DGHa2hGEsFRIs+F3/LoNcrwOfyDs+ITlsIUvsOPVTFggQ6smit4iPv
	V6sTI4qnctTQfNy++b2DafEnE1qzIUcauGIVuOThzdHC3G41bql7AlKGclyDWdZ1P4ILWXNO8A3
	HPNVuhskGiyXDc6RpOSp+tcFd8Pu4q22vTc5uU0cpnkdPH17fyi7b4892gsQ80MxHFAprTxQgxO
	h/SL
X-Received: by 2002:a05:7301:fc04:b0:386:ea31:7123 with SMTP id 5a478bee46e88-386ea318008mr11715613eec.25.1796028529334;
        Mon, 30 Nov 2026 00:48:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 22/22] packagegroup-meta-python: Add python3-cramjam and python3-feedgen
Date: Mon, 30 Nov 2026 00:48:21 -0800
Message-ID: <20261130084821.1501209-23-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133532
Content-Type: text/plain; charset="utf-8"

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-core/packagegroups/packagegroup-meta-python.bb      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-python/recipes-core/packagegroups/packagegroup-meta-pytho=
n.bb b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
index 5c211766bf..843f3745f6 100644
--- a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
+++ b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
@@ -81,6 +81,7 @@ RDEPENDS:packagegroup-meta-python3 =3D "\
     python3-contextlib2 \
     python3-coverage \
     python3-cppy \
+    python3-cramjam \
     python3-crcmod \
     python3-croniter \
     python3-cson \
@@ -126,6 +127,7 @@ RDEPENDS:packagegroup-meta-python3 =3D "\
     python3-fasteners \
     python3-fastjsonschema \
     python3-fastnumbers \
+    python3-feedgen \
     python3-fields \
     python3-flask \
     python3-flask-babel \
