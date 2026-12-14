Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88537.1797289545355743443
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=KizZXj+f;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so1404255e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289544; x=1797894344; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZMRzTpc0uAypxSCgM/1fMJSwyTl/qKdJOhnneBExi4=;
        b=KizZXj+fa4f1etuCVX/026VHGOL4gTHLkmtB9iy2TF5owBJFyKjXT5B/bj8YB8gdwi
         tzoRDXaaZfYZFobETyZP/zvAaccV3Kt8FZXjcTeO6181pkX5pKcEPU4pojoyM3synUcV
         sXccIKuETr9HUyt/Pw+HrJ8J73myW02Og1rEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289544; x=1797894344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dZMRzTpc0uAypxSCgM/1fMJSwyTl/qKdJOhnneBExi4=;
        b=aWIO8xoe9oaAYr3zzroYxW0xLrVjCjcCT4IdPLj7n4yZY44oUJCgXxYeDmD+fuQ6gC
         fiC5P834gnneFBfkwpY7G+03YWIqedEjpycVYJNXt2+Pn7O/xd8egXWevLbKyI/wpiuE
         ZGdfUuAdwSmiovAlS+07LwbCTCmBAtCBk3DMUdQbmWHH1z4FdXHlDH8jq9qXTyiMNZAg
         rmr+wocC+jOaU1yCxOHXRw/EDLJtZS5z3CzO5TJLBzqQOkY6jAKG85MQdr75mjHiJFOg
         bpMrbYjB3rTjhNcle1x+ulIGxXKD58O9ZXx3nAb0rUbWX/8iIuyeKu2kZ3wQvwpdY9j3
         Ga2g==
X-Gm-Message-State: APuU4Z8v8ewW6X7kuRcri0sfyGMpw+G+7fiW5uHeYOR1zHiMA6glfJWl
	mSliuLPSQuWjaFz7/mfhWDFKdz9W4iSFzXnUg8dhkHrEHYvCcvFsXqGVlLePP3eBPNurA78cQ33
	frszFVvw=
X-Gm-Gg: AZFdTZff376sU70+eN/KcDByMWCOaKHdp1Mjlpk3i3Hh+V7K3G64XAMu/Ox4IH2WsBz
	KZVtY7QCT9Kxe3XLxHeGXUOuMR2HrG/+4OvZ+XgimoqMdhC30d4c7r0QdXx41EApJVsJZNo+CCP
	ikXsgvsrimANo2aylLmFN6ioFj5oNlzWV9+TFKcffqZZYv4hjRs9iM6M6YswdGJvrQkFoCLVQEx
	+9dMJKfD1zQrCUJkop3RJqX1HgG4mr3MB16W16F4nG8qARAkUez2K1fIdBENDkuWh5dMwK8kvGy
	IOpZ2f2z0Jp+C1MPpUXepCivObxLwFqcwWEcY1n+jd9Mj/XqpH+woHY1hXJESx86D2cLMXDK0oC
	Ejud0gu2lXoUxiDhCc57Dm0kFKfmvoE/oopThOOhArV4clIxneOzBiCDLfVDk8B3glRpUsaDXmX
	ygLi2dvdQmlpQaRUialhDv8eXlI8lv/bnD4zlo+0hvNQOQQpAsE1OK0pOdSQV1ZCKb/pWA8qMzX
	iFQuND2egklpng3hpK0tMt1vc8cOaELdJuHyNAT75ZDx7j5s33AUYgjbZm/RjrLBVlf44EP+RtS
	QAwHzsuaOV/na3/Wp4LJWuL8w45yVOvuAI6N9HaTIvOhifVHi+SV3drm6Q==
X-Received: by 2002:a05:600c:6304:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc368bd0famr142117435e9.29.1797289543401;
        Mon, 14 Dec 2026 15:05:43 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:42 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 02/21] meta-filesystems: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:21 +0000
Message-ID: <20261214230540.44986-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134436
Content-Type: text/plain; charset="utf-8"

Set PTEST_EXPECT_FAILURE with an unquoted boolean to match how OE-Core
now handles it. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-filesystems/images/meta-filesystems-image-ptest.bb  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest.bb b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest.bb
index 90d6a92c1b..7007d357d1 100644
--- a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest.bb
+++ b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest.bb
@@ -31,7 +31,7 @@ QB_MEM = "-m 1024"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
