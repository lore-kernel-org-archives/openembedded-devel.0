Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11603.1796296489042527956
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iV/y9EVO;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02ee04378so110691535ad.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296488; x=1796901288; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euHQxBDuBu5lOoddstezoVj0Q7QxWKf336tc7Ik/tgY=;
        b=iV/y9EVOZWSUmjGYRKT9BcP959ZOExoiRrNGetMmPUsHqT6dNCe5FV4Xa/Nv0fucHg
         drdVpBm3SSKHiIrWLwzWiuu/4DfkG6uqL5hsKINzbuv788i/8Q6roVVJfD0kd9NtcMsK
         0LZ1eRYEDnObbtzx3EVU2MkniF1ylVjEXgYXD/37PDJ6IytvFtJRxj4WaRXpgsfvpcRf
         56osKdzSWSLhZEQZh7vK8FO2BBu3yJkxvQVxxgPa461x+EZ9a1eFd1bTKf8+ufYSZU/Q
         HEuKGUfM7CHmbdlmdecdb8/Nl7gzh7wxNIFHYbfhHsndg5iTxqnzPkiQskwrIGkETnr9
         FPvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296488; x=1796901288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=euHQxBDuBu5lOoddstezoVj0Q7QxWKf336tc7Ik/tgY=;
        b=v8ww0M1XumwzyjHAKrIsEUTzYpySliCSjXHaHel/W0cibCO20ENVgDSnIIK65DPKFM
         a8mI49wTJ+Zspuo13I+VJITlXndxHp7GZ+F2lSX18iyONEfNqqH99O2qvB6zLDSvjYsT
         EGjmxkRv5rdpdZfwTiHsFDf8q7CF3xk58yZL9gKFnxaGpxX670nNN+toURNIvH9BmkG0
         kw5LIyWmvkqLtsL5Kg9Ax2OtywRdG5kdwwEL9EVeT66B7M5FB9Oz8w9xXfHa5kxJteDQ
         yKibpZJzmq2ut///6z5JtiINYnjJdWfzGe9/t+Xs6T4bg/4CZfuAQ5mtDvJUL28ZLXm/
         Z1kQ==
X-Gm-Message-State: APuU4Z+TETISyRJWzOhH38CnHEaSGps0xsS5uT0yJ246qjdCdpdZfnlZ
	RJyEyXJc3Y8mDGpTpo+A61ULk8Vq/NYSwjZ2wAz34in67BwIYiXVnFR/pjWf/ubY
X-Gm-Gg: AZFdTZfkutYLuWhsQHZruPmkDtbrF/dlTxW1GcmyTwikzWp2CVAKCUjv9Gw4ImG2jcW
	OrRf7CqGvB7rlUWhdiviTt1TDrkqprI7WeNvvhmP7dMqzwxEmYE8RjCdHYWvyJY7xv0G6gmCYOU
	lKS+e30XeUUbv2qwAXgonWZgWfXtduox+P/fl8SIET0CKsl9BhjLasqX5Hz9VzuY7E+JPTEc3VK
	UilPa91XzKrxzudQP9ocENbKT0pKxpAtGPgxkIsr3bj4hVaW0UxkjGxfqdkd/7b7RM1PaLP1+m6
	nxlae4/Cf5RmKMSW28nBozXrhcwzlu/+06WUbHFnzATkeR9Zd4PoaVb7E5HJk/rLwxdfQq6cwYj
	KMc/IuFiWbueNwhx+jw9s383GQgzlv+p8se9OfGxcwxjtsWnw5Wzz6Ks00E/pmZWZopDS96gUZD
	rbSKMkiShpd2HnT2Z6wny4r9mO+IjoDKAkB259kwRb2GZj7AnrFQAzEW8560yXKFQaaQOU7/lIh
	iZ9XYGmIosZN6CaTlIq9m4N9PQwKHgX9qL1VNNDG8Qx4Hm6zSAtkl9K3Sj5Z87lvWeoovtzSR14
	IpMmpwl2VTeCGc+GfkJQxl9DENOZ8DKrgFfvIahsYNziX95BJcgAeno64e46cYDwyGnHGdWCc9F
	czOqEfUKEvr9l9p3dfnUHPw==
X-Received: by 2002:a17:90b:3c05:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b535eb601bmr24362997a91.3.1796296488432;
        Thu, 03 Dec 2026 03:14:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Markus Volk <f_l_k@t-online.de>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 10/95] gnome-system-monitor: upgrade 51.0 -> 51.1
Date: Fri,  4 Dec 2026 00:12:41 +1300
Message-ID: <20261203111406.4182597-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133900
Content-Type: text/plain; charset="utf-8"

From: Markus Volk <f_l_k@t-online.de>

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit db50897f4ebabb3dad815aa8d5113b11dca81c39)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...nome-system-monitor_51.0.bb => gnome-system-monitor_51.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gnome-system-monitor/{gnome-system-monitor_51.0.bb => gnome-system-monitor_51.1.bb} (88%)

diff --git a/meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.0.bb b/meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.1.bb
similarity index 88%
rename from meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.0.bb
rename to meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.1.bb
index 5853bca36b..c5f8eb901f 100644
--- a/meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.0.bb
+++ b/meta-gnome/recipes-gnome/gnome-system-monitor/gnome-system-monitor_51.1.bb
@@ -19,7 +19,7 @@ inherit gnomebase gsettings gnome-help itstool gtk-icon-cache features_check get
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 REQUIRED_DISTRO_FEATURES = "opengl"
 
-SRC_URI[archive.sha256sum] = "8887b03427230ac0816d4b0c801ce6628ad1fc9139ed3072914e9faa881ba868"
+SRC_URI[archive.sha256sum] = "acf0a61b02b18d20e29cc36cd275ed48fe5e2beeaac99140b299e659cb6493c6"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)}"
 PACKAGECONFIG[systemd] = "-Dsystemd=true, -Dsystemd=false, systemd"
