Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2324.1796366311439134473
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:38:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GAfkjOgK;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so1224755eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 22:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366311; x=1796971111; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFpZgThJy3vNHjqO0RqZkPzHrdKDQdv9iWNYThiC+Qw=;
        b=GAfkjOgKOYo9V08OLm7vH4wQqB/ExHmp54n8pIeGGB4d8NddjSfKUjChY0ler1ZLtg
         9g8NxTWC/fMi71ZELSDslXfUibbrqCjUAbw+tMGFdK9yr39KfF0J4zI3vsbi0btpVSl7
         nhi5+Ux864DHXV9fdyB6Jo0RraU3BVbenhAvUuwvbraV8cx8r5w/bEfc5R55nnB1ziDe
         4CFHDTuNVTUqoP1zwbdXSk0XMHWa2VTLS17SieHCTO01H2/oTW9iOss54rT2MQ7+fil/
         zWoRZ/hhhLmk1bgDCCeaNbBzB+WcP8PE6RL4kRZbgRSm9+vhcnxe48d4JLFrrKIJxiWs
         Y3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366311; x=1796971111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFpZgThJy3vNHjqO0RqZkPzHrdKDQdv9iWNYThiC+Qw=;
        b=tOeObG6jVB53YdtnuE5OAP5QPYjoFGeHmE45aK+NOMYoq1fP21AFYfnYhFkixiVYCX
         wSjReWOSfWy48igeONQvq1kpZG1pHq8gxmPsgm2hmxgOSQbCxaDav7BuZUgLRsCE3Fzz
         gp3QP9x10sJs+svBeFPX1l8L+ZoFkpb2Yg2+K0HvWKKn44hTBDuDajOA0Eyn7Spg9s6t
         yYBNGsT/kLX4uKZZhxiyeGXhzXnS8CJWlMMJd51H7taxNj59DHHPbfiBbHpTHFngssZ7
         O1LIyVTXnoRS4oRbnjOkTXFJYrbR/2AR4lUEXrS4Xijlyy7d4FhI8zL8H+55KENmTrjm
         NPjQ==
X-Gm-Message-State: APuU4Z9s2yBW0KfVVGiLzXWHUKJZKdTvWEFwXnCj0aKbm8muOIfZuOyA
	8dWp3niXEoF4uXTdIljy/3dlydD+tL057Fuu1qsYsI8NKndTzZTggt9uOcFDZLMR
X-Gm-Gg: AZFdTZd24WH6Qc2CnnFmcsXGPHlhwmgyHm804Qpwx1kZiwon/qF4jMIRVl+Mzhk2KTy
	3d0ezCa0J/kBHpjJ20W+KqKT1337I0FOSJIaa64t7VO+T/dZNkoFbDyVPOcR2aaIvZW6/OCFtvu
	IXlAB/fRMz018Q+A9j5JCUzNEkE2rKf9rFOfE2T6HknMMKzHp0gS1MnErI0MzFAe1Xu0zzyDGVF
	N1Eyjh7OBrPQ4ZaplGqjLmH7Kj1XqO7dfGSvrNPE8GszZkgLVnjHQodnNGNE9i0qahUBG3znj5Q
	h83VmYY56q0l7URsKklSPgppnNyR22xw4s+B0gSm2T2flAvA8CvI1aK2VFUiJ9Zh4Mf/dtEF4FK
	TAeX8K0/9KSK6Ehxd6OjBmdKnU/OjPD4ypkgTMAuV0gIkf3CYO73NAYp2OUz7XT6CP/aS1EccJ6
	JW7ZJtm0wyN4WeLBl3bSkUk9V8DN+2U0u5wZuVJsrzKLLNkgCTdkLGiEeuzlpXpcetZ17hJgrqs
	jXErvadtQjcGnFy6rUYA6BsM6KI9cNt+stR+vFcrVfstKQ61TkGDoohV1l2tnOAX1oUKJ9PBJxF
	0CqqqGM645RAIOd6h2451ACzNeUmBKsvDP49ym/m/ToMGkwlVGMsrE/hmz4fazXU3JPczqNDOJv
	BdXHDWPaJqjr7gE5VYTNtPF7UPqN9MM/+YGuHp0TbHii50AO+RRlZW76/+0b83SMkresmOp1Qmz
	N+hGSQdVSE+gUpJYsms1ZY3CJe978jko1bG9OsRNwKVbcxKgcwjtcdxDJl0xf6nOwM0yoHqcIs1
	t/rpic/UYrZUzK8fh2X1fQSDdRZU/pZMcRjpLPro8g25IOb9Mow3X8hSTyNofEGjKsw+qHPsUk3
	2FcJgQ==
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr1142265eec.16.1796366310774;
        Thu, 03 Dec 2026 22:38:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm6841805eec.18.2026.12.03.22.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/2] python3-wrapt: Add python3-pydoc and python3-netserver to the ptest dependencies
Date: Thu,  3 Dec 2026 22:38:27 -0800
Message-ID: <20261204063827.2452990-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063827.2452990-1-khem.raj@oss.qualcomm.com>
References: <20261204063827.2452990-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:38:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134009
Content-Type: text/plain; charset="utf-8"

tests/core/test_with_doc.py and test_with_signature.py import pydoc, so
pytest aborted at collection in the qemux86-64 musl ptest image:

  E   ModuleNotFoundError: Standard library module 'pydoc' was not found

and no test ran. test_post_import_hooks.py imports wsgiref (from
python3-netserver) in a thread and asserts that its import hook ran, so
it would fail next. The other standard library modules the tests import
are in python3-core or already installed (asyncio, debugger, image,
misc, pickle, unittest).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb b/meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb
index 6d1f2cf4c9..7be8e3efad 100644
--- a/meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb
+++ b/meta-python/recipes-devtools/python/python3-wrapt_2.5.2.bb
@@ -10,10 +10,12 @@ DEPENDS += "python3-wheel-native"
 
 SRC_URI[sha256sum] = "551cb49e88b3722faad780303833bc4fa70685fb1773270fb98b40d39d9fddbf"
 
-# python3-misc for 'this' module, python3-image for colorsys (test_deferred_patching)
+# python3-misc for 'this', python3-image for colorsys, python3-netserver for wsgiref, python3-pydoc for pydoc
 RDEPENDS:${PN}-ptest += " \
 	python3-image \
 	python3-misc \
+	python3-netserver \
+	python3-pydoc \
 "
 
 RDEPENDS:${PN}:append:class-target = " \
