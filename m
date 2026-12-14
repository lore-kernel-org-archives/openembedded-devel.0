Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70274.1797233329204412486
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=onmK6vBF;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so4695006eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233329; x=1797838129; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBg3mKh+fsPsGQDZhV0sBJC8ju9a/GNYfstET3P5qXc=;
        b=onmK6vBFXNVgj7Y4UJ71Q7S7aqArUnXLkStdHjf9SRZre8EqOMiXsCIBwF6FhArkxo
         JAptDrPz4B1FIDEpuSKLy8IQA1TiVT5iwbFqhh10ANPKWE080Fv9FPYNyEdktHHnySGS
         ax2YKvQbnP14LmjZ+I8FvdoLKhDo7f5wCt51GAnWlkgmI5oOerYwOPvkYl+KDA4iAzvY
         1PXmZkkWyFQfMUI3CwAO4qY/pjwVScXRGB3Qat8/tqqDknj3j6RxLMpcpZaG7sZLVEnq
         vwy7jT8GzGj/8JILRvfj7C79I2H07tg19vhNBUM5cPCOHldlg+3rPfs5fwnOGNcUUh74
         mxJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233329; x=1797838129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBg3mKh+fsPsGQDZhV0sBJC8ju9a/GNYfstET3P5qXc=;
        b=eWqZ7j+DNz/uOuyRicc56ag70v7lhUFW3J8L5srXbiVsjUvSishV6QFbzBKcScVYs0
         PAeLyS6XEjxY+sEs/EAqqbA7Q29NQSj618xTj9t7PfiOJQ4FJslTXcjzLJiN0wbE22hQ
         xt4j2fnIbIMvr29RO+R9taalMrVfEoAbhlhOR833FnH9eBy4GzgTRWdYxCNAUsbr+PvE
         Bv3PsAvg6bDzK90wIc6I/Ee2N4eS1T5mzCZIZF/Q4gazmvf/aAtj/sFz2qZTKZ7eNIIr
         gIUwdxc3buoHyewK7HUMoW64phml1IDxG94CScwoQGV3pdU5CvrF3em1Q9XurUqzIuxY
         KtfA==
X-Gm-Message-State: AB4q+uEz+bVTi4GYxcwuJyamYmrWTnPX1iORT29wMf+LaghShFSsrNbE
	CNMCw2W/qDob3+gbxWuUR6zni29Ov94k12zqJ1++n48lSAkqMhC1ZAWg725H013L2e2KCuCv
X-Gm-Gg: AZFdTZeI3GBmk+E1G5fQ+t3Ysx+cWt1WU1NLyWTXw4jsqhswu5DP4ClkefkuNpy6g7p
	0PY80dN1uN7WfR+DmLJnSKwsk3xPM5IvHPj5XHFXBbxheoiq5K+sRMpoeWcM3mN6Eny+4ePirvy
	sn8cHiAzPviOu9XaQSRn7FeOcSE8nhrssfu6/oCTLeIronD87RSMS3Zswx/xBRbQwejUGsBsa3g
	Falf8UxxeyYP0umJMZb2Qw7a7DDedEAniKjG09dBhmNNX2VvKA+ixkOkT1cXc43OmuadpCV6lPz
	/e074A4Rm/M53Bk5w098g+YpTpo0YYM8KVARPvLoMlGypcRXYkZPpdJo3OME1r8gcTf0kS2zq8n
	PKjrFGW9S/k5YtD4zQYaEAqhZQK/rMwbuyu80WIRJazeGmkKDQXO5yFHhsOb2e/GzSthY+lvDxf
	8HdBAFDkp4mY+cGVeL1M8/Y7zO8rBV39qdaHtfdk5pf0Y8YxxrlVBZVbPVy+iG4ORJw4zoswFTx
	12ZuzqMQXoDGND/Gq49rOgp6e3CnwYuq7hA0u4zpMGR9tjT4M/VNjgd1aF7z+L1JSykbLePnih0
	60oF78RMsJ95o/J1g0ztHuHP4t0RJYd98yBT0TegITF5DLcqHWtMBrBq/fTpkaNnEVmP5Iyrmji
	ekL7ufUWsBRVe/ZpHpAAIELKHC+rbzXNKbG9e8XIClVqezuhmDADEnFp7pbJ2DZ0FNwiDRdSUF2
	OLAnO20p1ZODwOYYDaQ1k3+dzyAcFs1zhdLMbu5I4zN8m+dsUMcCNCYCQ5M5k5Z8rPUv+5lywhR
	yx9ABuHV+Cf5S7RCBrzv2Se/YuISbZFFaAvv3Uy81jxD7jr1AWJH85XoiT2O32db5KN/HGpbDso
	WaIK65tHCcd+JRqSQmcvywzQQg==
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr7348702eec.15.1797233328619;
        Sun, 13 Dec 2026 23:28:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/10] python3-xlsxwriter: Upgrade 3.3.5 -> 3.3.6
Date: Sun, 13 Dec 2026 23:28:37 -0800
Message-ID: <20261214072837.1844204-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134426
Content-Type: text/plain; charset="utf-8"

autofit() works in constant_memory mode, support for newer Excel
functions such as REGEXTEST(), REGEXEXTRACT(), GROUPBY() and
TRIMRANGE(), and trim range references like A1:.A10.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-xlsxwriter_3.3.5.bb => python3-xlsxwriter_3.3.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.5.bb => python3-xlsxwriter_3.3.6.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb
rename to meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb
index bb51be2780..f1b8d615f1 100644
--- a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb
+++ b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb
@@ -15,6 +15,6 @@ RDEPENDS:${PN} += " \
 	python3-io \
 "
 
-SRC_URI[sha256sum] = "428f41ab403564b0c4572112aa1f6ff92bbe2a4a75eb2f18e4e631b8d3645808"
+SRC_URI[sha256sum] = "eca2c42e07de1b00a7c32154661c7b52b198cb0efa37774e3d2c4b5d79125593"
 
 BBCLASSEXTEND = "native nativesdk"
