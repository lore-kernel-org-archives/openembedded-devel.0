Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3054.1796092544575495196
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Y0PR5+Et;
 spf=pass (domain: konsulko.com, ip: 209.85.210.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1848724b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092544; x=1796697344; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=va5qDNDAtSfqMB5+ngcHQhxhPJw1XKVhUI7I/CeisJk=;
        b=Y0PR5+Etzyty7MHjWE7h58N5bD6E8N1qiCxVG3qJseOGljQZS+Xy5vaX6ULWBch59D
         w0iFRfWBTvdhVBMzG0IjmpX3TLDBBpegFli0VaQ6bQZvDlVfQmf5H6PW+9OU43GZ4rDt
         6mxYFxWRYtZteDAVv+cs5dZPp5eKrCgiX4gWI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092544; x=1796697344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=va5qDNDAtSfqMB5+ngcHQhxhPJw1XKVhUI7I/CeisJk=;
        b=PTyxcJQuTFJk8F2chx9oYwY/aCtRECdQ7lKoCWwJgxQl0ow3TDvPHdXEhY8d/Sxkl1
         +nNy6Jtvv4FayL2K5ZcQCHbRaNUAQRfxRk2lMYkqjLAgVD/1B824jf4+UDvuHKehnUTk
         1ArmUJSz82HU8/O1bQyWyREUONTRgpLPv/VDfEJpQ8JYdqRZu4yp0USTN8mCcIVfI/Ut
         AFMbBv0iZORn4IxmQBHLSwpN58ehT4xhyKVREOUQR22WliR4+abGXdjoafhbAwrS43rX
         cpm2r4JvJB4xWV83TzVuYciMgN6Cu8wRDLOVV71YQTFjUnUI/jzovzwD/fcX4k+pjQD2
         nlAg==
X-Gm-Message-State: APuU4Z8CXwdN/AcAi9agdHVdwKXETTZnZwjH2KRSEuwHDbXXPCPkNfwr
	qxak4FMPA21kvUDW3J0lrHyyWSHch/qntLckfDgjWklETzwlYY2sumxgZNmtBVJJ13HozhNigzd
	BDYA/
X-Gm-Gg: AZFdTZcW+FwqfuA9U0goTXvwqKd3GimoKHGNyCf5MEPZ6CQzSHmtcssOGsWkO8Z/PqC
	RaOZ7zlZXmmpxclAanCuIkl1X0cgurdxFVuciLjzsZ4VhKMK9tRQVxLd3NFSYytvIOrNm9cUZls
	H6Hftf0eTYVhv/33DPnVj6FH8NO/o3RZO0qvUJbH+ixxsENOHRtI5Y29nmZcU97ksth8phaz8xo
	FyKps2m9tXCIvOjclfv/ptOf0b7dRYviZ249g2H1j3mU1oSoMOgr8xY0O9TnK3ODFdAhBLa9X7v
	epFVNU0TJtmqJc/8JkCOakzDXoWj3jekspZKuMmME/wghbIzNCHttHPRSnFVySeoJqdWKw/GPHg
	SLWERZyUIFEvYq7+y+AzM+frMMEoIVBX7uoTz0e8bq6Xi8j+5mY8KsCd+GRmBdUTnBudwmsfYu5
	F2g38VMBEDYwZTrYts0eJGJDBJLDffyvsiBrD8Ce0OCobnbO+JFIYfHOgvPTP2INNSKsVwwGiEB
	SdUxIu9OyDQGF+bmIEbHtX3kAZx0WfzJlMHUs21F7YGygxpKNOub4ORsdFy1HVldumnXmseRWUo
	BEgpTGecAIYLx/8bAcBzSfHiscWfxX4vavbcV0wbhqwsAnfQuL1Nrjtdivckw2zdvP5LfCCZ+hd
	nBwuYi+Njwzn8MtvZMVbv9FoSLck=
X-Received: by 2002:a05:6a00:4fcf:b0:8a0:5d6f:8a5b with SMTP id d2e1a72fcca58-8c87d70b055mr35494930b3a.50.1796092544027;
        Mon, 30 Nov 2026 18:35:44 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:43 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 03/31] libalgorithm-diff-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:03 -0800
Message-ID: <20261201023529.2821291-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133655
Content-Type: text/plain; charset="utf-8"

The modules in libalgorithm-diff-perl need perl-module-exporter and
perl-module-integer, but nothing in RDEPENDS pulls them in, so they fail
to load unless something else installs them. This was the case before
"perl: generate perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libalgorithm/libalgorithm-diff-perl_1.201.bb   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libalgorithm/libalgorithm-diff-perl_1.201.bb b/meta-perl/recipes-perl/libalgorithm/libalgorithm-diff-perl_1.201.bb
index 6ae1bba6b1..9800513e13 100644
--- a/meta-perl/recipes-perl/libalgorithm/libalgorithm-diff-perl_1.201.bb
+++ b/meta-perl/recipes-perl/libalgorithm/libalgorithm-diff-perl_1.201.bb
@@ -19,4 +19,6 @@ S = "${UNPACKDIR}/Algorithm-Diff-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-exporter perl-module-integer"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

