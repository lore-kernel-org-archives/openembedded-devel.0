Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10335.1797657103400843677
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YsqqLlF3;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3477431c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657103; x=1798261903; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ec4azRGHmRi+zchLyy9piZyxv+MJ4eolsYUpija5Bso=;
        b=YsqqLlF3mcUGd77jLXj9BnFqn9/fF2o6enzm4HuAhhluUOJIO8wpU0mAHBv3uArMuR
         proWKC6ViMa3g26tVVNhc4te1cUKPikEFsk1u6jjfulDeIFaFSPWI8w8r+pxMQW7ov8/
         naGKRDfGU1CSzmr7QKmk5BLzD+IqRWlXn6FPG0n6FG0Bxf9RH9DwCO0ZBxoCWShFsLwr
         9pjPjUMs/Sk8IDNpuJqrIsXo++TvElIgsDYJNaDZW+mpuXVgPbCNjAQ//XAz6W76Cf8t
         Yc6YM04sT2/Y5S0ESZhwqk0ynp+b0K1kThGi9wHHEA9npcQgbWesUjpFJDq5yzpt0t3i
         7/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657103; x=1798261903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ec4azRGHmRi+zchLyy9piZyxv+MJ4eolsYUpija5Bso=;
        b=Oe7EChy143PwnU+p0IW7TiFi2Bz+/bWjWzUC7Qq7mCv3vvk4Fo0z2hGVVwNSyiHBKU
         jeSMIKQ/+NxXBAr/nRLuv0XHJvfL0mX7bktdVoOXsBYj29SUSETsmTNI+CRuqsT4yquy
         j3fw1rA3c+uqayduGNXy/oHjKi21Ix7DUwgjwDNDGCtcS6BzoQBgrYr4ug6CORGJ4x3+
         MDdOPxYoBhcn7F5uIXvA1J4D9SfA/L0bse9kFmeQoLqUcvf66RDuRd7ojExQ19YgoUil
         iDtFALZ1O8f3d5nw/Jl752IU+R6hzGqZiDrIY6k4YK426fJZLxr5oaIFRKzTD3yw1pdo
         j3yQ==
X-Gm-Message-State: AB4q+uHSZEJNpbjbhQINOwuzDECbZDQfghwZmzA/ASeetsP34ddDrfaI
	bkhaRyfB7WCNoZt/4kFPtmnYfazpF5GyQNH3xxiYwM8JsvonkPtE79uIot2YhvSk8T4=
X-Gm-Gg: AZFdTZeZTJk0k7jPxXui5WP1GjM4p6WBXvufQ3Jfdb2nL9yVitOVKSy5ItRk+76ZgsJ
	DziWjhfj28/Z1mtyoq/AJ6+fzBEYWqWhzuc3ytFgztpo4f1vBszkiAkoyGnuNKR3Z+22ImjCVkN
	N357EyyHSxoslU8K81BZegHw5s21Aue8GCuQw9rS9aTSb1HS/5LBOUen14MqjqR6yz3Rkgs0hho
	PH3N94X2Z9+K40rMb+J6CjUFF0TOanMMd9UQLqihy/p4ZZdI/Cz0QYFSvU9NjC1CzsjMjobyUtC
	xEyW/UNGp3b/dqfX70DQQYJ1j7K+Y/qClbV472ufhL27mv9a5HyfaS9XqTD+UFq2026gLpX5vM8
	DnsjVxs0xU66wWJ3W+zALNSPjBqi7i8BaxhP9iiTtxgBuQLYo652t3AI4elfIoDsavMSTQGRwLq
	h/UV6lOaTgcQwtVdTGMY2wJEEnlvr9lxfO9vByZpluVRNf78OPDMlFnTo8mORoluTY8Sjk3uyeh
	jv/ZrMQIEUSsOo2n4qc9q84IXb5vlHrexOt8R5odIQdgDEyb7iEgS0DbOO9MaREkrszdpc4l9tu
	feQiHJacJ9SfhgAFjDNYOaA05KyCOQHxjMnzidTwWv8EIPTb1JAzaJZu22RgeLcT5kK1ZzjssYU
	be1SQToWuQeHTJkxPo+McwmBa5By4sD6q9MvjA+ACEBSy3ZmDH07UhIYI4IYPSPdIQP4eLgTyAw
	1VOXC/o5+4EuhS5k7W2/hTkbtDmd4kWnG46XMZyxKG1EWimHBmcMoPU3gl+zNF0+mVOEcXQfy12
	vVs5SbNz8gkwyrtTxLB0iri0WcsIZIA6mONgG0185xw4hiDD0oHblFkpz6/T0hQq2ekDmfUfLXg
	rNsj5kEa+WeaxiDw1cLo/s8zCQ==
X-Received: by 2002:a05:701a:cc04:20b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1c14e40a6femr989305c88.8.1797657102724;
        Fri, 18 Dec 2026 21:11:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 11/12] sip: Upgrade 6.17.3 -> 6.17.4
Date: Fri, 18 Dec 2026 21:11:28 -0800
Message-ID: <20261219051129.75099-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134665
Content-Type: text/plain; charset="utf-8"

- Generate exception catch blocks in the correct order.
- Plugin support bug fixes.
- Fixes to generated .pyi stub files.

Build now requires setuptools >= 80 and setuptools-scm >= 9.2, both met
by oe-core.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/sip/{sip_6.17.3.bb => sip_6.17.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/sip/{sip_6.17.3.bb => sip_6.17.4.bb} (87%)

diff --git a/meta-oe/recipes-devtools/sip/sip_6.17.3.bb b/meta-oe/recipes-devtools/sip/sip_6.17.4.bb
similarity index 87%
rename from meta-oe/recipes-devtools/sip/sip_6.17.3.bb
rename to meta-oe/recipes-devtools/sip/sip_6.17.4.bb
index d5421ffd49..f9d459a548 100644
--- a/meta-oe/recipes-devtools/sip/sip_6.17.3.bb
+++ b/meta-oe/recipes-devtools/sip/sip_6.17.4.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=236276327275fdb261636fb40b18d88d"
 
 inherit pypi python_setuptools_build_meta python3native
 
-SRC_URI[sha256sum] = "e3b5c2d1429a96f2e1fc25b69d4ceb232bc8b7f2395e864c904cec28905642b5"
+SRC_URI[sha256sum] = "a184c7d01adc6de0bccb50278b604e1ad45c22a6c0493f2b516d8e847e6732a9"
 
 DEPENDS += "python3-setuptools-scm-native"
 
