Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3864.1797998888891507073
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ewOlb9Sq;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so768505b3a.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998888; x=1798603688; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdzJiCrYrlq6OWfkKlLtz+fcs5WIb+TxGd9arxE+k2Y=;
        b=ewOlb9SqGgqoPJNPjcMNgaaKMGdzrgXxxW/2iCJwrk7iRwJcX1kB0uQHf8U299dbm6
         fmysRvmaUtmZF5KNvb9mNPoNv1IYb5mnUjKfUQpTMD4IRAvfW+wW+4ypC0hw1ofWgOCY
         Ivp3rLdlikjwwQYl0DoFt/AY8rUYR325IGGTKyqRSXQ4/6qqWN8AFO7XItX11f9mhc+/
         ooKL6QJleYh1qC/h1kaaDfaCJbEWZuh5UYNseWcfxLb9zFi5xQkd1XagZ4S1e3g4XlaQ
         6DgofJMqsNBsahn42QfcxE1H7WWE2fKgA2xAZ0WtOP/iP+9wDHT1u9d8taVrDNM2eBwR
         1T5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998888; x=1798603688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdzJiCrYrlq6OWfkKlLtz+fcs5WIb+TxGd9arxE+k2Y=;
        b=e67A++xLYrLt3QFL1FI4DKI3L9WDDAFvGufBvhJAJC3AqezSCuG6rBrm33c0S7kWFW
         dpDFiQAWGRDu3+KKy/rStRfe0Tr8ou5+vxQNpcnr+94kaJSdoa0YarioLRQzibpRZXs1
         k484fCGPhQ7VSKqh5EZb80mV28WNmKXiMvg3StLZCBLbZVSYB/jZuB55YWedn+0wipd9
         LT+I1FXT8oaxIo6TqXP0/6hvOhKZK2j4dSFdGN7+YXqEinM30dDlJP8SOSks4YpN3elF
         zIAwRjphqUOOT0HzmOPXwtsAz4X6vTmRuVay2vuIkdKnQ5C6aKzQXfVif00n9Ys2PSA6
         md7A==
X-Gm-Message-State: AB4q+uHgCiasPEM/8LN9Ck3vdjoEqNKpo4STWJaYtHCe7JkwY8+NzHb4
	kfA9T0T/xtEtCZC79iyEtly6xe1L+AgCkxWRDmd0MguNDDMIeYwE7kycpdZXDQ==
X-Gm-Gg: AZFdTZeQHd6xi0JZipuFErDTel7j8G3VGFBRwepQLvuh2/8+wRbKb7APktN6EwemOXp
	8S4jib+2PChGyFkANmPSFlEu/Twc0HQxCe20ucwGYyIj3PrBF9hXG4Wy0C/DkczGT8qfxVc1kNU
	2HGSZhsEvte0F9WsfnQqPpdsnyXug4Aw3T85xhKK2/dwL8+ucfBC5U9IqwTcohoCt85kMNYptk1
	+PMt0tFBWBkhJ+TqoTYrvLvOWFToaz4kCT8aipff6/VN2T315w3lJTkd2iTofMnnuf/zzXOpf8Q
	L9R2Qu1V3Uvwz7cPqSxatCj3NQQHQ0fXwknsZPfOwRxZCb/ZBYl+3lLkhPw+bMQdXHpPFvicDtp
	2rogwP5z2NrUVK5LKet4zDiVXJlzbMUcSUxX2GxVk20J5HfbTM+BQTl8Dnq6caD06JvwTxYXGAd
	o0i87m3cxeN7CzqDq9lgBzAMtOYW93G4CwBaXz8Xpm08m5G7jNqOophGrEHWs9Xkfh+FHOGx2hP
	9GS8v+8UGVQTgixY5nNMkNZHi9tQClrQq8QX8JX/Ab+LpgggjMLquQ1lntWbhx9i2uvDIrwNVaB
	D7f7Ens6eFSZgqOmCcX1vDNkodYjMsG6J7Ilz6VSS298HELuffefgFXzbhRY7HWnBuVl90wzaIv
	fbDmLRDoSTBi2N1piEjddznpFEf6WExzLhgmmope8CmI3Jg==
X-Received: by 2002:a17:902:fc84:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f77215dc57mr33530985ad.52.1797998888241;
        Tue, 22 Dec 2026 20:08:08 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:07 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 10/39] cockpit: upgrade 366.1 -> 366.2
Date: Wed, 23 Dec 2026 17:07:04 +1300
Message-ID: <20261223040733.814184-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134903
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Security fixes for CVE-2026-125672, CVE-2026-91150 and CVE-2026-91151

Changelog:
https://github.com/cockpit-project/cockpit/releases/tag/366.2

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../cockpit/{cockpit_366.1.bb => cockpit_366.2.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_366.1.bb => cockpit_366.2.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/cockpit/cockpit_366.1.bb b/meta-webserver/recipes-webadmin/cockpit/cockpit_366.2.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/cockpit/cockpit_366.1.bb
rename to meta-webserver/recipes-webadmin/cockpit/cockpit_366.2.bb
index 3aa1f155e7..10d6e3107e 100644
--- a/meta-webserver/recipes-webadmin/cockpit/cockpit_366.1.bb
+++ b/meta-webserver/recipes-webadmin/cockpit/cockpit_366.2.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
     file://0001-Warn-not-error-if-xsltproc-is-not-found.patch \
     file://cockpit.pam \
     "
-SRC_URI[sha256sum] = "514723bdac652ec1fb55d0288ae775799e784708f34a5db66b9d8984c4ac4735"
+SRC_URI[sha256sum] = "6f8346d59ed5dee3cc3757781aa6cdfd3cf8ad04f7b52aae2e5d589db5f92f63"
 
 UPSTREAM_CHECK_URI = "https://github.com/cockpit-project/cockpit/tags"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)*)"
