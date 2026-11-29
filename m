Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18115.1795980590888522360
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gMGx1Kv3;
 spf=pass (domain: konsulko.com, ip: 209.85.214.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0481b35c9so54745365ad.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980590; x=1796585390; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s2JHsowsVa7rTSg6hR9imRRh+gkl3YqdUAogZnOwShQ=;
        b=gMGx1Kv3wUyw+053L5eDpQ9mpIXgbzcoumHY5AGRw+pV7k7VIYG5B/8kaSjgd9PQoh
         ackocP5aznu5HcSeiYYdOa71TqcYT24pANgM1bjntmgDm/jLqoOsh4Fnxepe4zb/XT6M
         m4Tv52DBtG8GlMgUffZ5YeVKj74Dxz80z1j9I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980590; x=1796585390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s2JHsowsVa7rTSg6hR9imRRh+gkl3YqdUAogZnOwShQ=;
        b=KdvyM6CX1pJSWiurSVoWHVcgshA2rUE6tdBTDQKdTXkkuvgrJphdPb9Q39gF5enIhK
         kFj/XWNAwgdLX367KZGFdAoDq9+y2V3eWqJVOics94zcxh0qcYPzntkA9IRw0CMH7l8f
         01HsobfnymCkDKaybTpu9tvc+Okn5UGDkPN0cZKSNaEI9ffHhx3q1PX16i0RxRn2Vezr
         pMlrbAO3KiTMhf9RzGdk/ZjK0DqzbvdAcxoxxC9CMmewDd21DKmBb/tP+DI1UzM+Gn91
         L7Rv33d6TfSPtdBoHX9F80QThQ8AvAo0GylRNzPTwkR+QtSVrMTySq9YMB3ldaFtTTcB
         43aQ==
X-Gm-Message-State: APuU4Z8UpMX9HbZDzmFzTgRzdrQ2gTDNTU2bk2yz40PTL8S2eTL1uaxA
	sKa+xVJaSdvBiN72fx8IFzB6o522J4qFHafLqRtUWSqg+qL1wBzDkMDL2WEORweXDQtpaTg5Ae7
	G+kz6p/8=
X-Gm-Gg: AZFdTZctt4jI6EROLJm2bBYIf1vq1IhTRZ9HoAT0SSvfoI6baYnS1kbdKJZeQxZD085
	di3uUy5mcHm9Z7dtav9Pc5DU89gPaoajDPI3tgLEnQleNfcqbe1YbcSoYniB1r599+HUjNXN0qL
	ywmZoLl7rV3OnBVLiD7uE5S6qHrVDTF5DHifSfFRcdkETW7uJuG5LIO80KUOimp1FsILQcGQQSF
	v0P3Z8CCK6go0llO5LZS/+pdCsfaxgmmkfs+3liNRBBZ9kDpIZgXvsc+vYMjm5OgAzKkyYoDRX/
	PABnL7mT7FWy1zUDwbvFwH83nQ6AX8Wo9fWbJyzV+qcn+M0d3mR5P14Chn7diZjXcHigPpQesKt
	52HO1kO9VDsusqAuu5yl5t/MfhbiJ5ogjeiKz1Nd0BxWQr17uoKQzbuBljkA3pzO6YVXYblwufP
	npug/WAdBArSBvQfg3mnRAuIkxcoktsZYN3d7/a4CFOjV8NZheViN2D15x+8YHqlPHDsTBWCQWM
	yfgp4ocLHVyBFVYoQZqyyYSgKG51sviQ419pKIQxjxwwKL/49MqzKAIocPCTnfWk6+ltncHa3SX
	Z79XSA1GRuMylozrnY2OT2f5J/HINJXgXzQ/Vd01Juut9q/jyTkVk+kNe7bkGQmjp3+6y0/ENt7
	bKxShXXZvVvqGSKi/q4LCEhcurkkcmEmrbRhyGII5aELz+m2A/QULLNLGnw8GLClIDk3hBsTj4O
	GBwhtu4mXT8yo=
X-Received: by 2002:a17:902:e847:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f03f271af1mr275748225ad.69.1795980590286;
        Sun, 29 Nov 2026 11:29:50 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm116586465ad.69.2026.11.29.11.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:49 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 08/26] python3-flask-marshmallow: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:51 -0800
Message-ID: <20261129192919.14731-9-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133408
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. This
backports the upstream change.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../0001-Update-all-dependencies.patch        | 22 +++++++++++++++++++
 .../python/python3-flask-marshmallow_1.5.0.bb |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Update-all-dependencies.patch

diff --git a/meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Update-all-dependencies.patch b/meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Update-all-dependencies.patch
new file mode 100644
index 0000000000..71137d0ff2
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-flask-marshmallow/0001-Update-all-dependencies.patch
@@ -0,0 +1,22 @@
+From: "renovate[bot]" <29139614+renovate[bot]@users.noreply.github.com>
+Date: Tue, 1 Sep 2026 00:57:04 +0000
+Subject: [PATCH] Update all dependencies
+
+[Only the flit_core build requirement is backported.]
+
+Upstream-Status: Backport [https://github.com/marshmallow-code/flask-marshmallow/commit/7823d9d5bac2358745b26b5af1507c5c791392c3]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 2ea8982..48f0538 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -39,7 +39,7 @@ dev = [{ include-group = "tests" }, "tox", "tox-uv", "pre-commit>=4.5,<5.0"]
+ default-groups = ["dev"]
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.sdist]
diff --git a/meta-python/recipes-devtools/python/python3-flask-marshmallow_1.5.0.bb b/meta-python/recipes-devtools/python/python3-flask-marshmallow_1.5.0.bb
index d0d3594412..b14d0ba0b8 100644
--- a/meta-python/recipes-devtools/python/python3-flask-marshmallow_1.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-flask-marshmallow_1.5.0.bb
@@ -5,6 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=27586b20700d7544c06933afe56f7df4"
 
 inherit pypi python_flit_core
 
+SRC_URI += "file://0001-Update-all-dependencies.patch"
 SRC_URI[sha256sum] = "7c06b56e41647eccdb3cd57c25b109f19191b4c62509362bd64920cdf601a066"
 
 RDEPENDS:${PN} += "\
-- 
2.47.3

