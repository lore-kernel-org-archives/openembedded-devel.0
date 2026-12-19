Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10284.1797657102147987000
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v/B7A1Xx;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3477417c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657101; x=1798261901; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3x1ZW20LHgLLpzji4T1G6IntTjYQmzB9v33rlWzWYQ=;
        b=v/B7A1XxYs/eg62lj/4xsAJh/aQBmOo1jdJXTgYxTfXzFAawrHjJBGRaUHImK9X2OJ
         dx9RDTs/5lcE+hD1/8627xoJfoUt7ATetCNcsjDaZgAr9Ca4z8aRIL84SLM+A8sR0Zcg
         RJDCUXOOUH95gCP48yA5gmaEMksbM7bfiA7Lbvvzawf8k41VYnV5Ti8V3f9Kh5CgTPPg
         7MXHygeSqQRwVOSr+bq0YREoFqZ6BH3Y3XLNhpy7q222vibBs+tryAlvk6wcBNN/uaL9
         02eSFV4Pmp4nGX6ZlA3cO1MfhtQ/Er++ZZeIjWxK+Ocz/3pPzp+gq26CAFWWWDA9u3dc
         3j9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657101; x=1798261901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3x1ZW20LHgLLpzji4T1G6IntTjYQmzB9v33rlWzWYQ=;
        b=0b/8RUn6GZgxqG2AwBIIb5f+GVRi8DyORLXbZ73Ey8uu2BeZDvzRWrgshlHgOFG0vs
         HnFVofuTACVklcLQ8XQbEdQcHCP1qyRDFg+ytQTCCVp7GOxzkc/rPPUErwG6tT6cI+2Z
         Bg9r/b7c8uP+lHo5Qmc21coS5WuIy/CIs6yqDJPR9h6V5TpSWo2xfDpb24nH2YBFmsEP
         TBdAxF0QOHojDDC2+sEAc/gEZpon5XFegVqRM37DCCiS1HQR69+hzAhbN7+b2TFb+zFz
         cLPcUAX5i4/NB+uKpZj/1avnpO4QxFpiMLVwHnfmY/inoct+5sVASRSRQ18iViphJ2u/
         KnJQ==
X-Gm-Message-State: AB4q+uFQ2ppzM1dPgXqTp2iPS6GckuiIJz/Vgx3mS7rTl4JJE7hXErFh
	eUPFsCgBVUeCZVriHLEvEn8noCvXwMqYptUeohk5ojSg6FAWY9ewlrGLWiYBH/oMLz0=
X-Gm-Gg: AZFdTZfkNfxlD4/rXQ/GpYlm+ZZHYNt2s/6/RgY1ro3uVJqcEndj8lpQ8sTYNcCVXAB
	CW7PpNQudFkKpHIUKsHTVTdcGEfOsq/6Icxhtefl5ZHJJbaMHqvV2BOzpAqQDvE9qmH2azmIsul
	s93dLxvyw2gaAwkyt6qY8lUxr8EwBSVI8T8wqfcyxJL0g1Pa2LnDsHosbSr4xAhorFmQmUtf0On
	EYVV/mxZiwM6aKob70iu9Ee3mBzPt6X/SGLz8SNXbQA5+NZ3dxXrv9w0GnlS2Ffe9Tc62dkYgDh
	M4UHWGENp2LZMKsym+FDqcgYLJmZ0hHep+XXQju0o5pxeMt9sRQok8EupupGV2yky2DweNvMOkA
	s82c3a4+4fc6P9UohOKSJ+j81NCxMdlww8eeRO+RtTuJLPT2SM+aDxcIL8o+TMk9HqmD2qKpIcU
	//8JhAUoKNtNbtcitke7rOdun9WDbZuSfrimj5uki/gZcv/wxUVgu2hrXCvs6EFw+t+9Kp+3dbr
	UaPQ0OORu7a+Z0QW50ixMm8wItjoWzIzAkRQby0TSUfTgdeTrsL73ao1Zt7g4oPcoyjPv2Qusrz
	7VPB3scH3TidTSIv822H+C86gYUj7gNshvWE1vcifQEjIOxRVSRJE6Cu6bGps2Ek/iBLRY2HxJS
	gxgfGS084RGozrASh7MeM5dSdDmxv2IhFmWMmy7jKjqFiUpjxwu3/vSX5oPIJIiCJNikOaKhapt
	Zh4+b8zfvCgQWSwKD1DnIUcBDjwwKwTxqp36VYkaNvFWQEw9KlUP+3UfrhNg4oPuRGHqVajRgJ2
	XjrwfUcWTdZJgZyrSi/P1l/Bf6YoyQLhR+1U1dY7c0VO4ff+Ultzx2hyxHHX/Ff0Xoa0ZIy2lPZ
	bCJodBw+cduBWTzN5n2ZY74TSA==
X-Received: by 2002:a05:701a:6945:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c14e40b65amr961159c88.7.1797657101526;
        Fri, 18 Dec 2026 21:11:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 10/12] nano: Upgrade 9.3 -> 9.4
Date: Fri, 18 Dec 2026 21:11:27 -0800
Message-ID: <20261219051129.75099-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134664
Content-Type: text/plain; charset="utf-8"

- Modern bindings can be enabled with 'set modernbindings' in nanorc.
- 'set arrowcolor' colors the < and > continuation markers.

Check for new versions on nano-editor.org, where SRC_URI fetches from,
instead of the GNU mirror.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/nano/{nano_9.3.bb => nano_9.4.bb} | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-support/nano/{nano_9.3.bb => nano_9.4.bb} (74%)

diff --git a/meta-oe/recipes-support/nano/nano_9.3.bb b/meta-oe/recipes-support/nano/nano_9.4.bb
similarity index 74%
rename from meta-oe/recipes-support/nano/nano_9.3.bb
rename to meta-oe/recipes-support/nano/nano_9.4.bb
index 889a9d1086..2ea7c9106e 100644
--- a/meta-oe/recipes-support/nano/nano_9.3.bb
+++ b/meta-oe/recipes-support/nano/nano_9.4.bb
@@ -13,9 +13,10 @@ RDEPENDS:${PN} = "ncurses-terminfo-base"
 PV_MAJOR = "${@d.getVar('PV').split('.')[0]}"
 
 SRC_URI = "https://nano-editor.org/dist/v${PV_MAJOR}/nano-${PV}.tar.xz"
-SRC_URI[sha256sum] = "a9affc52c9596ee0682bcdd4ceb3c0b235eb221d83d733dfd9b0dff45897cb0d"
+SRC_URI[sha256sum] = "f3b688f50d7458cd6cfcea1200a8dad7405fe92da7036200eb7ecf42480c99be"
 
-UPSTREAM_CHECK_URI = "${GNU_MIRROR}/nano"
+UPSTREAM_CHECK_URI = "https://nano-editor.org/download.php"
+UPSTREAM_CHECK_REGEX = "nano-(?P<pver>\d+(\.\d+)+)\.tar\.xz"
 
 inherit autotools gettext pkgconfig
 
