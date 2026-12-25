Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24509.1798190959367554613
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Pw5C5DRR;
 spf=pass (domain: gmail.com, ip: 209.85.216.48, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2064828a91.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190959; x=1798795759; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bn0RQQnUG3dq5iC07y2Qf2zQYaf0zbG53ScMQ8qqAAw=;
        b=Pw5C5DRR1audR6uoooNFFVV7BeprmPli8Oti84jzJv271Z7TJKTa9myI9UBdyKx/F7
         dNs5R50NHXiZZvT3+YD390e5jEcdSwbyVEBNB5R3WsbIisr98WjcHmK4W+9D/kZ/CWUQ
         TkOkLkeWRJ3gwYUqF4blq2JoI8GjmWb2lt76HMVGCoZ/GMpj8akrQuGEwZas6uY9vJbT
         0EDuAcwI1iVqEiFNwpIz/ZVMehi77FSqxZLkIl2bDG0t+3DepTLC2qQdEtFG7O6pE3T6
         ckPQC8DL7T4sWZKkfkX5PB4M+lAOIBX2mO3W53IXps+oCWUFZBpTzDVNFTzjFQLvBtHB
         q20w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190959; x=1798795759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bn0RQQnUG3dq5iC07y2Qf2zQYaf0zbG53ScMQ8qqAAw=;
        b=gabJe1AF2dJ026KZIoNbmR1mlWgRY1xkaeyIneD+/jRjCeQIUB495e50dpY48L+MFR
         DlLR1/MIo0JUYdRtUV30whjO4KIrTwcnTBh89tUCH9CagFO+MtizelnRrZ1Ge6iNEW6c
         wSCK69vlEp3ooh8lPYRPs7qxaX1jWW8o5sgs/30QSazLowaX+2uWxcAHpTEjrzubUBJn
         o4b+eKl1lWCHYXCsPbRmHK/deyZ7XvYy1X6NgeskUUxADS6ToIFv7OGtqf1bmhZGI3EM
         iA/w+Ya9tzvIQTTGRFsKNj6HCPRVh8YoLtC+CXmsdCZkRzPUmrGCe/tRjtqKw1csgj3y
         UI9w==
X-Gm-Message-State: AB4q+uHzK6B1R/hWowjkAmFcKzCkntfj+qQzKZ3t73ImitFVodtvvOkE
	0yK9OPBztfv/lAWj3MegWSSkXbT2q+7XF6hINZU9w9hYxdhdHHBsvAXKSpAOSA==
X-Gm-Gg: AZFdTZfQyBo9/whsSMArQYoLGwhQ6QCF3XlpSVScrW5+8QwbIJLGlOc9dsuliVj1xXA
	r8akiw3XsHaS5t49JUvwepvIqV127RQcEskgXsX8xjZvuQVYJHGVw9KHQgfXJnT++is/+MRUH6M
	ZQmW6uDOLKCM82ZWj32LhyqendbgdQ65ulg2Z9w/yU9TQ7C5EvoGA/onloOnnvXQtkpOKGoo5Cs
	4KBmpdgd2mNZwQWEnebW0TGi8yT4g3+W6ZF3valLLpQK4vBCTU1Zf/IMx7CzbiQoh9UawMWryzY
	1fTCPVwx4vsoV4grVc0jMM841sqyOK1sXlgPCxab1kLQgIvJd/u8UHisEwzNyuz64cA1EA+6alw
	2RdHi7PUdkVO1N7S1gXK6qZsxqAdOUcDiCilBhkxJGR/I5U6/pGWnUtrbXt3g81ZDIYV7+FUj05
	YaNRxu6+wyhyB5eatZDJ1L3+AJ5mpD8WLhkrKHckhC1IylxqTsWGIZPIgXNNLAn7POOIndGuEkH
	kvext5fl/C7XVDsLDLABtdrrrNo6lTjDFqVVFA9IQEEj7g02QpbDt+bVjrNvNjVXWrKzD4VDXCK
	UQzQ64nt2lJYCBjuJHr/J1lnL+9jw2Ynh1zOCl6JzGoMmUAeU+cEIuwceE7oTwo+VOaUond6Syi
	ChU9yO5Z8hVl0jSJT/hBCYTggQhoF3lX8Xv1rhjejkMiMHsb4piCNQGkI6OxBEb8L+A==
X-Received: by 2002:a17:90b:4b0e:b0:3bb:8f99:f9e3 with SMTP id 98e67ed59e1d1-3bbbb5c1242mr11115945a91.41.1798190958683;
        Fri, 25 Dec 2026 01:29:18 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:18 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 11/12] geos: upgrade 3.14.1 -> 3.14.2
Date: Fri, 25 Dec 2026 22:28:41 +1300
Message-ID: <20261225092842.1485070-11-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135033
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/libgeos/geos/releases/tag/3.14.2

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-navigation/geos/{geos_3.14.1.bb => geos_3.14.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-navigation/geos/{geos_3.14.1.bb => geos_3.14.2.bb} (90%)

diff --git a/meta-oe/recipes-navigation/geos/geos_3.14.1.bb b/meta-oe/recipes-navigation/geos/geos_3.14.2.bb
similarity index 90%
rename from meta-oe/recipes-navigation/geos/geos_3.14.1.bb
rename to meta-oe/recipes-navigation/geos/geos_3.14.2.bb
index 8b9efcbb10..5cc599b769 100644
--- a/meta-oe/recipes-navigation/geos/geos_3.14.1.bb
+++ b/meta-oe/recipes-navigation/geos/geos_3.14.2.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
 GITHUB_BASE_URI = "https://github.com/libgeos/geos/releases"
 SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "3c20919cda9a505db07b5216baa980bacdaa0702da715b43f176fb07eff7e716"
+SRC_URI[sha256sum] = "f447cda182fb1ae439b531d71d0b2f0efc420a1b4d963be9c9be723bba804e40"
 
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
 
