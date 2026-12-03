Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9403.1796284356002301810
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aZTHnSu8;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b271e573adso6124927b3a.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284355; x=1796889155; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZltmuaeJ56+yE1QoiHf+PwWunjh4Ugm9y1XltdOqG/w=;
        b=aZTHnSu8dEjoHx1gwGd0GvjR9wRvVMbxK37HmGEPrZzTlA8QjU+iGt5CSXIH9Sk/9H
         xQRudYdmDpw9d493d+m1jAGNozTwLMcP8xNEm+dT6uILs4ftefOTOBfK0QgCwBhL93tm
         GmRe4Qd6nEKujzWskP9kC8GNpmGDerqzYxA7ZneQxPLwy64E/rAt0NwwNyAB06gAS4FE
         acw6QLC7habdfi4UX7zss+ND32ml8ulQFvgS4AxzWwctHFXeMnuoyzl5NFutwV+7z4cf
         a2qzXe/WSgUo2W+Uv7T8Oj7g3YL56sgLkaL2z0EJ/1V8I3rNs/ZlWMOnoHywKsGP1SHY
         hBkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284355; x=1796889155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZltmuaeJ56+yE1QoiHf+PwWunjh4Ugm9y1XltdOqG/w=;
        b=GkTNO8aGQwqt4FpH1UjCaCj388HceR1gPLx++cqNgX6u2hQ8eZy+0iaAt6dHoqbjKr
         quJNS8I5+1NLB9YU6RS/QGFJNgcC6zpKLwQzUCIz2nibxs8ke75m698HyesyIBsPGyZ/
         x3P29IhLcBKZMsx0nL0rswNG5Q7WlSakyvGUDqbxAtBQUAmMYdK30xUspVevXkqAq6uJ
         JxX4vvRb+5Czz4c6EXkg/yRNTB00vkpCXFtPSR0RllW+qcsx+Bh1Qp5oTod0/73kZVfE
         Fd4emDJeRrjV4xWFpZ5jSYjx3xGzF12YmvEvb2ZEMCAhYT/+J8DbfRTIf8ZbcB6aKAAQ
         dFVw==
X-Gm-Message-State: APuU4Z9LY/R63WH3x/9MZqHVRk4Q91KCYssxgqzMCD096nD3dskMBP+F
	4Yk2wLHFP8qbHUHZoG0+zosx6kpWwKhxO1fUDG63QRfMmO/OOMiflXO+GB3i1+ev
X-Gm-Gg: AZFdTZdmVSSPCqDcGvoFK3IR/4T+1Rc6dVlDlS3VR+Tudjn0PQgliiet8kxs1s+feU0
	yfhSw/hrSH7TmLG09Yuv2QR8gFoRYIawm3dxUaCqPvfdQFrWDouop+gUlL+9LiRhBd8b5ns43wL
	4XE+AXE2almtmmR6PucfPvDGXFrcrOruMuQL+lDqKAQSlN6NzNsrKfcl1UR0J3zHWCBCb/RjHQO
	0Nl0VOvI58m0jv70DACehQCG3C1TGtC6I5l37Y/VcAPKa42iakw+bJnoH5bx0wAlpmmU5owdcNw
	UVw8vlU25pbkxA8rlGXV0SKEiK+OHUs3kcvtR3djZvzsmdH/7QSmrl2iTcVR8Qd5zmjj+bXqmGj
	tio1Isdr6X1H+uyVzG7YPFRTETFOmBHr/B/Aszx3K7ExXmG1uwd5z64tGGpZ/ei0dzyAvCJwHbb
	LmtBk7vW7A79LzlYak/UM8mlUqKg7xj/+ZWQP1wKKLYlIiFWcSwvVhOk66T3JtnN3ccz4z4uOnM
	3bi9iMtoqVIC39MtBe4fS5im7GS39tl6G1S5OT6o6Sa7OGN7Ai+Dh4IEHQIPMZyULdC+EJuu2sr
	vUGA3pvorFwW2gdqgvc7W+h/w5Y3qQulnzRxg8uplmLYKXApWlUsaQTmc/jJfO6UQ/C640wZ2cl
	/VEFsROWLZ8ZKBaJzdeh5SqFcFUMe5yXji6/vrZzIli4i5yuKW1jlmK+FAq/q6MZkHuvihw8hp2
	L10++SfjMd1KZYJ7wqghzHhMGnus6Z3A6dG1UQomz9KMtHOgIYUrDj1mKYgKgXnejdPB39YMkqz
	tnG3Od6UtrkhCvTYmoE++COW0WmxtlvYLlj/YvlBniNBA+EdjOMK2BY/WSX8Hp8Z8QCfyKPy/0z
	3W2JFQ==
X-Received: by 2002:a05:6a00:ab8b:b0:8a0:1dab:fd50 with SMTP id d2e1a72fcca58-8c87b8da580mr41417043b3a.20.1796284355366;
        Wed, 02 Dec 2026 23:52:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e485f5sm23559012b3a.22.2026.12.02.23.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-perl][PATCH] adduser: Upgrade 3.160 -> 3.161
Date: Wed,  2 Dec 2026 23:52:33 -0800
Message-ID: <20261203075233.3405738-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133889
Content-Type: text/plain; charset="utf-8"

- Do not use the id reuse counter for --ingroup: 3.160 recorded the
  preferred UID taken from the group's GID in the counter, so a group
  with a high GID moved the system range counter to its end and
  adduser --system refused to create more system users (Debian
  #1155725, #1155626). The UID is now only taken from the GID when the
  group has the same name as the new user.
- Debian packaging gains a postinst that repairs a counter left at the
  end of its range by 3.160; postrm removes /var/lib/adduser
  recursively on purge (both not used by this recipe).
- Typo fixes and translation updates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-perl/adduser/{adduser_3.160.bb => adduser_3.161.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/adduser/{adduser_3.160.bb => adduser_3.161.bb} (96%)

diff --git a/meta-perl/recipes-perl/adduser/adduser_3.160.bb b/meta-perl/recipes-perl/adduser/adduser_3.161.bb
similarity index 96%
rename from meta-perl/recipes-perl/adduser/adduser_3.160.bb
rename to meta-perl/recipes-perl/adduser/adduser_3.161.bb
index 39e14a5468..0041d87d53 100644
--- a/meta-perl/recipes-perl/adduser/adduser_3.160.bb
+++ b/meta-perl/recipes-perl/adduser/adduser_3.161.bb
@@ -11,7 +11,7 @@ SRC_URI = "https://launchpad.net/debian/+archive/primary/+sourcefiles/adduser/${
            file://0001-adduser-set-default-shell-with-sbin-nologin.patch \
 "
 
-SRC_URI[sha256sum] = "389320b856d93f30037d476f4ad1c997b8f007c5627faed48f7976b4b9df5611"
+SRC_URI[sha256sum] = "f0047b45306495b9a23bf1f412ce30a77685739dfafcaa628747bf94cba0c48c"
 
 UPSTREAM_CHECK_URI = "${DEBIAN_MIRROR}/main/a/adduser"
 UPSTREAM_CHECK_REGEX = "adduser_(?P<pver>\d+(\.\d+)+)"
