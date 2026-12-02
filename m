Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37630.1796222623498059411
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:43:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=JYe3OlC6;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2313510f8f.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796222622; x=1796827422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q8mM+3waYoNtlQhQtHbdFoJ2D9z2vkABEoE9COVKe8c=;
        b=JYe3OlC6zidjwrMA/lTW8iX0nZieMWd/SvTGoAmrlVFG6UPzUt/IMc8qEMo8aLwLj6
         i6lBofipDR888wsAIiNlMZZ1FuegyzhcjE+/xLY2oaZU9Yoh+SUlPHdKykQ7faKxkWHB
         BUUMTOeGdaAjrC39RCUtxLpvsM9ZVajIjWci8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222622; x=1796827422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8mM+3waYoNtlQhQtHbdFoJ2D9z2vkABEoE9COVKe8c=;
        b=vHSgp0jPrO/BSbFs0oKOX1HWt11H8qAKAIJP07Pk1eh5ibyiCCLAg25K1UDATs1Ufh
         l0K4qzkYDNLJNmZANYQv6cYRdHEZbf8Mchg/ACbNbj6NXH2vqGfZNO8wK6Q9w3JljBUw
         0MIhzMa2oWZU11y+OWI94tGOOIZI+Jqbp7RrFMWmzJCc6AjDJKLJBC9rIwQj4chopkWd
         gfBhVCCOW5PG0C+lS6VHXseCU4e2Iaq2xvu1Vlnlt9vMoYh7t0jAAe/cOdAFwqOn0f2N
         KpRbd/ZtbV3qHoAqDhpibDcG0Uxt+wCqDBBB26B8GYORMDm3EUSJu8+9gWWj9YGoMS3V
         JAIQ==
X-Gm-Message-State: APuU4Z/Q4WNylEcwg+8Id30wG5OGvoj6L9Mds3bmwevWL8Lxdfipuqku
	JCwfOqkX5XGOHN0pH2t3lXIlDWBZ7xWjiQMQpQQF48VDFjufdr/Weo7rz+P+48dBjjjmSV2/Bmf
	MbIkL
X-Gm-Gg: AZFdTZdqAHzcEdOd3Iul/juOeKZ/84dtZSPFINOmykP0EWajMD5soOkxRdfUYV/CNkv
	pOAFP+0I6mMAn++pe4d4SgfKu8zNJF8mItqKFlYfXZFdApVF0kBXV4hLI/LtErnNtORbHJOWxGD
	+o4WzAfyJTjqKdgJScj3rPzyCA2Xvxw1kZN0FnawJjaj127YADzav5pi98n57CW9VYCeGN1+TgZ
	iKaK68fMkYe+dWUFfIZPDm1kmc0mXOqszAGIPfcJ7LvgoUia5TFpihhvkGsVMah9lxn6w0FRRpG
	1jH5FL0a3VY2LyN1w4gPhQC3sOOwqbkPUsV/hFMeimYdV2F3xl+7VLKD6RJ1rkMiySMA3a5Kr9i
	GjyajcCrKUZh49YWJR05wTnvH3Yyp9U4ZHgwA6DR/tYsnjDvAIGoeFyUJ8/xXx6ICxKPiNwr0R3
	7nsHEbxTUakaSgld6WeI0dEoXXlUlB9J0H4jQi0wKl/6zyLFLPeEQLArshq08kjusF0PeGpBxsB
	7Gs+889io9g9X4/O0KI4gw6ZJDxkPi3SnHyHDMpi9TKGSUVuvwGtumfUVE83knRP55saghoY3Ed
	ES5iyYOrM122fHUa3Ypn8WPKL4d/l6Ggft1Uyw0qoERVNSXoJr1/wAsOoIuaGdJ99raXwih3NuL
	ZsaFe/2r+wzJrKNazgm8G78AhMsjsPl16vrhFDkZIrvduCQFChrXaTg==
X-Received: by 2002:a05:6000:2c13:b0:4a6:9f2f:4153 with SMTP id ffacd0b85a97d-4abaac57ba9mr76365014f8f.1.1796222621829;
        Wed, 02 Dec 2026 06:43:41 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm64523786f8f.27.2026.12.02.06.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:41 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH 1/2] tailscale: Upgrade 1.106.1 -> 1.106.3
Date: Wed,  2 Dec 2026 16:43:37 +0200
Message-ID: <20261202144338.440539-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 14:43:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133848
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.106.3:

- feature/taildrop: remove Close from FileOps interface

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../tailscale/{tailscale_1.106.1.bb => tailscale_1.106.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.1.bb => tailscale_1.106.3.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.3.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.3.bb
index b079d20a38..0456765f3c 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.3.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/tailscale/tailscale.git;protocol=https;branch=releas
            file://default \
            file://tailscaled.init \
            "
-SRCREV = "ca97d565daae99bf53b1f45f28c36ee081a14f04"
+SRCREV = "7e9999a533f50c39f18919e1879bc48cd963036c"
 # Stable releases have an even minor version, odd minors are unstable (-pre)
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT = "${@d.getVar('SRCREV')[:8]}"
-- 
2.47.3

