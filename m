Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88506.1797289547126299043
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZvVuERBk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so1086395e9.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289545; x=1797894345; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zOvFdIVx5WQDeNgOHaasiKGH+g6xLQ3+42h8ebpT6Z8=;
        b=ZvVuERBkOVEAzCJlVVQrC7RmNBd76UFlFafg4irjrmLX8T8/uyD25f5COhCQqe1OlT
         LrW3Mok3DL9BxKXlZhHb4GLSDClmkrZ3hTC/IlvOUZhZQPMr9QAtHRKKhGRDjuGBeb7C
         R7yTAotAMazf3lye4R3aepfqunB0kZxP8dBdo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289545; x=1797894345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zOvFdIVx5WQDeNgOHaasiKGH+g6xLQ3+42h8ebpT6Z8=;
        b=cVapvEBEC+KGqfR34rRFen2kib7gHS+bGMZ4Az+n1790pgAn5c70drvO6HiIRopHXT
         kfIbse9H766a728WS6ciRIUtzMR5fYIkujN5vFpBq36uRpDqF/fTsOc5Hzeci1aSXMfO
         N2NWgA/3fj4Oey9mgmT3+Y7y+q0vzK89IKruaCz0oCSIW/bXDNGl1m7CP3A/aMRT9uvV
         GGq0W4JDFLH7EZU7SfOhQK93oEHreIgbSPrqz9hUyde45591xV4jAmPzUMu3y4YMqSgl
         yvOVpMexkuAny+WDGFIZaazyw1jhvEhZXe9IEHHpXz28a0RKuveSQypXn2jbGl2adQIE
         PQ7w==
X-Gm-Message-State: APuU4Z9UxgR5aKwJY89beYjI0ut/r4ZmqT27D2h/xFKA6WJJBU5W+E/H
	7Y9eSK7qsmugKO9U8WZ4sbm0qE1S3SAeAs9zww1KocJjamYM5OD88e5EzmnyEB8Z8xmjLTQGkmC
	KyJ7CIyE=
X-Gm-Gg: AZFdTZcIOhpui/3qaEpjwcIvuWSWx0kQ3mX+RbQ0GBgXkJMeK4C+Ny1/cJQTwJLmrNt
	M+Lw/AE2T3zl8ln4WpUroFNNzpNF9myaItEd/EmFX7s/2wu7ghue6JtIBk3iVvuCqOcIXD6z3QK
	HEUIxAeipRatl20GiJp+SDIUsUxqpZbkya/YDQqzAgS/9ibSwfV9FGJImuiSo9STYfF5l1mQ0ry
	ZQmkwWOhpqMjXJ0NE91CJHOgCPsG/XpMk/1ptN0fnd+hDCKNt1Zzj0kCvsx1SxrjuI66u6frFjY
	1oR76x0pcAzWOzDNX7N2MtqE6k6nSlApB1CC4KkN/wmOMdM990UEpHgFEj1O0rkQXR9Rnm+SVIa
	45ZYuR/ci9kMCGSni0z9Ry1BXxVgnPdLd9Ju3F7mtz1csC+MuWNwI3IPSA4mRtgWDdY4WfO/3Ic
	CUm20WVrOjY1wC7+oNhQ5fAs3ONfguHh3wZnMPbtbaVMnHT7YEIoVMc2C1KZK6OtsA7SBGb2h7M
	/ZTESBAgEwCskD/mC2nCGM49CUBUsEIvLZ88DfuZIzsTQHYz7ioMtlUQjHffYS7pbaGSsps92dF
	hvDOLHiD7KFY1I1MDlnNJ1QFrLwC86Q77GSxalrcZOAsMjIt0o8DOFmtdQ==
X-Received: by 2002:a05:600c:34c7:b0:4bd:812a:58f with SMTP id 5b1f17b1804b1-4bd8c100c91mr3161355e9.4.1797289545511;
        Mon, 14 Dec 2026 15:05:45 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:44 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 03/21] meta-gnome: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:22 +0000
Message-ID: <20261214230540.44986-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134437
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../evolution-data-server/evolution-data-server-native.bb       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server-native.bb b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server-native.bb
index f2f41276a6..3f070b613d 100644
--- a/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server-native.bb
+++ b/meta-gnome/recipes-gnome/evolution-data-server/evolution-data-server-native.bb
@@ -5,7 +5,7 @@ inherit_defer native
 DEPENDS = "glib-2.0-native"
 
 # build native helpers
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     cd ${S}/src/camel
