Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88539.1797289550043054242
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=esqkbUB9;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso62444f8f.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289548; x=1797894348; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lsYbQsz7SwCyV99K91Ok5l7kgoPn9h8gkfR8jO038XE=;
        b=esqkbUB92Ofe43je3tLlVt9w1EcycJcHUZxrU+Iv3qzcfOrphpJjmcZLu+OqLXUGZw
         J6Pqled9Lsp5Z4ODYh1uYRurPGBmMYOw8ljwoNnApxPRSyGyTmrwjmeQaD1ikPRZ6YIR
         PGO4x4B66db5BVp2G07MnSSbUvmPz0gH2M78A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289548; x=1797894348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lsYbQsz7SwCyV99K91Ok5l7kgoPn9h8gkfR8jO038XE=;
        b=toMPD26SXDDsx5uddegSSbu2SMVyLYbta2Nk45WyYKYoZbRuc7/e6mW3R4/dCWT/O7
         31kHoDP5BplLPplQ2fdCzXCYGI+JJt6kHR7mImioEAgKV0ZWKyIx3goYEhIGjVd04rsy
         7eQlT8FOGInyhXAHjDipsHUb0Xq+2OnEdGphSrRsiWp6MkPVFk7fsVLYvRa1OLk452jF
         XZdZcHI5uZvppyiJ+BPzhYGDa6R0TF/wFxlSwMv0SGyB88ETB2zjqUkJcWOTXMNnSSrY
         2g28DJ8ezkmSfecj2Ja1+NFTCO/tJxSt4Y+waUrmxdWRpOlJtveO2tw7L5mX3dnqkJNU
         N6Lg==
X-Gm-Message-State: AB4q+uELHc27EGyL0gsmCqgmH7UUjVVcsmA7i8T0wljvbrUi05rT57LG
	Pvtut7Cos5B1igLYIijDn05uEYLxaUlmNegyoBixqWTepCuYnk2ofPVXy1MK1yVtSFMnuRRC2Fk
	lc0d1cVM=
X-Gm-Gg: AZFdTZdxeJy+MncrdmHxWyfjIqMtBFL5NfPxEdkviJFWPQXG0q6fKKQdimB3UlCn8T/
	nshLE/v1NNdbDiP4QZJApcPQ4SeU+ZyuzDFuLAzw0J8Cz+HFeMU+rOSu6veQmreiltAph5LWu36
	WK0tV4ERYyQpUyLChZbLNYPxYIXt4VKWoiRHNZnl426H304GUad7utTQXv6J7PFYxq7+OMKRkko
	fvY4T4sFnXAJP27g2cSGHMdQBZk9feijoeWJTTqYiA1CcjDCKB3dDxkGPiQFQIsaAJlKLt5Al7R
	BATGFg2kodbXzQYs2T2Pq9M2opqhMzrdj0O0kXo3Aw375VhRgJwp0o+gjPjqgTGLsp6xsqT7OZm
	WeQcd+JefDyQeMkr5qlTqumyJbXfKRmJrO2P7S5FTt+DwDni8AJj4XFKkGwy/aCvG6QyiaCt0qs
	EyfdI9Xsevpud/jO6f1I5nsHXCmI8f5BTOJFBLk9nyGIq0dN8iCD1V3cpV+RTHSetvF8Zcq4hiv
	8t+uYZU/GTzdwbbMMnD4veGnMAtALJJuUqjI/oIFu2CaCrM1x0yjdaAgGU7mW5coel0tCrgpjG7
	qrw+n5SDMufsNUp8RkLjQLxTh4gkCyk0Duvm0TOS9VM9JM/35eVkl5mU0g==
X-Received: by 2002:a05:6000:29cd:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e909e02230mr575796f8f.6.1797289548516;
        Mon, 14 Dec 2026 15:05:48 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:47 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 05/21] meta-gnome: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:24 +0000
Message-ID: <20261214230540.44986-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134439
Content-Type: text/plain; charset="utf-8"

Set GTKDOC_ENABLED with an unquoted boolean to match how OE-Core now
handles it. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-gnome/recipes-support/keybinder/keybinder_3.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-support/keybinder/keybinder_3.0.bb b/meta-gnome/recipes-support/keybinder/keybinder_3.0.bb
index 4da164e081..5ba0baf5ae 100644
--- a/meta-gnome/recipes-support/keybinder/keybinder_3.0.bb
+++ b/meta-gnome/recipes-support/keybinder/keybinder_3.0.bb
@@ -25,4 +25,4 @@ do_configure:prepend() {
 
 # gtk-doc generation doesn't work, so disable it:
 # ../keybinder-docs.sgml:26: element include: XInclude error : could not load ../xml/tree_index.sgml, and no fallback was found
-GTKDOC_ENABLED = "False"
+GTKDOC_ENABLED = False
