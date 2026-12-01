Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17870.1796149599138448852
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 10:26:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=B8icy+Nu;
 spf=pass (domain: gmail.com, ip: 209.85.215.177, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3679589a12.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 10:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149598; x=1796754398; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1J39jnpHQ985Rz2+c15RVpmYYxx6G3qhrs4CyYKYfJM=;
        b=B8icy+NuMUrWKDdgJ98HIheGh6Nktu9BHEimazkTvrWGfJXCnTHqfrKwPhB8jheGIl
         gKtfGbbzykQlJJGrKP+ZIcHN5Y7VCa7I+qvgEFpUlTaoLNnDLe+aiG8bJDny1uoxq4Y7
         8wZDAQSva+JnJVJvN6hgpqdBhNXVsxf2EmeQl8N6TWL8Mlvv/UqFzGErJV2aypPwUp98
         eMaM8x8qgU0kfTtAEgTZjvpOKeOjiLrz72qMEUEFW3RHTMvooLUQZB92Wtpl/TIJhkqP
         qfYVlAHdgrDTmZDIWJ7gmp54XpKOnBtcsk+d92oUEkzS4xxEDevCZ6z3BygTq+E8Fp56
         RjrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149598; x=1796754398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1J39jnpHQ985Rz2+c15RVpmYYxx6G3qhrs4CyYKYfJM=;
        b=nO3gQGa76kYFEs6C+01/NfzNmkg9SBD95Lfgh47JtKt2mLfm6vaKY6L6jVhFPsZugB
         d1CB4wrFDKBaAe34m/k6hJhTzeaztDgIbnNj0fdGG0hSwxDz4QZPMq2MoYH5xORhVfSx
         exy2k91XWzklmKYAKfiwnaEBHC0ZB3is8A6UsDzVRk/oC6OXQA+vzZtcH7JR+xzCqHbu
         +HxfWRo63a8ooZzmW61WhOAjQYEbSw4/n5eK68X54NDRR9SR0jbp2pIpaGyMdb5Tm1CQ
         bfMDi2WJMYkbY3o809tuoH0k0l1NMmm8J5Wg4Fqd60XzCUHmsDJo4271Xrm7zblo1vq+
         onLA==
X-Gm-Message-State: APuU4Z/HHHV9c6wQ0r8DSy4ooh812cs1ADeEmfVHOowk9LCt2eX1gjAv
	6aoz/vyrYnp5JJgHCYCoJw5pXcxnu4NltAQAz3+hpH1FQSCH9c1g9uJ5D+4D5bzXvhAqAQ==
X-Gm-Gg: AZFdTZdgVJGOYU/b8SiEgsKo7rcy1K6owd8KMOcFKf0POBt6H8t9Rvg73BaQrlaGDr8
	CbQZJsQ/BKAM/LqvP+rH1Njv0zDkjbtDy2Y4c5F/Xq0dUqOaoSeyBS++C2DArRS9raHpRvvt315
	X2NRVGWr95L2DyfFe0bzEqdFzDZ9TZgpVJce5ZbwOKCuNxIEg2onJt1oLWx9cIGhYceWp5O8uDO
	gnCCJPa2c5VJSZmdBAfhHljIyEJKsp64XBw5l7j1XfXZzOwIy/qnXkuO71TK0oe9tz12YwkF1AB
	RTM5brymMi5jrbhCXSZM+o393JSmVA8paDTGBYDVg6uw2dT/SjN6CDc+aGF3OGbttMdw1z+vzfv
	QAyaRlf40shvRi6JFDxpovdQY39x1nGnp/6UexB3xwBlii9+5HcN8oOijuCEXwQcVah45YrDE6c
	Kfe6w4Uh8ciLUZ78lBpxStKHS96szxWNTQ1VBWbAfyVI2gO6iQYW6NsNS131NxsosN5b21kuinX
	AKKFVtl2z9gzB7jYqeHYrcyW0kkR0gBZsxXytfgsOdk2gcFRYroNbGVUIF7UB50M+0q7Gxkh+69
	R9e8S5mu5xEunCmHFexE7OdaxTx3xmD3PR8W6EfyrILN8ReTCrSks1p4UNjJgp8=
X-Received: by 2002:a05:6a20:4315:b0:3fb:6e73:ce48 with SMTP id adf61e73a8af0-4014bc4b22fmr44322296637.48.1796149598389;
        Tue, 01 Dec 2026 10:26:38 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c272sm20729016b3a.19.2026.12.01.10.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:26:38 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] orafce: add recipe
Date: Tue,  1 Dec 2026 18:26:37 +0000
Message-ID: <20261201182637.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 18:26:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133756
Content-Type: text/plain; charset="utf-8"

Orafce provides Oracle compatible functions and packages for PostgreSQL.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-dbs/orafce/orafce_4.17.3.bb | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/orafce/orafce_4.17.3.bb

diff --git a/meta-oe/recipes-dbs/orafce/orafce_4.17.3.bb b/meta-oe/recipes-dbs/orafce/orafce_4.17.3.bb
new file mode 100644
index 0000000000..5e9887c79a
--- /dev/null
+++ b/meta-oe/recipes-dbs/orafce/orafce_4.17.3.bb
@@ -0,0 +1,16 @@
+SUMMARY = "Oracle compatibility functions and packages for PostgreSQL"
+DESCRIPTION = "Orafce emulates a subset of the functions and packages of \
+the Oracle RDBMS, to help port Oracle applications to PostgreSQL."
+HOMEPAGE = "https://github.com/orafce/orafce"
+BUGTRACKER = "https://github.com/orafce/orafce/issues"
+LICENSE = "0BSD"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=09c24e9e5dd91a85f42ad51e37935780"
+
+SRC_URI = "git://github.com/orafce/orafce.git;protocol=https;branch=master;tag=VERSION_${@d.getVar('PV').replace('.', '_')}"
+SRCREV = "c03eefe5fcfe59c4a5b564676be3ffb33e191e5d"
+
+UPSTREAM_CHECK_GITTAGREGEX = "VERSION_(?P<pver>\d+(_\d+)+)"
+
+inherit pgxs
+
+DEPENDS += "bison-native flex-native"
-- 
2.43.0

