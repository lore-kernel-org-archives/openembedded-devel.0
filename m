Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2385.1796090152306992783
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gDpT/Pid;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so97675725ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090152; x=1796694952; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jtCEa8mIYh8lnkGz9K+xwKb1kheC3AlRyoe4GB4vBY=;
        b=gDpT/PidMZFydDT6PJx0lfAmKFMcoZCcnui7srHtjm/Wog0vAh3ylSf6BkrZKbCDYD
         QhnkTy+0I5omzZIDA63ijIBTmv+jg61HkdcZel5cK3qE+1sQn49mxfTtxe+hYkiGzzJA
         Zg8yoGzfQ7c3U8szAUQI+vXY36tq1EVm6OJM8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090152; x=1796694952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jtCEa8mIYh8lnkGz9K+xwKb1kheC3AlRyoe4GB4vBY=;
        b=yubHg8HneMuuDHlgTtN0lCIJhzsikG0UVIFLrEvpvIVfL6WYpWZYDZ5vU9eL2AGbw+
         bs+We2bEnpW/ViSdzLLTvbX2azlSb7Czn7Xceek/pkqH0Lv55dKEx6SFLGNc8DSnnQg7
         4skwqgydSUDzrMEWH4fTiVYUMTPLYaSIkmkEzaSi+0aTg/m2mQTcHcPkRxaXI59DBaWf
         qWUCUtIkiZUrJK/3C32I+kUcPqJGHLKmtggrXwoTSfvcOdmnogMEcKoesDq0zJnyujIR
         fPOGxYkjGpJOfYuot4sSdK3Ozy9sdao3UVY/BP8743j294yR4uZK4tbdP2aWFF0M4eJG
         9RzA==
X-Gm-Message-State: APuU4Z/7fzxrQ8tjB6q4xed6obZYq9+ooj4qW192BIGXhJHPv5+Gu8qn
	I9wxAAozMmBTvXNzJMBoTPXBQE4jsQBTkyqpOoqUSLWM2acZhzrBhZ8WahhL+CnGHypdq5RT4DG
	1inL0
X-Gm-Gg: AZFdTZd2Q1ktDgwqpF0GDOuvTjLaKMbe2mRFlYsbKsyBI2L+fsIXJvRLzL3ncUg9LON
	EHqn4fPBjdkmuzKYeE3H4ixHn+y5NjzcF05WCT5PkQIJZDF/dmuVPKPRKdvttbGczfC6m7MdOVo
	JYhH3o5KsQ9/zRL9jtXl9kNpOqGy/J6Y9OtxexrjwM6Pe7FA60Vitrj14lncSVWhCfmwsrh+S5u
	nIMru0C0OnXQkUG/4lsfebsy7CpCHrStYpzcqhioIp8A2iy6yGvGuy9MSX5B0+x2yX/emO/mFpA
	HbXgoIqs7RqCilMQMG6C7xHZgS/PjKlGVYFe8ZqW6mQ3FV+QnFfY1/JY//rCfZcfOaIiOP2nen+
	N5m6jdKgQzTBoLFe4Lny2NQrla3s6ZzXXrMU6ELQwOR/VVwmXR6cEVIqKKsZaNv8/mpotc6ISZx
	6YrP/VLzF6pe3olJuM/HjOouaDHTDhJNm/ByldpXxsaonuMkIXPQesKlJtnxhEpd7F6RIx1y1G0
	gb9SmVY0+XQCRojZerw72QqqVrXk58Pw3HrPEkeNSIrWBjeoDuR0kk1kTJHIhiTzMG4Cc6am1WP
	+hcBO8fVVOZsbP4w9RG6qdYGJFkUIUrHbqQs+JFvVbyVlhuGA0r/MP8z/9CJpJUKdpsAAYGHVfo
	QW60xXGBHdAwd4q6fA/gScVhgnSI=
X-Received: by 2002:a17:903:4586:b0:2ed:fd82:e905 with SMTP id d9443c01a7336-2f03f207db7mr388713475ad.31.1796090151710;
        Mon, 30 Nov 2026 17:55:51 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:51 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 12/26] libcrypt-openssl-bignum-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:25 -0800
Message-ID: <20261201015526.1956497-13-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133631
Content-Type: text/plain; charset="utf-8"

Crypt::OpenSSL::Bignum and Crypt::OpenSSL::Bignum::CTX use "use base".
Nothing in its RDEPENDS pulls in perl-module-base, before or after
"perl: generate perl-rdepends.txt with perl.req" in oe-core, so the
module fails to load unless something else installs it. Found by the
perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libcrypt/libcrypt-openssl-bignum-perl_0.09.bb   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-bignum-perl_0.09.bb b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-bignum-perl_0.09.bb
index ad7b5dc261..437b3e94f4 100644
--- a/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-bignum-perl_0.09.bb
+++ b/meta-perl/recipes-perl/libcrypt/libcrypt-openssl-bignum-perl_0.09.bb
@@ -19,6 +19,7 @@ EXTRA_CPANFLAGS = "INC='-I${STAGING_INCDIR}' LIBS='-L${STAGING_LIBDIR} -L${STAGI
 inherit cpan
 
 RDEPENDS:${PN} += "\
+    perl-module-base \
     perl-module-carp \
     perl-module-dynaloader \
 "
-- 
2.47.3

