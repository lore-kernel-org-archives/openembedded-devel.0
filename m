Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11779.1796296467034374959
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mhOB4+SZ;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3815912a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296466; x=1796901266; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zuTarkDV4ZihIHN6dprbQ+9m6d3v51GE7ezTELUNl1M=;
        b=mhOB4+SZDnk78GvHERqY5OOclJ9SuhOFodg/4lzwaA5KEUp6mfgN/PTkv+Vm5g8wQN
         fCyKplU96fmEubYJ0AJMC2x6NV5gBUF3FSHKIdag/lE9v6M/CoC9L9NRvNXmUUrh91IO
         m9FeqMlP5e7qKqcfiUaxMU9arLlJ9a/9OLtyPCZJJQNAuKgSYtaAvcD5pvNU/gVWWiBv
         csBV28ZaEabnWpq32CfTlimgNS3ec1xnN0OhO3XFgVOsPQLLKNoWA+g3cMty9xv1SdVW
         zlSW7Ohg3puDA3m6d4kd+s7oZxLxWD0PnzR4YcvzkLBmUFkF5988Hu1XEOqOLm1r3GfV
         C+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296466; x=1796901266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zuTarkDV4ZihIHN6dprbQ+9m6d3v51GE7ezTELUNl1M=;
        b=hZBZrPiP5VwAv/wnVCNBfvyshZtnWhG1BLWeQRbSk6anHJqTTfHJCo6NJ0Z/E5iM6L
         ++MnhZeqw7F/+jE7M1+LOASiW8EtYSejWRVdk6v1zGxXxsC7tMf8/JE0mt01UWgOA5Db
         k1x7g3RAfUzUI+raOIL7GG4QIUzlLOZqZL8+qa7j8wWPUe7sZjNjc0mic5Ccg/Mlou0I
         PsnLc7U6RQUstTihEKvd8rdGoj6tgksXBRC0sxYRab70g2O76mjTIRCvmiPHlq96oGGT
         MNZiaYK0suneEc98njixuKRu6SJanJPTMcx9TmH8INcvH42nbk+OvwxgPYyWtHj6mYyw
         TYLQ==
X-Gm-Message-State: APuU4Z8qquylDy3IJwkI7rR3EgUTKghoRuICj0ZunHmAUW3HCacZ+UM8
	yGr/heUVp9dlljak4ry+F0xC3SHpDvM/6ElAUNYN9qQdYWO0tNoL1TC+4kQGrKNq
X-Gm-Gg: AZFdTZfZQaVYOlYnhLu9GQZWPqmFUH12ZVCWYQvQSGk1hYpWDjl8QuF9wUMnucz4evM
	9MyVb+zFr4FWLqK+OfWA4vOdpe1xnmMRTFVZxNuEFD3dOydQAQYd9DoHp/t6C+BiSP+R7zia13U
	mNjNYYw8yjDb2Cit3aFF1Z22c+1Q+Lo3bF5CZAYiCLRJOVOtiW1rnhobE/KTU7l/pYIXGz33MLn
	gsgo2Ajrf5ediQ3lbHQUVOYF74SMooCcFDdAEbTcA50AyUxgjEDaDAYL0qM9nO43JbaQNmSw/f6
	c/6GVUMy0Ciez/NjxPnsittt7vWiIdlh6nl1Sd76kXTtEMVNOmZcZUNlJy3lCwcK6LmRxn3rVrQ
	85GNrwkm6dRPfJp23xB+dH3an5sN5CLUkDKcE2c9HCzrwsg5wLP9ofMto1Rh3Y+tD4RVVGn5Q0r
	ZbTqzPEibOYjMOQGTmp4HwHhKQP5AOUP7LPYSsT635Dt6M62+vwsyI0O+8tJcmdwJKTMdqf87+x
	EtpoY641GvdV/5caP3cELvTV8RcMT4m1WHxdPNUKawZSUjrt7kQOae3iTJS6UFNgq6YhYcYBzuL
	EYM6/0pDI6fjPmMBBmvtRp8KAjx/3G+DG325bSImBrnRfi0TwR9d4t9IA1/mEoAfMLDqw+6F4Ur
	emYQuLiBHkeoBlUr3YstP5kkV
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b41cd1cd70mr27766813a91.29.1796296466253;
        Thu, 03 Dec 2026 03:14:26 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:25 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 3/95] file-roller: upgrade 44.7 -> 44.8
Date: Fri,  4 Dec 2026 00:12:34 +1300
Message-ID: <20261203111406.4182597-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133893
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fixes: set a minimum size for windows, and fix an error when
extracting TAR archives with 7zip. Plus translation updates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 43f53c815c5f763e8187bc997d0a343c7c52abdb)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../file-roller/{file-roller_44.7.bb => file-roller_44.8.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/file-roller/{file-roller_44.7.bb => file-roller_44.8.bb} (92%)

diff --git a/meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb b/meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
similarity index 92%
rename from meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb
rename to meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
index c1ffe242cd..c51db427a1 100644
--- a/meta-gnome/recipes-gnome/file-roller/file-roller_44.7.bb
+++ b/meta-gnome/recipes-gnome/file-roller/file-roller_44.8.bb
@@ -16,7 +16,7 @@ DEPENDS = " \
 
 inherit gnomebase gsettings itstool gobject-introspection gnome-help gettext upstream-version-is-even mime-xdg gtk-icon-cache features_check
 
-SRC_URI[archive.sha256sum] = "67cada96a2409c859f378e82fbe868b0e9c00a69e6b7b885d542c64ea2a1297d"
+SRC_URI[archive.sha256sum] = "40a560efe9fff957376fd92358580839acc79e2065addbf8491f7a14438c5755"
 
 UPSTREAM_CHECK_URI = "https://gitlab.gnome.org/GNOME/file-roller/-/tags"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)"
