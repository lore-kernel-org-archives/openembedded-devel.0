Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3018.1796092587396006960
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=F9h+4rHb;
 spf=pass (domain: konsulko.com, ip: 209.85.210.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5175008b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092587; x=1796697387; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZkgN89Yp9P/cchxM5akJGosEuWTfvK96oHPOPk6KPw=;
        b=F9h+4rHbdCeuwIr/mBE43iFtSejR1rrTdmA+BgoUSFqGfG4+EUbYZ7X6cjJd+SjtDd
         9Oe/iBOPWtDyy8VRzI5yJjUp7Gd+dK3ERqzTQ32ReXuRxwwru4AVwxFUUFoZvV/KpyM9
         6QSR7XMNJPqVANi72OXz0yNdnA9fJrIqWfS/w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092587; x=1796697387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZkgN89Yp9P/cchxM5akJGosEuWTfvK96oHPOPk6KPw=;
        b=hiqyfDxLfxgb2H7Jhy/DcZZ87br33d9EPYII03bgBy72b3b0lCV0yR8Xcc9DqbtoDy
         teyE4/bs5jHP5+Q+UkKhiYqu2oSjhoWHMXjKreiveVDe/+eb+sf2JAZZF/BWkwjFwDQk
         Anjun0haf1rz8jeKeUJZSz3jdWzMgN2H6CECqRpzwVREDz5wD8NXBy8Ddcw3EPi+W+oK
         5wazPb7OH1fx5TPZjdkus9mVZqbn8ILDYxIpaRhKrw6Gyp/P9ss+ArYRTjhMvgSi70Nf
         kdu9qG17XCTbDncvHXxsus1t8GvShV/jrGidBihGqq19V1hBnV1SzbRk1fx4M8tVoorG
         VwNg==
X-Gm-Message-State: APuU4Z8CSLJ/QrXLWRmyryPMugWzFkdQvYEwU+XLGvXWCRSCSObp2yzr
	VsRNWLHKwnVTYiGUPhjVTM6wSkrqCOkfSWyR9JH0e8IzvDcjHYxfW3qZTSwE3uux2clEfvgy+7A
	g7YRD
X-Gm-Gg: AZFdTZfX2KI+4UtvlBtlTxVP9Ao7tO71BN6FU/wN9wA+SD43TEXn61JQ36MSb6jQV88
	VXwEqy+Vz5Ujfy0mV5mg8xo4J1RZDY88UsVwsgOjZtJltLfd0pngBALlOqM8Vs8C8lyWPelR6BI
	Y0vVeIpdZ6Gm361u84mMoN541Bimp3HXJ3EhlMYLlCrb1Dz8I/452swn0wN6l6L6RmVtXMKr/PJ
	/2mvGOM1SMeUERxZFpJmAZg7N9YuwI/W8LYtjvRfvrKr2NwsNBdBz2Alevmu/82KnVkFdLF+O8q
	qZFPHshXJVBt7cda9qx7JjyaoWO6A8nqk6mlhtC0hNAdOk3COoxvxiH8SQJrjgxvvK3F2B3AsEr
	nAON5QW7BOjAAM08qIPGSRWqhM+fPEF0RRKjr5gOw8iL3NonZu+XqoKPL8ym3Px/FE8OneTy9Os
	xMA5fQAlA0sTtlpwvD91g8olo2vNheUPvPGPf2+iHyB9d6TGrXOh5UxshIn8hWDRK+5vfl+sEQ2
	dnjU8jKV6/5BxBTpBZnAPs32Moz05h7ONKVp2+l2HqAX5LXLWAYuqt8Y0AL+j4PyZ/2tog6l+pK
	hvw6JNHnAQk4Xy4Z6x/qmwkU3Q4wUapabahtaXa3mLhdmhRfS0m/26tva3sTFbsNQM+oxoKH4Xt
	mtORCF7cM6lIM4bua/TLZkeX7HK8=
X-Received: by 2002:a05:6a00:188c:b0:89e:9d69:c0bc with SMTP id d2e1a72fcca58-8c87d51d396mr26219459b3a.27.1796092586760;
        Mon, 30 Nov 2026 18:36:26 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:26 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 30/31] libtext-wrapi18n-perl: add perl-module-exporter to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:30 -0800
Message-ID: <20261201023529.2821291-31-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133682
Content-Type: text/plain; charset="utf-8"

The modules in libtext-wrapi18n-perl need perl-module-exporter, but
nothing in RDEPENDS pulls it in, so they fail to load unless something
else installs it. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libtext/libtext-wrapi18n-perl_0.06.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libtext/libtext-wrapi18n-perl_0.06.bb b/meta-perl/recipes-perl/libtext/libtext-wrapi18n-perl_0.06.bb
index 0391075671..6b59a6e6c5 100644
--- a/meta-perl/recipes-perl/libtext/libtext-wrapi18n-perl_0.06.bb
+++ b/meta-perl/recipes-perl/libtext/libtext-wrapi18n-perl_0.06.bb
@@ -24,7 +24,7 @@ S = "${UNPACKDIR}/Text-WrapI18N-${PV}"
 
 DEPENDS = "libtext-charwidth-perl"
 
-RDEPENDS:${PN} = "libtext-charwidth-perl"
+RDEPENDS:${PN} = "libtext-charwidth-perl perl-module-exporter"
 
 inherit cpan
 
-- 
2.47.3

