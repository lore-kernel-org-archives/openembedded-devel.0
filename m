Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6947.1797372292896673740
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=dldP1Y7r;
 spf=pass (domain: konsulko.com, ip: 209.85.221.43, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so952951f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372291; x=1797977091; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ppY6vMit/fD9kWiYfI48Gk2PkCIpBv98LtRVR3FZfXs=;
        b=dldP1Y7r92PdUuDKgjmR2lOr5l1ZxnlfpyqzV3gRJeoHI6HXe0EsBAHUeOFqS/7PP0
         6iysR3VBZJhxYfJ3GVSsu9LtzykJ/Mw1DbStm3XD84fhml3UtZDb76pDAgxdCO70mDTY
         glRlDFjMv+/1VTQlJxXxiLDrQ76gY40YUtiYs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372291; x=1797977091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ppY6vMit/fD9kWiYfI48Gk2PkCIpBv98LtRVR3FZfXs=;
        b=m6bBj3LasiD1TljErS7UlVd+zaUtikg58Yhfmd9LowZfvm0wkzBsyvQ8onmiOF6Y5L
         9t5RVI7hxv0bMWZAJpJC9NjeCZJdPfx9dxbmQC9EREjbrzOkhtDUwktpRW3WfkN5Pd7S
         jWonj6JVPAjXFW+RHtqzh0PD6oVhj/sgyet3zuTeEbmTIvQjBUG2rzFKOzpMn+iL4PAv
         3CLVZZ3SWl3xmTz7/EMvp2hjPSMCabC5LwSZJfc6M84fPdRx6vC3+ht404YQidBobkXK
         85aZg3HKt1u0yaTk8kJ41GEPtKQtmtFzDYD7FfDkDwI93Dus7slTQnkSAj2m78n9+mF9
         vCMw==
X-Gm-Message-State: AB4q+uG+6+P7sYYPhMCOvoNLVntWXLiF51Lhcv+g6Ovi1u24C3y6pgdq
	cqoppQyloZvZjPM5gR6EtRg6lw0qVNF4XeQxFJWNbbXX9v8/ZnMPBhLHK7kxgjoQhQ3ZlyQJfEf
	K1IYL
X-Gm-Gg: AZFdTZfNU6NDO9KP11/nsyvxVVyinEBfEL6DhEe4DvFzI+JeEIUssz6t0doWKC2l5xb
	RZaaytZm9SCVte+PddwxHZxw9dUuNXesm/H3fnu3Dz6etOlv8r8z/5wFXIp1q6jNLeYt5O49pSn
	LnfAVIxNqApQ9fidFbfoXZWgL+nRrzIRjcR/Gj0me0Maqki4OYKI3zEOPei6RFqcM88d4Mw4fPR
	b45EaHMElZ4rQE2t11LsXZd/z56NmbUZjNTeXN2rhnM8keWkFynS5FTOpKqP9BQA1HWnPR9XUfX
	A3YGvYUke+hyQEFJzOpcdTTXNBpUvfmiaCPOZoKtuAaajoAWyDOzuI4SaXbwfRvwTmo2iSvwvHE
	Hm5rqCyj6joaG1kEL21uN+BDML1dgaZo8a+X3JkF136ysJYyCCTgmfUChwJPMNTYqd+LaEiqeSH
	Vk3ILaiVoGUjZ8YJkR0viELLNyQ6sd50czcl1qm/QWpO4LUP60oF+X6eGmCRIm9c7QnZBhy41gR
	7dL0q01y74CHkrnS14UqLclkQWVoFwU2ZPVmvhEeUVdGN+fwr08NhWJVL7gaJt57dIzvwbwcpfA
	50yb9ZUK+LdeTzQFoHtAKzlJBKHJSZ6hAzprIQ39JcvcvUzMoiPfZwMX0w3hUTP7kiD26nTW/Rw
	THJ/FlkwossUMkTkMDZiPF4hzxRuTfbzNGyPFBZqm/lBJ+ux4NHqivY8WlsUouZTbr0q0ciYPLG
	Q=
X-Received: by 2002:a05:6000:1785:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4ea5dd13902mr1174843f8f.42.1797372291522;
        Tue, 15 Dec 2026 14:04:51 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:50 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 10/21] python3-opentelemetry-api: Upgrade 1.45.2 -> 1.46.1
Date: Wed, 16 Dec 2026 00:04:26 +0200
Message-ID: <20261215220437.827542-10-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134496
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.46.1:

- opentelemetry-api, opentelemetry-sdk: allow the optional
  arguments of get_loggerto be passed positionally again

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...emetry-api_1.45.2.bb => python3-opentelemetry-api_1.46.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-api_1.45.2.bb => python3-opentelemetry-api_1.46.1.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb
index 50d0ce77a4..2898427488 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.46.1.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "d7b0008e21e5fd61cbe7a7f34ca3b6905a78ab677d9bc395e299359c75cda6b4"
+SRC_URI[sha256sum] = "070965952c8c5c5fe4784b19c1a413aaa9d4f9e0651bc3cbac4aa8a74888acd9"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

