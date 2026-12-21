Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51523.1797864963216521381
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D3WnwUnF;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1718508eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864963; x=1798469763; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uklvg4QNI78IgWyR6R/HtE5/0o1P9Sn8nkjv717XlhM=;
        b=D3WnwUnFJqjS73zxD0OvKbZpcd2/nK5Nz9IfbBStBxnspWAUxVg8gUzn8TRLFalz1+
         rObRMlZdZBdWIOLRZE/cHvdTjNn5czUxDnEg6WwiIE3K+0+FC2/VO4nB81zrADmdeSMv
         jS98nycFv7nZVB9WNJyWDrdfHtuObLue03uxoWA3ebQJAKlI5LfB68MjrJop7Ydd8Ufc
         U9Hy6m5BfatXar6xsv7WzMD3treBezuhpBbW57sseDyz4ZdVkQ7QGR9urh8Krh9fMO2f
         Yc4kmSy1BfFsr8yN2InJxqH7f3C/bF+JBPsh2XoyxarTNLZspE8Pj8acMhEpZdz/mUCR
         fB4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864963; x=1798469763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Uklvg4QNI78IgWyR6R/HtE5/0o1P9Sn8nkjv717XlhM=;
        b=rwEokiAd42SyzOJixsQWOiKTth76DszLSVS6KzT4W3yTPIe1Ln1aFcue7SCXBsFPYD
         wkA44sB0EnaXAckeTFaU1umdRpJdwekATlyiC4LF5LAmtZkNwVoUtDfSkw28uVnVHaSO
         NCKbNZw78h51ZAlkRm0ZTlL4zHMYS4jW1Y7/nqHX3D4csaRD3ImcBTAk48q7NJKQJBsJ
         ePf4dcJIZb2BbJdB+fnqTRvr+gsypHtI0r7q5m6mmhYBfdcLmvsyhnlln1IFOBrhNZq3
         w+ZL6l+XLH2q6bhBbvdhqgkQAIJzmh0mi7Gyz6aRWaIXxJX2JAGvnRUMC54xezmHyH1N
         KPhg==
X-Gm-Message-State: AB4q+uEUZg1HvWns3UmUx7g7ERmYt8VXEeP+qdp0ILltB0AqlQnPL/vZ
	S7tqhFzJ5XgEXF7DcP2SMjygqcXEH+Y+sDdvBcUUFyj6Mv9tFpEFQY/bWyv4f5VUo4q1ZNVD
X-Gm-Gg: AZFdTZdEx+LQAQp+JjKywQyS7Ke5QQAuP3FKXSX+c+LtcJpd9MJ+hV5I5mPjKyydZdf
	YaRaNUfwwA9wNazVvN3xmF7DmNz16ff2xEOnBacemX9nhrW4aO1neb80dpkKbhjbiwfJYXArx7J
	ea63mW8+funMtX59jZiIeR37srYAYiGyJ+2Ow6TV/e7UA681DTNjV+GgKuUYM+FgMX2ScL8Q1Uc
	wJVO3DTtgUYKM+VqkKcluOuGyS9ZFPhnpPeAuoKmTYxI70GfClXyv65R73wcy74RG80lQdDYKw8
	Y2w0P9544CAkb8AzVuNjSGeGMGT08r5afKnF9/buWp65rRimHGHHtDOjkHRn3C/EGGhZwg8gsvS
	iZHiFLb+S0pKx8/qDK9Nsm8tn6jeQ/j9aQTuAE5bSntCqEDq/zqu1UTIz8EnJTmxu26vs6g6a+4
	xh9fsghloD75UVhuKkZIotp9KNkeOjco4+n0yTsY2Dfp7PYMeq6dh1cRuM+Bl2emvXnsNQDADHG
	fsPKKcdBZgWM9lGAL0fBMuwyB+21vxz6utqZQFS7b/Pg2pWmklpnC+JechAjUkS7mfByCBZLiYh
	l8wwdPdUV0WczJzhRTE6FBIpsMhYGvq8F1JfzqL/mEdt38jFpoSkob0rFkvHnHrqIcPdb8FpxJg
	zoMPlw47LyzLUioihiAx4edmlWsERL1cNUorZ42XALpkpjesFPFCZXosl76M5u3vcRVFZo5xkzb
	8o/2a3+KMfmdG1nFqd24wFod0+vS7jO8j0a0Ub8pKH3spgI+quuZYNE91atjREy8KOpIOqwtiL4
	5b6Sgo+h5edp4V9GCobJA8cAFf5qR7ipim4nxICdkJZzvXEVINERP1VyL12LXOElSudauWHnLY7
	aiPjMn/YTjMhnF1NbZhW1DNcZYamMYfvoGO9vcTZQBtXC6M=
X-Received: by 2002:a05:693c:2298:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38a9d018748mr10940292eec.15.1797864962362;
        Mon, 21 Dec 2026 06:56:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.56.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 7/8] v4l2rtspserver: Upgrade 0.3.13 -> 0.3.14
Date: Mon, 21 Dec 2026 06:55:53 -0800
Message-ID: <20261221145554.4042684-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134770
Content-Type: text/plain; charset="utf-8"

- HTTP server hardening: reject paths containing "..", more request
  validation
- Log an error when a frame is corrupted; JPEG precision fix
- libv4l2cpp submodule updated
- The version is now taken from the CMake VERSION variable instead of
  the V4L2RTSPSERVER_VERSION environment variable, so pass -DVERSION
- When linking OpenSSL, zlib, libzstd and jitterentropy are added if
  found (for static libcrypto builds)

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb}  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-multimedia/v4l2apps/{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb} (82%)

diff --git a/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb b/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
similarity index 82%
rename from meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb
rename to meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
index 93e0d62878..c87b749448 100644
--- a/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.13.bb
+++ b/meta-oe/recipes-multimedia/v4l2apps/v4l2rtspserver_0.3.14.bb
@@ -3,7 +3,8 @@ LICENSE = "Unlicense"
 LIC_FILES_CHKSUM = "file://Unlicense.txt;md5=d88e9e08385d2a17052dac348bde4bc1"
 
 SRC_URI = "gitsm://github.com/mpromonet/v4l2rtspserver.git;branch=master;protocol=https;tag=v${PV}"
-SRCREV = "fafc8cbd1c93bf0f7453efa8b7718c68941fd5eb"
+SRCREV = "76dc5b91b2e0190ecec1960994415aa924a5a079"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)$"
 
 inherit pkgconfig cmake systemd
 
@@ -15,8 +16,7 @@ PACKAGECONFIG[log4cpp] = "-DLOG4CPP=ON,-DLOG4CPP=OFF,log4cpp"
 PACKAGECONFIG[systemd] = "-DSYSTEMD=ON,-DSYSTEMD=OFF,systemd"
 
 # Keep CMake from running "git describe", Hand it the version instead.
-EXTRA_OECMAKE += "-DCMAKE_DISABLE_FIND_PACKAGE_Git=ON"
-export V4L2RTSPSERVER_VERSION = "${PV}"
+EXTRA_OECMAKE += "-DCMAKE_DISABLE_FIND_PACKAGE_Git=ON -DVERSION=${PV}"
 
 SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG', 'systemd', 'v4l2rtspserver.service', '', d)}"
 # The unit streams /dev/video0 to the network; let the image opt in.
