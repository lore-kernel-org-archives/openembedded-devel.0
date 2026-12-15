Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6888.1797372298402370891
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=lmlQYFoF;
 spf=pass (domain: konsulko.com, ip: 209.85.221.49, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so845030f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372297; x=1797977097; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SW9hOZmdpeOtG50uy1u4mKRVC1h1JuYAA6U1PBZ1DB8=;
        b=lmlQYFoFv3Lb9ydNKqBqsiT84XXs029fmrFhyn6N5Il+gs9AvRKUFX+LdoQ1RuPXdv
         4ALr8EFYmomn2oG9LDxOQozQSzbpTUne+Zn82nZnvFSA667ureZsGEDcoxa1Iomd0pkb
         B1DuqG2Vq083BRhV6oD9JOycIynNxukVsbV64=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372297; x=1797977097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SW9hOZmdpeOtG50uy1u4mKRVC1h1JuYAA6U1PBZ1DB8=;
        b=s65BWmGr/8+Z7P+WIk5t9zOAIk3Yki5h2ZKjsMr9ZOr7sbFkpzDa9fqQ773AKZUUo9
         iZgfUMfAC4Eex0MYP5IXCWP+jRDoA7ZHyotpSy84mz1/UuWZHkM1cHktZH8VtgQu2NNa
         tKVY7iTU/np8Bdn9JDqutVOUVij7B77MKRylfZQTggKVKv5zcvFd3bBrfwVU9xbiLQBz
         VLCmBFIy8P6wiomYJeQUOh9QuxMsVeIPa+WsMX1SJe3L5aO6ucChJnw7NkBN+zUF5cSw
         EKINHGajqOPf5COMvNaFZ2M+ikPBndagUTyvl9HtZkbmV7SeWILoC8aZRIuNKpWI8XDW
         UIXw==
X-Gm-Message-State: AB4q+uGTCunTr1YCLAJk/DSiY3lh5NpBHU7W6/dKPyuxbR50DR9BljiA
	ZyMdAzYt1OAiBSVGY/3KGEkeHli9ZIYQ7mxSYwI2tC6Tx6R+jtFz79I3BCJOny6LhuWukWSUnxJ
	XJ1VG
X-Gm-Gg: AZFdTZc4s/r6LPPBwOMoISu9z/SVB+P7Td8TzjRum9S4jSAP+zMIZ8YU9Bvy3Ldjnh2
	fgTKmOpGmPW3KaTA0iZRRyOdB0du2pqxZitkY20IBa18AdLaYZ8GmXC4+wW0vDa3EO8YIvKVFbc
	X4h8ge5UbCOvVvian+Gr1UGNg9if/WI0yVewua225w+Tzm24HmnwzVmobCj3INit89K+E4CBXB0
	nqP6N1HV9ohR+h5YbapZZgZeuPuZLxBHw2YLF+hYAdvXwsIF0CqCevv3ZiVprUDa0SOBMStUkDA
	ix6SY0uw5oJfmoNI7gOmh4gi31e8wYPuFlP9Y3vL+xhkYf49OBZuSA5WrM/FAzfCVTA567dm6rz
	MstYwtDMXaie2Pp8ro7Ui1GlTMDDvx198cUyz+fuoE8BBRG37r4BJCIPcLDkKxirf9lUNhJ+FAG
	REQ19G5UOc/SfW3E/zwjlDoIjoi4XYguvPVVhG/f5YsZq+VUymhujsM63qNbHCtikmfeOnDNEAQ
	paeEKpANFw5BEpXIFF5zWX94BWsj0wK01Ksd3yFlmosmz7Aj7A1qQnW7RRaXlFhLXDOazuhJ2s5
	ELpmA6jNuoVDW4kyIZX8n/8E5TjVYs7VjNaefaEDwkwaRVyI6y8TIwcpojW2KfELBFBm35ltpZf
	Pb3gjIkCF8tqWtRs/XSEqhlkWesDvjP4K8W3vrLee1sRPnRWkLEb6yvjxsbIsXxFun8YXgdJlNQ
	w=
X-Received: by 2002:adf:e19d:0:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4ea7d993b7fmr374044f8f.44.1797372297040;
        Tue, 15 Dec 2026 14:04:57 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:56 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 14/21] python3-python-sbom: Upgrade 0.5.0 -> 0.6.0
Date: Wed, 16 Dec 2026 00:04:30 +0200
Message-ID: <20261215220437.827542-14-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134500
Content-Type: text/plain; charset="utf-8"

Upgrade to release 0.6.0:

Features:

- Distribution packagers can set PYTHON_SBOM_DISABLE=1 to skip SBOM
  generation. Projects that use python-sbom-backend can also build
  without installing python-sbom when the switch is set.

Packaging:

- GitHub Releases now include the same wheel and source
  distribution published to PyPI.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...ython3-python-sbom_0.5.0.bb => python3-python-sbom_0.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-python-sbom_0.5.0.bb => python3-python-sbom_0.6.0.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-python-sbom_0.5.0.bb b/meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-python-sbom_0.5.0.bb
rename to meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb
index 54690f33fa..2f36560681 100644
--- a/meta-python/recipes-devtools/python/python3-python-sbom_0.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = " \
     file://src/python_sbom/_validate/schemas/LICENSE;md5=68aefe2439be54463bf213af4ca4d678 \
 "
 
-SRC_URI[sha256sum] = "fc7b2c46fa40f52e587ac59cada775e83dcac231fafa90b7a71c3554527ddfb6"
+SRC_URI[sha256sum] = "421c17401046b3eeafb5b46cdac1ff3b5d56664ea63fb2b0155977fe11c54898"
 
 PYPI_PACKAGE = "python-sbom"
 
-- 
2.47.3

