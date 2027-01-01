Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4107.1798774282087938403
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KTjomVzH;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so8186500eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774281; x=1799379081; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqhWyUdck9yF3lF52oOY/xT6ppGHaUImUCywx18Pzis=;
        b=KTjomVzHiqH9+6AZj4CkXUiTme5QTyIEzXLAYoueF3XZR+hipHaTAAfmd/medFRy/0
         fmPPCt9YWlM23oR4P3/TFIBpNZtB8axR6yyE5UT6/Gi9dBgYibqAp3dwyOAsvdIbaVjq
         Lg/p1TuMcYh4LmpYLIp8uEolM9mDfkv2n/uITTq1pBEQs3u4EU2cpDg0+3v63gRYxAUN
         APJYx0gRp5HwkXyRCFP1EAVTGlPVolh3WYKJxJnfNh6+hngdbQxD+iDZnLewzlOMEsSJ
         PF8ite30xTRoHQUV520YSEQjZo1WWu+qYCpzRDT6lWsk5WlEz/mtBBmFH43ibaURhAJ5
         uSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774281; x=1799379081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RqhWyUdck9yF3lF52oOY/xT6ppGHaUImUCywx18Pzis=;
        b=sqmLxIJovOl4QRS3edXSwumLPpqRSAXXhow7dNvWILZnrq+V6D/6R3t0+6Bfsn03+7
         dWZp6n3wJMRTswlZDJWJrKEzZRBogaKmaKG4ELWGmi446ipews5D8BuHxrlkDPqtR9fG
         3TefqcX/vD3sr7izKWwjgtEVF2ByQG4oX7McaeLS/r8Kshy2YU+MxOIp2H1hWGXabfUV
         piXRcxVtpuWyfZQs99lHRJbZPz8oXaEsxREPYkGdIHK/8Y5SmzNlntARFqEyrLpPyEBY
         ce/fFLbkY6vSVkQ/hEZD4sqwPQF/sNeDY0wKSkgOGNwbeFP5b9BY8vqwnD/aIQH2ie87
         ho5w==
X-Gm-Message-State: AB4q+uFunbopjfWbq/fcxkY1ozXKzqIHZ6w5pU9GFElcoV6C9YdplQCV
	nfVFEXGiksT9gHrJtZ/W9q0t9ihEng82UGZxJm3B4/G36u34kq7pyMdqBuuNcdZRgK8=
X-Gm-Gg: AZFdTZcR1+AdQZ5GC+Bhol6cFEuaI9rPA7eZfo2HhneWFeGgt9oSt7euX7GyLjw6AcQ
	h3CHOdUD+kxldJ1ie3jAVRKgh4NrXIVZSiQPQaTVwDYjvaMGFpFbD0PxDu2i81aDxHkH/h4EhP6
	gveUuAUOs5NWxTawkgdnJnHVvao6bi2zsVvysHYojIX76EG69Lu2viPbs1Wayi5sONneLs7ZWqN
	tTd1+TAS/8OXiGza2QGwVRVDDZrUG0JmNz/tMimsy9BCQJPDobp8xwFAC9lPhSUHG1G7t1pY2KU
	J65YZjWYsn1U5w45UlZ1wbkd30qXaIaYTdQh2f0BHNuMQCZyhW+d2wkPTvsSqrb9YRMa6hQxXeh
	5BU5TfjYin3YCxYB1EP73t1AnnP408d0Ibo6JOdXMoWhUilw0CGAjwqGb9k8aHtIFv0PLKVficX
	wah3R14WaY7TEGZ3NKbkwCcPf3obrku8AZPVYlnwML67Ju6ZgnG//lp8gijwZPMdnYRpBCW/II8
	3ze6kgVB4Ikpj8PQ/2Ueahtam7Tu5m7QAcJ1kpR50+vJUOhJwbt/Jl4bg+39XrZZUjirk8nol3d
	hAiHWDX+Neu6+p5VyZDpCYHsY7jgyIhNboKTUoLDLOQ+ihzMdQIBeyZr6ImEE+rzMgE+4/Y4GCY
	155qt3VjhaGiypHAmv9s0eK3OKe8sYF56f9SfDuzgGYD2baGafeV/96yXIg7vx45b4o3gHsF2tL
	OfEg93Md36yTaekLq+LOVzAEze44kDY/GuVfRJmLprOgTCD32rX7aHeCTHVbEgGuweNVpkl+zp/
	Hg2bJ151Au8QNySS5PM6HOusUvjQxNP+ZGg+4ActndGbyr16SJ6Cx3YuKE2XsuXGzHGH5B2529Q
	NrUu4l8vEqYGtiK04SJRlS8+qQ==
X-Received: by 2002:a05:7301:648a:b0:38d:1102:50e9 with SMTP id 5a478bee46e88-38d11028d27mr29526342eec.8.1798774281309;
        Thu, 31 Dec 2026 19:31:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm66786808eec.13.2026.12.31.19.31.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-webserver][PATCH] webmin: Upgrade 2.690 -> 2.691
Date: Thu, 31 Dec 2026 19:31:19 -0800
Message-ID: <20270101033119.501612-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135247
Content-Type: text/plain; charset="utf-8"

Mostly security fixes:
- path traversal in help pages let restricted users run commands as root
- database names could be read as client options in the MySQL/MariaDB and
  PostgreSQL modules, which let restricted users run commands as root
- the file editor of Custom Commands followed links in user directories,
  so users could read and change files as root
- Custom Commands ran as root on remote servers instead of as the
  configured user
- restricted users could add unauthorized Nginx directives and read files
  through MySQL/MariaDB imports
- requests from HTML emails and links from other websites were trusted as
  actions of the logged-in user
- temporary copies of locked files were accessible to other users, and
  database passwords were written to the Webmin Actions Log

MiniServ accepts only GET and HEAD requests for static files now. The
Authentic theme is updated to 26.91.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../webmin/{webmin_2.690.bb => webmin_2.691.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/webmin/{webmin_2.690.bb => webmin_2.691.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/webmin/webmin_2.690.bb b/meta-webserver/recipes-webadmin/webmin/webmin_2.691.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/webmin/webmin_2.690.bb
rename to meta-webserver/recipes-webadmin/webmin/webmin_2.691.bb
index 724abab70f..05871b855e 100644
--- a/meta-webserver/recipes-webadmin/webmin/webmin_2.690.bb
+++ b/meta-webserver/recipes-webadmin/webmin/webmin_2.691.bb
@@ -18,7 +18,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/webadmin/webmin-${PV}.tar.gz \
            file://mysql-config-fix.patch \
            file://webmin.service \
             "
-SRC_URI[sha256sum] = "73d8f6e33f8fcf4f333f711f6b53b4a224b77a403fd5148dc20e491ff1de71ab"
+SRC_URI[sha256sum] = "cbb77123a1a5ad13c2da653a6c7a196a753391bffb154707dce8ef774fc1ec87"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/webadmin/files/webmin/"
 UPSTREAM_CHECK_REGEX = "webmin/(?P<pver>\d+(\.\d+)+)/"
 
