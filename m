Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2369.1796090162609314034
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jhR7v1gj;
 spf=pass (domain: konsulko.com, ip: 209.85.214.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f046b0adc0so64641785ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090162; x=1796694962; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7s2lMF1QgBUAZb9zOW8NWOf6Ldpb0ZRxYYjXJ8A3TQ=;
        b=jhR7v1gjS61IOroB1Kqga/NJIc0YtmZBRGV/FuBggUSaSrTjQN+iowWuz0Y31M9d8y
         Gs69efGeKQwNskVOWJW1ZLwNBGEA7xUcN8nJgX7PtcPVJD8kTagx24BeYkEMBzBYFVgz
         ngrQoM1+9uDFULPt/35e794c44+uvbgZwkKeI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090162; x=1796694962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7s2lMF1QgBUAZb9zOW8NWOf6Ldpb0ZRxYYjXJ8A3TQ=;
        b=SOwJLiSS/kQCvjZ2ILcszGtzWMJ5D6GSRWih8EupVNihZWDxSMTSJ+LBx5JSZX0C6i
         n57hQxnVP/TOwqC4Lwby9D8CXd+/SO36zd/0zgvbGPJ1fI5wjfGACBbdtxwS8A8C6kUQ
         qQ/Rw2Ies5Dk0Rki/aCDfpY5bO0Tt2ews91ik+x9Fy0NQo5XxQlxWYJonZyweTcbqkNl
         KDOztGLrft3/0qHwWMOXpkqxaIOQWqmjWGkN2opktbpA39cuDuxHpCGHUDu+E2ounfMV
         cDKFaXUOhvaaxUAqEOIhJu3sCrpMq5loh6YzKC4laObGlKcURbech5K/QZl11iZ3xgh2
         MVKg==
X-Gm-Message-State: APuU4Z/Pjgi5luJCVVEOEet4uROYoyVQtfQch3OiJb/DmtsFStWOmq2r
	fmDWGdUzHYaD0OwDGWm9z5UuCWrA/GhGsBU4cOUcQSSDEvacg9R7ASe/nhqYvZbhfxcmzItnVeG
	pJk9l
X-Gm-Gg: AZFdTZdA5YVie4N1MnHuR1Tb+F2M6/k9OT456Rh7iyTzsUMU1MhMMRgDIKQEj7iSPje
	gDRgPvgSSXlVIdlV9YwLEg7TBLGbF6WC63yZc1/nCBJZCY84ZDtxzzLBmppvlE8ZJWCILwKteot
	Vd3ycBFxJRJPAgEkUsGo//q5+b7PJlKQUNiH5NKFZM6InRqo0//0+plwzCFMIZnYSyE4odjTFka
	b+I5Jn82bnriiHG09bwCBMJlhs4mbBsf5Pzr+ncXTB/a7fGR7cT8PJLgEPqzN550731jqtPRMuQ
	VyoiEUS8J/zmEyz3ED1/GynBgUlOu/kW80Jz8YZ6EJetizjZt87IEYaLi6pyGkn1N8Q+M3jbIO2
	1O3I+z61W48aaV6WU7UZZSxSOH8nzFLnh16Gc6HMTA+KKH+VS0lx690jV37ZVkqkLk4ohrssptG
	VwC/Y8oR9g6NYW/8Jxf48o8muGQHoMzIpgpFWtNcGR8oBzXGxLoFw6J1VTnAFdL7bdGECWOeYGl
	4QNcuv1DQmZHdBknv98mHYEZuby0q0DPJMna0P8BCnDC6v1cOqYpUp2O7ZZEOHAIRqIhgTbIFJL
	pSxMgLVNUZi9eYuIPmv0W/Y1pLgTFbuixCbITAKmcuqQR1+RUUFXolNJCbZfYr5oosOXNKoxAh3
	77dX4aTHAvR0Ho9hMBZIg6ZbKDDQ=
X-Received: by 2002:a17:902:d60f:b0:2f1:3a0c:3327 with SMTP id d9443c01a7336-2f13a0c3389mr71277695ad.63.1796090162029;
        Mon, 30 Nov 2026 17:56:02 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:01 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 18/26] liblocale-gettext-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:31 -0800
Message-ID: <20261201015526.1956497-19-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133637
Content-Type: text/plain; charset="utf-8"

Locale::gettext loads its XS code with DynaLoader and uses POSIX, but
nothing in its RDEPENDS pulls in perl-module-dynaloader or
perl-module-posix, before or after "perl: generate perl-rdepends.txt
with perl.req" in oe-core, so the module fails to load unless something
else installs them. Found by the perl-rdeps QA check and by loading each
module on qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/liblocale/liblocale-gettext-perl_1.07.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/liblocale/liblocale-gettext-perl_1.07.bb b/meta-perl/recipes-perl/liblocale/liblocale-gettext-perl_1.07.bb
index 2a1a1c601a..060191c268 100644
--- a/meta-perl/recipes-perl/liblocale/liblocale-gettext-perl_1.07.bb
+++ b/meta-perl/recipes-perl/liblocale/liblocale-gettext-perl_1.07.bb
@@ -17,4 +17,6 @@ S = "${UNPACKDIR}/Locale-gettext-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-dynaloader perl-module-posix"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

