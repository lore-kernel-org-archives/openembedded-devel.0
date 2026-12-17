Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17789.1797503808853386736
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CsfJQA6x;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so756431c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503808; x=1798108608; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6dgcKZBtr8S7fIxjt81r75eLtvFwr2AgA3uQVKRJxk=;
        b=CsfJQA6xhBWhcsZb3TnfkF4sSiOTiHYKqKMnjN5Cdi+PRHxkxedOR6tOvVJBdpzE9L
         rZTSM1q6LUYtjOsAYbhXg9cj2baoy4+FyI/aJD1IPdsj9REow4S4nXtwSO4lyjBvessS
         EMJY5orh8hx7yYs0xkThCKY0jfrjqL2kmSPjflBp1fuWJHRsEOrzDwfWbytK/IcLfink
         MnqiNWo6DT3SNT9wbUmndbTX+yol3eGvrStBSK7blmkY8qPa2YzH+ehKNtNnYa1m9x4R
         19Sz6BUYd0Ktpohy0yU4DWm+bLnjH0iKYwgyf+I1JlH2KGCe+HQTTsFeCCaARpXgaANf
         sZAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503808; x=1798108608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6dgcKZBtr8S7fIxjt81r75eLtvFwr2AgA3uQVKRJxk=;
        b=EagYAx5FB2WHcpMxe+MgoSk9f0Jv6XkttKzq2bH2nJGgc9jt39w/baYgIzbiO1p0nC
         3bAQn9Rw0P8YXNFRtOAPJ2Xr2LMtXycb46NTgatDzIVCkuE1ISAP6lQ0C8/aI9nn70wL
         kchXhb6ZHD+brw+PEvNq6+MmsikR5EYAbtJT8MLuH62Yft7CbWuC5Gb6vfKQq9c+MP2y
         o0kWFyS8v62Q7tg9rvV9G67/R24YQI85CrxfBMuly2iOSjTppl7kf6rmhCeDDYDwKmil
         XXkmvRhXNR+Iavy4iwKkVxSW8L8fifbUP7Ox8PG+3F68It0H81Y8JxM2pONeKMFwu7K4
         aTDw==
X-Gm-Message-State: AB4q+uHZA2PvxbM49jIHJpUFmSDIOMrudmuyWXjW8l/MuASV+in1FeZT
	pF0u8TOLBl3Vh6nMOwea1VCI9VwopolwHfzhOVPfGvVEmoVb/h7Gin5y6QQh6y+deFE=
X-Gm-Gg: AZFdTZcEdBZWGVhcRwC/LOcbqYiMScw4g13Kfbo7QDJu+e7l/9vLQIaga4LsWKMAg25
	Xgo7c3EoiJIA/FzHRE4rSzhmM6Bblt5789ktB4TD2JTa1sA/qGz4xBuC7jnQRuG2mZp2kiavo0X
	oHAHlLeFm0l26bEmGn04sfPYEnJdfnLW7+81qon93vPst0beiQPyceB85SMw+NIV5bin9McMmBi
	m79tWXeuy+Lonk5aCgegZ0ZcpvhcQ0y2jHVh+UtYlY2uR/O/R+hJezdrbzwg0jFAe98wS18VaIu
	zD5xbWRpkL+VOSgibpn3dxm3fYfVCEPVTm8Nsd7QWZDWvlvPRAt8V8EvdGqD/jkJSfDGy7Uyf33
	GQQiyMnLKe3bNW4ilWA6TQgzc0OWI2AuzU+eBI7ph9WrZv/rK4DLz7NYEATqk9j3o5gr8zVtE24
	KBxLwJgSsTSWIim5IPFJ9AxartFAZDu+2D6NtyyuPBT85mNaZ/XYxZTql5BJ200pSxEzgdUK8RS
	W/Y/chQ3R2Q/RK6eaON0jQCW4O66ySyppLPms5KVMDMLBELrn+bO3l9MykYZ9MQLK2ZcLabzIFR
	mn2Q5eFn3ZqPh4UXZKT4naK/ErHfPui/hMSFkzk1OUQBy/tNg8mdAlvp4ykfTBro3LRIzyofPXI
	ncCwxb5q0og5bCI2fOXVnKv25R8LxcY3+fj6+I7tRzhnq1hNzy9YVUDL9Bl4VBnyfFDLfni+q0E
	6b5xdTTELC2Cq3NJgZTYiiOhtLvi8kLEBE8FlWOe+Z6E5PMKHEpCmheZY3iyILHl17zqHVC3KuK
	bY+YZHZs0NVK68yphJ/t8lvK1Uo9A6xFMmppgDqaKy1/UXMZsX0Gyhvnyh5hKSFYQ0OZz6XB/4B
	cpaCrtfMzJZG/+XFNEUTSpCmHw==
X-Received: by 2002:a05:701a:8145:20b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1bbffe32485mr1375290c88.0.1797503808026;
        Thu, 17 Dec 2026 02:36:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm17005186c88.5.2026.12.17.02.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH] cockpit: Upgrade 374 -> 375
Date: Thu, 17 Dec 2026 02:36:46 -0800
Message-ID: <20261217103646.603658-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134597
Content-Type: text/plain; charset="utf-8"

Bug fixes and translation updates.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-webadmin/cockpit/{cockpit_374.bb => cockpit_375.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_374.bb => cockpit_375.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb b/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb
rename to meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
index f1cfba8442..c9f858c203 100644
--- a/meta-webserver/recipes-webadmin/cockpit/cockpit_374.bb
+++ b/meta-webserver/recipes-webadmin/cockpit/cockpit_375.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
     file://0001-Warn-not-error-if-xsltproc-is-not-found.patch \
     file://cockpit.pam \
     "
-SRC_URI[sha256sum] = "1a3cfd15fa3faeebeaa70eb60ace47a16161ee3325d0a7d99134ba8320b1c8fc"
+SRC_URI[sha256sum] = "54dd59acf2183dd3e2f35c6417572d2aa68b4528b3c28aa91eb07da4def557bd"
 
 UPSTREAM_CHECK_URI = "https://github.com/cockpit-project/cockpit/tags"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)*)"
