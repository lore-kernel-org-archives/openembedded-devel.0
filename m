Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11602.1796296485992019816
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nlEhGQX1;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so125272295ad.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296485; x=1796901285; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BlUEJL1sWp67V7qc23ddWbXitsuPssdzDCoQv91lcD4=;
        b=nlEhGQX1QSjqyxX9zS4SAw6B3vvjDHaQG2VEFpHvStKvARJ/6eiwmvT+p75Obs47gQ
         omxPGPlcuJpO3pre5zYbfOv+bvjO/Ur8VeBsXYW/J2xJx4uZXGQAov5TtWrKZhO3LUn2
         tfRjBGPdscFRZOb6MTSfvzdvVoaC2b5ff3kW1K9XpaAK3cSh8NA1OGAV5NzOwev6oEuV
         oDBvBaURWdpEaqkGzsZablFEwIJkfq8sfd7cjtz/QeU462Uu0UfBu725Lp3upWo5flhc
         Ap7ivBWcIj8NeanXn2428xD3qTQPg2XYWg+OaGFezd+UbHd8MrR1r6O6axRXhners022
         9jkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296485; x=1796901285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BlUEJL1sWp67V7qc23ddWbXitsuPssdzDCoQv91lcD4=;
        b=yqDHhpFAXRN263kPComo+gOsCXwd1Gv/iwxno4AyBsPN4ti9R4csL5sBP4qrpOiVTj
         eCR+2F4retRsSf19XTE+8v6XSkox1NtN6Bqv0IU0llb2QfZO43owB5RdAg+0ZadBb5wi
         5y0m3ESl/3t61mdQjqp0oBk/avyp9RORQvUp9ycsJVPZxxe0ezWG0qNqPDalJkQKEJdM
         XkIvBjeXJkleAWA9fNjyo63+M+gMfhtHSeURAbF91lye7NYNvpP8lMuOsurn3Ll7y/EE
         QRrgQ1aiyK5wrl8k7LtqEFLj9V/TG0S0PE9Idjbq7EjMfE9Fx+4AZ0ll3W7aN2R1TVnW
         L4nA==
X-Gm-Message-State: APuU4Z+3uj3MzCpcG/eRJp3GhiF1nRxDFYNz/5CH5BmdpT4kGBtymGcm
	wGDp6BvpQTJdqBDzJ0y9IOzm5yjblYxheQvDk0ouFM/WLeIopmcXT53Ue6QvTD0B
X-Gm-Gg: AZFdTZdcCUH6vaWWoJFKaRgamxxZyUKKJoVKIiBNAzt+nM47W79fUOoTRqzvTTTogbk
	n6QcIIWUA/kRdlDzlDzVhP44bv8kFKTQ6ehxzj/unDOCQfMbgwPqyXn/VsVyw8rvaoIFihJ+OtT
	0sEHvOoW76xBcBUOACXATqe7Mr9K+aSWQ7ceM84sLlKE7gZPGoq7ldXjY//QPDyjY+8qIAbN/aB
	0z4uPM3L8R5UdjyoS67u/ZfYfS27eQknoPtFyUfFgMvAD4ee3+RM+4xTqH2Zvt7rAbk+HTe8xEx
	jsFXHF70PdMPO5oVcZfxGlP4XBlT/u+6cIBoM4nCO3P94NhBsXPAItH8bT752qxr7s2xvdYy8g9
	nlxP9oRKOr3AkofBPuX5cdd4wBS7jieQG9wgiCRNVGDWWaJwtDFTs4CCEkqDhQAJQHbJg9Vi3mO
	9KKJ3znHVKa8A+2cHfDssrwoOJTlkfGC+bq9TcXYFoZpdWFp993tQQlb6Y5pTG9oMC6Wl8amaUV
	L2uwkjV6WqI1dmMQFBQ6Htb3uvi33tHv53NZ+MWZB3v8wsd6P6o+l4wcJGWCQbxj9S8nwfYJD64
	DZO/NI6bEnsrsjD5viHhQbAAUgdH3qNc4d5KX1ohhsbLV8orCTDEP300vwa+s/I9FOWXW9J6Ud9
	WnfMj9gcf7vHr5JRyNc0NFg==
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b41c8fe3d1mr46581462a91.19.1796296485145;
        Thu, 03 Dec 2026 03:14:45 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:44 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 9/95] gnome-online-accounts-gtk: upgrade 3.50.12 -> 3.50.13
Date: Fri,  4 Dec 2026 00:12:40 +1300
Message-ID: <20261203111406.4182597-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133899
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Translation updates only.

Recipe: add UPSTREAM_CHECK_GITTAGREGEX so only release tags are seen.
The panel-interface patch still applies unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3b0c4043d8f2e5f57e16bcfc741308ac2bf1088f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...nts-gtk_3.50.12.bb => gnome-online-accounts-gtk_3.50.13.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-gnome/recipes-extended/gnome-online-accounts-gtk/{gnome-online-accounts-gtk_3.50.12.bb => gnome-online-accounts-gtk_3.50.13.bb} (89%)

diff --git a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb
similarity index 89%
rename from meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb
rename to meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb
index c1b9d5c84d..47a4ddf5b6 100644
--- a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb
+++ b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb
@@ -20,7 +20,8 @@ SRC_URI = " \
     git://github.com/xapp-project/gnome-online-accounts-gtk.git;protocol=https;branch=master;tag=${PV} \
     file://0001-Provide-the-org.gnome.Settings-launch-panel-interface.patch \
 "
-SRCREV = "a356874606b6f9512d4fc20f5cd7002506e96f36"
+SRCREV = "4e10e28d7d57bdfd9e5324f9de9536f0101bc4a6"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit meson pkgconfig gettext gtk-icon-cache
 
