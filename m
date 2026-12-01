Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3004.1796092568249435209
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=si2+Egee;
 spf=pass (domain: konsulko.com, ip: 209.85.210.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a05b210703so5255871b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092568; x=1796697368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAMWGNSj/Cc0B+q3qG3It3FocOhx0UgS99hOezck/dM=;
        b=si2+EgeeyOlIDzmCNevJdNDuGaZrD4RO2ZOgxciiBQhOXdKLJ0gIDpoYMuuobRw7Lm
         4POPgrQ0aT9wzIyy3s3Nmz1sJFLDQQb9g7FQLkjXZ6HMMt5+kxn5jJs4HrsKvvNfmy5D
         ALj/IN2uBaxptShZO1+HoPm86W8wWbL4PqWq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092568; x=1796697368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAMWGNSj/Cc0B+q3qG3It3FocOhx0UgS99hOezck/dM=;
        b=PJDuptw07TmS1W2VbYmGwNjpRs0buQzLiqTuSCafU4BqoDQAQPF25ehfloQ5kcVLVt
         lJBBdQEIa1qMT2Xtk+pf89s3gMqFYC6MlayCI5jB1BUJb1MMCAqEuDA9medMO9PM4nTh
         U6RLrsHuJcf4Yo/pn2xImI6hOSIFj0FIQyrZ4AHlAXlyj2+Ckesa+xIFo0NdVjuNBWKz
         I3XLgjnQo+4BUDbBXIEeInVo3YsM4o75XxL5zLg7oPcTlEmicmnKxjUDJZT6vQg7POTj
         6qWnf/sKYM/VWuJvmNB1Bs48f+Pvk2VaZgRVhbRdM+vL0d0r+MBIO03LJvIVhQcou3No
         Rb9g==
X-Gm-Message-State: APuU4Z+WaYZJsL2ccv4QUAoqQx9J6dB532K4weXgYhjNay50+p6ubzwa
	e1+gB9tOFWqgdQeJ3HablIou8KIgFRjtI9mOhSZjQM11sqKKvQGY1HWmctwXFTP1IpljDyD1aq2
	mhKMb
X-Gm-Gg: AZFdTZfwUNlG2BUUacvUkrCE+LJY+cbtysp+P+GqtXxr03J5CgT4yEE2Xy9e6MtX+/0
	QI6MmY8SsZAQyt7gOqD40JyShPLelJWAQyheGqNQbsEVtzbPX+yuEoOPJm9t5ssJvG/z32/X60F
	KswaJusDmC1t1Uv2SdWegEDcpvmvOAjHiZbH9gV7GSaP6wVuTHcxDFKXfAUlo6afsQ3IHeHpYkC
	g0jACaRUxiNFA53oppf7+V6FJ33EfI0/3joYsYN6P/eNkWEh4hD8GecJYf7RW8lJCT6WtTJQdSl
	RYt6tPeiPHRGR+hJUgvIqlCxulr6lnF3n8NPIHcr0YFBknxSFE3Za6Y2EBObbPf9J0rk8ZSpnKh
	TJJFv0kZ98NfGi8fb2SanhJ2zG0IaZzBX7ia2fgL+iz0tG3oIp1lGQCLLBwQ5StUbisHdgdl7nK
	LTLpVEMa4ZF/6jigc9EMh7CcY1zO2AGG6Acsbweyqm9nRl1avy2QB830Z2enCkDfeJWm8/q0Mji
	/dDVPmAl8GPpbgCu2CUf879mvz1ILIZEnFez/rvmpw3ZdeNYOiVq1f4mHPuVwO7mUTr54b5Nagd
	7wZn76JuRcnl/F91mNw4Z/WwSQ0Jnmj6jHj4ipaaxLINbYYYeKVog3wjnldiLth5z7TniF3fiI+
	KKMFeS7SSeZ+v567n9B32UoOW20I=
X-Received: by 2002:a05:6a00:883:b0:88d:5832:d96c with SMTP id d2e1a72fcca58-8c87d327300mr34743028b3a.50.1796092567616;
        Mon, 30 Nov 2026 18:36:07 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:07 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 19/31] libmime-base32-perl: add perl-module-exporter to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:19 -0800
Message-ID: <20261201023529.2821291-20-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133671
Content-Type: text/plain; charset="utf-8"

The modules in libmime-base32-perl need perl-module-exporter, but
nothing in RDEPENDS pulls it in, so they fail to load unless something
else installs it. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb b/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
index 905909afa3..ce02db3358 100644
--- a/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
+++ b/meta-perl/recipes-perl/libmime/libmime-base32-perl_1.303.bb
@@ -14,3 +14,5 @@ S = "${UNPACKDIR}/MIME-Base32-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN}-ptest += "perl-module-test-more"
+
+RDEPENDS:${PN} += "perl-module-exporter"
-- 
2.47.3

