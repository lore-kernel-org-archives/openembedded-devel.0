Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17768.1797503760681282130
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BBeM50f2;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso553429eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503760; x=1798108560; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xrqIyn8If6yqpafjkqRa/KrJCSkRUnOqjlx2JrjNj0=;
        b=BBeM50f2vMGzIhEZjozZ0ESfug+3BDGSnJxRmg/3V+G3kg3EU97ndNuJaUxnCj0+df
         VU9bjCoH375YObfrcq+yXVHcCtt0mLctx8O/1hgTQQX3GnwMe75D2qOM3Glt0fgp5B8S
         gfvP6FKrJX6tMGmyoqap3RIPo1wNMGDlPq/qVYCKU9ef6txpkAchYUXxZ6C2KHxYyCt9
         unATt0dyKmj2Kc9al0vFSKd9membKg04WA/ooWrQ+pzPgUIWo23JhZC8SRIrPfY5Ho1Y
         4D2rOpGnXvBm9zkEbZSvwUQTvNNUvsg5Yk8x7Db4z2RCsvpiujmIRMKD5ZgxOQZ7fJlM
         wB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503760; x=1798108560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8xrqIyn8If6yqpafjkqRa/KrJCSkRUnOqjlx2JrjNj0=;
        b=1loH4mymz81njvwtsohAgsV3H6afDgd+OC6tU71knZR74Yu8+TN9a7plZPryN6r6me
         cjGGXlO62DK7ZTAWdpj/r5BTBMi0JIsnUYZc7Zjw1/sezD6+EzosKj+56sg+bYfaDvk/
         5QPjj+TjTot3UKhPL165sYOWehHG8UqA1cLbg520FTLnBp2C++TUOX1Ai77IdRdVSEsp
         NokrDmRQJ7BVkwnTPzWs+ffC95L4Ev6ox6Diti9vbsAJu87b2PMRlAmq6OLk6ucbdT0a
         EiHblZ9xqr2Nigy8UaM2ifl3iLwTN22LJNCM3vBWQC5vgDnT1NJrPw0I5j56bfKD4ct5
         rMvA==
X-Gm-Message-State: AB4q+uEGXEr1JWynDH1p4OYybYHnBHl5cwPbj2ABvpKklmvStw8clI9a
	fw3Cna6CRoO5YnNUFQuGjjLduW7O+4834Tu0hfB+YwhxqhneysZUr4fE5oqihnIlIqI=
X-Gm-Gg: AZFdTZd7vxntQTZGSNUXdFZEIHYAjGvxPCOmAR0+7ylYp7yskekyD1KTg3K7Ec+ooYu
	26QNhDssIAOnh6YJqk0MVE/ZpPc+78VjBdC7p4X3RAZxt0+EsQHv86ukxx3Q7Y+M4Wpnz3bjkwS
	12KmvpYVO4oi0+jKAW+yWpYTTZAdR0AZ358vzsBxnjjpBSmskCEc839u0HPYv4J65H5GPV+aJUL
	pYKDx5sXuaFEziw++00DdzcIPyz5Y7zoaEAkyYoFfFXoKd2gMp4wRQruYCkFP4AnbzAvFBVvfad
	V0RG+Sv5jdGPFx19KuThP8HcHngfEeecF3Zsg6E2zFe8vEZRLZKiZZ1F/uRSIuqI0UuQbv6hsz1
	AL5th3HKpjCcy90yb9w+WLphVfM9BsOLvo4VWFpxOdgaUoSPZxjmxA+VxyvagBHMPE0tnwBbxjX
	U6DLnAWvJFFX/8vouJahvkv9g6Xy0ypXZUt28LonUlJ+igLCnNWJRGIxJSrn+IIPfTijTDwoV9P
	oFYNfT+geBO3++Izf04aa9G0+oONZNqIP4WKIbP9Lqk9JbY6UveCgvSVbwJ4t2eaajIddzMkQQx
	eXSHhgR2rJGMB6sq8BHgTrdv9f0yIAf1bhWtJXtlB5zvqzkg49r3IrkOCGnGxACWwhaMw9i7WdE
	6Wn1iHQiStj+zzjlkiH0tGp+2v6QfoURbWCtdcdgQ3ZYn/NN41ujJiTqIdW/rwlOZu+T+/jC+7b
	VSUVeeFE7wG00EPV6bpOw/DxvlkK8Nxb/MgxvT9FbAlKnZ4DXWp2DQeeIqsNtQiYkTy/CeCqfh+
	efyYQgl+wuxZMFz2RVG2EqA60UwYE1U9kfowgbF+/XMWr+tbh/n1mbBNgIMGIl9GlNY51XE9iKJ
	0X8imQldKyJPNuelV2Ja+ddvdw==
X-Received: by 2002:a05:693c:63d2:b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a6590981amr2643178eec.11.1797503760006;
        Thu, 17 Dec 2026 02:36:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 15/21] qcbor: Upgrade 1.7.0 -> 1.7.1
Date: Thu, 17 Dec 2026 02:35:33 -0800
Message-ID: <20261217103539.603366-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134558
Content-Type: text/plain; charset="utf-8"

Fixes the mantissa of 0 for tags 4 and 5 (decimal fractions and
bigfloats), makes map search fail on not-well-formed input even when it
is traversable, and replaces fenv.h flag checks with discrete checks.

Add UPSTREAM_CHECK_GITTAGREGEX for the release tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/qcbor/{qcbor_1.7.0.bb => qcbor_1.7.1.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/qcbor/{qcbor_1.7.0.bb => qcbor_1.7.1.bb} (87%)

diff --git a/meta-oe/recipes-extended/qcbor/qcbor_1.7.0.bb b/meta-oe/recipes-extended/qcbor/qcbor_1.7.1.bb
similarity index 87%
rename from meta-oe/recipes-extended/qcbor/qcbor_1.7.0.bb
rename to meta-oe/recipes-extended/qcbor/qcbor_1.7.1.bb
index 8314c0e757..677c21c261 100644
--- a/meta-oe/recipes-extended/qcbor/qcbor_1.7.0.bb
+++ b/meta-oe/recipes-extended/qcbor/qcbor_1.7.1.bb
@@ -10,7 +10,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=9abe2371333f4ab0e62402a486f308a5"
 
 SRC_URI = "git://github.com/laurencelundblade/QCBOR;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "7a2f7e66b3a61cf62444bf981a2c1efc0f5f6faa"
+SRCREV = "d38b27141766c17f1a2e85747277d5c9af578452"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 inherit pkgconfig
