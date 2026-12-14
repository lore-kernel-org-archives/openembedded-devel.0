Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88562.1797289575429063806
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=YGcuYRae;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1048955e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289574; x=1797894374; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o52DBHmkprK7KXstBD9Eq2lvmfDdATDLoibQLzfFqh8=;
        b=YGcuYRaenmmP1xxQ7aLzbE88WF6g6qI/Rgjqgzp/FjqIV/EhiWdwRsPFv7SCJ6DVS9
         7L/JYpRDqtWb7S9AiHfT0BNWjXVlR+hORGrdf2vPS31SOtyDN0lUQtCf64tI2RA+jtWL
         rH8NjfjYRKBOfBgjseIUN5a6RSvOBi6AUDtss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289574; x=1797894374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=o52DBHmkprK7KXstBD9Eq2lvmfDdATDLoibQLzfFqh8=;
        b=hl2NOhd+MhBH5wjMqv2g5E8i67WuQ5irGTfTKfSPpOviGy9JNPLY0N0WO3bbgHChOj
         LAmQ6zZXWoE5nB/1agta85ZaLWq4Sk1G2qYmM5EmZiUquhgyuAzl5Cf2FDnqtHQokOuk
         ZGmrXXR2EE+8Nnhbgs3IvDOi+nbPQoD5dIfNZGtyqe0i/PM2LcIU7SbOip/X0aIjYO73
         omBngj8tK/eJVg81+88XQScmJCq/vxqAOnkZMrf5BaY/oeZRyli13N8BUKb5FrdCNSh9
         AUNOf9AfDHBJkH1uZgAIf5tCJ68O5F09ObyaelY1gtZLX2IG/0d70g0o8g4429sPFhti
         hWHg==
X-Gm-Message-State: APuU4Z/9QH/vKXH43H0fJPHuFiRMAy1v5uP8agf7Lv19vRErVA0rJ9tX
	GOzKSL/Yq0wraFqydVbE11S7rebuIxQl/soAEvIT8smn6kTlaYqWDrAdomnC50hnEJEMPJqm5Ol
	O2zTfYjk=
X-Gm-Gg: AZFdTZc3wVa2joJo774k4hoALWkTRT7nPZX2BEmtlvdSYCRKkjguJKbiF0s1oDqmeT4
	KaovNhVk9TOiGbFnS9CaAU2TzpFebhC8p64xoYd2fND2u8ZMsSLRW0IhdMWI1ckSn1ZPyPjN7IC
	GdcG6/8+1/CXLVT1+HE94TWLt8+1xn40xYFqLAI2NUQpgAQWQ66INvdIoHI4864+nEDOd5yIapZ
	wxtGwFm3Pw7akMuDT7gUtU2thQ7W4MIpHba+xt730k5kXaXi2fNXLuhV7lvQtwURAbIJvfrvRrs
	g0+pXYcgUxOoiBWS0V3k8LHlwY3S8hr1ymg4wJgWqiNkZKQJNphddjZ0V+lhoJPAxGN08XF1ijn
	rT5LrH6JUhEsoUmGN8ZExpwUkaZgnbSnJY1lcZMIDY0wH7oOsOafb9XQCpInD4SQZaRDmgEbwXV
	QDwen3TeWDMGXBWjfvsqciYWIYzE8fEh31CDOkzKiz2CqWTCWunxuewdERW+qlo3CkFv93Z6buj
	nttrGae+xzQnMtmMHQuuiipRObDJNyE/y3aQkbF12YycEZrSvRUMNR0ki3zy/SlRFqRGErsSGQ8
	CevFSyyLpUX24UJGzvldiP+ZxQu7gJUZg1lpOyEPYc43ONgo+A3Jwk0LguMwHgab2Km5rjfTXAa
	Vy2c=
X-Received: by 2002:a05:600c:a00d:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bd8c4ec638mr2061095e9.22.1797289573856;
        Mon, 14 Dec 2026 15:06:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:13 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 18/21] meta-python: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:37 +0000
Message-ID: <20261214230540.44986-18-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134452
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-python/recipes-core/images/meta-python-image-ptest-all.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-core/images/meta-python-image-ptest-all.bb b/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
index 56c392f036..525af30f7e 100644
--- a/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
+++ b/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-python.inc
 # Include the full set of ptests
 PTESTS_META_PYTHON = "${PTESTS_FAST_META_PYTHON} ${PTESTS_SLOW_META_PYTHON}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-python-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_PYTHON').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-python-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_PYTHON').split()])}"
