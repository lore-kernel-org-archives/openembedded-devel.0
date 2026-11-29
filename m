Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18378.1795980615948958072
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=op69JRhh;
 spf=pass (domain: konsulko.com, ip: 209.85.210.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5541965b3a.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980615; x=1796585415; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEso7epLvd1ZvPdlP3TaZq7y+nJOeqykv7LPixAFbes=;
        b=op69JRhhX5ihyVnCUP2CAOGgakfx/yGAbqUgo9ni0ixBUbUN8QwfqCxHnuymuL1hte
         JSwi52/5+iy+bO2x4kJ4+GTv6wtkz3kYYbnK+01+zJ/EuM+J5BYsx/KO/l3ILrNDGERC
         2tjz1DiA3fcHxa5di2yk8bZs4xWYsMiW2T/2Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980615; x=1796585415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEso7epLvd1ZvPdlP3TaZq7y+nJOeqykv7LPixAFbes=;
        b=Tjhj8k5v9Y1Uv6hwufd+db9u5Uj3JZQbxz2ZDZFQ9SJ6bdBpxnE1vsMyXbzu2UaznK
         0afWO4j8aoWlHqBnPljwaJ/zMKOsDxd9qttnTOsGEddRvPyzvaZNEsE5rS5UPV8HggSX
         A5i0m3mfhdKThHW08+zQShKfvEC219cs/jGbuXJwKbAqO5mbUn2USatjskjEcEb/QSy5
         ahKdPv2W4Hm4EhLuaAUMgtns37935+YbWAhgeWlaj/vHGnxTI+KuAvEXelqbRt8B/Uk0
         kvSVcedRAGQT3IyAUS8A6oCtdxJt6noCehaNvmX2vIQ9w7U3a/jIXvXO9KiK//VXmMaO
         QDvw==
X-Gm-Message-State: APuU4Z8Ik9FO66sbgMgeyij/8V/GMcqMrOcHzty9RWkIsKJ5fqiVwFkt
	tj9vxApOPjgmaMEiwOstgM2x1fFR36DuC4XG5NBQ7mOUH0vxNGZ2g3MX6sZ4rHE6xAuunMMmqtN
	o6SDFRtM=
X-Gm-Gg: AZFdTZcY0aw6xXHy//eqoIIYfxHVFzAhKCl53uBYfhgyAiY0rKwqutGmejqg0KYOZC0
	ws/H9IOLjNvtpbN6VuRx7RP2UwlAZdVorJQe+oyMdvHF75SZa6L0YJ986sWhu+UV1LWqobmxrdQ
	VfubV4zM7yQC5R55W2cMvAnCbFAl3+VCG/STDWP4iNjawwzQV1E2eImtQCquGDj8/4OYVfXYeJt
	ujHxMHb1Kxe8Okq5sS0tLvequcMalRfQAxC5qv8BBgHC8YQLK+bofw+eid4rVCBGz687+4+NBCp
	hPsTiYsA+RkhQ8GUIo327K8rlpbRnS8J+2R3wxxeot6eQ2HnIos7pl+P+zYZP3BWw164YDoE93O
	2OXrP5QNb+0eCQrXHoxeGDlqL7lMFA+Vj1CDR5I0CtycyqdA28XTfBdtiESsH2Ng5PPcG1qh/J/
	JhsJuZG35iY6J3zSG9HI0jWAjBp3MbVB+ybgxJspEH/bazrR1sX55EcXOSC+LSWRMsytmMBEhoI
	MNWqCAUlPSyaCNMUOB4CH2AEqbbF8ONWlk0Yi5yFugzn8XrQSEwkI6ujpsRBV7O+ULnvpKmWIM+
	VgwHG3WxVzHBhmr22S5mzPhmXxr0Q0C+dM/zyY/3ZIGGJMnIUqrQZ5+j54XI0q+WWP9i9UMAUE0
	YHeT56fzNkqY7EU9YUe1NU53pq6qo7oZcdj1sXHdcdqkZ0vVhuhDvMSlUouQEmR1X2g==
X-Received: by 2002:a05:6a20:c885:b0:3fa:a6a8:1cfb with SMTP id adf61e73a8af0-400adb5da17mr27543322637.26.1795980615309;
        Sun, 29 Nov 2026 11:30:15 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfe9bb9sm15695463a12.12.2026.11.29.11.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:14 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 19/26] python3-tinycss2: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:02 -0800
Message-ID: <20261129192919.14731-20-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133419
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. This
backports the upstream change.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...0001-Permit-building-with-flit-core-4.patch | 18 ++++++++++++++++++
 .../python/python3-tinycss2_1.5.1.bb           |  1 +
 2 files changed, 19 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-building-with-flit-core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-building-with-flit-core-4.patch b/meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-building-with-flit-core-4.patch
new file mode 100644
index 0000000000..0de7db6f95
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-tinycss2/0001-Permit-building-with-flit-core-4.patch
@@ -0,0 +1,18 @@
+From: Xu Colin <colinxu2020@gmail.com>
+Date: Sun, 30 Aug 2026 11:34:18 +0800
+Subject: [PATCH] Permit building with flit core 4
+
+Upstream-Status: Backport [https://github.com/Kozea/tinycss2/commit/e905d8c5321be436f1478877bbcf19b0e5b6c7be]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index d1663a7..90243f3 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ['flit_core >=3.2,<4']
++requires = ['flit_core >=3.2,<5']
+ build-backend = 'flit_core.buildapi'
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
index dae22c359e..44bab1fd75 100644
--- a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
@@ -6,6 +6,7 @@ and generate CSS strings corresponding to these objects."
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=1d072d7e30e34f33f8ae956ada04fa2c"
 
+SRC_URI += "file://0001-Permit-building-with-flit-core-4.patch"
 SRC_URI[sha256sum] = "d339d2b616ba90ccce58da8495a78f46e55d4d25f9fd71dfd526f07e7d53f957"
 
 inherit pypi python_flit_core
-- 
2.47.3

