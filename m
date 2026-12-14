Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88528.1797289579635904137
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=FdZ1VRF2;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so107190f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289578; x=1797894378; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0obXfB29+ocAN8aBbOwK/OKdbZlp7XtXCTq6BZQnFkU=;
        b=FdZ1VRF20UCQKB7SZqO2c6PGIYfMfqFd0B/PI3khBisaAFXZoTu2zXSB/Vfp7mk8A0
         6+WsD/pNJ9PkkfkjJRxZZCzSG7fRrZ47FSK1tj+sR5fXVT0iD8AvmeUqwJv98nD89wDK
         +i3hnseJCltfLf2OX11EDgXWV99jubRatPtH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289578; x=1797894378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0obXfB29+ocAN8aBbOwK/OKdbZlp7XtXCTq6BZQnFkU=;
        b=i6yPO9CwhFYlzBGLMa8/N4+xo7vk2r+/duDstP1a1JBBVxh6zIkjQuN0Nt8eMZDO0t
         rPI/LwsXl8mhMLaTmL0lqgbJ8lnnvIK8CmB1oGQ5h2Mjs7NIyCgOumPFF82i//2B2Dwc
         Nzkq7jF+Tod2pA0D1ixIBcogH2Ztn1mgQNyFEc3TMMLNtiYXrxLwgpvvoeBkOZSp4A/i
         AkdDT+u3cuT5KS0LFqqh63e4HAsjF8sYzXC6wJAxF3RgN44M/V0i3xDD+hgjr/TWxacg
         CGRugmDIlGqPsbnOx80G3z8nQxnsFmrGinWh4Wpg16ZVSiVVpmmYKw7+vI4o807EkzUH
         iMhw==
X-Gm-Message-State: APuU4Z/IWUxFFzVHILxhiTosur9xfaqNhd+7z2Qi/lDKirFiKnD4uBB4
	RHUcnwlEJDRAcgSOhOYfxTHTJTnRtQdhKy6AaRlW0nzO2TW+mMZIU6UNuazfs10XVSEgNY1OwWN
	+NqZOe9M=
X-Gm-Gg: AZFdTZcrWqZuCF0cKBYgpnlNf6+VlgVQnBW+MV6kclPAAM1jAsuk8ZhOxUGvrcPFvUG
	6zjkHbN0KREC2AevCtBJiJBGbGFoUTrJSMWm6pC50uVRhF63M+MKX1i/NAxb8XCm1PJcp1K19ee
	5Mfhyz6oPmoOoTrRpOKywg3Qd2woywri5uygPk0KAUx+PpaQcAYrCYJ3JbFvNlgUZBA/564LIFu
	Gre4S+cVLmKhkXqJ+dkZAYakO6nYWyu4qngyuXzUQBrkxgQP6ZkkJUs1sb5j6CMEZWttKVsXf8s
	hGEgzPleJ+JKuc+5cFnUVxGBCqCE7f1BLazQs0ECmcEzK2ZMSDBEM/U29GB1vH6SN9aeXOTWdZ1
	zuEdtB6kyUzGZMEZ6J/J37QMLYyEvJ0ckWmJjiAjWlX19hoTgbs9tlwq3dO9B5iJz5BdOokkDch
	mpZpHBKhnMZqypPJfV2LIDRLZgEe0JdLqtlomP+3TY3DstZ0ypVQQcSJywIBbq74ycjis1ZpkMN
	XBeKJr4sRG6Tlm94YdBmuKKBGlCi0/FalLhtw/Wufg7usDnUhd34pV8ZuPRYs+bFw73nwFj+d+R
	trUjfS/egYd4+fI29utQ92BqCsRVjC8xvRqPBnhYRMLKStzHlzbI0jPTlg==
X-Received: by 2002:a05:600c:a00d:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd8c4ec4ccmr2428545e9.28.1797289578152;
        Mon, 14 Dec 2026 15:06:18 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:17 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 21/21] meta-xfce: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:40 +0000
Message-ID: <20261214230540.44986-21-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134455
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
 meta-xfce/recipes-apps/menulibre/menulibre_2.4.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-xfce/recipes-apps/menulibre/menulibre_2.4.0.bb b/meta-xfce/recipes-apps/menulibre/menulibre_2.4.0.bb
index 1a5fcbc767..988d42fbc1 100644
--- a/meta-xfce/recipes-apps/menulibre/menulibre_2.4.0.bb
+++ b/meta-xfce/recipes-apps/menulibre/menulibre_2.4.0.bb
@@ -20,7 +20,7 @@ SRC_URI[sha256sum] = "d906acf9cc13b0e15b8e342ae9aab8b0680db336a382d0c42f5d5f465f
 UPSTREAM_CHECK_URI = "https://github.com/bluesabre/menulibre/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/menulibre-(?P<pver>\d+(\.\d+)+)"
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install:append() {
     sed -i 's:${D}::g' ${D}${datadir}/applications/menulibre.desktop
