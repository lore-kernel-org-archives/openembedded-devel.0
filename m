Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2356.1796090138698029231
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=qnzeGOib;
 spf=pass (domain: konsulko.com, ip: 209.85.214.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f066274caeso55442735ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090138; x=1796694938; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIfOTyMwDYHoZSTK5bBgnmKvAmTAjEnVq2UrOPDHYK0=;
        b=qnzeGOibbIkXF0W5WrRCnT8Bfj17lcOYhyJOCzRoA3C6VI8v9zH8WINTYXsjdi1iDJ
         PgDdHY1TK905+62WObhGpNMck6+eHg7F52Q69Msb33W36BcU+OBMaxf+uqToJJkZ0AuL
         YNw4nwS43hmJ5+/jIXjLzXVIZ/qqZQIaDSi1A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090138; x=1796694938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIfOTyMwDYHoZSTK5bBgnmKvAmTAjEnVq2UrOPDHYK0=;
        b=sUG2/6E9C6q3gk4wqVYo+f6qeS3eoidM+0/2Z1YsOId7vIjnPfUwKohtLR/D1EhTWQ
         V0X4kt94VhzM/bzf3phyi66VFfVpWszQLaToMnwBAlzacApparBCFdseKfRSvcyG/azK
         JORrHf+vhCrl/Wgr79m+oT2OQGz3iPQbKs0AP+2+LcNhd8MariXB0kVXCFebxbv0xinU
         vQPNI75PXdbctmtVJ0J7CxMoXcLgPUnn3JEnUOsGuGeuYMR/CHyT62QTS+3NnoRfUXcd
         KfdQ6jb82zCmkxcgI2D+svcXKoS0dJ6U4GLoBAQ/PHD6GC5uZcBNxrFFjM31iHuHNCLO
         lHkQ==
X-Gm-Message-State: APuU4Z8QVGaBfnnkAbqZ1I97TWTpw1AtnKh9wH/dglAm/d09QeDeVuwy
	5hafPzIMgTAswcQs8uPk/5cx9oe8IsXi5RBJE/iSExnl7GT/wvmz1uxE860Adwt0+BuovXI6Zrn
	iDEj3
X-Gm-Gg: AZFdTZceQjWrc9C2BLuIzj8wrBQ/kW9oPKCemevxfyjbcfbDvd9PqzKzO3Cxl08Lq2C
	McEAUmhVrqRuN11k9tXmDxoYscCIxHHdoFXApqdnCA9SX16+67FCZHTph8BsOYOKSTAtlbxDGnt
	tvPdwS33mFH79ooppNW2KnKGK1CI9Q7tDVQ6KCLRBAxDjP8HhxAmxTBJJ3l7CA6kOPCXUwKfsjJ
	yub1vFdfyJDXbfIcjTfpKYX0S8VAwemE24W1UZ9XbKn11m0KKTIVHcm4UXVtPDu/FRG52YDXT4N
	qMUuJh4GHxJJf/XWpMB2TKf7ty85CJONFUIj5lXUMOfFbVqcDpwgNgctGHYEcIUvd+pm1jVBKTi
	4iST9eDcvloQQ353pNVsdioZapz1WopI+aUlhR662ER1NnfNulP0k1WZpPzfzdnkeAzx+AjvBjC
	HXBxSLjeY9z9nHU70Hxx9WCpk1NueoKvwDuo4epJoSZcWp27+EQTGn1547O41wE5NBsZS9FFAKi
	kYEP1tsxW9IXjS72SFacnfq3Z996PIYJSfL/GP/yFiLdHWUAszeZxkOmBz18ciHtzeGGCXcbwbm
	DEuSbn/xK1SYCeT/vRk17Raq+oVvIN/tlabrd+gXoUv6C9nkhspnmcuS/gEiIlMHcFA/R5NhLT1
	AzmGL9HGtGtjNWSk7Zf8gOxUgpXdwnZLSSem2afuhKyk8c7uv
X-Received: by 2002:a17:903:98b:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f03f1b8105mr413653115ad.37.1796090138113;
        Mon, 30 Nov 2026 17:55:38 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:37 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 05/26] libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:18 -0800
Message-ID: <20261201015526.1956497-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133624
Content-Type: text/plain; charset="utf-8"

Digest::SHA1 inherits from DynaLoader, but only the ptest package listed
perl-module-dynaloader. Other packages got it indirectly through the
perl-module RDEPENDS that "perl: generate perl-rdepends.txt with
perl.req" in oe-core regenerates, so without it the
libauthen-sasl-perl, libdigest-hmac-perl and libnet-ldap-perl ptests
fail. Move it to RDEPENDS:${PN}, which the ptest package depends on.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb b/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
index 7ef855e7f9..27ee58f821 100644
--- a/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
+++ b/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
@@ -19,7 +19,8 @@ do_install_ptest () {
     cp -r ${B}/t ${D}${PTEST_PATH}
 }
 
-RDEPENDS:${PN}-ptest += "perl-module-dynaloader perl-module-exporter perl-module-test"
+RDEPENDS:${PN} += "perl-module-dynaloader"
+RDEPENDS:${PN}-ptest += "perl-module-exporter perl-module-test"
 BBCLASSEXTEND = "native"
 
 FILES:${PN}-dbg =+ "${libdir}/perl/vendor_perl/*/auto/Digest/SHA1/.debug/"
-- 
2.47.3

