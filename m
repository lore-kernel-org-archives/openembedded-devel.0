Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42640.1796073563731834097
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=N+yXMS/R;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5058151b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073563; x=1796678363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AqozlbNFYB4dP/RqYCcegcPYQYC7fHrOPHw+A/QViU=;
        b=N+yXMS/RlwEVxab8x7TdvK1Q3972NAF1Af/2cxdCxRsczoqk0jzDxX4yCi5o7d36oI
         SSEsTIrLFXj6vxncFGUf2nHBkB8fz4Fjw6k8qe56RkgMUM9BIHO2c98Yuo+FctsXb4Ak
         H+rzXGZq3/13duVvcl8F1vRFA1G5jNQ0f1Gkwnb6hbB07ph/amuvglL9BMC52FZQsQlR
         pgmsbF/VO7cSDXI0TV0c1OUuaDb3n8D2l4NQ4mtDodFV31mImIAyyvxnYd8FEMREgkuL
         9bnJ4ayq0uO8xGs/S95yzKe0NKX92Ehr5nF4PMvRI6wdcY9bIjyKn6NfgEHo89hlprKy
         frnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073563; x=1796678363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AqozlbNFYB4dP/RqYCcegcPYQYC7fHrOPHw+A/QViU=;
        b=gc0hga0dyYPIRXJoW5Avl3F6dtJDKijMgz8hiunhrf9rHiJdT+r4KPDJIZTE8Z8sVp
         +JjNL+sINYISvjneei7RhQAXZPCWGrgR6UKyg2pn9Ja8Cf70/gfDwQdnZkKSIyXsFUEp
         GufOsa8yUM42w4WThGxZ3Es+zeCuCAU0gB4Wq7RbEfqH97J/al2g+n2PMaCDiyhqxhX2
         smqB+Hv2BICjo9WBg7Mn4G5QT4c+3IKqMZRzHN6RlPlglKV0Vn8K/VG5P07DB1pmSAHn
         Svx8KNShHGBvi61B5ne8gUyWdysO3gA9WXgBfErRkg0gcEveiwiYQaeAhA5SVnLm4sgp
         xUvA==
X-Gm-Message-State: APuU4Z8EJQMtFjqxXphXKCfzBywosaqSjippkrvhN0r9qUopNQNJbRi0
	S6gBybJYDDO/RlrzVmsNfSjY8Fq7vy8dDNlKTUacU5CTcP3bboQfst307fqwIUiM
X-Gm-Gg: AZFdTZfB46mb0kRSjZpHhiQ/klGdLURpG3CvuLrEm+/qiLy1lxE7PYCJQFa1P8hNIsg
	fk+CsagYIZQKg8n4thDMd9GPAKHSJiVGt/H7FM2lf5iNJL18t1ROV1LL+1ytaQmu2wZxnqJcMUP
	9Izpy620krDKNb4VlUD7NSWYcxyQWacWKiR6UQqunt1KerI4q+c+FDi6ekAOvjmKEOYcBhP31am
	LxZyjvmyb2UAajhl7VjC1oEmtbDIi/+Y85j7eDIuDq37aYEXEl+7FmQciKRU/5Rure75xTQ/XdO
	2kETgdXrtgV6cS2VXP5EyZO3A6U2HXn3zcvF5Gji2bkKunb5DjqUlia8jPh1iTUyqV49HCjOgaB
	0SFuXjT4rUdXj8MFuI6p97F3M6ijK+3zDgephWoPycO7a0sj6rKu+LkCwytwbjkl+3VWlEfhiWp
	n6JOYLZLvnrCRH3LV0SCCK/xc2tBPAYhIAtgpOwDyvjJIqV3rJI27NhZIAS1WxH+tpdkD5BMoBe
	mm0hdiZGXh6W2isUtaxKmzxvV71nZGyzbCR1FqcWob3V82YIzjUnKz8rNCn6AeULifI/ilSnwFA
	EbDcOpX3ciDQ50OdqMqUkuCPUfhQwVba9zAUQixdCRcQeJPcs2zHrg20lWJUFyujZ7TKpQwHW8f
	EBu3ihytV/Cslsmbjg99Mz0Uz7DfKtuW5Dj6zDAAExz0uxQCku4G7S1dtfV5LnetY8BV/fdXhU4
	uVaWngDWnWdsUCTOruNcvd3pkHxmw2J7S8+xRHDylawi5H9SYFEj3obO9D7N6r19lDbOSVbUMWu
	WRLugY2ite/mdzXFTQ6N3jKOQiy9TweMFyYRrXcQn7SkLkpOZQWnUyNlP8jkn0P2Rh/wCDnNwZi
	lx5Y9f62Y/UVFH/HkyT8PI82Smo=
X-Received: by 2002:a05:6a00:3d44:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8c7ddfaf85dmr26276782b3a.30.1796073562956;
        Mon, 30 Nov 2026 13:19:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/9] psqlodbc: upgrade 18.00.0007 -> 18.00.0008
Date: Mon, 30 Nov 2026 13:19:09 -0800
Message-ID: <20261130211916.1887290-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133599
Content-Type: text/plain; charset="utf-8"

Security fixes:
- CVE-2026-138404: another local user could read the driver's log files
  or make it write into the victim's files (incomplete fix for
  CVE-2026-120066)
- CVE-2026-138405: the debug log recorded the database password under
  other spellings of the keyword, and the length of masked passwords
- CVE-2026-138406: another local user's pgenlist.dll could run in the
  application (Windows only)

Other fixes: a truncated SQLDriverConnect output string is reported
again, SQLColumns no longer returns negative sizes, a dead connection is
reported once libpq has given up on it, and the SQLSTATE fallback for
string conversion errors is fixed. Batched INSERTs are folded into one
multi-row INSERT.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../psqlodbc/{psqlodbc_18.00.0007.bb => psqlodbc_18.00.0008.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0007.bb => psqlodbc_18.00.0008.bb} (97%)

diff --git a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0007.bb b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb
similarity index 97%
rename from meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0007.bb
rename to meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb
index f7d04d380a..1905f2d812 100644
--- a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0007.bb
+++ b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb
@@ -26,7 +26,7 @@ SRC_URI = "git://github.com/postgresql-interfaces/psqlodbc.git;protocol=https;br
            file://run-ptest \
            "
 
-SRCREV = "b7fb29e201ea9449209923ff3f84e1c3d640b912"
+SRCREV = "c9f8985d5e339a44caf07da68d353b8ad0e3ee6a"
 PV_WITH_USCORE = "${@d.getVar('PV').replace('.', '_')}"
 UPSTREAM_CHECK_GITTAGREGEX = "^REL-(?P<pver>\d+(_\d+)+)$"
 
