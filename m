Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28589.1796028515762595340
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zIDrXo8W;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3036710eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028515; x=1796633315; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SsTh1t/D50XLyJuAC9C/STwDZbcHwGKofo5maTznT8=;
        b=zIDrXo8WC5BhyOQx8MQqusOvBjx50UGvDPqH7lIara6EXA9/9iLLGdBcdz4IxT7f01
         uc9d270YcJxT7iYPRc8JtS+HprkAyOmHTyhKUI3k4NLIof4n+Lrou0yDByHD//vfwGF/
         E5ewWKqYTHFnmLU7v6GAgMqMmOmyowzkrRj0uSIqWAwYsGieZn4tGu2ylwyEjp/QP/4G
         DEnRBQpHLUIIjJGGyVIgxlAoGQ/tzAqzTDpBxRsu7gL87fnwbC1EWxca58/KKzOht2qw
         xB2N2Xh93Pye581WI5/RM502w5dLT/1sjbALZkV+Y1ZCwXPcBymoWV3P6gHihmnC4rw9
         agOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9SsTh1t/D50XLyJuAC9C/STwDZbcHwGKofo5maTznT8=;
        b=rtaL72aFhh7zZphoNu53Vh4sEyPUtn1kGccf297cytXMRLeo9+5XJUxTkFspM707sC
         1dvnK8EdCXW0HEcvubfbCX2ZUxaJ9uJd9C+2gTceoReJOQniwoSIiRq2llfZ2qDOg07S
         CNWZkFZ344FvnF9OgfwLCngZyiAkUjSIh849EUL7RWoTUoBpgWUeE4AAHA0nwKd8VxjP
         XV0gAZR2Prr/j6dHHLgpu+YgHI9pYbHiZ13zvL3wOEMu9XzoXKBuuviuUqBvgkaPbx5z
         tE0+hosmDWLQmG3Dv9y8BRvDCpFKjwj8McenX3KWerkV+nAHjZIFpvv3jZzruLsvhYKc
         uliQ==
X-Gm-Message-State: APuU4Z+aaUpwFr5mAags6wnjpVUMADjLk0lXQwibU5HFv/MzO2N7EpqE
	DQgRSSWTwPOjp3HLwfLP6sVhhtPyM0BcEawaGqp+BxZeS1hkS1qz7d6zqT1TVYuq
X-Gm-Gg: AZFdTZdWfZjKCUriYWh6BSMwNIpDyfufF4nFHuR1+CxPMVCgxZCVgp/mGtL+62yY2ZX
	i8gxleNQua0eUv5OJLzWBw2/V+fzWPYsL/TAo4MP4IrEAXrUzryiFcDO76jsu1Iwl6EwVuX2A/1
	OnGs82dZU4eQ0IY+NELJAmU7RJOwMLc4UsHNAn+wTYHmoUmxVKDACf2CaP5OUvV1t1QP45WAdRR
	EhIOYfoASpJAo/AIWjVbfgEVKNwiti0RXOu2pY4HR1X0XBbHIw7rRQei6nmJJXu5Q/A99IjIwcD
	hr2fUDzPN9RhpaRoZpbAR+4NVntBWS5tKw2oJpU+Jv/J5HkQe3m5RvhqOVx1IBCslENvGGhnL+Q
	205B2n/eRR5Z2LvFcVEzISpRNwDqHrZXuumBQwj7Si+KSuhpCdUovamQC69yOdS31aZbodxRq0p
	TCjgJ8PcHMprcN9tJOznyBjzpKEkZcl4s5K8XhilkCWi6y5HsdkFcSRKfoaP0e9WMl0NYEnUFhW
	0Ise+446Rl1VHahx+S+4V9mJzgylpb7B6zoZN4rRD981K5JnkrQY1yVZddCy8atgziX3qT1+vP2
	5PuUqG3toU/VFV5eXB6ZBf2ucgWcOGOk9aPKt6tOa6ivQM89HeVevCLvTv8novxt1Yvp5/KSmiB
	N6iJvK+9mYZRBPL8j/bXLNcOIW6BDetvEQVvMoVBgrbUgKx39RFN3eUcO1xiILLtAP6hSjx1haM
	NhnJWCbzHLoE7iUuZ+t7nkO55X0kDYAYJY1YrlBefDqNYAFghctvJ+GfnNn+uSZwtRVfVufeu3A
	aEQJl10x5+IuwZl+VzegcgpVjRgacoaxuUvsRMABjx/LO2s9qOARYHt0yCWluSvI30/18UpEyVU
	k0Rj
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr50823362eec.38.1796028515096;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/22] gyp: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:48:08 -0800
Message-ID: <20261130084821.1501209-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133519
Content-Type: text/plain; charset="utf-8"

Move SRCREV from a03d7413bece (2023-09-14) to 1615ec326858 (2024-02-07), 2 =
commits.

Makes gyp.el a conventional Emacs library and fixes the Visual Studio
2019 toolset version.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/gyp/gyp_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/gyp/gyp_git.bb b/meta-python/reci=
pes-devtools/gyp/gyp_git.bb
index b6f53cf611..830b26bb50 100644
--- a/meta-python/recipes-devtools/gyp/gyp_git.bb
+++ b/meta-python/recipes-devtools/gyp/gyp_git.bb
@@ -6,7 +6,7 @@ SECTION =3D "devel"
=20
 SRC_URI =3D "git://chromium.googlesource.com/external/gyp;protocol=3Dhttps=
;branch=3Dmaster \
            "
-SRCREV =3D "a03d7413becefc8d55c8aa3df58b55b9bd0e9052"
+SRCREV =3D "1615ec326858f8c2bd8f30b3a86ea71830409ce4"
=20
 PV =3D "0.1+git"
=20
