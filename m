Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10355.1797657134925340705
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Yy4kjBZg;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3904773eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657134; x=1798261934; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsI1Dx2KCDEz7U78zFgN0L3vY61eMjbe/MyhpZ837nM=;
        b=Yy4kjBZgd01e3I66c63Kb8amH/WrjXUzBXRLBEO9whrOSkFSxgug+lRIdpzGRcrqSA
         q9kfRRkTlzPDiWZ2FFKHYv3UFCvVca0RSzZtmhd9JpXPku8Wa+5VwAwrKAoNrmmoSI06
         DZ2ctuAm4wORYdmqZgBmJ4BbTqo+h7jPveXUfwjfD0j8MtIjx/ipDCHXf8kecg4ZhzUH
         7/Cza08Pv71/1cmvg8bqH+zhOjX+YJTrj2rR8ZWcPZ3xT42wAo9AjYkpRIjOy/jhVF57
         EM+v+p34iUDrvar4k5LHxu4mSJJOL8I+AaU22O8uDwYiwMWSf6v22WkPqUp4U+k40mNQ
         2WrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657134; x=1798261934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsI1Dx2KCDEz7U78zFgN0L3vY61eMjbe/MyhpZ837nM=;
        b=pAXlCj6pfugTMaMJsGgTOFfaykFJryJIILeTllAyl0hnNBqaJfog5RPm9xO7olVd4w
         cLS6x/gZVXZX1WoY7iBiJ2HypG8WYqleozlhykqmIhZRetCxFvib2lKgDz/Z+GhK+YxE
         Dclkjs4OdEn9WZVJ7DK9LdzqphtLUxtMBfBe5ytgTFjjqMDCgiiFUYMzGlxOV3P/2FL3
         ui87BWZ7S7ThgqKNajpAAqUGwSZgPLcFhc+wSA2hweG9SJAqxpflk38u0Lroypea95EV
         cc10itz8fHJXDfKwrRbw3863/MfYkAbwu9EK1vIA7Jm7Sv0tG6zBm7pD/kqlwu7H8KK3
         kWEA==
X-Gm-Message-State: AB4q+uHuX03nW2qh4Tewdy70Vh7YK0vFLqu2WNsIBb6XznYlWst+R1y8
	ZJszqVN4+g5t78yX13eIPC0X5LPf9cSO2KHTweuCrdtkvVSh8TH4OnpQz9iHeLpsnyw=
X-Gm-Gg: AZFdTZeg0VObXcxrpYI7Jjw2phGXERE2QpzZyvQbOagIpf7BZ0o0JvcUacrjTKW18dL
	JeLHwYiqlU/uwoPWf8NyBbsyMGpDbs7FTfOvbKub4Y2ZttliLCv0sOFxp/FOLZMeMiG9j/xHR1/
	nOaYnNXF2AGoIOpS7pGjuxeaNIAIPyVrIwdgWfCxppXyfpGGs8veOWEzb4W2FV/LwvI4+ceZCU1
	YPK5VmH/kuBPm51AXhcMWXIT/BmIzlaqs6q9/u/vu25gVznd6Pr0WlNjgg0OIWNF91Jk6hctAhB
	KQuI0zhT+g/DkgROBiGI8uQZpftRw8jPKPvnE1DqPLB7JEDZviqklG5eUeCiB2LFZJLadnOsO0L
	DngyialxJn9zzGI+X/+BOmslIOIgpROwWJlVA4irFui6SC3z2AD0/oVQse8QYDJoKz5EwZORNrf
	IL3wlUiot37PJUTb4ObHc7KSPKbYLeDtPJhqLmnUXgWJk8A9qjknD14gKlij/FdJc1AmpQHCp+9
	+J5canxGEQw4c/f6Cx/15M8DWliVa0xn8GMguaLrQMXmRiHsdExVoAIeP9FGiAC1UXgufL5AxE8
	/EgiIl8GRibIgq9bJTq2BHpKXuyR8M5AxceH9FyMs69VjWKySnq3BQ3cJAk64LF4AQMvg8qjHtb
	aYMGIweJyQVKOE1JFsSfjvtnRYrERUGhu/ceVNqZOlSn0KoK0iRCUil8mTx1q+vnlh7NgqtDj9D
	gMFbMMFdrkw3+E+rGPvTSZ5L3mqjNjOjPevny17ln6moc1p3yZF2G/ChhOv7fwzcwbb96TS9lrN
	1ep/q8ebbvPlK8+41qg5zg90FjKXm+Eov+hQ3MyYSp9ZtGWVej612KNA8CjNsFsfYBjRG1lmYkJ
	19deoPC4r4tMRBqxvMeUMCwh5A==
X-Received: by 2002:a05:7301:9f08:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a9d0c3a81mr695895eec.31.1797657134231;
        Fri, 18 Dec 2026 21:12:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 28/32] python3-screeninfo: Upgrade 0.8.1 -> 0.9.0
Date: Fri, 18 Dec 2026 21:11:40 -0800
Message-ID: <20261219051144.75146-29-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134695
Content-Type: text/plain; charset="utf-8"

- New get_primary_monitor().
- Requires Python 3.11 or newer; the dataclasses backport is dropped.
- Build backend switched from poetry-core to uv_build.

Upstream renamed the default branch to main. Fetch by tag, inherit
python_uv_build and add UPSTREAM_CHECK_GITTAGREGEX.

License-Update: copyright holder name updated in LICENSE.md (MIT, unchanged)
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...screeninfo_0.8.1.bb => python3-screeninfo_0.9.0.bb} | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-screeninfo_0.8.1.bb => python3-screeninfo_0.9.0.bb} (68%)

diff --git a/meta-python/recipes-devtools/python/python3-screeninfo_0.8.1.bb b/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
similarity index 68%
rename from meta-python/recipes-devtools/python/python3-screeninfo_0.8.1.bb
rename to meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
index 4e1da84c66..3884b397d2 100644
--- a/meta-python/recipes-devtools/python/python3-screeninfo_0.8.1.bb
+++ b/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
@@ -2,17 +2,19 @@ DESCRIPTION = "Fetch location and size of physical screens."
 HOMEPAGE = "https://github.com/rr-/screeninfo"
 SECTION = "devel/python"
 LICENSE = "MIT"
-LIC_FILES_CHKSUM = "file://LICENSE.md;md5=a23813181e06852d377bc25ae5563a97"
+LIC_FILES_CHKSUM = "file://LICENSE.md;md5=50534e5e9bded20e04db7cba2c3c8427"
 
 # The PyPI package omits files for testing
 # so use the GitHub source instead.
-SRCREV = "0cf3055ccaf583a00a7a3a049f85a7c58dfd8884"
+SRCREV = "843beacccb0a815cdb9fcdb6a87f3c24b9af48ea"
 SRC_URI = " \
-    git://github.com/rr-/screeninfo;branch=master;protocol=https \
+    git://github.com/rr-/screeninfo;branch=main;protocol=https;tag=${PV} \
     file://run-ptest \
 "
 
-inherit python_poetry_core ptest
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
+
+inherit python_uv_build ptest
 
 RDEPENDS:${PN} += "\
     python3-core \
