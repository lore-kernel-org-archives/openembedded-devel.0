Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3059.1796092551094026230
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=i+9kDZwZ;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7977455b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092550; x=1796697350; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PT2+HCfbHOcv+XeeUuMaMLczD1AjuHQ+yD/UvK0LHA=;
        b=i+9kDZwZSKq8BpHeagDXnHUKwJfTctZ9e3WX48zoWWR+9szs5xTTXdTRbvSotDI/Wm
         IL3xc4Wwiv2IjeV6pC+u5LLyIwOvHBHhXMYs9a9xquuw5VSNGc+8hUzSyS/9PjO2U89p
         CY7VIXXfoCzhxRIoNpFoyGOtn0ldYpD+HdwwM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092550; x=1796697350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7PT2+HCfbHOcv+XeeUuMaMLczD1AjuHQ+yD/UvK0LHA=;
        b=ms0ZiTflRTjUrrBHtdj1Di2InX7hWOfm9h/R9lYebUsTpSeqcW7XKxeaqva5k57JA8
         JzVw+rKlYRqqoVF+Za2f5yqobyvPXvkO/mq/u/9sz47YLjhVmzH84vO8E5qL9SMJ57C5
         IRhbpYjMmP2ErXsPOvVdrFFV9k4XCo97i1H6FCjThf2GPgXam1zkfeXRV0d9yqx3lJTA
         SYHQNXZW/pkYWiZstDhcO2r0tjyrUWs/r9N5oEOrjNZZQtyuCfoGz7t+qDh/3IQuRlrF
         RDcqoB2GsvH9v5dB/1FifxpG6aDnc7no59nzZzyR3We1tdEVFNdwKJfczqdzgbYysP3K
         S8qw==
X-Gm-Message-State: APuU4Z8X6h/ShqVsg9Kj4W4d7NiF+OH73sLI6KQ/PBK+dOZzCC8cQ72K
	pz+gHS44YvQtBY458OK+RsYWTENbIGfU9GF+AjfW2ZG3vN05N2rw/a+aYAIpVaAWix5Q7HsrzWb
	vZszG
X-Gm-Gg: AZFdTZeaXmMuEiNdaIpqez7bx9jYWcabnuamJ4LFq+8sX90w2Hle+PvVnEsoxDO7t6F
	e+ZIz0MCZl5DFvtNbljC7HDbT7+AgXGZyGh1O4/dPwpiv6IND0YhI38auNTcGXVP0OzNbraGDUN
	fbCavPxqAmKpm2o2e6TIOFsgKFqCi192ptohiO4xEsZ0kDBv4f/rSUUbAKhqGudAsukKryfKXgf
	sFXPKO0oMApqZRZXVPV3vfvJt60GNTc2UbT+k4uIt4GxxehVLDzbJwYbDA6rRcuepihyAxARMB8
	6iHh0RmTyXPMRAAyJV6jbdS20VhGJXP9dxgfL7i8bjITslJc/3Zmj0NK/JVF+BCxrapFGZ76Hc6
	Jra5sgihNL+Scvlv1cAeKtGdLDd5a7q0an597DGNPazgkYzM/L6dUkbjQBYSrPisS32IYB4iUhb
	ugOeTqN6+zTM+hmhG+btjJC17tWq7Tn52sqdkl+R0xAe91hos+iU75sOE3DIqk6HvMr6SWuFl0j
	FU4otrgaCIDyqRhUaGaBlaz+Qs4YcBgtc94ilAH2+y/slBqCukNhKyJsem7+dnY4hZKnlhD92Ia
	dJ8MoeaZrkCAEhzfXcC1144BnlS5yR1lLfQ6Q2XHMrv0AZ0He4FC23ZCTp6fauYU8ZidhuWSQWN
	u5Y7qkaWOvWgHGXAxxO+9HzYM7PX6s7brw09L2S+qo91Jnu2o
X-Received: by 2002:a05:6a00:1789:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8c87d31cfb0mr35752287b3a.48.1796092550486;
        Mon, 30 Nov 2026 18:35:50 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:50 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 07/31] libcompress-raw-lzma-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:07 -0800
Message-ID: <20261201023529.2821291-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133659
Content-Type: text/plain; charset="utf-8"

The modules in libcompress-raw-lzma-perl need perl-module-autoloader,
perl-module-bytes, perl-module-carp, perl-module-constant,
perl-module-exporter and perl-module-scalar-util, but nothing in
RDEPENDS pulls them in, so they fail to load unless something else
installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libcompress/libcompress-raw-lzma-perl_2.225.bb          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-perl/recipes-perl/libcompress/libcompress-raw-lzma-perl_2.225.bb b/meta-perl/recipes-perl/libcompress/libcompress-raw-lzma-perl_2.225.bb
index 131a713d28..ba3f824c50 100644
--- a/meta-perl/recipes-perl/libcompress/libcompress-raw-lzma-perl_2.225.bb
+++ b/meta-perl/recipes-perl/libcompress/libcompress-raw-lzma-perl_2.225.bb
@@ -18,6 +18,12 @@ S = "${UNPACKDIR}/Compress-Raw-Lzma-${PV}"
 inherit cpan
 
 RDEPENDS:${PN} += "\
+    perl-module-autoloader \
+    perl-module-bytes \
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-exporter \
+    perl-module-scalar-util \
     perl-module-universal \
 "
 
-- 
2.47.3

