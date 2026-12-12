Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32586.1797073489389702231
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MuNUSdLI;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so2345443eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073489; x=1797678289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sb8JxXNm/Breoqe7pZsTzqSaIgyzQ7BzWGUEF05l3e4=;
        b=MuNUSdLIKtLZidwXI9jaHAXHJ4N7vRBrYBGH5yRGQLnnUwFXvG6RqWEWvQTCI+TEoO
         CyVicDqz7ikeFFeUP72jZbLLcRIiD0QQIlt1iTLP18zfZU3Php9d4oAdnZDqEhK4nQ3g
         JkYZ2SBzTyRUUCergEWQtcfQdFr9fr1Pu60EEi8iziIxIS5yDJTQNWsABAv4e1j/YmF7
         4A4wIM/gsoYoV6WFnochBXWJ8VdSgIRmVHlLGfWjUkcE1EErZX/gjDjw0/WMEn3FI8Vi
         RN+kjSQF3+vqC5MfNYHSztNZx6U6rOQKhcgXCY3aaqTJ54aZCoJ/T1Xr2G1Q0pYJ7XuJ
         2GNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073489; x=1797678289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sb8JxXNm/Breoqe7pZsTzqSaIgyzQ7BzWGUEF05l3e4=;
        b=LOGdFujStVt6qsNvD0XtyF9jKeumZ4XPDp/kQFK2M4YZ3YborlxUmi0KqVVLvV4GTX
         GP8+loR6jklCm9Ie/PvevnZ7pc+/I/zFU9+paC86TXdDlTVwnup9mqNxlWoJPOKUL+30
         +DfmafWOVr76URhmpwu6u5o1pijN8UuxhGHh3TF4qujiAO358UqFRTaMI4tXkv+anTR2
         tMjsir1F3OMNFqliY++Ct2BAneWsgiXB2zlQr3IgCoqudaeHecFgyPWFDlgNa7izVLx2
         fBPRbiVl/ejROMD470HN/fpLvKRzVKde0LD247nejTj7tp3mUyGFBV9DskIwnAbZYgpU
         USBg==
X-Gm-Message-State: AB4q+uEr7E1qzEn1piPLRWfkS/B8Td9Hd//RPnR6XcAUB7hRjzYifxcM
	KSQamQo3GVAptJpFpnp5OZKcnX7yC3ukV5g8ZwKMypeduhXqAPHILrdZWsxxg1MhPgs=
X-Gm-Gg: AZFdTZfXCoIkFFkZMKoxzA5KvH5Yt/QPiJvIi6L/9Ic14RBcydnUv7B7xZb+kbP1g6Q
	uTN6LEfnUy3Pc63uUHcSj2S9hRDyrm3WJx4Geu0L9CB84So/asljuh6XhlxnigLYtzaMOHMgDin
	IBcXFXiddSgwApoxls4uZsdWdyhEag/htvZy/IA7JRC+Vokq2C0Imid5v0+tlLpCzJXMx8R2rq2
	6PeKuuKsQO9h88B34UD68NVG5wmHP9cZV60YdeurSzb/xkpfsU8h2xsozUr2XvWDwLRI4fHLdJx
	JpjX6F72cIYslYYTm/LPcXLRgyIah681B3BDTGA7CSGmjvg6b84btGdyhYGIY8mdLMk12woicI+
	7KldJsyEnugUfvaV3y4CeFD+478NnJYrbW3xT8Q1BXoWKYumxyFO0/+CwaK6mN6/ybs6HhP2FIv
	kuXbrAXl7Xg2C54Jl2ktYMXsQzIk87nU06abLxX6P+flii76O5u7PGt93jsz6afIGJ+mn00yStA
	6eT8xxCOrsKHZAsAjqhcswvya4SvrTzKqceTvpYp8cYvmRWfDwJGOpQjpjATuzeaza/PvqOAALx
	zYmPZKl4HifKmRq00Jmmm1g0Ornd4KRl4z70mNg1w8wCcqji5N4ETj/WCz5yG4jM3lx/JTLA99m
	mI81JS7suUJYh4My33HJz8dokWYvw8mEV+JXsvnTPhjQ+gAN15I3YmGUMiThUpVqCjaEwVDspw2
	X0MPMQ6HSPs/Qeap4hWK48cWDoGIdGRR/wG5t4q6ndHAHBBBq7H7osen46+FfEGBP0ApnKojLQQ
	HTfUrHZaMQvv8xynANdFx5PUXBaLJH30JOwsr9JXlBNGC2jCYntXpJMCzkWp5NypgLO9d3Ihi22
	O+DtbfYozRsVV4wWN6Bedb0tnPh1CHO06nlmUIyZye0lXT4=
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389f63cfcdemr1336504eec.19.1797073488785;
        Sat, 12 Dec 2026 03:04:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 16/16] python3-virtualenv: Upgrade 21.17.2 -> 21.17.3
Date: Sat, 12 Dec 2026 03:04:31 -0800
Message-ID: <20261212110431.3650968-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134381
Content-Type: text/plain; charset="utf-8"

- fix creation with Apple's Python framework when a discovery plugin returns
  a virtual environment's interpreter
- preserve literal equals signs in activation prompts and environment paths
  under zsh EQUALS and MAGIC_EQUAL_SUBST

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.17.2.bb => python3-virtualenv_21.17.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.2.bb => python3-virtualenv_21.17.3.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb
index c8db9bb60f..16c6992306 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "705728cafe7709f4bf40c59fe5d59d30e7c8defc546ae04a331b8a5222979c6b"
+SRC_URI[sha256sum] = "a914ca41ce500372d067a82ca456f50f337b69052ea92ce6e6fbf960d7a4f67f"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
