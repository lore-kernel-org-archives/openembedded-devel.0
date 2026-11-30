Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28723.1796028425456802691
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e5seo7pS;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4781813b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028425; x=1796633225; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7cFEISsBySin+RoaNkHFykL6oMq0vDdcadIxllR6WRs=;
        b=e5seo7pSCx5ggb//enq424uLoeWyNuvOM4RmsQYxoOzpUpfMktTzrskIyrkcWMTR/8
         wLiJWXqAhr3vslrQZXg2uk59yCqt47NbSH1go6yRNe90rrvGhYQ2z8HEqAgn8tyI4NX1
         w81eQ4C239EqPNaiH1D/6eQjtYM04WMu5H24LjJMve34J1nT2s14dQ8mntH5MCNK4bNn
         +7IdRNf4y5/FhOZrsPMSVQlBOM4irh6lCajuOvcHvXEHkUq6BMdG/hqko6Ak5X5OFLoB
         Sfpv5ib4EZKzQRZhltGf5Z/ZkmBgJb88vOEx1ia5710gBFJgSWNtbX2COyH7YJA47OwY
         1V5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028425; x=1796633225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7cFEISsBySin+RoaNkHFykL6oMq0vDdcadIxllR6WRs=;
        b=itt9l1XjafY3iKYY6BZkXkDYEJ7BXZ1jR4+y8C+AYatOCGkLP35WlGdzKSfo3yWllL
         zU9kqcqfbL/Kj93t7iKg6wh2r/HY4rL6yoNmB/fMbaerFtKF6LoHKJmzdJAW8mAsi787
         vumUhBaneuU809Zn8hrN/V2kw6uOcQ0rxN1a5Pa5QMLQ1ULRNeKENs7q8gIuWEwubBPA
         43CAybeDK39dPHDdinMg0iUPw7ewOKOSkaNtNR/f0fAwnohcclkNoQM9qAi+xAVakTfA
         KBGH1zj9T5Do2sONlX+RkYXpXXPMbWnmptxooAOH0iL7bmu7aP6FiweLSZrPM+ByatvP
         vriA==
X-Gm-Message-State: APuU4Z97VB8KX4L+MYFtZrajDVYWxL1Zw4GdMP102Y8H5aoCNj2FgccK
	VKpjdTzFOt4xQy4tRGWm2f/b1dRAqVA2CFM//3YaCfXVH9pNzA3+nmfM8DNZ1wqN
X-Gm-Gg: AZFdTZeiPrNAjdRl9ag9wBN8+vvkYB+lfkRvjGaWjnnbaQrsIR6sOwpeNyhLD8DYW+2
	R7JG0WFEDIYM8pBqGijwcWPpBuB1ptLUVhjBDqb7B6vBiDTI0xMCH3YG2Iu6+yy/SoK/HB4fzGp
	qi5Hw4kfZIgG2uhiHf5Fk/zAx3hdBrRGHrODNFzecv674oSXMdH+LdEW70wKlR7SrWpKOw5fyAn
	axfOeH45kGyYKeV9+1R74Tli6Xlaej3G63eEJ5H9LjbuvNU9g+gJVNB1gK4OURK9oblluKZjXat
	R4Swdf43hBszrOqx2bFsYBfM9+dKRu7OfGTc6r6zw6XrHV/n9Fu84VlhUFDMVK/8BxEHuOdcrxc
	euxX9LQkN/CIpKWMsjlUWf02FlAEVMVMbEUPxwM5WXJpNZ6nMbDDCk3+k1ylyUSDBWmKyyVxjB6
	GG5CT2et9lA9R7fL9VA5n6/Onta7X32P252hRS5kYljXtWGP2/3ikwe4Du2i6VGCk2uw85DcgDA
	SaxSOtqz4nVuWIACiNfHGAFsk5SajS8vsVHARMD4UxpV39voCInMOquU7ply11RoSRzvMpOroyx
	qJX5y/p6ibBo8Uxfmb3+aIO+YEnt/ggsP/hYgHHSZIsNY4T0+q1eJx8iXQER/lQr+ELnaTOvDRx
	/pLty8gnnPBEuHQFZ/4u/i7qhF3IPxcTLpEQQacnNeInK8xrNPa8vx0S4xsVv0Eaz/JeII5wff+
	lxLZvju+ToqF85lTA+Zi+LUn7teJZ+G95+NCkO8GPDxtOd8+BxDzFkfXtXRBNoNe4G/1XIf23Cn
	n/o2SW1/mLyyoIpxp83jbSQEzj+lNDLJO9LxA+NJilsaWdZcb4NLIDpX8CxZpyXC0QTejljMYzG
	mms+
X-Received: by 2002:a05:6a00:2d8f:b0:880:a842:bb0a with SMTP id d2e1a72fcca58-8c87b8d994bmr32588361b3a.9.1796028424782;
        Mon, 30 Nov 2026 00:47:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 18/72] smarty: upgrade 5.9.0 -> 5.9.1
Date: Mon, 30 Nov 2026 00:45:49 -0800
Message-ID: <20261130084643.1500716-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133455
Content-Type: text/plain; charset="utf-8"

Security fixes:
- Prevent PHP injection through the cache writer's PHP tag escaping.
- Escape all parameter values in html_options, html_select_date and
  html_select_time.
- Stop {html_image} from following redirects past trusted_uri
  (CWE-918).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/smarty/{smarty_5.9.0.bb =3D> smarty_5.9.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/smarty/{smarty_5.9.0.bb =3D> smarty_5.9.1.b=
b} (95%)

diff --git a/meta-oe/recipes-support/smarty/smarty_5.9.0.bb b/meta-oe/recip=
es-support/smarty/smarty_5.9.1.bb
similarity index 95%
rename from meta-oe/recipes-support/smarty/smarty_5.9.0.bb
rename to meta-oe/recipes-support/smarty/smarty_5.9.1.bb
index 4e2a340877..c502408696 100644
--- a/meta-oe/recipes-support/smarty/smarty_5.9.0.bb
+++ b/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D2c0f216b2120ff=
c367e20f2b56df51b3"
=20
 SRC_URI =3D "git://github.com/smarty-php/smarty.git;protocol=3Dhttps;branc=
h=3Dmaster;tag=3Dv${PV}"
=20
-SRCREV =3D "d37716def381e7b0450ed1608f24045c18f67eba"
+SRCREV =3D "0bf498be1fa80e71de6c0ad4cfb4b724e59ad21e"
=20
=20
 INHIBIT_DEFAULT_DEPS =3D "1"
