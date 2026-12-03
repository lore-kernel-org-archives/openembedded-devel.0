Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11858.1796296665014085269
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hSlEwVSa;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2978902a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296664; x=1796901464; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayxXvtNmdZ1+9RsJGGOKDV689gLXmNXaGB7RNokJxqE=;
        b=hSlEwVSaCxqikBygKvBvBWMjxzgKyeLIEmYhvMT3RWvvcVF2r9DPtpc3wCqSd3MbiS
         46p/5ANi5VY9tJF1g1aOJ2yloLyLiQwy2cgIChjoazdwrto6vxZFW3kbYdQeIq8rIpoW
         FwJRvFjlfTBDtbKxRYdi+2htD4kb33aeem4JJKgTgGVTXa35Mwiblu68zzbNa6UiGALa
         NcZ0Cc9CWWUkyXQe/+Wnxuy8lFWe9fmTJgMjki9n1VF6qLeKsBMi37bfM6cmt5vyfCwn
         OGnj/z7QkyJgc2U8p0TbibxVEN55GEikhpw4xBikFFLOVy0/M/hmr28TyE6RpYE1YkN/
         iVYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296664; x=1796901464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ayxXvtNmdZ1+9RsJGGOKDV689gLXmNXaGB7RNokJxqE=;
        b=IgDWpB/8YSr9ji1EPcas5RNabuzSQ5H9LEQhvkbpGCy5cWKgNL+JDQ+ADgGa8wH7CS
         cMrQOOaRI4WwEMqefuZ3fZAZk5JBn+HUQeJgyXEaya2CG/lWH1sx7UY3peefTXVi2oZA
         thPd+RaguzPCEIrg6Pygy9RjOhEtgMzFLv+I19W2owq69rGx8y8N6OriO2P4rkc/gdsw
         x8qx5jJfqj+SvR5C12MaBlVkr2gQA58PFn0rWM31T05q3/VHMbQg0xlTBRSGC00t7+tY
         ucFdhTdWnosS3mFx3Lk4SriRuPtETrqx1M29tFTTDs8ypVKYBgn6W5esrh+ioesntcq+
         1HbQ==
X-Gm-Message-State: APuU4Z/50676fIMlZIqdJaRb7X3NLB6uM5SfPx3BvPW8jDfwO9rWMFS+
	3WLW8r/YzejSTwTUbpltzf4Lhc4cSN2MshBiUc58Ogo1NAsIywLe3VyYTJM9dA==
X-Gm-Gg: AZFdTZdRseYuNxy7JpRP7gqp7jVt5H4tu8Io0pxZbh1EWOThsmjluPqTx8zh90ydzjb
	vriDIBqpclHETkbAMmGWFFzomXoO+GaWH5x2VLOEIq7SpJXRWKF0TRX7EKeLsd/nk+eJzefc+8p
	1vHG6pkh3GVFIi/Eyo2lJU032dbrT3oGxGJ2WegdtfIQ1hJNYIyqcPUvL9oC7jMd7Lsrldlb4VR
	uCfcOJEYjLNvA3VpKpkZ6PfQXte7lOTsciCCVEK4vwdUNsIVzakX1oeVIuroNIiDk69NhDzufGQ
	Zcv+Zg+9otKdCMwh9P/VRLlYUHh5NY+kKdQetov7ozej0J+lbFQfk+0H6WGlagwoC0BecFYVpte
	jA1Il0KrXQ6FxN9PwjZi1tVII5lvacRtvau03q/GAmFMBIIIxEjhWhCs0HUnzJ1zVFDR3t0Zdfc
	zdNlHsxVqHKCWJCfxYvGmSzEQ+pzBea18dz8m/NdWMYUJJ87hlqX+ERMnlM3sZKwU2P+e495ewe
	FETv+iB+2U/vlx/e3Sa9PKClNuU5GDvBtnhJfdE9ggjFsej5/uxK1Xk5RcJ+wblF4II3RN6xeHb
	uNoeyroB1xhhFvPh42ukDqcWcETdfaFf89EL6sxJWU5ah3EbeF0YDmjfdfdZNNqvnI9o3Vg5gqs
	T2DzGsBStYw5SaKRKSxyf8VsIc7vEhpnzfNgT+0zjK8Q=
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b41c8fe1edmr42155612a91.18.1796296664398;
        Thu, 03 Dec 2026 03:17:44 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:44 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 64/95] python3-texttable: upgrade 1.7.3 -> 1.7.4
Date: Fri,  4 Dec 2026 00:13:35 +1300
Message-ID: <20261203111406.4182597-64-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133954
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Fall back to text for NaN, infinity and very large integers in numeric
columns.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 86ee9f0f463b15d789696098ffad4873045c8a79)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-texttable_1.7.3.bb => python3-texttable_1.7.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.3.bb => python3-texttable_1.7.4.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
index b892ca6876..9de4bccd35 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.4.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "ff99aa7562c6cbcd0982cb6fae9145126b19878182496cdc46b8d6816721c5da"
+SRC_URI[sha256sum] = "b5191c88819aa3a6ef1ffdc22cf80cec773692aee9368a8f44f3471902cab9a0"
 
 BBCLASSEXTEND = "native nativesdk"
