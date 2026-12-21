Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53861.1797871188832964195
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dvjzJV2T;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so7262635e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871187; x=1798475987; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XT0qQcEHwGu3oVBU4bD9y4TqzFcncwaPoYBvs3VF3/Q=;
        b=dvjzJV2To2KwPyzvuhC3ERlyd1//Bzl74j1S8Ks6EQK+AHNTeb4Zq3+9yhGQADQdHd
         oZgZnZHv90ZLPoLi+lCeUzuEA/FfQN1A1kWayjCr//lDiWrBs7GXYouSt5HsQk5DUoVZ
         6YO9v9vNmB4Xzn6ZKGjQVVwBvfYhUfKfZeNmY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871187; x=1798475987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XT0qQcEHwGu3oVBU4bD9y4TqzFcncwaPoYBvs3VF3/Q=;
        b=olYlCYuaF40cmWwwnJBg8mB7vCIwYz7zG3zoKaR/OEwG/gHmdi7u2rPFiNoM5tFJ8g
         eMA1Y6er51fwJRd5J0FKmKwLOgeBERmgk0mBTdNBtfDXg9/ypWGGT+SOcuks5ilxAaBg
         nfwGVC0/EZnIJA+bnnXBJNISrTzOJ+kn0ornjRCjRwcYZ12wkd1CaGurPkfHiYCwOqdW
         PxCKbwc4Cj4EhTZfce+XXngW+pL0MMI9cfe0Md2yqof4SzZTrIyTg+2WFU4kVa/jG+x5
         drMuE5gXS6RK3h8xj7+5PgGJ3OH5Y6nXVIz/c2URme/7bhCEE4wpX3JTVceb2NVl7P1G
         L4Hg==
X-Gm-Message-State: AB4q+uGNpZ2n3yOx39hPXXIEFqdfWYl7s/RU4vGKS4+8jqlesg/XtyHF
	ghWzu8OlK5pkW9MlwiijCkSobL39r1cMi3tkiBZhSFb9dZ7e9jkp/Mh/ixEDTDa+xjuyqCOui3Z
	miPLYgvc=
X-Gm-Gg: AZFdTZdNz6Ojo9op+1fftKWIz0Suzoxu3+prcG9MoPE+iZJrNopIuwxT87Kk2IuA53N
	sEyUzO3ZI10AtNnaUaPD3X99RnN93PFDmrM+9sxfjUL5s5XwCey2nZXznchuRKWuMrmbXkoxafj
	8HevrwX9QcG66oXCIiza9y+HLfLbXfiHO0UpiTnSqtwtDTurOb4NhFoxdxpqJq2YAUboQu4Wrj5
	KH9DncJKvetICZJFbtEJiea/4ly0P8u8p78mZntsyN1F4RfzvaQLJxoPil4zUWmRcqrHyg7QEoz
	vzqVXL/tX3eQsR7Gj6Fd1jW/2SB8bN3xExht5FojlX66gmY91QLWoq3+np7l/repSgu5oRkP0Uc
	l3S0g8gWWaFYw0FHhyBsp2iN4U3SfyQwsaLs2jaVvKtNz7fJEA65i+583nLBEiXG+QQshBRZn5/
	jQA/2yyEXrXS225Omk06Y8GpwdlmpxCicOPIgydu2azHmUGeYs3YYz5DKubm5CRF1MM19Uph7KJ
	zv0LpTyWOkmsgBJg3XGt01Mou5bcV1/YNAnbnSNlAUQWmXM/1FcwOeNQlsFIiEpRj/NwSM/P5yt
	pCI0kqzhZhRj5y2UlHK9bbnyUxXsqJ0aay8obzvTf5kysftCmdCR0dcwX65fXGyxirgy0JkUxau
	F6L1Oqo9kTyiMr+6EwoI1Lv4=
X-Received: by 2002:a05:600c:3b0e:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdb2540813mr131078085e9.8.1797871187413;
        Mon, 21 Dec 2026 08:39:47 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:46 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 6/7] meta-webserver: Use boolean value for ALLOW_EMPTY
Date: Mon, 21 Dec 2026 16:39:38 +0000
Message-ID: <20261221163939.1258362-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134795
Content-Type: text/plain; charset="utf-8"

ALLOW_EMPTY can now use boolean values.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb b/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
index c9f858c203..30a41dacab 100644
--- a/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
+++ b/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
@@ -102,7 +102,7 @@ FILES:${PN}-selinux = " \
 "
 FILES:${PN}-playground = "${datadir}/cockpit/playground"
 FILES:${PN}-dashboard = "${datadir}/cockpit/dashboard"
-ALLOW_EMPTY:${PN}-dashboard = "1"
+ALLOW_EMPTY:${PN}-dashboard = True
 
 FILES:${PN}-packagekit = "${datadir}/cockpit/packagekit"
 FILES:${PN}-apps = "${datadir}/cockpit/apps"
