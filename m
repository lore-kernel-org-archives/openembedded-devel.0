Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32499.1797073479945331865
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TNZiUsJu;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so2158360c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073479; x=1797678279; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrnt1mTyBuGHBdIg1Wlm8eDgQowxy1vIeYQmq9T8DpM=;
        b=TNZiUsJuKEKURJrlduFgyccpU3RJNX1Z27I98PJsguaHiq+zIIqiiqj9QZ7DLpeuNE
         9HDpR0MOdcX3zfHW/MQusHSzeU7b/r9LYHlYP1YLjE4EkfSWC3sexWjYzHIdUpTFB7G9
         gFmeqDcsqAHyQzQrPwdPkPOcJJHctlEdKEInCgHaEk3G3jH8Nmc6yzQdOSASnE51RIl/
         XILexGsCjXhw3qxvVMggd6N6GznNCIYnBN2bmupCJQowJRDazssqXq2gTQ+63U8J/rj8
         Pf5zKsjILmGWGUoYBTcAhv6/DWz/kP3WhHsaJ1EupSJt6x5sOBmw+XXGHYsyuKDsieF5
         QBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073479; x=1797678279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrnt1mTyBuGHBdIg1Wlm8eDgQowxy1vIeYQmq9T8DpM=;
        b=PlpDAYDXTbBcegYlq7CPaoOABzVlLO2NkkxThrsBdUrgB+mk8keX9Kh8x+IB3Erni8
         k9XHVCdihWP5HZEuj1CTOtR6hN37O6qNt+Zbgk1BuooHjheIUzZr8xwXJSHkPblHM+2H
         PCiDtVUJjMo/kWcqMFteYDXo9zHJG0mjFo9D1SFLl7p53kv/wuseVGRfIRrY4ygGsdUC
         7pGmkvzQCVrAcltPAPXax0kF0+6Lz2j0f6kw5As7YHVxh8F4SGmgYe5laVd9RBYjaFOm
         mgi3FCAue//shEMPQQG+WEVbqIdAszcOvtcOoMR55xPWvhlygKx44whkbEXUShBFcJ2L
         dl2Q==
X-Gm-Message-State: AB4q+uHmG2qMcqlOTxqf3vcI08vbDi46R0c11JtEZPX/V9/QOy3XZA6b
	3fULDVybZ+7scrybttUam0clZRZT98BOSDr9uYbECpTbFmh8pCv3ePO9ObmvVbFuGrg=
X-Gm-Gg: AZFdTZcHbsZRBw1Bc4xtM4QMsjvVDm72YDqD4oBs2OjdG158OfqUn4PXQpajoEeco4Q
	EGS7UrCed50x55c9bw8VA+c+tY1cAA44klsM3n3yb+aFTZYuF3nlP2QnPqhO/KDal4E4lNNM4Ob
	kOvmbgrKafKvJNynskC7ipryTNQUAVj42BnlKnkdBjLVDbDlFi7GJZmulZUb8QsRSVPTnj4/3at
	+/wAvAm7IUzu3VngoGL0FzNd4or9sJAMLSS85tTkd4Olbr+fSgzK+jRBNok34ZLtSyMReObVMCa
	5O7hGXmJvYuCL+FbA6AFD+sY+pRhk+7dZo9oFjNJa4nInkhsYGpWHtGlyRF1lksUQG/zKJRbIzb
	2GUOo8/Dqk8VHUMnN+cs3nL5CabnldKiLzeJsUfCFiuAgOScSoF69Ku8RZanyugmgGJJSqQ/41y
	ekt3yZKpjZG1IqqFvH6uitax1HdOC1Lvq+ovuTiHsp8K/bDEw6gxnVaDwGSn6QemZ39S/1MsNQH
	DogiDe57mSvR0f2dBNE0AFwW2tu4jV16bDNnRqDu/AbA/qcJQGJnWNZ/vwgHL5bsT60H5ty+/8D
	WK7sfwXUTKKbCiVs0s28vW5oUWPKGMVqV02oXsDJYj8xpkTryrXd9qLpbkYfTUHplMXJ0fy4vs8
	qE7DckdXvBP0WbphW9rpBOmPVjuh1S99Mp/V4Q21KulBZj28x6WIsgxAwKRdrQSnc5QGa3wH+C3
	ga9a2fmbX3jI4GQObB9un+Z7PP2ksyeHAiFJeeD0LntRcanu4K25KWK2+DkxIj9/wQRuecEyBLa
	XIYac9SXPDnsel19Hzj6SUzOVOXC7RnzQjaX8gdjSCcTFkNuJjQ1iWq/xr5uoKdaFxAndfsGDr6
	Hu3cS9Ao7wsp5mubI50GVIf+uQ==
X-Received: by 2002:a05:7300:2d09:b0:36f:202c:48 with SMTP id 5a478bee46e88-389f63a9855mr1779779eec.14.1797073479234;
        Sat, 12 Dec 2026 03:04:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/16] python3-google-auth: Upgrade 2.63.4 -> 2.63.5
Date: Sat, 12 Dec 2026 03:04:22 -0800
Message-ID: <20261212110431.3650968-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134372
Content-Type: text/plain; charset="utf-8"

- add startup polling for Cloud Run SPIFFE mTLS certificates

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-google-auth_2.63.4.bb => python3-google-auth_2.63.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.4.bb => python3-google-auth_2.63.5.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb
index ba594134f9..a0de2e80b3 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.63.5.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "4433d2eeadee8c4bb5b5f5bdb3f22ee73ce6f8f27f9befd9519732c49a54cc1d"
+SRC_URI[sha256sum] = "bfe8f0e09f8e58e8e4c84cb05852a6ec7cfc41f843700b5ff79f3fd77e06914f"
 
 RDEPENDS:${PN}-ptest += " \
         python3-aioresponses \
