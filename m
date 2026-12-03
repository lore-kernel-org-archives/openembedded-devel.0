Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11787.1796296483483993227
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hTRpx0La;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7328890a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296483; x=1796901283; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXbJKhhIH99Z+03xYN2Os8xq+Nip3lYzYyyhPfd1ZQ4=;
        b=hTRpx0Ladw5rzi5LNelTzylBwrPP6hGHpAps34s/Oow+WULflbT7Hf/sjF5k/3t8iw
         6lVcOew3sWjvEWmKtsUOLW9tCO/Ne73LKe4H9eHzT4y4wfyW6wwuA/QIC5zEX9vmuX8P
         IaFyULVfKiXnJEXQJ3R1/tCqpFWqIq21MWtV+Tp6RXhFOIkc6raasss9D9au3/6mTjnc
         je6Fw1pALrk77aqmVZ0Cl2XUGe7P3CX15ConDMc+fqljoRxlIlHZkSpzfb3/Pvje5QRG
         1FIlZWnpc9letJ9SXtC+NB5dmBPSYzm8qobYuQDtsuqh6T+SaHhB4sq9LPYE7j9Ys5SN
         2YQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296483; x=1796901283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXbJKhhIH99Z+03xYN2Os8xq+Nip3lYzYyyhPfd1ZQ4=;
        b=Nv+7ZlwQfSYaZm4bORO3BAP57VSOznxXUT/0iHlpirUPLmB9bGPg6I3IMAiAFrF14D
         69cg2N+lUPCKymCHvPfi4h4Sb9RMz613/EvC/ru4iNuuTmSRrFCBUlgs2aFjaONB/DQk
         7DNFqOWwWRhZhIQCl4WsYFWbn/yzgU4LYoRxQ+pv1bt2/+nCvoXvxJGxGuk5iMx46Nfc
         apRUKV32+WqUQqAXXF0yZq26HYj/EPTwOKLz+DI7GKUKurPE4aibZmqBIBDp4au0roGC
         SXHbn7JiYNf7SJ7UJFUFvWi3Tzvlw9kM8ch1/mPODOre7V9DAUMYwjanydPAW0t95nK9
         r71Q==
X-Gm-Message-State: APuU4Z9mgp8eb8TCpOHocIl59b+amp5GQvUe8vUT60RZ3upNqvOLRa7b
	WugUrPSV5RqIgrK9TOleuF4iffesFJOBvI8Kcr6FydPHKwS6WiA0fLBfbWVOredo
X-Gm-Gg: AZFdTZd7BriZt3E2qmru3zlnNXzqlBfFDJxe+3Nyg5bo59o4An1McDBodnP7VVNpJmT
	mD+01Gnr+RaDNxzWpeORKuDrdPaTbV827kMMvnbaOE+qamI//F8rmRs0S4/yoA8mR5/g5YUpxHS
	hU+hw/vBT1UR+3Q2jbhXGu6GQPpFvZQdXlQAEppDXtiwgUhf2oCl3bjx53vBGF+51FqTab0BVpl
	BV7guRUQ0O0c06/330STG+zPL7sXxeWUHu5Vf0EnMXOKcFK8ZqQY+VbfMWWXDMXVlpFjldjXwEv
	fTTS0wuLG5wp1KE8Ty4sN8BNOTSZzJSkGR7C0mRz/Y4e/99NPe0w/A1sJWT1B5kNMSgAUhGHPNU
	Pk30pqC1xIzfT7ul+4fqG1sSXHYgGoBYcG1guPbv38CjmhfrsNUxWpZRnhTW6bQG+IuClXh/vZP
	e93r3VaHLW1/or10iq1/CageYK7Sfz847XDKnQ3RN7yVAdPy0IPNMxm60HF5rBUhEP+WOfqeF37
	HOJKq+2GymDJy/FC4Kw6zumnZUhHm9qIBwpCCMoc+AGq5MHBx25g332+nJg3f6azsbAnGWEjjmk
	WaiR9hLYeUscSWy6tc4KIOE1udYne/I91r8lzll1gR0UukDE4vo+TnGr6qQfDSC2buUJWJCFDCu
	xe8EhQXuN0dSgp5Vbfe5w3w==
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b41c8fe1edmr42148164a91.18.1796296482627;
        Thu, 03 Dec 2026 03:14:42 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:42 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 8/95] gnome-online-accounts-gtk: upgrade 3.50.11 -> 3.50.12
Date: Fri,  4 Dec 2026 00:12:39 +1300
Message-ID: <20261203111406.4182597-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133898
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Translation update only; no code changes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c47ada927dc4045db036b8ff9a8187bcd6f64562)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...unts-gtk_3.50.11.bb => gnome-online-accounts-gtk_3.50.12.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-extended/gnome-online-accounts-gtk/{gnome-online-accounts-gtk_3.50.11.bb => gnome-online-accounts-gtk_3.50.12.bb} (94%)

diff --git a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.11.bb b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb
similarity index 94%
rename from meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.11.bb
rename to meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb
index 9ea6b662b5..c1b9d5c84d 100644
--- a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.11.bb
+++ b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.12.bb
@@ -20,7 +20,7 @@ SRC_URI = " \
     git://github.com/xapp-project/gnome-online-accounts-gtk.git;protocol=https;branch=master;tag=${PV} \
     file://0001-Provide-the-org.gnome.Settings-launch-panel-interface.patch \
 "
-SRCREV = "2796ab3cc4e5b29f64a92b239eb3f4b1eef190be"
+SRCREV = "a356874606b6f9512d4fc20f5cd7002506e96f36"
 
 inherit meson pkgconfig gettext gtk-icon-cache
 
