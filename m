Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102467.1797348443689844930
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FmRyggwK;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1340051eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348443; x=1797953243; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0JFmihCXgQ5Hmo7IG68+kFGfGFoK49zUkSgEGXuono=;
        b=FmRyggwKcB54P82ao5AJV4EJQPcprWc+/gce5opSroIXl1lnRS7b0gR0zfDbXA4LA7
         CuzIqiU11CN0uJqPVYi+ma3qpWoHe4VqgwH95omhvzHRVXY8MYQnUQX0Yukt+XMmHN8W
         YoERK6Pr1INMun1fBG0K3efM0qmfvnmGSFq8gbSgd0x//9E0aE5e3B9E6YkYq/GgqEZh
         cisQp/2QJvmdHBbyVpQN9G3Vd2CGUriitmHdNCTw+9r8Rif/UVfkOc/gjbQu7FNj0V9B
         lisXqXvLxuOuxmBieEzdsUTM/y/2seKSIogn1scRKMeT9ejA/DXgMAFxoZYtzQ5hWmnF
         quRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348443; x=1797953243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0JFmihCXgQ5Hmo7IG68+kFGfGFoK49zUkSgEGXuono=;
        b=pf5z1rQTn5kGLSSBKoCOhO30pN3LA7vPnvpjofDlJbIJl21i+Wi7+Qtt4zeexJCRYT
         WrQGr0YStm8Z6YHo+OdE40Odf0wKloBvMWcMQKwMPY3T4GkNqToc3MKm27Goe21HoBJ3
         a/iStYLDDfuWO2xNUuYhbzsQdWePG6MrhJxNHjxijOtyB9Yrv4hYh73sOUWASyKK5aBE
         qVmm2JZG3w+XQt6ezvHY050CQv/w2N3qXnif/i2hn6WVW2eAGnFHczckKvx0AaDqBYd2
         kcF21w4i70/ADayUwKzHmfeoFgxgYW+PN6oD1cSD2akEruj1P5cCWgqu9MnKBlH+gKbi
         uyBA==
X-Gm-Message-State: AB4q+uFkr/sxteqOyQVCfH/gSSPpqED0QBf9RNhyzKI3Re2dHN5t5lfN
	gNISaYkuh/Naqlu2Z5LxY0N2d6CBMXDan+0v3wBSdZu/LGxW7ELIqKJEWgTnt7auUG4=
X-Gm-Gg: AZFdTZdKxDm4VbH8/0r0jpBVVh/cUkQM9KAuMP+hEjKelJ20snjTVcXViJHHvt9ccqz
	6f/oJt0m83xSDGAGspzRw+GA8mO8aLlDVD6besCNX4MBxasP7cMGz5ndEeO1G4bGsr5/+/SCoTO
	GVTqf9Oo2zONPyIDgYbOJR8TqjCJLdFQYqepOz9C/VzfV1y59JPFnGIZ724SxcFWWp149kTALN6
	SlLZvSbaiSV2cS8BkF6urJtuM47H48mgoWP3P2xeu56r/7TRrWYBw2X1Qvz93Wjo6Y52uGIUVF+
	tdU1Gse92zFsxU25voTP0A0LfxZmoqQFluZ08qwEoU/Akul5q28qEzQhk7Rm3CS9YcYEk7skecR
	36lWhooqLvuHZY5GIiU3vCTgVpJqvzp+9djVgAuk9s9QsNK1Ha2r0NC7+1yFIiYzvWMKOPc/w63
	JFneXISppQLH9ssbji4qljwZSsmznTYbHwYrIwx9rm+RJdDr9hAccZkB6/+By/Rx6osrt3SBzDk
	UF5LVIQxViLovw80/NOSnIP3ts0P8kYfkRhU8V0OweK9NV7ABpkzVYKBEUD6CHNeVIb7ypYK0KW
	Uvbw+Yuc25sbpAlmtiEuaP0loTYf6qQWXDtZ2+brKzMGpr7yTPKymLT3Evryvl/lDG468i/GpTP
	aBI/GkajKAIo7nHoLceGtlDPFZCfbKpj/vukNfXhkxswNPhd0b3nIcyi67RpIWvqsxSNY1+cA3X
	BaVZOceUowQrp/C1v6+2hm5TQj2oEH+hFTPDpCtLVFrLlOo4/XiYjFAadl+kFd0PViovTqxhfeI
	zPY+rEWe/kmRBzoo73mWNZu30AMWwKDnAxktu9gWzr9J57qDywZZByOJYDexr2UT3OcVBdVsLWK
	zYkR4KmXKYMfKcYaDv8e33VtkQ==
X-Received: by 2002:a05:7300:214a:b0:389:cc82:330b with SMTP id 5a478bee46e88-389fc9666a1mr11619913eec.24.1797348442925;
        Tue, 15 Dec 2026 07:27:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 6/6] xdelta3: Upgrade 3.2.2 -> 3.3.0
Date: Tue, 15 Dec 2026 07:27:13 -0800
Message-ID: <20261215152713.3934603-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134479
Content-Type: text/plain; charset="utf-8"

The decoder's source window is split into smaller blocks, short
preloads for known-size sources are rejected, forced output that names
an input file is refused, and NULL pointer arithmetic is avoided.

The bundled BLAKE3 pin (1.8.5) is unchanged.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../xdelta/{xdelta3_3.2.2.bb => xdelta3_3.3.0.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/xdelta/{xdelta3_3.2.2.bb => xdelta3_3.3.0.bb} (96%)

diff --git a/meta-oe/recipes-support/xdelta/xdelta3_3.2.2.bb b/meta-oe/recipes-support/xdelta/xdelta3_3.3.0.bb
similarity index 96%
rename from meta-oe/recipes-support/xdelta/xdelta3_3.2.2.bb
rename to meta-oe/recipes-support/xdelta/xdelta3_3.3.0.bb
index 71dc076f7f..69f10f9085 100644
--- a/meta-oe/recipes-support/xdelta/xdelta3_3.2.2.bb
+++ b/meta-oe/recipes-support/xdelta/xdelta3_3.3.0.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=cf96fa0d649f7c7b16616d95e7880a73 \
 SRC_URI = "git://github.com/jmacd/xdelta.git;branch=main;protocol=https;tag=v${PV};name=xdelta \
            git://github.com/BLAKE3-team/BLAKE3.git;branch=master;protocol=https;tag=1.8.5;name=blake3;destsuffix=${BP}/xdelta3/blake3 \
            "
-SRCREV_xdelta = "5f8f5a553181c139d91b0289c009e5c276c5318c"
+SRCREV_xdelta = "ea1ecfb50afc333a5f446ee7cf1cf697fd03ff2a"
 SRCREV_blake3 = "93a431c78a52d7ccf0f366f106467f5070e6075e"
 SRCREV_FORMAT = "xdelta_blake3"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>3(\.\d+)+)$"
