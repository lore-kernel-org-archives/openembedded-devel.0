Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4801.1798097491315635280
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qrSCzTbG;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2279020c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097491; x=1798702291; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aQvWY7K3hLhwSjnW50w0d3st0sL/juShB/oGSP8SRHM=;
        b=qrSCzTbG/pvBfXEkeIU/jW7RH5GbDRmwS33nip1Rxt6Noysi6q1+n8DPk53P8IyWt5
         S/HFmPyu+knj6ez4sWa1K3YJUgkxOawBDi6i+zG3nqgxmNFS7WFVRVEYQHj6VuaxvMER
         Y3qCfCsRX0lF55zvDVuxBMMY4YR2RBp2EB2VDMV5m6n5v7LVgoKWckW9RzqBDj6mwwIp
         s4tBfu4VWcBltiK34Lf6BB/o6rzSxxI6ASvqH3UOFTKFjhAmIrRUOXx3ptN4dRBkGoF4
         u7T8qKFp6cS2GoliYDPSPpcvYdWvtWa+MlHzR3/ZSL7kgTE6GTO9FDaBAE/AYerJfL4o
         FMqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097491; x=1798702291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aQvWY7K3hLhwSjnW50w0d3st0sL/juShB/oGSP8SRHM=;
        b=2S63np+tS42HHhPzTEaalsX+WLAONRG81KiVVFcbo/3xsmbXHgpNjeQ9HUky6dEK4R
         SJV5Zlajt4axeQCVWgAEnkEvZIEPerQH1VvcxIhjmjzhUOzoYI6Fnn0r+0Mzj1HvJFGA
         0/tvvfhXUvKdcL8+RoMKx1Hrzu7ofIOhUTZgoUz52zGxx9r6PGbfDfLNxiIabA3j3X6v
         EoYa1uKIjMzi+O+8CniIYa4ByrC1xrXQxK/r6JvIN/uy0TOmvbd4/wv9jZnOwwso8SPV
         yfyO/6xEfSYWK5HSwtAPtzFX9PxTYVuIGehnECGY/QzLvdg+BKU7zsK+QWMgFBwmOUy4
         VTtA==
X-Gm-Message-State: AB4q+uGJBLfvmaHtv/58hODMsC+k6CGIow2fJ1kMqn+AGoofoN1oY5uM
	3nMtfUv7yRrQC7AWk9uoHYu7pA8AvKEiIigbLIRdug/dHINQK153cz/1SKsJ4ckdo/EP+itM
X-Gm-Gg: AZFdTZeaVBPjkqg3wdvLlPe07fU4OAoQoXnpvuO1xCrAntYvt6j2yNCCz4f18uB5Z3+
	EZAvw6fYv/F7bvZ8maYuSi39cdrbIlWGuavVVe31PfSJ3ox5AlEhXsurlccFgHjqmtlGLQ4htpH
	OrqiyUQFjODzMfqWqwsrZb0RiAdjxz73V4V8MKA4gBPaHt6vJsWKHapmPwZYuNRtofSvYCwEvk4
	B/KNdwDG4lWWsfhMOigjkWqO1hs4Ljin9VwccYdTbKka2pfs8bXCceiEWOfLLwXATKi/6b5fCH/
	uKcCIVqoTJEmVPpAY83UQ7VdwJdbbd5NtfA1z8gsii2LuNH9CuMlXOit/raVaWoMBmD1QmVQaAI
	QAbhXr25axt9/VDl8Cwr8byEorDMbHKexdnaqB6mfOrCCyxcZBjBGUEPJQeFJ8EZxP8voe46hon
	gznHOkT6R3re6riBONhDeIGiXcX7ClLUgxwECIfR3WzBLJ/MjI5jiQn4OdYbdHaDy7molKFNBx7
	RrSz+nRCAPqUYEhAyxhWbnyI90WhtW65+j5cUlGRMkmHV2weHS1IZE1fwIVBMWnyPdj8FG3HQVs
	7Y7A2JLvNG2g0Hm51Gv1YrXUdoNKCyEkYC67cq3nxlq8JVMf4aR4ZyfDZ8RkyRTPooZ6WrGdt3R
	YUp3BppjTiZDY4SJ3ovZe87r97EIlkWzXtNZO8h1ZwIbxKJM8PsvlCu2X8J7Cidy5MhtPscYiZz
	eA07NmbES5gG/1RdPBUZGa/+K0INO9TgatwHB/mIgBt3HFiv42matMj0/alSmicVAZVygbhBVJq
	7ykIq+UItMIhZvJekrZQRmuPXKHjhcHVlIftD6qdQ8jml97TbTVoKpxz6lITczwupq4fiUvfyJ1
	nfthwk2saDxt/dyHfVExrI6FCA==
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr6537056c88.16.1798097490613;
        Wed, 23 Dec 2026 23:31:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm47599162c88.1.2026.12.23.23.31.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH] catfish: Upgrade 4.20.1 -> 4.20.2
Date: Wed, 23 Dec 2026 23:31:28 -0800
Message-ID: <20261224073128.707009-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134994
Content-Type: text/plain; charset="utf-8"

- sanitize the regex passed to locate and fix searching for quoted
  strings
- add a keyboard shortcuts dialog and a warning when opening many file
  manager windows
- fix handling of the locale environment variables
- needs GLib 2.66, GTK 3.24 and Xfce 4.18 or newer

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../catfish/{catfish_4.20.1.bb => catfish_4.20.2.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-apps/catfish/{catfish_4.20.1.bb => catfish_4.20.2.bb} (92%)

diff --git a/meta-xfce/recipes-apps/catfish/catfish_4.20.1.bb b/meta-xfce/recipes-apps/catfish/catfish_4.20.2.bb
similarity index 92%
rename from meta-xfce/recipes-apps/catfish/catfish_4.20.1.bb
rename to meta-xfce/recipes-apps/catfish/catfish_4.20.2.bb
index 3f9d923da8..170de1fc9d 100644
--- a/meta-xfce/recipes-apps/catfish/catfish_4.20.1.bb
+++ b/meta-xfce/recipes-apps/catfish/catfish_4.20.2.bb
@@ -17,7 +17,7 @@ DEPENDS += "python3-distutils-extra-native \
             python3-pexpect-native \
             xfconf"
 
-SRC_URI[sha256sum] = "fe00d45b163cf86b4c85ebdd23a73d53aa55bc97ba3f691a248ec403d4ade62b"
+SRC_URI[sha256sum] = "50cdb5b25cc09cf666d09ff79880f0a6926b4a0da413b3a26ad43b98a6b2d5ff"
 
 FILES:${PN} += "${datadir}/metainfo"
 
