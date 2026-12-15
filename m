Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.99399.1797340133730302249
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 05:08:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=bkYEK6Kc;
 spf=pass (domain: mvista.com, ip: 209.85.216.47, mailfrom: vanusuri@mvista.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so338470a91.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 05:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797340133; x=1797944933; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=63LBDvZtX7k5jkAqwkuRD8lOVgw41fQ9a+L8bIveE9g=;
        b=bkYEK6KcgWoVx2KoBNUgVXx6zjHEaRyvWsWGTsU+SCFcKUafrwbYcQQpErwkvl8LTV
         JxYESms0zH5OAF9ksfevJYw8MLS2cwA9tNUd9MAQFpMn9DsO8tz14J8RWlpnwZczy8tI
         NfG+duVDRbXFmSTlvRIpWTRHJxaV/BJsz7djo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340133; x=1797944933;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63LBDvZtX7k5jkAqwkuRD8lOVgw41fQ9a+L8bIveE9g=;
        b=nShsB+1j1k2eY+/aCDN1rwJVJqJkeHbbpTAS/Pl+929ZoFoZF//by7rV3DY+ThMK9J
         F/EfvZUB0vz4PcsTc75PsSKzBl7Sf1A+aWgsiFb/LYZCiCM+8EKjtINRuJk6uQNCJRkN
         +PPG7qdgYtzRCpVSJreWWaqsolB87gKAWWtIasTF0EggRfVLHJb5Tx2/hesCdlaLr9jZ
         nqu98IVKOhLIcTHK+QiHozxdRmTIGW1mgNFamFBVqtoHngQ9DUwwiaMJtA34rk1NOg6x
         +I5BJWo/Yw4yIkr45U0sKrAM3MblLgX1nk0bPTQwrAVEIsiIwHMEX1q1xSCjSb97FfS6
         kuEA==
X-Gm-Message-State: AB4q+uHGX2jKQyMAtcrsQRABT2+/N8yUypoCttxBOHAKt1+dRv+ljDjD
	3XuUyRRekG1yXgkTvePJ9Xl8YUZpvsxHtFXzEhe8+5PXnoOcm5tMa4EON7DmXb5x+XjyVI+cqo4
	g63ut
X-Gm-Gg: AZFdTZckiK/zwJ48I8uFDj2kG9uQqOvnPdghp5SBsG9AvffthVDOvrUxxTBbXEKphv3
	rlLHAQ4wps+gymnmMyW1AWOx9st+9xD4k7b1cRxBnUvOV8n3Gv/k2AaOMlDRuaiolDx4rNRL8Cs
	HFDyz1uzhShSwJLDPqETeVrAccwDG/ghMAxIxMZ3JWHJy/ji+6lMlF9Za+0agmwnNRoAX9xLL9v
	wUxGmBM+1iszFMYJpY9Qkj23YZhT0CUYlGpGcli9XGAXHr+0zxjzKw+1WgqSoahe0PZaLz8GOxE
	XucDjIR+fui+fDPO9J8wgrswVpV6JoViv55FGC5Qq0G0mDc1y6CkMafCh1CfSj5/I6q8RpvUFuh
	3cPxjZp5Vc81cNI2KzDVUsE/Mr2wqyyXbamiPsYRrnRlkEWxeeSPzN/4tRaOtDmYrsQ1IM8Kk9H
	7UEm+oIF2EEI6P96kLchZOOA6SiBEcrJji31A4fWeeVSwn2Zxdj8Dr72yomG3pg0oljn9pz3u35
	PUqyoDnZa8apCjy784xXo3uftg1UMK9/KRAvf8YdP5woJCooMPu1DLwZEehIWlBW4aUxiPazT8m
	CBVdy6AUgvNA9elwF1lBpSFEuUEN3gJg
X-Received: by 2002:a17:90b:3ec2:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3b9314c856bmr2012831a91.42.1797340133041;
        Tue, 15 Dec 2026 05:08:53 -0800 (PST)
Return-Path: <vanusuri@mvista.com>
Received: from atlas.mvista.com ([182.74.28.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352f1945sm3791496a91.14.2026.12.15.05.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:08:52 -0800 (PST)
From: Vijay Anusuri <vanusuri@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Vijay Anusuri <vanusuri@mvista.com>
Subject: [oe][meta-oe][scarthgap][patch] postgresql: upgrade 16.14 -> 16.16
Date: Tue, 15 Dec 2026 13:08:44 +0000
Message-Id: <20261215130844.400586-1-vanusuri@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 13:08:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134467
Content-Type: text/plain; charset="utf-8"

Bug fix releases
https://www.postgresql.org/docs/release/16.15/
https://www.postgresql.org/docs/release/16.16/

Refreshed 0003-configure.ac-bypass-autoconf-2.69-version-check.patch for
16.16

Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
---
 .../0003-configure.ac-bypass-autoconf-2.69-version-check.patch  | 2 +-
 .../postgresql/{postgresql_16.14.bb => postgresql_16.16.bb}     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-dbs/postgresql/{postgresql_16.14.bb => postgresql_16.16.bb} (86%)

diff --git a/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch b/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
index 6c6a2c3323..fbb92988d4 100644
--- a/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
+++ b/meta-oe/recipes-dbs/postgresql/files/0003-configure.ac-bypass-autoconf-2.69-version-check.patch
@@ -18,7 +18,7 @@ index 9e30e42..4a5937f 100644
 +++ b/configure.ac
 @@ -19,10 +19,6 @@ m4_pattern_forbid(^PGAC_)dnl to catch undefined macros
  
- AC_INIT([PostgreSQL], [16.14], [pgsql-bugs@lists.postgresql.org], [], [https://www.postgresql.org/])
+ AC_INIT([PostgreSQL], [16.16], [pgsql-bugs@lists.postgresql.org], [], [https://www.postgresql.org/])
  
 -m4_if(m4_defn([m4_PACKAGE_VERSION]), [2.69], [], [m4_fatal([Autoconf version 2.69 is required.
 -Untested combinations of 'autoconf' and PostgreSQL versions are not
diff --git a/meta-oe/recipes-dbs/postgresql/postgresql_16.14.bb b/meta-oe/recipes-dbs/postgresql/postgresql_16.16.bb
similarity index 86%
rename from meta-oe/recipes-dbs/postgresql/postgresql_16.14.bb
rename to meta-oe/recipes-dbs/postgresql/postgresql_16.16.bb
index 36134bbd15..724074fb6c 100644
--- a/meta-oe/recipes-dbs/postgresql/postgresql_16.14.bb
+++ b/meta-oe/recipes-dbs/postgresql/postgresql_16.16.bb
@@ -11,6 +11,6 @@ SRC_URI += "\
    file://0005-postgresql-fix-ptest-failure-of-sysviews.patch \
 "
 
-SRC_URI[sha256sum] = "f6d077142737920858ce958ccdb75c6ee137a63b5b0853c70693d401ac7e3471"
+SRC_URI[sha256sum] = "9d5cd8633043b75740d5d59749c6b7365e6aeb53c47098b1a5e80bb18f87881a"
 
 CVE_STATUS[CVE-2017-8806] = "not-applicable-config: Doesn't apply to our configuration of postgresql so we can safely ignore it."
-- 
2.34.1

