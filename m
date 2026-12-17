Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17973.1797503802928600677
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0skKiGXG;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so717202eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503802; x=1798108602; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYR9ZAHRUMqNrSOOH8xF54+p4HIqqe3b/oMwVhURzEw=;
        b=0skKiGXG5kILNVnXfm5lCwNEAFt4uE1wb0R/kAdKCm0I72FbMImuDdcX3Ya5zUGdPl
         j+4m728LO0NDk/GacScnWhrc2Q6axkCA1AQ3q1ZO1axhTNyRMM+KYKfV3hsnSsxS5dVA
         AKn/WgAku/ujiNC1lj1zNmOS2C/FtstMZLRXDFRNS6dvCgq0DiLLhvHPhzw0x13A2L7U
         HTZUFRfzifBNN4IFdlDgGhPvmoB7PB6Yz9BDVOaudGrQfP//+dHfLE51PWMg/MEekANy
         hW3Y6hN1ZOiLMP//0d5TYGzbgfkHUZI60p+2wesPMJxRm0VnEmcT3yGdd1QqOrgULDuv
         9RGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503802; x=1798108602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYR9ZAHRUMqNrSOOH8xF54+p4HIqqe3b/oMwVhURzEw=;
        b=lFpv2zWoSgjFiwHZiA6a4DxzoQ1md0IO6tbPg+pHUj+yNbZ2eIglhk/B6wVWQrZ3PY
         AejcnY2y8noJAz86f2Sw9p4GZLGv7kP3tslPnX2WaKkEek1S7yJIJ2LWeT0dXcR4cwTZ
         O4ZUhDil+ikZ5Ussp3jb+ZozkC9KdgbKmKwQS9pBOHSoOfM7B9tQGZ9B/OZ7NDtwvYjs
         M6L6fWPfwlR5Amk8gJ2bIOzCMKpefUf0iYlDDpVQqLOXuOnKYM4JIVE6N1LRkppcys0I
         3HhpzeCXjTdG04+HmjjGITj3bjZpdumuXLEHCL/Ca2opuOC2QMfqmJN8vztNxzkbhtIt
         /PaA==
X-Gm-Message-State: AB4q+uGXwkH1bGZwzHMjzb6xEX1k822lpuO3MM8jhL3mMv6vR5WVBXeV
	Hiv3//cTyfBFJVXli2NcwDqSJ7LaWP8LtIyoAeBOU3CiFmje6gmSe7ZyrOu+NIV3Fds=
X-Gm-Gg: AZFdTZdAWvh4TfRnsdS9spp2LbnS4h3QNJEIQT4ADY7MYEWqIJyJSSuZvhIsl1oeEMw
	sj5eiv+eW/hfWRQG7CS6KDoefGqDTn0iqBV+B3+65CvcgTmbMpU8zAaGEIhA6pZgW6x2V3pe0tS
	Q7/d7Fzz8EVeozX7g3dMNJ+cIr4KVkCLsTCwcwMgGk4G0oy0v+u5T5A8FI9m18vQZa4+OENFSrn
	qDjMwcUaKA8qQGN8vuyn/dk4P2S7YwUUOUXiZ3u/RDB23xoigrohboEd7ZMewPnDw6+sSL/Id7a
	w8MbwOzfjPwBn0qLCH/hLvvnxRG/McgjXJxCTjqFKwgQxljM3blv9vhLGSe1YFRNXbs+B3LAmp/
	ASKFCOiui6wAsoEvkTq90N/KF8Hi6rkQISo8KUdbeNkk/Fe7xc9L+qA6hgLGw5oB5relIhFgNZ6
	RWdAqGsYW8D0IdzgEGDHOiWsqzSPHegt1Z27v0GOBOWQUAMA1FlKoUqBRfLrWFYYl7sU6XoNY0L
	SNJC3DXSH0F33FJpsUeb8TGXys+rDOx7d3ZSQFKc3+nbYXNZfb4cmJUvyFjLMtOgjf6YavcQatA
	i40z8bKDCTvb4td9wNock4iW3iL+8E0shC3xJYys8oFnhotMqEjUMD9aQxGJcL6EuT5fpnHMfxc
	/GNmq2zHwV7FD49UMq0QD3KDoQ+rdfzyMY8HNp6INJLLncAihcc5g2bJ+dF7WDGlaJQX6zyRLNI
	hmbLkrTTPWAbuwoAXBOJMnnHU+7hEzqVpGpDZeCoZH1EDDrXagCIP5fG8LhaAcTePh1m+FJ7PDF
	owjWMquQ4jG7wJW4F/+Hxq44bkDuqhdro5gMvtUW937QNtVLmkk0lGI7ZcQSqkXjexxjvcMCnhH
	vFYzEukgaZS+zl4lbhiNt0oZgiyCeEnFPVO00rQ3ECtzWro=
X-Received: by 2002:a05:7301:6195:20b0:387:2c32:61eb with SMTP id 5a478bee46e88-38a726477e4mr1095243eec.26.1797503802328;
        Thu, 17 Dec 2026 02:36:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 27/30] python3-pyproject-api: Upgrade 1.14.0 -> 1.14.1
Date: Thu, 17 Dec 2026 02:36:07 -0800
Message-ID: <20261217103610.603544-28-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134593
Content-Type: text/plain; charset="utf-8"

Packaging-only release: the build backend is now
python_sbom_backend:hatchling and PYTHON_SBOM_DISABLE=1 builds without
python-sbom. No code changes.

Add python3-python-sbom-backend-native to DEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...pyproject-api_1.14.0.bb => python3-pyproject-api_1.14.1.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.14.0.bb => python3-pyproject-api_1.14.1.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb
rename to meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb
index 68503d7017..a17b53e223 100644
--- a/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://pyproject-api.readthedocs.io"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "0e7e323dcb69cb06550bc67345deb4ff4fab7f044919cf57d116bd56e5bc2102"
+SRC_URI[sha256sum] = "dead4b9c575bffaa898c932c29ab9dd5ca90941d2d4afd0f5e22603ac9091d77"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
@@ -14,6 +14,7 @@ inherit pypi python_hatchling
 DEPENDS += "\
     python3-hatch-fancy-pypi-readme-native \
     python3-hatch-vcs-native \
+    python3-python-sbom-backend-native \
     python3-python-sbom-native \
 "
 
