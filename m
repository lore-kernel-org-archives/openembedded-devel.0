Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72852.1797936494896182554
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 02:48:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ERuKYTz8;
 spf=pass (domain: gmail.com, ip: 74.125.229.8, mailfrom: kowshika365@gmail.com)
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so520397eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 02:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936494; x=1798541294; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpXElP5lEoRcRtxaYtuOg9WhBrz+5pHDyB1R1apkb+Y=;
        b=ERuKYTz8i1blzZLcpvSBDE8eYdmq5z0x32t61mT9I12XlXpRqhF5ZlFShUk1i0um/l
         EZ60gtt/w6HSf/NLj14Qx/SRd6MSBkGJ6QCu5BJC8f14PvRiDPPL4L4r0ODXctrSjTIF
         SeA2U4rjrUnHk6pvzW8qIos7/DDjoDFkvVGg6CnJj7jjf2B06fJEPK0mh2rDXYs41rDr
         VTb+WUFDVlaoNG4BUFIPF1Oc9wXyS6s1mer6FvkdWNBZXoN39SQCGF8YyTl2chffXnE2
         0dtvyJk5TmNXLbcQCBf8GfcReXKOVO7bB9ErWa17UZea3IY9jfMhUatYTuySMBctXiRE
         OJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936494; x=1798541294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpXElP5lEoRcRtxaYtuOg9WhBrz+5pHDyB1R1apkb+Y=;
        b=C948Lc0F0wsRV60N5E/wFYHBzTWMdC/5MUI1vpQOuYJOIY/fwoDJdz1D7CTW2zAK4R
         vTxpfVXXjHtgIT390q687Ka4immfzVr8nD8SKuCyEzWqfm/MgsY4fAU0WjMrwqf8aT1I
         +BGMyikghmhX/FqWq4TP4ucDHuNJvOYqjapkECkSg81u+o+UsKRX0HjQo6IwkqqVL5ua
         mx+5/XcHKODohjxV5l+As+1GP7r0OaUcaiXW6o4wZIy9ydlFYWTmWEM7NIPPcRv9bnyf
         HVplaTUtwOIIuU2XraXAwsqtYPd4Oyg8mE35ouLOZjA7mRL1LWU3l5/wndsgSrOFB1/j
         fO5g==
X-Gm-Message-State: AB4q+uHUEVSh4dvrvqtXI1RQ+MXg5SqDJjFBs5MwqMOO8WLsLwUNHFCb
	uykqV3EY+UpvFgHv80UK9QYqWQuw8TyEL6pLwMDTzAd2BS3W0Byudp4VKhdQ3Rhieu4=
X-Gm-Gg: AZFdTZc/lzLpchme/ukHVTyrTUuXiBP3pHKYUXdRZfhPs0qbSYoi9cQaUryIGfN+spM
	unP4u8tDh9YMlYFRRJqt+tlg2O7EXbsKnZ0x9nz7z7Pmoe4ywyGFgX1g8KBkEQVlq6JC358j69F
	n/R1qkTgdUH0CSrtQS1u2VZSRhLO+wXtR/093Kz7aBYZBnoXzHrmtCyH8BncBz4GnKlYcpL2JOP
	aInR42cU+EtY+7Pzh2/ZcxyO9kknC1Ky1c37PVn+i6OdTXJzXAzW66O7xqd06WvL3WAreuWa5/a
	qguIy3KMbvqrPGIPi7pz+rt1sWISQkIv6Uj16yuPP4lc4AIhDBG3WVyj6Mmod6qPynb8JH0Y6Lk
	x507iRZnoINZcWCtdmX59h0LI86x/0Mjc6pL9mNv+M9Ami27fTDBRpQ9U7bEYzK0Xnke0nbpKKP
	v2pzICG0oo6q903mqU09Efnq1LH317q9Ifya66fKK2ZiJMpM6jLoUflxuYW65CH+BcpsSz8/zYn
	Ah+ahclCTAmRfIcswA0WgfwvsJIZC/te3TN5xgSZPfx3DsCQjkfSOv3BUSYxvXW1rYvfYQswBgq
	9OyS0p6IgGZyUn7zBK0uH1CU4/aiQDt8iGagkX5GAiSliEPg3bG008cQvKR1IT075q8F6RPTlH/
	Eqq28uqSx1Ma9eCLQe94=
X-Received: by 2002:a05:693c:41cc:10b0:38a:aff9:7220 with SMTP id 5a478bee46e88-38b2796e5b9mr1484425eec.21.1797936493998;
        Tue, 22 Dec 2026 02:48:13 -0800 (PST)
Return-Path: <kowshika365@gmail.com>
Received: from mcw.. ([14.99.9.74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm34743250eec.9.2026.12.22.02.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:48:13 -0800 (PST)
From: Kowshika Kumar <kowshika365@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Kowshika Kumar <kowshika365@gmail.com>
Subject: [PATCH v2] lirc: include lircd.conf.d configs in default config
Date: Tue, 22 Dec 2026 16:17:57 +0530
Message-Id: <20261222104757.166219-1-kowshika365@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 10:48:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134853
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Kowshika Kumar <kowshika365@gmail.com>
---
 .../meta-oe-python/recipes-connectivity/lirc/lirc/lircd.conf    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/lirc/lirc/lircd.conf b/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/lirc/lirc/lircd.conf
index 29b03c72a0..f183aa1769 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/lirc/lirc/lircd.conf
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/lirc/lirc/lircd.conf
@@ -5,6 +5,8 @@
 #
 # brand: futarque
 
+include "lircd.conf.d/*.conf"
+
 begin remote
   name  futarque
   bits  8
-- 
2.34.1

