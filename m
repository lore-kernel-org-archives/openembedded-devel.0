Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88512.1797289556663029600
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=goEmzArG;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so74732f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289555; x=1797894355; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QVRcKSvQQO8Fa8cxea8Im2ua4iw5Skc+eeUaVvQhe1w=;
        b=goEmzArGHoGUs8kqQFVJopJj+gydrkoPkPQg+XNW0rNBgt7SFECRa4F/I2J06wchuB
         m4igp3PZbE8dcw7tMTpuZnx5xjrc86vYgKiPVUbH2FK3DGKeq1PSwabuG4or3N72/Wko
         i/6hQU0qL/coaRbQxbVFAkwPXi1Qhtsxcvd0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289555; x=1797894355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QVRcKSvQQO8Fa8cxea8Im2ua4iw5Skc+eeUaVvQhe1w=;
        b=Tz0VxDWy2PvrWbGNcInkoJObMfev5LEx0U4cFUgNg+A3TwYgttGdajIjG4p51vDV57
         euIJDEPNW928GfjxHie8dMliG1ZI4K/JAxYiHI9X2B55KSSM1oQYPaVOYMCt/PgMLxT8
         B6Hm5jE413VyAA4ly4csBBNMcakBxLRUX3rJhCuvU30mCXg2BmLR6FGDJuYhCB/iQqrq
         SvTMLXwGCv+3+QY693Gp0OVaHF10BUm1TYSiYtJ7tEB5EtCNMbVeeGyzbWl7tNv7713A
         W1r21OTQhdNucJsWuH+Mtm/PvRMhm/rtiKm4ZULeI+EwMaRHr39Hibs+M6EDE7gpR8v2
         Humg==
X-Gm-Message-State: AB4q+uGxZuV4y0Cgna+qJHGKBh2GqMsfErrXezUFZCiTiAC71/lAhwXQ
	3A+puX8I0SOQArGwa/egxcRLtUaR28hoJfxQ6TXt6xw8ipR5NGiHrZ6TKTrw/+WKl8c+/iizffG
	E3W1NW+U=
X-Gm-Gg: AZFdTZcfbhGnyIvk8Ea4LdIqYFNvy8HUMOpP1nn+nAzJr3yinSYV4sM8QQUsLmT7T2K
	IkWABCvAwxSRQ+PeiRta0MblTdztR1p6ntbvaaXBfxcOE/mbjAu+shEg4GW0+IaUzdYeLY4Nb5G
	IrZLErePKG86iZ5VrKq1T2znrvv77SLwZjKRywZz3ElhGZS2T7Ai8pNfZ01kkuE9/aq0lO5lDbe
	CKo/9qzpYl8zNpH86HKcEmpkgm32QUsXbLjv+/r41SR+JewErXbn0dSIV3h1KmRl4OMjrpFMN0K
	Ksp5iu8NsrU2uA45Q8JU9HlSZg7OlUsT4PHrD7QO34SxWI6/5/PdYkeAyS/oR3Ct2iJFx9dK8G4
	OdUqLEHtOuVdoxE9ToQKnqmeBNJS0tiebrKO8jtqfKL/U8QE8/RZn42q8jqc6Kdne+vowpdEndo
	oAiqRbyvV7wP08UbvypyZ37CKRCVaawedEfp5KTOp1xSXWU/aJIvpsSsGhIDvCmAz7uN0PUkxlO
	jxFDylDJl+NMmU80iQ8mdjEHIK5mtQl+Uy20Pc44dVhzfjc0Oh7Iv2rCLYONmDBKhw4p2Nln9ZD
	hxjX/dp+QWAWJwFeLqF0GrOaVtOV0f06BlchWCge8957JldzDj77kX05V7krYycKQgAuB6h3kag
	QWjA=
X-Received: by 2002:a05:6000:1a86:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4e921f24ca8mr280576f8f.1.1797289555200;
        Mon, 14 Dec 2026 15:05:55 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:53 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 08/21] meta-multimedia: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:27 +0000
Message-ID: <20261214230540.44986-8-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134442
Content-Type: text/plain; charset="utf-8"

Set PTEST_EXPECT_FAILURE and GTKDOC_ENABLED with unquoted booleans to
match how OE-Core now handles them. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-multimedia/recipes-multimedia/gstreamer-1.0/gstd_git.bb    | 2 +-
 .../recipes-multimedia/images/meta-multimedia-image-ptest.bb    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-multimedia/recipes-multimedia/gstreamer-1.0/gstd_git.bb b/meta-multimedia/recipes-multimedia/gstreamer-1.0/gstd_git.bb
index e9e4c90f49..7033879947 100644
--- a/meta-multimedia/recipes-multimedia/gstreamer-1.0/gstd_git.bb
+++ b/meta-multimedia/recipes-multimedia/gstreamer-1.0/gstd_git.bb
@@ -22,7 +22,7 @@ GTKDOC_MESON_OPTION = "enable-gtk-doc"
 
 # Documentation doesn't currently build:
 # gtkdoc-mkhtml: error: unrecognized arguments: ../gstd-docs.xml
-GTKDOC_ENABLED = "False"
+GTKDOC_ENABLED = False
 
 inherit meson pkgconfig gettext gtk-doc python3native python3-dir python3targetconfig
 
diff --git a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest.bb b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest.bb
index 887396d4cc..f8b4b2086f 100644
--- a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest.bb
+++ b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest.bb
@@ -31,7 +31,7 @@ QB_MEM = "-m 1024"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
