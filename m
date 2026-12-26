Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39014.1798270098741563916
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CNDlRMqJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso6449599eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270098; x=1798874898; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xX3fupE8YeI/VTclC66hUdX/6NsjcslaJhcTyqmqFgU=;
        b=CNDlRMqJpbNiJSHjc3eUBQwV/4sX1EbUsC0DfBPJ6wPgaMAtaT4xeni8VEv0FN7o4j
         j1ZGyHrJWPB7t1URRafDvurMuTSKibt27KaNhdOSI89kGmCJOmRgelQEoPQbC2bVGrw4
         Mso/zyts95CvFJDLk4fp+Jb3Xp4srXaxTUkb0G1oXu+oyFuUfxWCSiW5mx3Wwyf38i5D
         b1LpjsuePptIVP4xLgq6CFZP2e2Qn/Wd7AigdgiH9EjuYnMjC+kANizCuwwwAtmliAOV
         jx8g39D7lUtIVh9yygTSdvU8ObWqYUrz33ln/esCWNGVUXjbGQy61/lh4X1ip72QKIio
         Mghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270098; x=1798874898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xX3fupE8YeI/VTclC66hUdX/6NsjcslaJhcTyqmqFgU=;
        b=QFCj0XCFhv9LN5RNQp+RRWPbshV5bvRviE+a9vvlcuHp6dHfO1GHiojp3WsKMfH9YV
         Un10JZx056IrB1b76iox19geRXdDxpDFaB5DwEA3jSwO/7hz7ZmXBYREjzmU4jQmqQF+
         L511CYwn2Z9a8+QupzE7ta3kWntMy6AxG7jkGtzZNT5JMs7UWIDJfACn0hsRizqpR3RL
         kAHlEf8xRhD3O3WpeuA6k5NAo4hwSyU+kvBAO/k9RHnPjByQ+53rO10qjYTgOZfgjiML
         zakviL3Tl7FxrEIM73bQoVg5AcI9tJp0MiiskssPNEho7swKCunZOiBAGW49M+mnePCn
         b4GQ==
X-Gm-Message-State: AB4q+uFAlz4zmUQvBecmn3o3nBOdcqgivnzGqvVOqnw+aUnB/9FWi5Wx
	tHWOr1YXks9VYYguKVxHrhG6buWVk1LY1Oem58WitxO2NitNwzxggIB39TlockAaGdc=
X-Gm-Gg: AZFdTZeeScuaGkfw4K4svq6bWJIWYRpQvoGGoQAdKNoWg5ZlmwWCEtwuklULSq4dFzH
	8ufGOztluco2Lbm6E8AkKHG2hgrrrxNZkDTtWK3IcYeBO+ABImORVy+kMZTKfx7qGZyC5GHCVgw
	Vzux5OdjN6BLeAzo0sCPuDSk5iVlwuUDlbHbkZPpBF+7GBeyDMU78NdHORy3XVnMM3pBIUMYVNm
	ofgHOVJqYP6ueyVCyCHc0OVM94pE2UGCcYWpQm3yHAwUb1CwYId1R5bGzEzR5HHuu3z5rJdyVnQ
	FWu7K3ve6idwusVIfrCxmWvNli600gZhd8BMkcu9HKfV53gPgti/V3xZgd3ONXgDKWUMuvt6NID
	Zf1fRhORNafvvEx1v3gO1zDhy/WSJfCikf7uxH3C74v37uhnAyzNPcT5YuNjYvltppobOwKiHuJ
	zxUkLQw2TbKYPjQKvftvD9JPGr4IoR+ydFAVrENc5RhfU3OktYmN+4YoBiRvCndhpH5VqKT10kS
	BBh9Wa37kFtUdim5G+c3qKaH+9WXN4uj+S97cV3Ej8egICs3q3aZaOgKh0Dh6vIw8NGjVVsZNuO
	YcmFkMXWQdDhTQLl3YKvgPTAd6ooxP1R8J2sKArJLiZR2DXNom/fJsgkGIreXB/ei3uj7PE5OJe
	THFM/+D53hAvJzKMpgR2n69GGJ3MD6QCruzna7Gm63JGjvKgla3hYA0xZUR6XL1OAFAhwJ8kapl
	AUS5Bg/+ysh3vANott2CwZa9EV3mv1/B5tVcNCH2lH7ImU8qXbp3NFhmOMm5hn0apevAVBnWZaS
	UtwIxelOdqyavKq57vribMlaJxTXL6wx9ZxMyG68EY6x95IG/O4obr2OxWhcoCSDqpazygaLP4/
	4jnkyn1g8K5/W/gtpKywcvl+tg==
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr21565232eec.4.1798270098047;
        Fri, 25 Dec 2026 23:28:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 17/22] python3-pytest-httpserver: Add missing ptest dependency
Date: Fri, 25 Dec 2026 23:27:54 -0800
Message-ID: <20261226072759.648047-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135074
Content-Type: text/plain; charset="utf-8"

The tests import multiprocessing.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-pytest-httpserver_1.2.1.bb   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-httpserver_1.2.1.bb b/meta-python/recipes-devtools/python/python3-pytest-httpserver_1.2.1.bb
index 5903bcec31..0c0d4045b5 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-httpserver_1.2.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-httpserver_1.2.1.bb
@@ -10,6 +10,7 @@ inherit pypi python_poetry_core ptest-python-pytest
 
 RDEPENDS:${PN}-ptest += " \
         python3-requests \
+        python3-multiprocessing \
 "
 
 RDEPENDS:${PN} += " \
