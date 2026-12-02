Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33246.1796207063336919034
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=JREYTXQX;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so85337075e9.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207062; x=1796811862; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M+vofb8qaGTXM6icUMtcTE/sP3LyS5koQY+JnuQp+UM=;
        b=JREYTXQXY7SJ5Mhy/369AMs3M21jaCMIKNJjvzRaugDc3nNogRR2IYVCpf93yGvY6g
         Mxk57TCeosGgsfmDkBPmhnr15IFjq4LK9IXPCAWO3eho/Gml+hH4JX6rkIBR8h25gqhJ
         42Gdf1s4QBr1QQI+r/Ti3iXn2y+VsfCfBon0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207062; x=1796811862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M+vofb8qaGTXM6icUMtcTE/sP3LyS5koQY+JnuQp+UM=;
        b=NpVWYoyD64Z2nLF53jE4RbOLcydvM+UWT4fcPTrfkeyUpxTmBNtVrVxslWyPDy6gP4
         JAPb/O3/Jro/WVcsL6HTNGcIlrX6Oaqh83uwscbw2YOVVzHxEeUVBQNpqmcSHzQDO+GY
         BPk43FYuBczzBRUbdl2jzE+ul9/a5UVHiTkhzRFqUrn+eRKppNlIW3/47H8g3t9zjoGZ
         j63LL7LLInlwkduJd0fazCybFUQN+Kz3QgUPvNy34EnWIF0HUtwOXsXkyeGGrSj7gR5/
         3DJBJpy3YzvX1v1fTGg0xfDXKzYUBh47HE+cz5bdTsWRSy1z+CiV4l00Eiq4n5k6gMZE
         +Iqw==
X-Gm-Message-State: APuU4Z8gFk1AYOv30Y5qqkudin4Mgde5vXtO9rIJdjP5Pbxjb94p1b9A
	SwTvD00rxxmYGlaaKJNB+V1s8qQetvNAF/J4GO9Zh16B6rS32R1V0ajCOdIQ7/Ice6EkMKTiQFA
	P/YDr
X-Gm-Gg: AZFdTZc57EobDtUWfRTvSYjlFnXB22E+IER5uREkzLAt88W5BWD1/LTrOT07niqBTRW
	tS7I0rnd/E7DDpvCma2ty6AIg2GI7CotrwAFBO1iDHRxDawZZlwwUF96KkXWAUPG75f+WNW/dqI
	lhgAJq/hNVj6XTBv3gj9/+70PLG8SvBMhEwv58B2gwmQwLrbOcaZU1XP7cP9mdCQqxrcMfwAgvf
	Xb/hwxUU65PbkjeqHs4FnXexqBsCfShPecYQIH/n6/QWUmmcDBFDWAZEpyK9uX87YSGbxbLz9s1
	WnbgfQJCaMPnZrGdO8oULU7OjquhozSn1B5wl/bgvyo1UBS9eCS03izmTAT+zd7YLRvD7qjIXep
	fXkgEHcz7KUqUVJP0VyxOoi0z8crlGYU362oPH/rWPU5G5n8ezSy2uJuPYj7X3HEN/KGN+tu7jx
	AUYKAoAIGQqu6ZZ6BZ+GD/AyhNePdRcsu9wX09xhOKhlutZhJ5YxQKDc76JsYcq8M9Ck1glRuX9
	v8oWaSMt1PnSJRJ1jMw5Ml+Ox4CDr6Hmynig8bVGLovQjZNtfPVSDda6yZ6hQdE9cjoMB2CgHJd
	6LLn0bLGBkezMc3xqfqDy4s4xP/Of0cpjlR7lgqNYUpkgNuK7ii+NPvmAIX+7ZO/DWJA4tiT/kQ
	AMfJYpbCoD12fHToRRHEuWpdmrFUeL+iPLkoVNFZ74AiTvJGsGngG2Q==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr808562565e9.17.1796207062021;
        Wed, 02 Dec 2026 02:24:22 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:21 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 6/6] meta-oe: README.md: Fix typo
Date: Wed,  2 Dec 2026 12:24:15 +0200
Message-ID: <20261202102415.431921-6-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202102415.431921-1-leon.anavi@konsulko.com>
References: <20261202102415.431921-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133831
Content-Type: text/plain; charset="utf-8"

Replace exemple with example in the README.md.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-oe/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/README.md b/meta-oe/README.md
index d8aefd6db1..83b24178a6 100644
--- a/meta-oe/README.md
+++ b/meta-oe/README.md
@@ -26,7 +26,7 @@
 
 Note, it is discouraged to send patches via GitHub pull request system. Such
 patches get less attention from developers and can be mishandled or not
-reviewed properly. Please use emails instead. For exemple, you can use
+reviewed properly. Please use emails instead. For example, you can use
 'git request-pull' to generate an email referencing your git repository.
 
 Other services like GitLab, repo.or.cz or self-hosted setups are of course accepted as well,
-- 
2.47.3

