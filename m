Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9398.1796284351919153434
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hO0UOVUt;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso105733765ad.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284350; x=1796889150; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBuwiFRIUgPurNv5VO3OCF8d2rzx+Sbw5KSjoh2vz4Q=;
        b=hO0UOVUtR3sKF3mQpzWOpNhTedzHn7yxn76E8q9f+U18U3qKlRWMwDQNamDFbn9m4F
         z4upx+bbzNKicOlKOwf45Hl9vQ1GZCqSyWCsE5RNHnoB93qcSir8pEhjhPpb6Q0rHFac
         3hLouPZQnQKopsfc22omcdDVZUziyPmCIRjuP2VeHRbAt7A80gcwnxu7FAZ8UmN60zVk
         tZKCpVhvVhxV0jl4as4SsRipX8N1ADbOX9YoeRF9hjtpAYYjEN7H0rXWszf8eR6Wn3MQ
         AzZou6YqdsQ2Egyrbqt59xnGEaVu0cUxG8PcyA4mggsuBWhNbvmTwdUkX6AsL9dqhJCF
         jp4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284350; x=1796889150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBuwiFRIUgPurNv5VO3OCF8d2rzx+Sbw5KSjoh2vz4Q=;
        b=xsiJ6VUbci7G6afIAikU6V0ErtttPc6nsQnM87yUJQ1fGmCa1Fpf2CE4QK/dmSFXOO
         DRctIzm5cwO9syL4hGZ9aMIEK4pPoUYVb7GhfyOSJr4dfG17sTCVOJSrZa9LHxD4690i
         JdSbgsT7DnhxmlqjXMu7NswSZpEJdBV1xhGR0by1nDBggt2tWM0Wdr/bn04gDkki5Sgo
         6OAO8aOgnpnM5yZxZTJdsMZXEqW7HtZEpFIRjkZHBJC2ZGkk5qonuBqnVt3l2UqDuQV3
         A1o0D5jBKlOc8FPW9GWjCcNKR/MVvo9pHBtaG9b5U/9hqcw0JeP8isJYOgj7kLNc1FS0
         IM6Q==
X-Gm-Message-State: APuU4Z/kQ8wnHWmFC+90OSR+5tJ1g0acUJGNFuiwMvWA55n6gSFfP/Dz
	j+qWGWT/5KNHg/mTXigKD5QWq+So5E9ckgsFZr93O5BKnERfid3kEn4lNX6l+e2z
X-Gm-Gg: AZFdTZc6rEMqA2QTTwtf30gFsvB2lJhplwdvDx7HnaDpuuVI5fyLf5HCo5Io4B8wHng
	gyBtL+mIyqf1fa0LCnDSQCK7zmqu62sCkt79w2/rynk2uy173IXab3F/KiCmA9ZAEb+Yj2Nqlvz
	qlZfeQUUk3KopXfv8FwfPe4VKEyXxMhRIY1om4D3y7Sg5AmZa+VlFHMePSpe2IR7Vu9ivPkGyRZ
	VsDtZPpHE8zfi7qdolJF35gmaJyC+gXh764FdUvzRy+zT/TlItJsyyAVTFVB3W8qLscV/OPG2Jc
	XOeP7ZAOK+J2q6gzMDwnu7SGd9r6iDCgaOO1WSwGjZ/87IXLCAj0JKY3E0TsPzKLeK6enDIEBEQ
	JQ56pXP9TuBd7Ir2N45tibMvoT7G7xRQtqSrBvl0AZLan6vJFhugPJL6BGc2suCk65CoTLr4PML
	8078LOsJGZSbonpnS98opo37Kkhj2S+sdEv8Dm17KitucMcfbaFmZzUrHYL8C/FDPx7weGztW8g
	RX+FhDJZ50wpV8qtY2ABlkpHsEICKn7Ri0Wirvwj6egq9hNQbJMGAtOEus/wVC3BXNbC3d4nnG0
	jUo4330rk+VtGa8jWs75ppUHBsFR0bK3omfv4jdxdtAMqnqDr42qzBTLhLM2OPW9n3v23XgeHIN
	NVJ9amYEZa5Oqo7tip2my4c5d2W01zIIp3zDdb9Ny3LSTw0zsoebf9/FjlrGjlDiLrzfTWtMo2l
	CHWoVZ9QJALxERWSyoe2R+W3pTs49U9x7jcYmVoL52J/99YkdF6AVS73ynKdLIWGcTKQkyto7Vz
	5LQd64eE0N0/0yWHJPQlfNyCxJ9Q1JEY83QSXORv7OiWsFMnLMjC7yfOgPyuKOhOO5Sg6FI+rx4
	Q9h8aIUJNXGAiJJVF3tkXGGjXA==
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr415180745ad.20.1796284350485;
        Wed, 02 Dec 2026 23:52:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm206819435ad.46.2026.12.02.23.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 1/2] mutter: Upgrade 51.1 -> 51.2
Date: Wed,  2 Dec 2026 23:52:26 -0800
Message-ID: <20261203075227.3404641-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075227.3404641-1-khem.raj@oss.qualcomm.com>
References: <20261203075227.3404641-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133884
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Improve screen capture frame rate in some cases; fix screencast
  artifacts with some clients on NVIDIA
- Track damage for secondary GPU copy buffers and avoid reading mapped
  CPU copy destinations
- Preserve RGB range and color mode when copying monitor config
- Fall back to presentation times for timelines; fix commit target time
  handling when merging state and forward progress while power saving
- Fix blending backgrounds with alpha, rendering on DisplayLink
  monitors, blurry drag icons with fractional scaling and the
  interlaced mode refresh rate
- Show the on-screen keyboard immediately when tapping an input field
- Several crash fixes

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-gnome/mutter/{mutter_51.1.bb => mutter_51.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/mutter/{mutter_51.1.bb => mutter_51.2.bb} (97%)

diff --git a/meta-gnome/recipes-gnome/mutter/mutter_51.1.bb b/meta-gnome/recipes-gnome/mutter/mutter_51.2.bb
similarity index 97%
rename from meta-gnome/recipes-gnome/mutter/mutter_51.1.bb
rename to meta-gnome/recipes-gnome/mutter/mutter_51.2.bb
index 40dcf9f3b0..d3bb900a85 100644
--- a/meta-gnome/recipes-gnome/mutter/mutter_51.1.bb
+++ b/meta-gnome/recipes-gnome/mutter/mutter_51.2.bb
@@ -38,7 +38,7 @@ inherit gnomebase gsettings gobject-introspection gettext features_check
 SRC_URI += "file://0001-Dont-use-system-sysprof-dbus-folder.patch \
             file://0002-build-Build-remote-selection-source-without-remote-desktop.patch \
             "
-SRC_URI[archive.sha256sum] = "0d311d87901dbcb94518fb89304febe30852ce5d8a4befa9f87e85c68eceefde"
+SRC_URI[archive.sha256sum] = "6dbdcb65e7ee8b7821ca97875347d804ba9207720169eba307a321f025181b3d"
 
 REQUIRED_DISTRO_FEATURES = "wayland polkit"
 ANY_OF_DISTRO_FEATURES = "opengl vulkan"
