Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10872.1797469163545197114
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 16:59:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K8/rqKJ0;
 spf=pass (domain: gmail.com, ip: 74.125.224.44, mailfrom: schonm@gmail.com)
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680bbcc9b6dso158779d50.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469163; x=1798073963; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xluFY8HFgo9vv8VzaUP52z021PBX18hA/nIEKdwoN3E=;
        b=K8/rqKJ0+zIuOdWifTRXktsf1C+pBPJYw3eu5SqFf392GKssYzSEdCuuDix7NL5YgE
         bdz6TIVUDKL3hfAi+/KYWcGv209AfQKQJuQVdiVrVX6CMt5kwyrZWLdKRLzZpY63sMuG
         X/kQ9VxBf5wQULcyNzKpP82++8iXDjJtZeIL5ErslChH9jgueWv6gu5T5jCsbv46aQoI
         4pQzNo9xa+F44bsstV9epf+Puluu0Dee8rcnJu5VuklrlhzHoL7GPEJ9dB9yonq910C9
         O4Wafpxj8/DxDcDhFTxRvnuVcxqvyaYd7aqraMQaM/0wZQ7xZLlirOrR1uaVZknEyN0G
         aBYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469163; x=1798073963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xluFY8HFgo9vv8VzaUP52z021PBX18hA/nIEKdwoN3E=;
        b=VbLapKMV1jLn44KFXBqZDw+SJh29rpQ2hGLs5BPyaf/5zjwSBAT/sGVicQv0B5+UXa
         cqpDBVwxGEtJI5sx921uAMrQpJ1nusdB23pW2jhc3tswVUfgT7taVffzqK0jEOkGDpA+
         nmpnS3ZpMV6G3CZyX6fljXuLNsrhzmBtxGqEPiGpc66KSacPHdn8HmXBxjtaMmnjXAiI
         Ht/Rs3WaKv5Hh+ksiM8vsMB4ctIdSCAli6IerxwgP5y80wcQSjIhIOGxhUBKjyRKqr4F
         pmjT9V5w6VjJK8sGTRu3KSWYaWd1UegU+nG5kaMMr2NVbZyx1RVm5G2TwoCiMo9wiQ6D
         8jag==
X-Gm-Message-State: AB4q+uGvwprPS6RFWSva9ogUWV0ebW3vxG3JM3GSSqHLBoDXyn5a2lke
	64yTbFAWLeB0wAr2zeDz3VqDQ9LbJNz3FeN22mHtneRom0RwWiRCKb6VV8NvCnjM
X-Gm-Gg: AZFdTZdFjuxEx/bSomnNbVdn8JwNj4oAksbUkxRjHuCXKvB4511oDrZMPgQgzyV2gVb
	MBWF4zVL5MEL7LVtpEsd2GUPFSYjQLfqvjTVAwbjzcy9iEXVDuMY8UQCNZAfJj8jRSz2wT0NQV+
	crwWvn+Q0jErNTPFi7iuD6PzYhb8bwaWvpfYIeYbrjycRp0DO5vK6kAh3EdJntoX0yCvkaf9P4t
	+3twdinuQ2XqQ4Ro0slonVaIoNIcwv2OlC6ECIUWy4hrHeRnYIR7qQz3n83R2/RUraMV0KsJOti
	Xx78Aix22OSlvuIy7mHMBmbZGu7ej2B86k/k2kUoLbGxMNqglAgB6meNdcApmU6HGBdY+yt/Zad
	2eXEgSOu8N+L5tQ/3DIFTBNMH1o9QxtCf2NcwcuAvkFHSEx10eya778NxrlkLMXhW0Uk8qpUKFC
	d9GOjVNiOTA2OhpzkaP73HHMduL2/d+/Zq82STFUjMkBMEVgCsiCYt2VoZvWk9hzZWQDCTbT2gU
	rHgs9wewH16UIRmvPivmN2XLViTIIwbfK7JI/XGWencLN+uiLdYryoqWh07lrhqEvD76ksnv/uE
	0gjzOJFfgdJsN+3cY1YliDzEoYizqct2Yc74kGoRjNUWHeqCjfJ5jLOuVHi8iIlBG3MdOYesR+V
	4GdDGBpLIitQZhsvi2xGjXBhrY6zHufIHE+DVYTsT7DZhRL/LSAcPUuc5rbPNxQBk7yU+Q40=
X-Received: by 2002:a05:690e:1286:b0:680:be1f:ec57 with SMTP id 956f58d0204a3-680be1fefe3mr35620d50.36.1797469162606;
        Wed, 16 Dec 2026 16:59:22 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095362403sm2609166d50.8.2026.12.16.16.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:59:22 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-perl][PATCH] libunicode-linebreak-perl: patch CVE-2026-8594
Date: Wed, 16 Dec 2026 19:59:13 -0500
Message-ID: <20261217005913.175744-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 00:59:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134531
Content-Type: text/plain; charset="utf-8"

https://nvd.nist.gov/vuln/detail/cve-2026-8594

https://github.com/hatukanezumi/Unicode-LineBreak/pull/6/files

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../CVE-2026-8594.patch                       | 24 +++++++++++++++++++
 .../libunicode-linebreak-perl_2019.001.bb     |  5 +++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl/CVE-2026-8594.patch

diff --git a/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl/CVE-2026-8594.patch b/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl/CVE-2026-8594.patch
new file mode 100644
index 0000000000..fdb101cf5b
--- /dev/null
+++ b/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl/CVE-2026-8594.patch
@@ -0,0 +1,24 @@
+From c1e12797da4226fd5076f434cc96156d824d8af1 Mon Sep 17 00:00:00 2001
+From: Jason Schonberg <schonm@gmail.com>
+Date: Wed, 16 Dec 2026 07:15:47 -0500
+Subject: [PATCH] fix CVE-2026-8594
+
+Upstream-Status: Submitted [https://github.com/hatukanezumi/Unicode-LineBreak/pull/6]
+Signed-off-by: Jason Schonberg <schonm@gmail.com>
+---
+ lib/Text/LineFold.pm | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/Text/LineFold.pm b/lib/Text/LineFold.pm
+index a0bd4db..2afd5c4 100644
+--- a/lib/Text/LineFold.pm
++++ b/lib/Text/LineFold.pm
+@@ -410,7 +410,7 @@ sub fold {
+         if ($s =~ $special_break) {
+             $result .= $s;
+         } else {
+-            $result .= $self->break($str);
++            $result .= $self->break($s);
+         }
+     }
+ 
diff --git a/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl_2019.001.bb b/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl_2019.001.bb
index ae239c30d0..64fae0b942 100644
--- a/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl_2019.001.bb
+++ b/meta-perl/recipes-perl/libunicode/libunicode-linebreak-perl_2019.001.bb
@@ -10,7 +10,10 @@ HOMEPAGE = "https://metacpan.org/release/Unicode-LineBreak"
 LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://README;beginline=5;endline=9;md5=b5e8b1099b86b86fbc315b50484231ab"
 
-SRC_URI = "${CPAN_MIRROR}/authors/id/N/NE/NEZUMI/Unicode-LineBreak-${PV}.tar.gz"
+SRC_URI = "${CPAN_MIRROR}/authors/id/N/NE/NEZUMI/Unicode-LineBreak-${PV}.tar.gz \
+           file://ptest-perl/run-ptest \
+           file://CVE-2026-8594.patch \
+           "
 
 SRC_URI[sha256sum] = "486762e4cacddcc77b13989f979a029f84630b8175e7fef17989e157d4b6318a"
 
-- 
2.43.0

