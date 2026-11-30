Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28757.1796028511208971506
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=W3uVqS6v;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so16707134c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028511; x=1796633311; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2vZbsWhb/k8IIt8nx5SJ0b6rOdm2ZkBAphOUXGS+28=;
        b=W3uVqS6vo+LzejytrgoYtU+HsGvRElDWXbOnBftN7bBv/WxUQMbcUJdRsFk8T5L2IT
         vsPYkcWWRQwmf1qPEGpW2TfCl97a+7I3kLiizo/ajfBTgd9027o0WKXbotrUpcAdUTNQ
         bdS2FfZpGH9VO1nSQlvuPCjtgzaboEzEv6wI8DlmdrheOMEE2tsvMVqr2/6ESLMEoaWH
         cx9mnaILir2692GwWHEUqLOPqZsGLAfVSNXGyoHaBRVfUlCXlJ36wqasuKOJ6yOSMhVj
         omWgihyfen6YcZH9pcpsL7g92Db44Bs6auyQdRMJFAhX/lynFCHo1zU+KgIPcnHuEbju
         v3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028511; x=1796633311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2vZbsWhb/k8IIt8nx5SJ0b6rOdm2ZkBAphOUXGS+28=;
        b=PoPuZDSYnM0Lcu9ZWSpHczJR8ZjK0ls/8z+txpHJEPGrTKglb+csNBNF3yDTPRcG3b
         nUIW5FjDWu8q8Fp0qcYfA+bdb/QLKyXZBUIvkIeXccQN4O1m8cVdcaHeavZF3+Bu5bzF
         a9HNRY6w16xoeh3/xRGoV91iMb7BViRZlj3ZQYWIeWuCG6iLh1VtKWqEb1nx9e5RstLO
         ErFPAzzRbJ/hYz9QW1bjbe7bjEUE/v4NvNmap+2s1PMmxkdcJU7LLop2rq8pm2Zx2iLu
         dj8fIeeaoWNgYqFODqGiienFQTsbhI0dHYBaJLZ50FbmWayjyN3fgBL0uFPpbUBJwwjj
         7eRQ==
X-Gm-Message-State: APuU4Z/mDOf2PQxgjb9x05pVgH4FYmp37rfRDwFssNFiVcADLa+LmPvK
	+LP3lkv9I4EBYWgHp0wM4lGDuzkVAWsTSYsSPukAuE1RDCrrUqi/bNKwzEyQjPZr
X-Gm-Gg: AZFdTZekyk1z9ak+xY4X7+5do6xvTfrD6p2OhmqzK/b3RCO+DqJ7jnDf5Cg01cOM+EP
	zdGeX2ePZBo0C8aGxqQNMkEhL7B9evu9xZ1c4poyOapKTf8C4qUtM75XXxtLXsSVA6UdRXXCspU
	DQUVM+Cyp+oi1F4HjWIiiASrDyxrW/qu/BHUJU0LvPkHicsz9L4ZBRK/XrQPyn8XPUZrYJijvtV
	3gcG1c+L1ydJzzVO9r4BgqN9J9Fv5+I3Uy8+67a9Z+cUYv58oH4+HI34GNpz0XgwYFh02BmU/7y
	/j44XkuzbJp7upKGOROBCqcYqXgU/dqrShgVU14/On70dOLgS4U+M5YJiFKUe6+suK/6etZ7vAV
	6v/UD1vMygu++K6HRtvl1CVtrph2Y+AddmA5VU0HtYoRQmDkJguh7jpMW0IwNVsAsyQxmnDlKVV
	9IDMawMdPaHDnfPIBhDlizJ+3RiNnCjBYfDeYbr2Go0BsvGZxLV7G7DDKOGZHzyX4kocsCNYLP5
	UhgZw9BPg1LVsuDXv9op7xwoCLP2Vmlnxr96tdBkxVMSfG/jqQa8wYgG5DTcXyFUwrXcnNFZ3Oa
	W29gFW1l7Wk3XH+zkc34i3PW1BeyeawtrIZqaeQEaemXKCKtZLdjQaQqGtJIYcHRljtJYyBg/Sc
	MLGm3TpaFpr1L6mHRGIWnZ/Dx2r/Jl4BPlHWJfVenGV84zwv6hSw86sJQRf6j54QD9mAf29nQ9L
	QWmJMvzLwAuRwjjAJwAFv/0Ke+lelCYIFToVfZ+sU7a24YkXE8L6uOg7YN4ThE+kuCTNKj/zDLV
	cxu4lqA9qa+PpSr4bU3lLW1GdJGnlAhH5c/4Y/BoqVu+ScSbN0ejMET9wB2tchYq0wP/TrcWFqj
	bbhU2mIzyWru68LTh3LY8gkIgQ==
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-3865adbb1d2mr25463700eec.22.1796028510487;
        Mon, 30 Nov 2026 00:48:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/22] python3-pikepdf: upgrade 10.18.2 -> 10.18.3
Date: Mon, 30 Nov 2026 00:48:03 -0800
Message-ID: <20261130084821.1501209-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133514
Content-Type: text/plain; charset="utf-8"

pikepdf.pdfa.check predicts the right stream filters with qpdf newer
than 12.4.2, which keeps the compressed data of streams whose /Filter is
[/FlateDecode] instead of recompressing them.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.18.2.bb =3D> python3-pikepdf_10.18.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.2.bb =3D=
> python3-pikepdf_10.18.3.bb} (96%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.2.bb=
 b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb
similarity index 96%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.18.2.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb
index b0b5fa8e5f..0b83253956 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.2.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE =3D "https://github.com/pikepdf/pikepdf"
 LICENSE =3D "MPL-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3D9741c346eef56131163e13b9db1=
241b3"
=20
-SRC_URI[sha256sum] =3D "b32ee8b0ffe606059dbf3386ebe1dae6e2601098277e22e8c7=
5c2ee982436b43"
+SRC_URI[sha256sum] =3D "c62ffdbbbfe8739272fe1158e9f13c403acb53e468425a479f=
c925781c11f63a"
=20
 SRC_URI +=3D "file://0001-pyproject.toml-Do-not-strip.patch"
=20
