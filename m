Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13823.1796875485418742206
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lq4ar7r8;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so2889620eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875485; x=1797480285; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ryTRElOM7g6MwcELWe5bduMdG+dm6LfldHEjvQBAQ4Q=;
        b=lq4ar7r82/oqAGfdDdwO7W0uZGI6U6jXinT/QuSV06f6U7Md2JIv8AW5j45OVduPL/
         N+z5eW5MiypSW5zkVirD16fTRL+81nXF7nsCiAkSAe6Sqc+S112ad2i3uQumUiyBvmTQ
         jyWxrcqp7LoDXYLqTcZmshB5Ct9zdRiWQLkb3WVlhmiK1O5ZyBvGfWVDzSFYW56X7l/G
         BoYLHF51BhTacgrd+JKyBiuAyPJ1wP1ex2hRA+gCaJld7YSiqnKKPgJfZsq+yS0ABVDq
         36X2UtJx6JgfSICydOse3vEUx/Md0RZfI7z0g3SQFkyE+YpRww4F0OhJzRwdS6AkiZsc
         2frg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875485; x=1797480285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ryTRElOM7g6MwcELWe5bduMdG+dm6LfldHEjvQBAQ4Q=;
        b=Z8OJ1e7Sbm03tzLcvabM5GWJgaBXVo0Y1g1p/S2pVh/hulqGi+9cMhiwbExizzWNy/
         pAoeYO4ykWbLOnvnaP4ITsC2P0CmninwcLe9hQCeTxLWQC4nu0dpMDSkwUes3uHdFaMa
         7Jad7mNyPG/DdN5WPom9K28DRMjfEo7d70ozphLPySWvktaryZM4wfXrGXohQCaHSYBb
         Bolw00oeYCX2sp5zJUCrYJAFUtG/3BIcs7q9NuUCnMXlAylAhpmouodId/DVK2o1/lFL
         GAiBGILADFo/q6n5HyXd7PzEW6LNb2x0XVKDbnIdbwKhwHyn64wGa8AGzZZDcBzLuCqT
         Djgg==
X-Gm-Message-State: AB4q+uFQQFTswV6OCb6CWMR3YJP6znMMT5Q5XLBgw97cWzfUUEIyUHwf
	4ifiJ2lCL5z9hUG8h0TuEvpPUipqRQQRA39sA7q/Kl/wYm/ZEzu3IiJbVXrrj3XRCCEGfg==
X-Gm-Gg: AZFdTZf4gJx8ZPqPFcfvzua+VmTM86/Jblw1SvjX2q0oAZ3dcNkgnTW2QWFC1SNtNNs
	csBwirJwzIgb3dkHoq2JB05/ZtdrFnHUYuRFImi/gIoKugcjYCQElUhz16ltt/WmIdtzuJ11Oie
	lKsymDbAPBi4+dPTvCcVuvl6VzgJ1F32POdyHqOTtW1ylVvOrc/fxIUsJM2C8NCS4y1MsdPAomC
	PFJ7k4//XoIMF5XWrUw0HVDJbWKySCExW+QIpKS3ubWO9QkNBn5zg0wYVyQxw+BrPuWpWDzwcyq
	Ck3mEJeVP23vCvmmWopGb6hET96I9FHUipJzBzv0qgWwhjGV7+hWTwS72+JA4ZXPW2r7f8ZDks4
	mvLnnbmaFgineeeRwToqH6EYpXyd6/BM4jH1oD/2Zwo0Sa8Iajg41wrLNA3ODqNVaMXjskp44bm
	XeqyQSGJDf7bnr+MPfL+KpGLg2jxk7plPipMDTlElkVCAys1BdMEm9zzFZIspEugT9z8mTQQjtI
	YpWm/baZNH5R6z8H9wJVlEVDrqloc7FgIRrhwXSmg59BMzB8JwBS5yqMN0WTmpB6xyZcLL7MNuc
	JjJmGxfPCwkbMEQBoq6Ku82+QqqCiULeh8V4tbDrG2gjDWYmEA7Fw9C7avI1C0mOJX9wUR4yb76
	FldVL/dTyn2+flL6SEPLzSao2pq3dOH68JhPONH7VI9Yb/pqFD74+lF+uiEX9kebKorp8gBNve9
	2HucsFAlVpyHgkWW4ni2zVvoudQAADZ9MBuplEyeaKPHMT9aqvFsjOF/FJN+ehS+glotDXFiOKU
	wsXzMVJqzMwBxqrhQ4J62+r9mQjqWaY8M0oBt0mUcJhKQJG9AsDvX4E5wQuO+Pijm6u+tiw9wqr
	rGXecwuOUqwSJYI/WtWzOLsgHA==
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4736838eec.35.1796875484790;
        Wed, 09 Dec 2026 20:04:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 8/9] tmux: Upgrade 3.8 -> 3.8a
Date: Wed,  9 Dec 2026 20:04:33 -0800
Message-ID: <20261210040434.1701628-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134279
Content-Type: text/plain; charset="utf-8"

Bug fix release:

- fix crashes when killing the session containing a tree mode pane and when
  redrawing a menu after its target is destroyed
- fix redraw of wide characters around popups and inconsistent zoom state for
  floating panes
- restore command prompt completion for option and layout names
- respect the ncv terminal capability, keep live pane output from
  overwriting open menus
- stop delaying Escape when the terminal does not answer a size query

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/tmux/{tmux_3.8.bb => tmux_3.8a.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/tmux/{tmux_3.8.bb => tmux_3.8a.bb} (90%)

diff --git a/meta-oe/recipes-extended/tmux/tmux_3.8.bb b/meta-oe/recipes-extended/tmux/tmux_3.8a.bb
similarity index 90%
rename from meta-oe/recipes-extended/tmux/tmux_3.8.bb
rename to meta-oe/recipes-extended/tmux/tmux_3.8a.bb
index 963a452e3e..ea4b21bf0b 100644
--- a/meta-oe/recipes-extended/tmux/tmux_3.8.bb
+++ b/meta-oe/recipes-extended/tmux/tmux_3.8a.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://tmux.c;beginline=3;endline=17;md5=f256b76d52e7b4d02bf
 DEPENDS = "ncurses libevent bison-native"
 
 SRC_URI = "https://github.com/tmux/tmux/releases/download/${PV}/tmux-${PV}.tar.gz"
-SRC_URI[sha256sum] = "e79c699c7e949dccd0a4a125e17b8d1261e311b16979dbc8eb34542f3966d82e"
+SRC_URI[sha256sum] = "fabf29af2d69e2760f3d07aed912f281907290a25ec4459e31e4b8cff154d0c9"
 
 UPSTREAM_CHECK_URI = "https://github.com/tmux/tmux/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+[a-z]?)$"
