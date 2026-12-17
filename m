Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.604.1797525482460353670
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:38:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gGFZStii;
 spf=pass (domain: gmail.com, ip: 209.85.128.180, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so8696777b3.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525481; x=1798130281; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M+FLtYl3h8vMhLV/wMn/3XPiYk7JXx5YVz10oxBmcuk=;
        b=gGFZStiioaaRACPHQ6RrZQ7Q87e7uclONXBvBtCCvnQO/8XLj8o8QMWn0KE4Gj9qfP
         9AtdA5RZSeV3EdvkbMAWdBvChuVsjL3tdoa0V6nwDjrin4PYqSUadnacPPcMvzF3xAv+
         cXxmgOztZzesRQypLICz2e5ACobz3YptMtoU06T00YphSa3kytb2/FWCieiOPLOqdEX6
         RnQMnkVolpigK6dAFqmg0tTBJDKob1028H8yin/iWUUmDi75icivtcgI4+1nR9Hewu2Q
         bbDh4BnDOOIvEjxwDetchi+EvLBpO23a4N1g0JdZ4j4AJhlJonluNKik34z8cFeEXZrW
         HFOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525481; x=1798130281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M+FLtYl3h8vMhLV/wMn/3XPiYk7JXx5YVz10oxBmcuk=;
        b=LV4Fw85S0PFqZIlZW4m8ZqwmoDjGhRN2tBHYXfElbY7O7dw66XuutwxQugyYdX/Uqr
         6tIWLc2N/oXve9NtbwocoRQa2TVQ2VvR4MdhbnBK0jNQrfcKl6GL0eql4WYLgHQvLjGb
         DaHUmIvKCn1UlSkbEaacn9t4qm8ZmeDqfEhQFIFXnb3wXHthYLLKFjeEjyemV8H4Fco1
         ILzuNNEYifiGcdLJyVpggqHwKet3Y/Sm0FY+rKnKIwG5ulvUSsiYIIYJI3IqImn5LrtO
         mPThadWvXAb4uPYffon0HjIXa0c0QqnAk84mx4J4eG6w901E/l8ieohkVjEZe9kWpAX9
         W+mQ==
X-Gm-Message-State: AB4q+uERHLr6a6ieKYSI6CFao8LM/IprNc90mqfTa3OB2ooDwZVdgecm
	kmEmWXNvqBMKsO6CRcPl3CNWIkkHKHYQtzDeWUYFUnhQFKlfgmlH5FAtDBCmLFKo
X-Gm-Gg: AZFdTZe2tbLaYaaPp2tYo/ZfF+W0VkyuPwbJL7V53/NuJmUpcFyZ8GHdqSsykNdYk0B
	DA2TOqxhKRbGFhkEcPZKWgWw8Nrh4OrPEKjxxQsviyg4KvtTKaxzrzof0tjmJuohOqfHa9g7fDz
	Fd6x2a6aydkETuW2CE5livd8VW1GFWmHmUkuXYWRt+G7cebw49vnFss+SoHhueP7vgEcoY5JokK
	SNOEqmBderbe9AvnFyHfcfoBvs6MeKBdw+G9v0k6B8B15Yp9vgjvg7PnwFDfT+5bop53Uu/sRQC
	KFWmVhHY3hCwyU5Uwdf/ZxJfQw+XDJmUfD/tkEsI32TSlFDUO1YXZfESCKq9Xo6CUszvfb9RNA5
	xOvSkTFbUaFq3WhWxvJcBqTQ2hreRba06FiCIXVlkPAwylwhTK9Q/muZiU3zY/vcwzVls1LQVPh
	yoCIIbf1wfRuUUjCVx9W6QpgxkmXsdOKwuKhOx/NbFd/roxiUY7rGMdMyIdk7d/affKoROjnPvE
	WTYRCYOR/IFT2KerUGCBqBv+bbvak+fhB3BZe2nWF4mPT7YNh8lQxu3vTUfx9k/HYuJXXS7rX1i
	mwoZxFyFBrmfroXmt8n4/IR5IrpUzZrPtYhWkp3b5uoVuwQ0zgk8NIt6u81oY+SOpL/u+wlgutG
	GH0MhMByhSEfaR8TfI3k6d98zzgsrNX8nZe87vx/5bmbkRjPEAcqsxuL9F77bRu62loFFGYw=
X-Received: by 2002:a05:690e:474f:b0:680:b70d:3535 with SMTP id 956f58d0204a3-680bd5adbebmr737057d50.51.1797525481340;
        Thu, 17 Dec 2026 08:38:01 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680ca77aa91sm106417d50.3.2026.12.17.08.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:38:00 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][PATCH] php: upgrade 8.6.0 -> 8.6.1
Date: Thu, 17 Dec 2026 11:37:52 -0500
Message-ID: <20261217163752.2437432-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:38:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134621
Content-Type: text/plain; charset="utf-8"

This is a security release.

CVE-2026-151113 CVE-2026-150630 CVE-2024-8928 CVE-2026-150739 CVE-2026-150387 CVE-2026-151070
CVE-2026-151083 CVE-2026-151112 CVE-2026-150728 CVE-2026-151055 CVE-2026-151056 CVE-2026-128988
CVE-2026-150185 CVE-2026-150690 CVE-2026-150691

Changelog: https://www.php.net/ChangeLog-8.php#8.6.1

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 meta-oe/recipes-devtools/php/{php_8.6.0.bb => php_8.6.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/php/{php_8.6.0.bb => php_8.6.1.bb} (99%)

diff --git a/meta-oe/recipes-devtools/php/php_8.6.0.bb b/meta-oe/recipes-devtools/php/php_8.6.1.bb
similarity index 99%
rename from meta-oe/recipes-devtools/php/php_8.6.0.bb
rename to meta-oe/recipes-devtools/php/php_8.6.1.bb
index 4c0cc80706..30e5295c40 100644
--- a/meta-oe/recipes-devtools/php/php_8.6.0.bb
+++ b/meta-oe/recipes-devtools/php/php_8.6.1.bb
@@ -32,7 +32,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/php-(?P<pver>\d+(\.\d+)+)"
 
 S = "${UNPACKDIR}/php-${PV}"
 
-SRC_URI[sha256sum] = "9e233e38999a89f351a33ae6a7276d1caf5addcba11e09e3bbe3a8d25f411ff1"
+SRC_URI[sha256sum] = "852d0ef985a1aec95c89c68be9c1a09f7c0d1f87f1305984c0441d3a098b2808"
 
 CVE_PRODUCT = "php:php php_group:php"
 
-- 
2.43.0

