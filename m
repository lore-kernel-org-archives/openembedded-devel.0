Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28545.1796028434101831632
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gyuwEzNX;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so6017092b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028433; x=1796633233; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62lpG7DGdAY7GboErkINrVwdg4mical5PwMvA08zcZo=;
        b=gyuwEzNXMZQYoKc4Cc+gtA6IHZo4JQC3teGRGwiUFlxDB7sKltzuEHY+a9+iY8hpoi
         RbWaFcWMQMqeHqVcz117e09KDHkqzKIff3zXSmU7fD2ERtJP8qbglIlZv0FqtzUkMZ+Z
         FgLxQMx++W+rdp1hcVokrCKKkF4wM5Kef4CsZKF361r66yuwZBTOlhHrtx4fI2f1Y/Qj
         oTANjSGDCmh6fMbKGtG4lv435zgtK4Ek7fiVbaDEi6br0cqBXQYRzGcjM9el8e1pgJ7q
         t4uCnPHQtF1D1RkijVrLPx+3aN7IGEmhgY+z0mF5XvoQVxWkhGQ3iAGbye0yZjRuw/xl
         GQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028433; x=1796633233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=62lpG7DGdAY7GboErkINrVwdg4mical5PwMvA08zcZo=;
        b=gN6GHv9NgIPRMUN3K+gxCTx5P5h4uFW75BmivfkYcJgEyWE4VLNPP0yASzAQsVIEzr
         oXQ9ak+DGjke9JLydCdRltApU5tTFfuDHq1z+8uAXa4cMpFbscb6Nn81fXjsAnt/ZGTm
         T9l5wKS8eFXADlBYnzJLKJNsjEuABe/ywVfAQOGIqgoVvbqyN2TVZdJVYU2H61+m3mNv
         LmgTke0kUASaCGVgXd/aH76MyTdbzInHHdDTKXqOvUrlPxYwF1TTUqK8Va4mOH4QW6yK
         K+k1yQuc/RkRHsWGwYSwvOnOu/n6KflAWcx4NeRN1Z+9S6w2WC4Z7ewHV6TVxujCzqO3
         jNYQ==
X-Gm-Message-State: APuU4Z+uPtWDeE1473tPiK+Dt0VgYoPKB+pK6HGtbwTVOsGg91IqbXSX
	LMk0CxJ75bWUttVdSkiE+fbQHBmoNG0LW0q6MN9z/GhW0wwlK2emy/QXg7Qv8PRF
X-Gm-Gg: AZFdTZeBdTG+aAffLhM0o8Dzdby0Vel0qIlJjmZ70m1bRnqqHVqFKUKk+R8vzbPoL72
	Fb0o7se0n0Ju3gr+EFgoKHwvlO64dTTDINJOXqf0eMLH7RrmCL2XyXp1MQQ+7RyC1qydv9uZl5Y
	rCExWgSpprIBjB/Ixs3CTsqQttMdw/w1W3X0rHO8tDnEomWzatuw/S7Hgxq7zWyD3ppSJURXC8i
	qxSxjo3zlfgVqM0tpV6pWuHDdaeA0HUtgKeFVPNwmRvZh/cuSn3HXycRUbkvLtl/x1B7JiOuBNZ
	JxiZ22JEn0lnOxZ6u42w0VTmHzQpo/IK7zdeysn2vAuNygYoqfERFrZiq76WKUlT9hQoR+Joow0
	y3K77jp8MR8CSxzc5QRCTgrpeYbZXobtGktE2+M5f5ZpIO1f9va4ntvYgmAZl+wwtyB+BJJqA+4
	wBcNS61J5QQUXGJymH0XX8aOiLS9dZn9d9uyLqrpEOYK1jlbt0xQlEcIdGwHG0TkIaNeMO1SHF5
	xfpWrxMibGONTGX5SWOzeb4oitf8MQ2TS37Jl8fRuITSaWvIbrJ/D943qkxY9fCl+fEk2ifNaKH
	g6JzpHQZJkQPEtcg0Qtfbjp20EHXnxpf1gDGj2eG/fHeXvxNlVFNxlGUIHFhQcay4IL4z+V1As3
	bvtalQei+Aw//k7luc0yh5xA4z2SkWGIu73/oCs0v5xDdnfnsTWgSPAIkD+QgpL+izrcUEsk1wc
	mTGgflp/qlL4Bgx0VnaDz5C77ijyp416DnD2Pbp++jFN23yU3vkjlKenkLs9KT2qMEZQXjwJKtI
	mJAEwBfCG/LUFVMdhLxr1dXjC9LfL/UOI3pcaC0ObrkAGl75ywDs+vzQUUhtkqkiV3hyzEdM1kS
	RkUA
X-Received: by 2002:a05:6a00:886:b0:899:632a:9613 with SMTP id d2e1a72fcca58-8c87ca50951mr29601972b3a.40.1796028433386;
        Mon, 30 Nov 2026 00:47:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 27/72] icyque: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:58 -0800
Message-ID: <20261130084643.1500716-28-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133464
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 513fc162d5d1 (2019-04-22) to 4d52dbec871b (2024-05-22), 25=
 commits.

Moves to the webicq v14 protocol, fixes the "Failed to acquire
authentication token (robusto)" error, adds SMS (passwordless) login,
group chat joining and topics, and retrieval of unread messages.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/pidgin/icyque_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/pidgin/icyque_git.bb b/meta-oe/recipes=
-support/pidgin/icyque_git.bb
index e8b4a3c2c3..6b7ee79b12 100644
--- a/meta-oe/recipes-support/pidgin/icyque_git.bb
+++ b/meta-oe/recipes-support/pidgin/icyque_git.bb
@@ -10,7 +10,7 @@ PV =3D "0.1+git"
 inherit pkgconfig
=20
 SRC_URI =3D "git://github.com/EionRobb/icyque;branch=3Dmaster;protocol=3Dh=
ttps"
-SRCREV =3D "513fc162d5d1a201c2b044e2b42941436d1069d5"
+SRCREV =3D "4d52dbec871b1857653335c0c4173f51806e6b72"
=20
 # Upstream repo does not tag
 UPSTREAM_CHECK_COMMITS =3D "1"
