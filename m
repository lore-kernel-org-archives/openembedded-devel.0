Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6898.1797372305759328417
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=H5bU5u5l;
 spf=pass (domain: konsulko.com, ip: 209.85.221.51, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1066384f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372304; x=1797977104; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHWq2oq+9ASUibLQQwltna/GabqPDbyJrM0JrbZ9uEc=;
        b=H5bU5u5lXy4GeS4aKU3F9Engq32+v9/KHo2RywUGwbrv/RtGqRMD27e9YdhSGEMW6Q
         D2XB+WmH+6+YGiN37dwjes381YlAzx4bb2dzMQdrYPff+92wYggFGsyJXMLnAca/8kDK
         1Wzy1nlmGosQ7EnuVU7t/QkCvrkAP4SgUe10Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372304; x=1797977104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHWq2oq+9ASUibLQQwltna/GabqPDbyJrM0JrbZ9uEc=;
        b=gpc/FiO5rXbcKq6czY2vy2MP0w4XJgF1568xhxOgtJztwgYrzpeGPWIzdL11kl+diq
         Qnv/tjlJapzZ5sQWufz4dSXmqDH/29Zl0Ab1xTjjH6KTSavhAwKtQLVBOBgm0lCoWlgr
         m2FSHcZgvEDgfH+Mukc/Ewb+dE3gJjGWQlHtm7p2YQabgfYfWhI0EgvtgGwvAk8iBmi0
         psIu1OAk4zxssvkRNRj8vWhPc7/QzIk//RnGZ7KaZJE3rA2QdrJucWBxY3NsO9YWwYeN
         ytXDMFggx7XEspdelcdykpNvNxZTcW4lx/msZ+RJUgpSYnLECsLXI9hUWETUXdsVA4CV
         fXwQ==
X-Gm-Message-State: AB4q+uGWjdmU1+KCpnaAX27pmRwuyBtVVBoxIu301HeeZuyLjQBvTvS0
	MYt87lw1gUXQIW81ofOCdV1gve4lKJ4nEekrlF5NJtvVQq93aTAPoLuu8FZNPD4DhzuAl0pvGVV
	1dxsQ
X-Gm-Gg: AZFdTZc23PSmNnosqnD7hreRmMwyOKq7rJu8uFJ/B5FcWYWan3srpu3j4geR6baA9In
	VRrBOJD6JBbHwcmWy30QKsBpJyy8tiD6hfgkfMq/KEd9IkkXhSfGxfslmeyJBJZzQZRPyIjDIA6
	JV6GKWWmhIAtiCRM3bP8+3TfnIMKPPa0jjonAbc6npyYfH8u6JtSYi4ajqqWvaBTIibGEnmQqaf
	AXl3OhSwrn0wIWhh1bHsoItX6SwGlmtsalpAosw4uQg5zh6iGmXIyDVtVg4OM02Np7IcOb7bPGg
	LSVe/B9bHB8DoYnuUSV5B5uOD1KEm3Fv/JlR5EC13VEq0zIZmbiYTplGrWPreL11SIBURoJxwVd
	wghYlBG3EURfFcNw+XipC7n+593FmBu72MjhTqrjkwItT6bk5nQiCaLK4ADSfx/ftaf3K3rwvTo
	EtUabLH0jHUZbfcJGe8YG4GT99/rz1Mq1+p4GU0jex1bfCvhGi4kClgcCrvAH8c7PSGNVHdVHed
	P3mvrUaD3PnJilDw2ovIHrRe/oVEymPxGFD8wtuPXdjkdfZa0SjZf4fKdHRGsQLScZbWaci0H8r
	MpB7DXKwuuK3IJTz5QOeDBK+b2UJWOzupsBV5363iJKOH9elH1BWFMqavCt/SoR9N4UktXEVvr9
	jtZkx76oFEFnkUHiWBCDZuDjyOv5R5ZchPcR3uoaPZ3Zu3AvYvTH6J/MQraejNM3ADurIGH9USG
	w=
X-Received: by 2002:a05:6000:e90:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4ea800fc448mr285389f8f.54.1797372304340;
        Tue, 15 Dec 2026 14:05:04 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:05:02 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 20/21] python3-versioneer: Upgrade 0.29 -> 0.30
Date: Wed, 16 Dec 2026 00:04:36 +0200
Message-ID: <20261215220437.827542-20-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134506
Content-Type: text/plain; charset="utf-8"

Upgrade to release 0.30:

- BREAKING CHANGE: Drop support for Python 3.7 through 3.10; Python
  3.11 is now the minimum.
- FIX: Support cx_Freeze 6.11 and newer, including its updated
  build_exe path.
- FIX: Print warnings to stderr.
- FIX: Report missing tomli when pyproject.toml configuration
  requires it.
- FIX: Use gztar for source distributions.
- FIX: Avoid a used-before-assignment error in version handling.
- FIX: Use a consistent git hash length.
- MNT: Refresh the generated C test extension.
- MNT: Replace pkg_resources.parse_version in a test.
- MNT: Improve mypy and bdist_wheel compatibility.
- CI: Improve sdist and wheel compatibility with modern setuptools.
- CI: Update GitHub Actions dependencies.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-versioneer_0.29.bb => python3-versioneer_0.30.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-versioneer_0.29.bb => python3-versioneer_0.30.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-versioneer_0.29.bb b/meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-versioneer_0.29.bb
rename to meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
index bdfbfd1be1..a4b3ebe674 100644
--- a/meta-python/recipes-devtools/python/python3-versioneer_0.29.bb
+++ b/meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
@@ -5,7 +5,7 @@ SECTION = "devel/python"
 LICENSE = "Unlicense"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f4c62131f879a8445e16a7f265aea635"
 
-SRC_URI[sha256sum] = "5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731"
+SRC_URI[sha256sum] = "697506f246140c80859e5ea4b1433fd80eff649a806e7cfc853f64fb3fc056a8"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

