Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17785.1797503798697390519
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SGJTU6Gf;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so1522518eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503798; x=1798108598; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkFqsdt/8Ug2B08JX/vcT7E4OlNb4HagYBT4n+FIu2Y=;
        b=SGJTU6GfUZ6wgcRDbaaPfNsUPj/816B6IlKVb3UdVCSrgpb/AA0FbUiV1RyNaPjrv9
         V5xOMziLeePgVbGyjDvvPWFw2718iC9JFMBb0kquNQyJuMg76tJZd1DfUOV/NqvPupSh
         r1hFB9W7Lce0glim+YwEtNJ1Nbd6FL05DOTnP9S7WpSp+oyNVCdA2DJ6dNwk9h+Act+M
         GfEPkHWqzAfnYrflWmecAx/SxXrnigVaf9QHU9QvCgJL3Tx+qnhB/wwFVfQJ7uXTY57i
         OaTahwjfoV2RLhL3OgO/uVR6nHJK9LgWyNF1n3M4eXnLO4gJeh8gOR57yjXnVQPiG31H
         LEmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503798; x=1798108598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkFqsdt/8Ug2B08JX/vcT7E4OlNb4HagYBT4n+FIu2Y=;
        b=PH21K7nUtAMjEbJ3aKW2sO4Wo/ufD7UtNodPNML05YEZMOyJfXd1Lchh4ifHzHeQ62
         y9L5JHVyRfHMUqboCzCCuEtmjoU0FhcyCC46VrSPJuHHmir+mVC5CViuSb/Z2JptfJBj
         JZGdmPxZ02n0A1OTtQBhVybCEmUktELhFk3qUYTXpXsMo3K0Cu+7q0rc0+6nMCtKAgaV
         6oU0/Vp3qpKoqjE3f0Hr763ti8TUmly/OrFBgHVf3++NavwCm/BsriWoOzNfHDVdLo4S
         1WmA9U2AA7Vn2hBTALkuI2++Fa+xzH+5GLeTMY4ByJ4lniNh0JXRifOgeKtWlEsIurPc
         C3aA==
X-Gm-Message-State: AB4q+uEYFhdFSUZQpG7ZBIVuZkX/K0a4TrQuUBkU6YPPxZkbYnCcvkKW
	DrOE6xKYr+V9swfyaAn5xZVG0h953dXhsblrIcQBBK9FOdxHsB+9TPhOOSYss4qMOGM=
X-Gm-Gg: AZFdTZc6WrgyWWqaTY5Lg3JggAQ/vTFiyCb1pV4toviAaEaM7p9ljQHqRF7jX8CkToc
	bRO87KWmFIURxxsmEvOg7Ckc9wNSBT3DpfZl9kuSXNCPcXDMduiOyRerxILbVT+CXi/ofd8NG4n
	jsLED0PKb/2Wlx+YdGLgI+uByae7ODBkT3BCAUQtZZnyEQ+KN+O0L1miDncYo/dheDo7NlNHcaH
	0CdrFY01P/S5Xds5cad5q8VYZVhaKOp4GL1xb42ostJirWzi3D7EncUXZWlKsgGgqqcds1eJUji
	+tjYGq8I1Rl0LBXVTyw0WvAJkeX0mpZHAdSrgnzgF4Arnpe25fEZ3QqYxBkko9jwQDMYtV9ihmm
	ZlgPZGchrLJ1h0lMJiYoq0jFIr8jlG6PfzdftBvb4uA0acPfKAZQLRE/pexJCsuhrYbUSSxKte9
	F9dYl3BV+Bwg2ylhQbmSv9201OzJwaggrgBt2GFd717v0975CDthWGqkTq4Ww7eHTO8nYMlmAo9
	z3vIeBUPwOgMOMgOkdjeKOoaeLAeoYMGZ0INKVCgqrdVBgXnDN2NmzuY4U1UzYlv78wZ9Qe5L5j
	+OzU303G0rBvstB6QXP8AYoerrjzAqZL1ObnhxehcV7EAF8FAEqypJvP2Q1yNKYfY7377wXb8My
	sP/KbzHtFh20Cv2cgPj9yzJo8IWIjYBZ8ak5Wbl1BB8/wucyxU6c228x2b6icsYW3/GJ14fztZ4
	tL6AJvBOSXS5mI9VMI/G3FhyjdIIjI9Sdi7sL5aewVLxvVXsHv5kFye3mnM4mo74Iqo1pYDj92G
	86PLVMDKnOn3EgkSupGtNNRi2ZvRIkIj16fXZ/xbhtAGog2uWjSmmhnep3mJ97jlP5pUC/m/oyG
	6IRNGrUjOKCof975UkbwwsQr3g==
X-Received: by 2002:a05:7300:2d08:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a725c72cdmr1715417eec.15.1797503797989;
        Thu, 17 Dec 2026 02:36:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 23/30] python3-uvicorn: Upgrade 0.57.0 -> 0.58.0
Date: Thu, 17 Dec 2026 02:36:03 -0800
Message-ID: <20261217103610.603544-24-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134589
Content-Type: text/plain; charset="utf-8"

--http auto and --loop auto now prefer zttp and zuvloop when they are
installed, before httptools/h11 and uvloop/asyncio.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-uvicorn_0.57.0.bb => python3-uvicorn_0.58.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.57.0.bb => python3-uvicorn_0.58.0.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb b/meta-python/recipes-devtools/python/python3-uvicorn_0.58.0.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb
rename to meta-python/recipes-devtools/python/python3-uvicorn_0.58.0.bb
index 49b69e8c1b..0c3edefaa3 100644
--- a/meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb
+++ b/meta-python/recipes-devtools/python/python3-uvicorn_0.58.0.bb
@@ -4,7 +4,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=5c778842f66a649636561c423c0eec2e"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
-SRC_URI[sha256sum] = "f5e31b22f98a13f276241bfc971f639e6fc97b7e34019d9056f99e9eeac3f276"
+SRC_URI[sha256sum] = "fa388b2da85283ab6fe2d656cff2c5e067c510b10db907ef71b5903deca4c62f"
 
 SRC_URI += "file://0001-ptest-disable-failing-tests.patch \
             file://0002-ptest-skip-test_headers.patch \
