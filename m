Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.244.1797524677111232239
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:24:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kocqvwiy;
 spf=pass (domain: konsulko.com, ip: 209.85.128.47, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so7802475e9.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524676; x=1798129476; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmSbNb+KAn6L3RJGkv6ZkzmrC59z9ISDyboFbnM3NKQ=;
        b=kocqvwiyoMQ5QtYsnsmrkXo3GJp5y6YJ4jD48Xmd5JyHDxd5Wk3KOD4eAKLKySWpXi
         JuuYRWskcoYzZHnf4X147eM9nj2fCepaEX+QZ7ek10qTHBJPs6L9Vo4pYjoqIFYmxjOP
         F4YGzV+xPcmzP7Z7GcI9dnTvNjiemMcK3nLfA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524676; x=1798129476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hmSbNb+KAn6L3RJGkv6ZkzmrC59z9ISDyboFbnM3NKQ=;
        b=oDizvRhYLwDuukOF3aD+Ut2axKOPajWorHR47icoAyeaeKtUIaMq8wtmQQjT5Lk62d
         0/Up8dqFoV7D7NUIlsHAthsXvEgKw6JPsVb6Hl5cwKL2FXhxGusxhpE+AEKKeF91aBKG
         Llugg3gPH3gbyKAxMW8LFgL30ot18aYAd6leb57pjU2MD9f5tnOhYAvmUd2kGH4P8GuU
         ZIY82sK5h4G+0pNXHkAy8VzZmQJ/IvzeI7F2X6N9kcQ9KDTwFnv7yEtUvvPBaesu/STg
         MVsW1V9aumSNDaVfsDwkrYe2jocLAkvu/p796pkW8fdvvaLwN6I8JnojT1/P9bASQK+6
         KF+g==
X-Gm-Message-State: AB4q+uHUPxh7NF60Vyh5uK3/wSXY9qMvU8/O5D/P1cIo3isHZxtFARMV
	1EJDNkZ9KkJSt0KP21K/M2PGSZUoDrGJ9nRukIaWy3qOk6DKv6XroJcsDXzcW7ceFCb3Sr7vuRQ
	09BQ0abQ=
X-Gm-Gg: AZFdTZc2+1CzXzR/3Pne9R5p2nUj3mE5AwJRMzb1MBP9qGE9h+hhy7NQCP08HVal3xk
	064SqKRu1/8k05pBeuvesv39Vf0B3MIZ2aSj/b2EBv+af5d476Txbg9nmBDL6UBzUZVPBPJM+d9
	6ZIg2wrVAAuxoSi4eMv62yQcBVMvDCy2oweJzFxUm7/g/plavbPOzRTUVvz4MTtBgbmmJb8ol0h
	B8xeKdeSZ8IXRcKv7ZeVngqgGI8tANfhI8RWQhOCaMoF5BN7zQyIthpyGTrNOzGRqFNrivgFWtP
	/p2r34RCeAbjHROHbcHSNKLvKMl5YSty6DZTsVnin4Myg+FlABTwIK7EtWV/EVs6AeWWbYfSo2H
	deUscCNJ/tfXoj1+eVv0TfgHkB9fjhEcsTHHsYfAGHFLu1jQHnndR20E7YDqac2vzMuII0xqaAt
	xKV0TnmAHvuiUrmxAM/aExUk0SCOvN5e/v45RYOTIUXb+voFvN9klD8lproPRTx59FxbhKG2Bu9
	9U1NWbovC4C8HxCIkk+id3ueg26diP88IsEruNeEyKFpWGGZy0iuBlauI28GSixsZ+BkxjXy1QV
	I0uNz/7D084fI22F1/2qtsSiOSuZZ8I7Z3NnHPylFo3U01O6R18OK/ad5mT9WJn/uXzznVkXWXP
	KofdU98n6eI8xdeE3C8ntXQ7G5C2Vyoa4phEo205pjkmn6TeXc4KtcwrjsVZXIOHPfG1gcmMDkC
	8=
X-Received: by 2002:a05:600c:4e50:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bd9e0fc6dcmr48157335e9.35.1797524675596;
        Thu, 17 Dec 2026 08:24:35 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm1227045e9.1.2026.12.17.08.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:24:35 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-filesystems][PATCH 2/2] meta-filesystems: README.md: Improve send-email
Date: Thu, 17 Dec 2026 18:24:31 +0200
Message-ID: <20261217162431.543632-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217162431.543632-1-leon.anavi@konsulko.com>
References: <20261217162431.543632-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:24:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134616
Content-Type: text/plain; charset="utf-8"

Add -M30% -C --find-copies-harder to the git send-email example in
README.md so that git format-patch detects renames and copies more
aggressively.

Patches that move or copy files then show only the changed lines
instead of full file deletions and additions, which makes them
smaller and easier to review.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-filesystems/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-filesystems/README.md b/meta-filesystems/README.md
index 78a4429ce2..6b32652755 100644
--- a/meta-filesystems/README.md
+++ b/meta-filesystems/README.md
@@ -28,7 +28,7 @@
 
 When sending single patches, please use something like:
 
-   git send-email -1 -M \
+   git send-email -1 -M30% -C --find-copies-harder \
         --to openembedded-devel@lists.openembedded.org \
         --subject-prefix='meta-filesystems][PATCH'
 
-- 
2.47.3

