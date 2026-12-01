Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2992.1796092554063551233
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=fc6TUWTh;
 spf=pass (domain: konsulko.com, ip: 209.85.210.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so7102772b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092553; x=1796697353; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxakW1fyr5vy2sEGNHvjShCgiYh/DP9XeyKXe07cuWY=;
        b=fc6TUWThgHG8ATXcOdvm/2vu/GR5ElTbB5vNEta9pXEzITmhW+/M2yjvgK4/kX2dTk
         b+n1yc4H13qn+KzpFRhkCA2XFZn8zdbwRACPu/mMjlDLjUIX5YcxVxeda+OAciKh5HGx
         1j9C1+1/thhVcpbi5U437PnJ4r7HraPyWmLWI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092553; x=1796697353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxakW1fyr5vy2sEGNHvjShCgiYh/DP9XeyKXe07cuWY=;
        b=lZWBn5SuhqoTgdV2U6FB40oDESk+HFBmfqjhESqRM07s+6jpuuMN1W+5k+5SXlAgo3
         9T35S1y1JRWRjmHXMtFyzSUu0oW5/IWEHyah+tUS2ePJvI6QrYyl4vEHmDABQYjVkc9h
         kDYPReqPzV7UK5AuKfOzZCgg2XjnK4e5km274sOBhVF696HnlzMAt8CrKsUazrGISls5
         QBPFfjmKq8TyTVAQRIya0i73Wzh5MObRkCuSc7tBadv/KnbiMseNC/nJxitT88bZkWNG
         Lwulc5ys3jMcJ/uqNEtu7pg5Kfg1JRdWZ1mVxtkEJy97Eg+xvB3S0XYP67GXBlGF9hln
         9+hw==
X-Gm-Message-State: APuU4Z/ZCJgB2Sso2TtMJrYMMvQl63KxbvlgUjK95ZDPbU2XmvAFioo1
	5/Ov6ROEwkTY3ki/vtrAKtTTcZRCF7tOgWMvkG33dxCI638YiK6KjwD0NE1a5pOoZUSSqmv3u2y
	OdmzO
X-Gm-Gg: AZFdTZf3KX98VwFU9Gz7kXQGOSmbUWmH2npDwHCm/4AP6mz73GR2qFxnJPLiX988UOe
	e3aiDlVWeVpgqrBSgV023XxfUbdCPJ6/J5bU6c/MjvI48SpcxUS75uq8gnSkA541x7OVdrHLz+z
	/V1LGxuSRM2TueSvVILPKprWYe2pkPH+wH10tuB/KTUlowfFihDjyQvG+cHffftqO/7FdeO55fk
	RF+xG+0WdOuujApdM6+69it2LQaEvjpJ9mkGNO0OmIntgDaFxkKLDjLPnK6yON1l6JAh5G7e5FY
	50mP4CI+b2rX5shrENOGMMc+yW5+NiOTSD52XZJRgUI6kaJ6RmvmmHkesSOUrVg/RMtaDpnn1l6
	9lDRjsvarB/e1eW0+xnH/gSPPdk0rzCQ7D0k4M3/F2GbtR8Vkb73BdpAj7BYrIHuRWwzbNdl49y
	DoOp5UHPBsr7JLi2DJQVMMRDR3+Gg1EvnuwFuTlLCjiAg0Hf2qWccaLocAQpybBpBhNa7oK7oX1
	Jdo7n71N7nfcQFy5RAkrEakuwqY81Zt6ChZHrzOZPjUZgJbim1xJ5cP/sR3QECPCaQiVMk7miiA
	bRS5n9SbwzHK9TMDE8qrYEXJRsQiKEsM8FRdU7xIirWjUpJ71/RGRVNTG5CY9ErSOvpUHiT3WZn
	CHplBsWUmHWhReDt49VGCct0VK/c=
X-Received: by 2002:a05:6a00:1253:b0:8b5:7fc8:8679 with SMTP id d2e1a72fcca58-8c87bcb7868mr36284483b3a.21.1796092553460;
        Mon, 30 Nov 2026 18:35:53 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:53 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 09/31] libcrypt-openssl-guess-perl: add perl-module-english to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:09 -0800
Message-ID: <20261201023529.2821291-10-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133661
Content-Type: text/plain; charset="utf-8"

The modules in libcrypt-openssl-guess-perl need perl-module-english, but
nothing in RDEPENDS pulls it in, so they fail to load unless something
else installs it. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libcrypt/libcrypt-openssl-guess-perl_0.15.bb    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-guess-perl_0.15.bb b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-guess-perl_0.15.bb
index 03b65cced1..97040e241b 100644
--- a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-guess-perl_0.15.bb
+++ b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-guess-perl_0.15.bb
@@ -19,6 +19,7 @@ RDEPENDS:${PN} = "\
     perl-module-symbol \
     perl-module-strict \
     perl-module-warnings \
+    perl-module-english \
 "
 
 EXTRA_CPANFLAGS = "INC='-I${STAGING_INCDIR}' LIBS='-L${STAGING_LIBDIR} -lssl -L${STAGING_DIR_TARGET}${base_libdir} -lcrypto'"
-- 
2.47.3

