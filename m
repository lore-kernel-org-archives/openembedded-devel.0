Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12279.1798908056384742756
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lSPxpQHo;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1e1a25c75d3so3092699c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908056; x=1799512856; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=veXiTjaRAN6nJe93z6modXcnZgCryqx/zOwbrSoxjy0=;
        b=lSPxpQHosr9l7n4x0ywNVwQdrdSLeqSnhYWTXnF1MWFDeqOPyQoC0ZWiHiofzgSQFg
         XbNhU9j47Y7DQlCUlksUkKmW9Yy61/571STzaTu4JsXrJL1WkYW492JX+BEM3I10sYn4
         PagXeU937P3EPrhA8Du0RN4L989OTCDAlY3U8uaESmZpJ0d7D4Zl9PTaISEJjHZ026k2
         ms3qkwwslOk5e9slGd+2vhGPGuWVldKE7R7Q8SkSvk9gLoxVzC/4hd0PLrM+o7i+7C6j
         vtHYTIuR5D1vC9FWVGPkpBgu4U7jqcJQCq57ptpi57+96ZGc+M6Zyi1Ikf2+7hxt5V/b
         PrLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908056; x=1799512856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=veXiTjaRAN6nJe93z6modXcnZgCryqx/zOwbrSoxjy0=;
        b=a7mPyeI2ksCVQE5+y5Cp0o8fKp0py8Y81iM22Z/ofK/XsEOeOaNabczMcu1oIz09bo
         /10CCsfuMaa9Q9WGdGYSQSKr42gR6DPJdiGdLuxC/1vxiXmIDrQ7ZrObKCAU/Rjm/hA0
         7DSzr6tZ3JDglFkShs96WjFBrmxxfvW4iuRGzuVKSXRnQcWC+G2EHA8ETwS3mHqt4VT+
         CvzdjTQsuC7znkVswoySUIyANIOsq1piNAUxQIFkEcVFX0/AUNiNpsQijf2BDhB4P1Rl
         AYa2rU7tA9mQgH8i1SYCcSBkkUKOYtG7e7FmEolIiJLcGnnaogrTmrIKFLSCmjdm71wb
         AxrQ==
X-Gm-Message-State: AB4q+uGuTeK5TkQLQXQf4dc02Q8z0GBz8NOjOEPPBQHTTstwZ9k212T4
	1UZuqJeYCMitU1xjHPe6nAcisqod5ankXlO4ZQzum3WVHvIuJbqHQpZv5bVHunsmto8=
X-Gm-Gg: AZFdTZdnM8X9d4w6jAj+GOHvwualBK/RvC26S4I7gLNLUlCeR5EaI6qCT2wzfL1XMvc
	3n6JN1Q9QpXB2x9BJwumxwwsZNQdswdRwANyr066kUxSjAEVCCtCDcGg1sX6FIlfk3Th8yzcMMP
	JC4mqCPzIZSiCsXcOhNTX4bW9P1jb8tFwiZMY+yEpFzuuzpzf4RsMTU8A2G5ipeLzw6RJAukHX2
	G5XmrXJJvK5L9bo3+DXZn0RIMF8JR8SHE0uzokb8Rk3gQVFcgXuocapHwoT3qxJphbEEp1g1mMk
	eN896QEwc+TKk+hyerKetygoPg5hS5nZFyenNeRrGn+WkEthO/A76sUdascy/HgzcKfmhbl/YAW
	t5LmquY9U6cafgOEPlNaip3z/HnWD99bfbDPzZWe/rR9kw1u19lQuAFCNtZVAK3ATVsmAxGMtmB
	AA9moo9NM/4i0pbOSJITwVjEds1LtoNyb49mvLKzEKpNiQ6h4AvFjkMpEjmxGoqdSfDigrTHeE2
	4Zzn/IAgPp1P0h21yRvv2hdOfXicYjbyZH7wmt1XpOC8dCqUCQkcs49j78zGHu7kFb1XKyF+lUq
	QT56sqxBMlmI6nRRiVl+m39Pna2fjVpE+9NSgEV2ieS0YyUKs+hGQOqoxRWqo5DvNEUyWtRk2MZ
	CKhUwOHqAzVAhxuoFvrT950dRaPRaPCxNIj5SX6M5DoiYnyX8m+cf3O+6RWyWYDmUSzlYLCb6/J
	tRqZR5WUxKwfYO6WOkqfbsCx6IA7GLGDgpY4KoQAww5q2g9P5DYqulnrM7qBZtGOn2JjuRxqieQ
	XNIeLyQAVrM4FlQuoHhb6URl3TO/C8Ns8/md2Itivkcxqynckt28s+/8oBjoJ8EzqjiUfPiIj5l
	cLv2J+bSzz3Kekb0MYfnb5jwLQ==
X-Received: by 2002:a05:701a:cb91:20b0:1c6:77d1:15c3 with SMTP id a92af1059eb24-1c9b6883ee1mr32138708c88.6.1798908055712;
        Sat, 02 Jan 2027 08:40:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.54
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/6] inotify-tools: Upgrade 4.26.346 -> 4.26.354
Date: Sat,  2 Jan 2027 08:40:48 -0800
Message-ID: <20270102164051.3684371-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135266
Content-Type: text/plain; charset="utf-8"

- With fanotify, fix the paths and the event counts of watched files,
  also for users who can't open the parent directory by handle.
- Say so when the path of a fanotify event could not be resolved.
- inotifywait only looks up the inode of stdout for events that have the
  name of its output file.

The crates did not change.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.346.bb => inotify-tools_4.26.354.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.346.bb => inotify-tools_4.26.354.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.354.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.354.bb
index 73aa71e778..84a9760d94 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.346.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.354.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "8a07bf0e0a30e098a22463f3630e2bc67c4acfa78a07dfd9dac24eb1dd2c12fd"
+SRC_URI[sha256sum] = "7caf635743707d25d89ec6e84ef3faba02d27ef3f51cffb0392bc9683c8b40ea"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
