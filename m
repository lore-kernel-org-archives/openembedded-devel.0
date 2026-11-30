Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28722.1796028424557181430
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zjRZDnlo;
 spf=pass (domain: gmail.com, ip: 209.85.210.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so3756435b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028424; x=1796633224; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tGzIvEWTPGLj+4C8A8B18bJDGc2m8Xw8jK5PlDffP0=;
        b=zjRZDnloEzp5YnuK29c9mR7kTDEqxPxLKAMHnIxGOkVDZRovz6YHJB0hhcgLUL5Hdt
         lx5ncL/8v4y7zkLtopsZcEPan41JUMDC0SlqJkT3DPixNzoC5ZV6URDZidg0SONXYWJj
         5TjTwXKCnjTOXvBB/KKv4gq+SK9pui4uYIQdEHG7H6SUTVlj87VdkeMHTXCnctlm5eRG
         tsf2/1lL0E4IhOG+EVQPlO/a14LeWX36OPuNht2jAnSueN8zMsDoOQQw1qmhfUiP93UC
         0EUP07JakqOATdmmbYXNBM+nkse62BbriF2dXgusK0XGK4vi7HfrEB1eaN8G3hZfV13v
         4ukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028424; x=1796633224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tGzIvEWTPGLj+4C8A8B18bJDGc2m8Xw8jK5PlDffP0=;
        b=PH4ViUWjlBVFDLj9ny+V8RhnyiEhYIi3TTXAqgNgsU3qi/QpQMiDhaiwidUuMUH8db
         4D4l4u+XsNnd4E4hYgPlfQ07bt7TMCBi32xQDJVbBLddO+VfuVy4YnDH+miRWHps6X1i
         LZyAX8GFB5MvyKCU33ojUYuNa68epZZFK0c6NsKF+1ruT16sq+Va92k9RnNsuSfpajSi
         OE1yDgncvl6D+A54llZnG94GjH2Kriw/nzc6F557mxpVYl9f2fA8pRPFhtJzbymak6fE
         kPbodm881K+v07jTs4gI7AgEOVPrQiYiGl3sdNx/bi/ajtpiQb8l9YhStE1uhdePi87e
         Lf1w==
X-Gm-Message-State: APuU4Z/A6KbpImRuBW8m0gYCwWCCc+DDbY9hvR9wWfteyKITihhBIqFH
	bKQuhfdB0x22p4sOUL7RApywan23pdqoO31badb4XUU7F6k67t8DKIYd5xe0/JKl
X-Gm-Gg: AZFdTZd3bPTKTTttIewNMDOMwSZrZg/6BoiCjlF5JFHXMOBd/PuZGveL1FEPWZyl0Ix
	me7vSxo0il9FPZZLf6Z1w6zoD4OUXbthNF6Jsv+N/p4U5UEBeP9acoKrvakmHyKkSPfqvZYwtDL
	wRKWrmfNeP+jTxZr4/WO+pDDnR6ROdrnyF3XoijXAjUNrw+Skog5LdlVDnhJZDtIY2BVuEyDC/e
	tI54Ii/g44vP2RyskuI5MzSQNdUDo5aAjIHHeA9QccvNGuMzpFcdh0mQKaJr2p69cL19y5qq5mM
	L6GeM8WBUrgty3Ho76KqaozG189q4sTh703NP7zlOxjfKdgoh6h2abZhPkFaTUWxAKF08TjaOFg
	FAdzYk6oqmzkcn8GINxbgGd1iLAvqt2qTpxI/C/eVV5OmILoYAhU1il0+CmyOUnk43SV6ga92xg
	PU+zRmXN/2W1G0KSduIp2iRwDRCkFlRJoEmkSAyKu2Zi1E0PLXOYJ0ZVRn9DN4wPc+lS/Aaq1sz
	FU+vWhQ3e22AuH1uYidCLAaJBRSq9SDImvQ9MuHb3veo5B6NWrHbkorHubhBGhbzKaJduwSf1Z5
	qymFwNLgt6o6wf6MBz9Ts5Cn5BoKl+nEyhMUrYT6CKD5AY8bGie/EaObqh8Anlp4ZFKKJnuVHoi
	bzV0QSrUQ17TsmjuL62clwjECq8Rx5idvStsak1whdXeXEFjIyUL/elbyY4ZYayw3peH8xWFyss
	u8aX6lQs7VhoItr4POlcQKdEsSXZsFzmxNyPWhqDbVdCRQqu37s5wgqy1KqHC6hJEqnfOmDq0Se
	Fm9+m2kCpOPOZX9qtp4ySo8VckZOfsFxjwj5wT1giSg5W2oNgeuB4ydoR9PKY2o2XL3oQ+9KoYv
	DXVz
X-Received: by 2002:a05:6a00:2290:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8c87c38b850mr29904984b3a.32.1796028423893;
        Mon, 30 Nov 2026 00:47:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 17/72] rasdaemon: upgrade 1.0.0 -> 1.0.1
Date: Mon, 30 Nov 2026 00:45:48 -0800
Message-ID: <20261130084643.1500716-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133454
Content-Type: text/plain; charset="utf-8"

- Fix EBIG handling and event handling with a too large trace buffer,
  and make sure the database is open before handling events.
- Detect lockdown mode disabling tracing.
- Fixes for AMD SMCA, Zhaoxin and Intel server MCE handling, a potential
  string overflow and memory leaks.
- ras-cxl accepts memory module events without newer optional fields;
  non-standard CPER payload lengths are validated.
- The systemd service requires the tracefs mount.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rasdaemon/{rasdaemon_1.0.0.bb =3D> rasdaemon_1.0.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/{rasda=
emon_1.0.0.bb =3D> rasdaemon_1.0.1.bb} (98%)

diff --git a/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/r=
asdaemon_1.0.0.bb b/meta-oe/dynamic-layers/meta-python/recipes-support/rasd=
aemon/rasdaemon_1.0.1.bb
similarity index 98%
rename from meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/ra=
sdaemon_1.0.0.bb
rename to meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/rasd=
aemon_1.0.1.bb
index ae8e2bc5c9..332ffc998a 100644
--- a/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/rasdaemo=
n_1.0.0.bb
+++ b/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/rasdaemo=
n_1.0.1.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd3070efe0afa3dc4=
1608bd82c00bb0dc"
 SRC_URI =3D "git://github.com/mchehab/rasdaemon.git;branch=3Dmaster;protoc=
ol=3Dhttps;tag=3Dv${PV} \
            file://init"
=20
-SRCREV =3D "83379997794e3ed6f613b91b188c754bc642de5d"
+SRCREV =3D "6f8603abea94ff72be73a062ceeecb5a8fda34ed"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+\.\d+\.[0-8]?\d)$"
=20
 DEPENDS =3D "libtraceevent"
