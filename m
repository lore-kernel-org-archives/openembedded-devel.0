Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1956.1796453661720988431
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JRZOX4cV;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so2021938eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453661; x=1797058461; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8x4ISNDmODH926whdWHzAXDAHSggAUlUo6QgzR3UDQY=;
        b=JRZOX4cV06ezXIf6OP0oesDu6fN2tDZ+v0Q9YTnJpeY+R40Yiq97jTEyuCJWB39dZN
         7T4pBiEhkyFUBvAM8UXlYQwE4MvSAchV6k0BFveapXBjauUdb386q9/l1rjiHDYcX0kL
         wU33cO/6McvrkFrxj/J+wTxaSRa8DkC6vC3DrllVcwuD3+9t8NNEYM7gjYtdC6w0V5VF
         El/TamLujRirC82gItwSyfwoVIqk9FYdSEzc1FiRLYpkKQNO/Ynx4EZVI00/5pw1AE+P
         E6FsEE4746fClCGcOdfxjB6EYc4DV6Dtk7LZRKJez3BsVdst0SLcZFCLWX9//2i0R3I3
         roTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453661; x=1797058461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8x4ISNDmODH926whdWHzAXDAHSggAUlUo6QgzR3UDQY=;
        b=PuAyaqk54kZETkiH8rIFWgnJ5j6O0747AMMCXYOXcqGB9lwyLhP9CPthCkT+ZmuQ+0
         EcDerBtdAT/99xXnUk8kUQfp+RbiO5OzrmbfqT7cHS9DoZ7YYi1duSJpU2SitDBSjk6k
         BbySYUtIHLl2nyOJYQOUM/lf3zJ6NpEyF8YAyLmvIRINJ01L9OxMDY3te29sVSiMiy7t
         e5rZI790SLnGEUZP/ETY05V+5jVhYMj3szSQUXgPWjRjlUS72Z2cWYCmHFeIr4a5Frf+
         5FReeDC9HGKCE1HOeF2ecJT7NBXcsXdOyV1+bfIp1eTCv+/FCrwQ7UDmDcQv4nwWtXNx
         OAVg==
X-Gm-Message-State: AB4q+uHxgFxVM6hTn58D91uoPzohNGS3+l3uJY9oNqIl2ChX121BC/o7
	KeU5k1y2WZF6T/R6PQFcONIyyinP2kHRNLhXU7Ty8IuMj3HMrCTChzRQSmBnQYElUjA=
X-Gm-Gg: AZFdTZcgORXwZBwqnrZL/RHQnljIy+S8YH7NS9zlW/RGWTkKlbkMvCvAdwxS5zFeJ6b
	3+fg5SoQ9frYbYTtYobduGkw/r2GlDjma2PeXGL/ybdAhue+HBr1HMZJkhpmACsW+RWCEJmSelb
	Nlaxari3IULroohaOL6KB3GASuWYDJOqbgnpp6smeQCSTZ0hch5dfB+SOE3d1HZ5YEee6cfk3LQ
	pvBWsHpJ/zjXP0e7Gjny2b7b12fnSxVrGjo+M1+pLql4VJtYT85TDk70O6eNSGrn7TvR8v1s4d6
	I2hucXApwlGqFPaeAPHvtC8wGa8kleKPtmoM8vctIDoABXCHHUiBENV9NKRBEYfv3zEWzwQFOCA
	1xJdedyXUy7XVLIgDmgJrfkp/S0yFtywngH/dzvQhFkoLRHA9sRO+mIBwQwkKQnRnhwhitRm6zt
	sXYdEcGoQvGR9FX3Imxi6/jA4g/U7ZnhtTf6kj4VtuVFI8UjecRi2I2GuzjQuRBrY0XSa2KmTaG
	uZaHo9xg33U1w425U3h/htBpSFGZp4NlUuf9Gl7FFnm1Jhyga51Np37FzXNU4b2NsIbKA3KNakX
	GLthKix6rB5XFS5vneDTTShqtSjRjJ2us+iYhVkiVg0LZScIvlutlYyQyOz3VwlLpKwPD2N6o12
	TAiNUTHbzRfvaVPmeSqhoapzhZV61oeJwQazi5UgcmkBCR70xLby3ACjA9pyeMtz3EU8r4ZLYaZ
	uN4iVYhsKj5e8/s4jDY7iQJavRluUqC3N8Wns9V7hLw+k3LcxKOP9AjXwC3Hou75WSX0pglhWO6
	iMLJqxkYrNFJ9ksarF1yKFkjF/ziDA4N9Dl0M5dxC5vCBJDFOcONHmmU54KKO9eUSn3hOq2aK8j
	tvrn
X-Received: by 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr4304816eec.26.1796453661050;
        Fri, 04 Dec 2026 22:54:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/6] python3-soundcard: Drop the pulseaudio-server runtime dependency
Date: Fri,  4 Dec 2026 22:54:12 -0800
Message-ID: <20261205065413.1022724-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134095
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so pulseaudio-server cannot
be installed. The module only loads the client library (libpulse); the
sound server is a distro choice, e.g. pipewire-pulse.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-soundcard_0.4.6.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-soundcard_0.4.6.bb b/meta-python/recipes-devtools/python/python3-soundcard_0.4.6.bb
index 17308a8965..4db6b7d695 100644
--- a/meta-python/recipes-devtools/python/python3-soundcard_0.4.6.bb
+++ b/meta-python/recipes-devtools/python/python3-soundcard_0.4.6.bb
@@ -14,7 +14,6 @@ REQUIRED_DISTRO_FEATURES = "pulseaudio"
 
 RDEPENDS:${PN} += " \
     libpulse \
-    pulseaudio-server \
     python3-cffi \
     python3-numpy \
 "
