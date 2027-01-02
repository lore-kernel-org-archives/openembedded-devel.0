Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12284.1798908064847393413
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zs+FKdet;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso19314781c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908064; x=1799512864; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GZ+YrwwWv8ijlXCiRLdwyTFwsHSgG4nWiN1g/npoe+o=;
        b=Zs+FKdetems9Tu0LdUneueKcMDy84uK9qlGOST5O8MKuOz0KmCyC+dNHIaFZq3VBoR
         xmk85DGxCySX9pNWuaKC0JOgLPViIW9axmrE6vHEXx64PfkTg1IOOiMjsuTU+FxJihSr
         tsB0pXH+zz2f3yZCw/WzH1Gmd3BbGrzYdHPxTlYnDWZIdEVA1FuJUXFqrTkIccu7HhdR
         gRZvM4ZgPD4dWLjqhTCc2qoXItH/2uZKRi9SbTy3MDfR+Jjb/dkbKlprJqiMrp30M+x7
         i3qoQoVEnXhjCzEOu3lgW3cd4US1n75Qa8jLKeSfyD8ycbfJWh14S8vmzivzh8M9Euit
         KFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908064; x=1799512864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GZ+YrwwWv8ijlXCiRLdwyTFwsHSgG4nWiN1g/npoe+o=;
        b=ZzwvVDQKrhDWNUlr2+nyQKQjhqEnVYw+ANm8HH2zv4JB8ZE9L/Y8WEDU3tdBNScSWJ
         M1tQQlMUgZUcQjpIXvQyUUEz+htTokABclea7fVhnI48uHZa0qXl6Nr4RZCPP7qQJl9t
         2yxgO/xzf1v5r0tzw70iBCf6HzyiI+oIGqv64Q9lwjDFpdUKuxxL7vwsuA14gwzMEWoG
         45devdRNPinsRdicKd27pNNwl64aS9voPZD8m61YcjlxYhkp5gnLjKAntYLo6IwE33GI
         LAvZ596SPqtaE2j7VYG6gP2kbQ46UhxqbjHipR0jfMkMV+vAnl336ywwWd9nmLv+o/rQ
         aU9A==
X-Gm-Message-State: AB4q+uGMoje76JLeoSRbpau6TnW/D3bUk8K5aN9LS47EK2aADu+tXULJ
	YkkbEuIFsrKdERrxuHG9TmL7D1xeSrfHLNt98Xn9ihUK5Vtyfy09+txjuC9e9KXrlWk=
X-Gm-Gg: AZFdTZe7MaUom+brRA452t0G2+sVScDBKLBBOmEjgcZhOQlSgHM5WA5SY38xLxCZIFs
	+oMy5hpF1QTP01dzOXAGFVBriBOlttidoMARCvMzztSrw6pMDJWN/ZdUM0H+dexYANn5rY4DbZg
	YcXwZd+034JcsKOwshBaq4OIt8tFUr+t+nCZz08TOxDXjVOzi4TIL8nSa8TdxlmpuhEO32xBY3+
	jIXleqzSfZBGxqAkPCUfDAJvemZivyfAqVnnP7+uO2aCZXqH7bi43hKvkCEh2fWOvbwcFD4HHOv
	D5jyJO9ZCzPHtvgPd6n0URZ0zYMe38UjivcGJaUipjRn9fq1TUjWfouvlAL9v0eu9oQkix22APx
	bP5CVzTZ8jhOG2bXjSPz8qls0jcEMwQPVBH93nKX3g0Ili0Sab+YO4g/Du/+oi2iNwFcVB3FgxF
	7EBcAHhJp8RVgF7yW5b4ru7WXXyr4pVn3jSDYwkiFkSnazZETwVPTzJ4Rw64hc3D6kYYXsBLWXp
	0RZBlCAgHELXxsPn6AA1YutIa4q9QYBkkeQDkvmo53el4PQ6dfj2tcLi31HyXsRxEU5HcGzxhoH
	AQQFlE5frR+WVBvRGgPRQ0MP6s1G2+uhhn4SDrUI4Yw+w7H6FoUDFMo59H02JXqZWsbRjt/dHeF
	5e7qJQY4Aug9qBj4e4cPR4ZFrpEBYtM7JieXxNQEs3eC/chmypxQLoLm05efCu7YH5oc3G38EgK
	p199t6GpLJkudyL12p6jz0AZvkxtC0N2L6pa1Rq4YD8KhyTTFz7FPHsYkmFuRrOEkWWgFxhV+EX
	kGNOMzWhKJqJlJ2w9qP4fraPoflJh1TLfExHesdmDVr1OaXyfyTG43+h287s1dNFS1lM38oMKmU
	NMBFj5SaRfZ3/PC20alLkqySniY=
X-Received: by 2002:a05:701b:4591:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c9b731b746mr34773901c88.14.1798908064158;
        Sat, 02 Jan 2027 08:41:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.41.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/5] python3-puremagic: Upgrade 2.3.1 -> 2.3.2
Date: Sat,  2 Jan 2027 08:40:57 -0800
Message-ID: <20270102164058.3684578-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
References: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135274
Content-Type: text/plain; charset="utf-8"

- Detect Sonos firmware files and root certificate bundles.
- Fix wrong matches: Mach-O universal binaries as Java bytecode, text with
  email header lines as .eml, JavaScript and Java files as Python, and
  .cbz archives with folders as .zip.
- Detect Python files with a byte order mark and large UTF-8 files.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-puremagic_2.3.1.bb => python3-puremagic_2.3.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-puremagic_2.3.1.bb => python3-puremagic_2.3.2.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb b/meta-python/recipes-devtools/python/python3-puremagic_2.3.2.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb
rename to meta-python/recipes-devtools/python/python3-puremagic_2.3.2.bb
index cf29771a5a..77767b7e58 100644
--- a/meta-python/recipes-devtools/python/python3-puremagic_2.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-puremagic_2.3.2.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "https://github.com/cdgriffith/puremagic"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ac85ec1f210835a5806bc00df0be30d7"
 
-SRC_URI[sha256sum] = "9952f4aaba65e90f6fda5c99badc0c4c20dce475591ba2c7eefea616cc950915"
+SRC_URI[sha256sum] = "8e3791bbb781ea25805bbb2e5e477b1935285cdcd9845d2da6a7454c651d3980"
 
 inherit pypi python_setuptools_build_meta
 
