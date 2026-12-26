Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39015.1798270099988822381
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NdkwptN2;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so6193415eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270099; x=1798874899; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bur57JbYX0jtvs6LfQyDYLFRr64kWbnG2gEmLLS9QhQ=;
        b=NdkwptN2mg/18c+LlIaZeKsGjHpnahl6NAF0TmTd9FAIKp95Na//glggIgo2IYqb4N
         3giYr6G0wWzZsq2EY+BVdYF4B16txOPWE4myo9xa1mwDk11sSBPaARhC9qA8i8JiJ9/f
         IlRhk1dnZJK+2RkL5Ugzx+7tg3thXRtRn8ScAlDaqHW/orgS4sXB8pWiXWLG0fpIsXwF
         wUVh2FtxBfBfDJEw+G9mfSLkd9J3gQN+6fTy6wSiDikJO6bhpFca35O3HOQXg8DIltTE
         NQyQym7t5YJvIhDC5wlVHCdMfkC3u7PU/t0fLj5jqElGsUAzsrXrjjaHCJWyq+ydI66u
         EVcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270099; x=1798874899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Bur57JbYX0jtvs6LfQyDYLFRr64kWbnG2gEmLLS9QhQ=;
        b=Ly5MYCQMHTeKj549TCtrXOQ+jvl8k94sI8y2i3/1hDoawETFozybyjhjMfgqvv3XZy
         GBiezjsIb9UU4zZbbc5ImOYiggW1Inffb328ZGXgujMguJJaw2+nq+bJmVGx0q23Nk9i
         amg25cHlTIAxBCbCaLc+amT5xMJAPliriKU05jEQjz6KHs9vVTeSdZItGAOhqqIgVu0f
         yEG9RjmsYKbnC7+qM1Q4ar544HC0QB52t5Fl7uNDuUoqc7SUMKZ6Oelg3JcT6ayoHmCM
         vTwaSLiiU5/WM1+QikYFBO9P9yXclLN1mAAxCM2hwSdameEX8u2tJ3cjqKwlyqfXItHO
         BPXg==
X-Gm-Message-State: AB4q+uFyAuiNvQC17qJ/xFZhDWEjJ28a2M/b7paUoFkFk4jiJJ6p3+AM
	1rFntqBV2VbCSrd2GtsiKYV6vItyuQTwN9LgKSZ7c0eGZlj64I/VJqA3Hk/Raj79Lpg=
X-Gm-Gg: AZFdTZea7siNX2bG7iDgaD86LAxFPTU748YgBIgO18/ULZH/dgrkkWNOTuPUgTiwQIA
	xo0eBkRwGehMo1eXYthqMu5YePONlsLwZoB8gs3aUAItl8tpRSZJblK0fNxWUHcMR/23TzhJ4UG
	dGfKEzZNJqUmPfNpzS1wiT1xQV3gBvOiyeytrhc5vt+oqPPdtTdN+pY5GEHA1WRho4tL7HxuSpu
	TsRwRFUXQqK4GFE566z7HkoVm7KBJm8XI3jahAmaHerKSfvxWXGMMoNuboMhNZReiZ4Xug1Umbn
	e1u1VTaUJZM9VwZiXMh0jASROceH6jRoZCD22+3kjZj8O3vdxZFlK/sg4QM+RVta/dROAKBdzMk
	UHnfep/Em9aOKra+ZUyINUrBVW21nd3QbSXhKcRRapNaltd7xbrTJfFYTDzF7oM2VIP+RbTSweY
	Piyt1G3ox2HYy2/zWMPt6HFW8EqAqq16u9lDaIYazh8/30R4NTeZ6SyZ5S+wOVSifKbI+uURJZR
	YfVR4tnKA+AKMJatJMVWBfIMLZKnwLs2fD/er2C1dZu3354K7CZpwshCLicAAbgr8nnnVv/zy7b
	kBzSNTFsT7MrGYPsas52t5AQcqMMz1anlNtCQ/LQvnPdHKfGVzLI82NUSWdubPsQyI+btU9uPNM
	t1eJ3R3vHn9QXk1JbXHbB+7YI+M8TZy9ZTusnTfU+pNEb4ZT/ztKLGZGofP7DJNzZ78mP6m2RQ1
	18uNR59RSMjFYqBA9OCU04xWMANejpZ9eSopQMk3tHJoby6Fb2urVcAPaaFCHkI+tchRLcRlqv9
	tHj6rrIRBsw62OU2dF0wlaa0yn/TMeXhJV4WdjrTC5Asd8zFAygBTmXxRKJR/dpxtO2fUqmByNc
	DsqEVQm6GYv/9qtUJ1jFUOm4pg==
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr19340026eec.4.1798270099398;
        Fri, 25 Dec 2026 23:28:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 18/22] python3-screeninfo: Add missing python3-ctypes dependency
Date: Fri, 25 Dec 2026 23:27:55 -0800
Message-ID: <20261226072759.648047-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135075
Content-Type: text/plain; charset="utf-8"

screeninfo imports ctypes at run time. Also skip the ptest that checks a git
hook of the project.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-screeninfo/run-ptest       | 3 ++-
 .../recipes-devtools/python/python3-screeninfo_0.9.0.bb        | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-screeninfo/run-ptest b/meta-python/recipes-devtools/python/python3-screeninfo/run-ptest
index 8d2017d39c..84dd2b695f 100644
--- a/meta-python/recipes-devtools/python/python3-screeninfo/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-screeninfo/run-ptest
@@ -1,3 +1,4 @@
 #!/bin/sh
 
-pytest --automake
+# checks a git hook of the project
+pytest --automake --ignore tests/test_check_commit_msg.py
diff --git a/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb b/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
index 3884b397d2..0913faf6ed 100644
--- a/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
+++ b/meta-python/recipes-devtools/python/python3-screeninfo_0.9.0.bb
@@ -19,6 +19,7 @@ inherit python_uv_build ptest
 RDEPENDS:${PN} += "\
     python3-core \
     python3-profile \
+    python3-ctypes \
 "
 
 RDEPENDS:${PN}-ptest += " \
