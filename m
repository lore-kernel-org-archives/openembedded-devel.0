Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51519.1797864959479317849
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MVmdGCpH;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10488728eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864959; x=1798469759; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/P7vZ2r5FZ3nTaox9sUn/CpmjRt0tfsvFpi+3GCXgSw=;
        b=MVmdGCpH+Qhi9NBp4VYcd+jskn6yuxFHwGR7a2gQRehVbuWzyeKma6RGPHhtYUyk63
         9wCGoF0GL3U50h1uVQPsqgiXZEdbVLX01qMLgkIQcvJQ8bEaqiObf76aFRvKSjBG3YGp
         ewh7rpT7qL/mWvfKr6RbOHHM6tkqzhX+XqiCkrMRx2eHFufpKfN1erY/bR9kdp7RZAvc
         G/kbpMw+JoZUeHhonP0SyTv561GCNN5yFhaCMoeHj+8Z2QIwYMmtIMLWHY9dUHbuuRQg
         Qh1K841awV85m66odQhpiRc3BYq/GPpHN4+s4ftjBQjIuifOQg56cJU5U3/W9I0Z6OEL
         kdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864959; x=1798469759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/P7vZ2r5FZ3nTaox9sUn/CpmjRt0tfsvFpi+3GCXgSw=;
        b=wqzYsjOLL5LHIBtmtdpHR0D1A9h+40jurFphms62iqJREPWg3Y0x8/ESTs9nfmTJJh
         hXPMWIaOHXGQdccQPBBJPfhyXbQb9KEGqfszSgpzO7XVb2dyQGxk29hxMzBEw8f/Zc8n
         44wwEm/G5h5n6Kzt6CxJvemH0fMWKOT0xNX2/UdVxqvbvyhZleS6Hs90U84cksPVuWWy
         6TprJYQj956AT6bwa0K0W3KBdfs7nFpayI7Fo0Fm5eQ8P+1lZQoSglmupCyn71/YhvQN
         iggLGl8nLLzWUi4G3hmAmxmmIz4syq1VGKdMlL1RSdnTrJgPvNxwDpGBjuvW/eRoGOou
         rpvg==
X-Gm-Message-State: AB4q+uFZiUo/q+PYHuBx8VZMLGhUWFlU300lFX9dioA7WcjkTEdd65ei
	/XR08OwtsT5dU1ZOsyVjfSf+UctREXzgBcSB+qdkFzcnLk0xmp/crq3jIZsZr4WhV3xKS5RY
X-Gm-Gg: AZFdTZe3oHsm47tdoSYaK2gErU0cggpV5+xV1n7NQk8OVJt1siJg2v9MefnN3oLsPyy
	tzOStPHOGUSP/bsJ4tW9A6EZ3vk0QEeI0sO5+KjQCHl1ZH8jkzrA/4BqZaxqeAlmWtQPKCRFMUX
	EtdAyVLxDtXMWd5RQgJ/msKqFG+oRfJcoMb0lX4TRFQvUeWrtdWXrcxRtDi1E+G7A9KDpdFZFbV
	Sk+apQuWbKc1apINHezhD5RcsU9vtsfB/8RGNud8T9yTlYwlwMbQoQ+5G5iXvDXU9x43s1OGger
	r5FH7k8PDnNuksDV4lqhY5k4FFSWAS++KNIVrbyEV+hMEyn8qBrj2uaQoLrzL8rwSnGTnhoAVtL
	rbHChp2Z9C7wQw86xFONVYgCV5sPuuPyUsKoL1aMfAEyHT75c9VjzTvdhwOxm5SNps+sqZhKiET
	DupB37sin+Gogmx3N1lttSwrukgXWD4M64YB6p9CyA+rdeBDjUSwnxopKBgnOT7gekGh0oVgXn9
	6xeowD2xIgaWuxbVh2rL5IjA9B5KdclYRJiXc0s0JMEanZTbAer4XYpnM2XK1z3H3CjHWkZL1JP
	G11iFfgkVuGY2L7NqwlKyf1nnncrZYVLmF0AE4B2gdHv/eNscfj/w0GUMz9QdiScJj0Kwfwzs0D
	6A4QqZeJ21HH0MbkqJZ0wZVf3QCnIIniiS9WZCbx3NE2MsGF2YRaijuUcktCWyvokTaR9Hxps+t
	661qQUuw2GPnxvroZjOOZfAhbVCMjs1+h0d7YVcgeLd0eLUXq8AlTxM7v6OR6+dTEimMMUtQiXd
	T4KbJzmDXLerH0BWn2wCLLq8LijQYChzvdBjdI6hRgB9WSimoz8rU1sOhKCiTK0qaQW0BGOy+Fc
	9MHNfotZjpo27y7uBffEemjszw==
X-Received: by 2002:a05:693c:2d97:b0:378:314:4042 with SMTP id 5a478bee46e88-38a9cf768cbmr10591053eec.14.1797864958814;
        Mon, 21 Dec 2026 06:55:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.55.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/8] ctags: Upgrade 6.2.20261213.0 -> 6.2.20261220.0
Date: Mon, 21 Dec 2026 06:55:49 -0800
Message-ID: <20261221145554.4042684-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134766
Content-Type: text/plain; charset="utf-8"

Weekly snapshot, parser fixes:
- CPreProcessor: handle C23/C++23 #elifdef and #elifndef
- JavaScript: class expressions in arguments and arrays, binary
  operators after ++/--, trailing spread
- TypeScript: consecutive untyped class fields without semicolons
- SQL: tag all names in a comma-separated DECLARE
- main: honour disabled extras in isTagWritable()

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ctags/{ctags_6.2.20261213.0.bb => ctags_6.2.20261220.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261213.0.bb => ctags_6.2.20261220.0.bb} (96%)

diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb
similarity index 96%
rename from meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb
rename to meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb
index 7c92e21822..599a5f149a 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261220.0.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
 inherit autotools-brokensep pkgconfig manpages
 
-SRCREV = "96296206a762ee6d49bad215c67816d1b502db22"
+SRCREV = "dafd23fc6c602f938b8981d1581b5fa51215435b"
 SRC_URI = "git://github.com/universal-ctags/ctags;branch=master;protocol=https;tag=p${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^p(?P<pver>\d+(\.\d+)+)$"
 
