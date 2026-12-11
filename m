Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7034.1796974412364861003
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=weFErlzT;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so1490585c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974412; x=1797579212; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKl/nsi99b+WUHTZHM4nUcl05SKvuJSA3tuR30CxRNE=;
        b=weFErlzTvrcVoRkwRj49AX7wSkpoe+m6/qqT21XP4QnYi0+dhrVRmXaeHdV4ceYyI5
         gga1k3uTKv7HKDn2gbPny9uHZ2CqiOGFqNwp2lK3IQpd/A/mEdHXLS99Q+NxlwNdXQv2
         ThTrfFSlBtsSyGD+LJn0YpDDySnAiJT2aJ4VKrJZOggXc+JFgKhJEXuIWAV6M80jlygv
         aye9IZSKGWNk24uv3zQCYKxEL4EHtVSy5YnbxCX7tZkiBWiyBts4EMVGKI1hg2eAskjg
         D9YoPLjKZqKJ+szC27BP2a9d5uJJ3aGhM4P9smT4peQSIfYwBveJRhjmrs3Vzy1Zr+V7
         uV1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974412; x=1797579212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKl/nsi99b+WUHTZHM4nUcl05SKvuJSA3tuR30CxRNE=;
        b=Ae7aGQHgtnaOZ1bSWQWliR37e5AGsQMso1fswwXulSA86XAPFN3SIMf5p1FQ1uIFrs
         yZX+nGsH+ud0k3KSLP8CoI2kJZgVR1arXTa2rJp3dBNd77ocYc8uLsmFyXVBSjBvbbSY
         xdt9ZkrKKFsYJmTUqWSdCIJQqgE/BzsH0bvcQ2ofvLj+oahTuqCgKQuY2gdnLuoLxc3j
         UWcM1bgvGxKwF8mbROEgZpYZ/b6lxpFY6HVLAhfAWeg25l5AX2TFA1dLn+U1ra/Um3hh
         sbhdjn7TTmhivGurOhIWjaJ++hjYDpLcGrt4XrqQkk7GyNu7oMnmHuXmWR3vZZul0J4P
         1ssA==
X-Gm-Message-State: AB4q+uG9yQiz3simYaAUENzZtG25gZA5g8/xslZbdcwIVErCtrN5vGK8
	DI7iPt/UTTnPQvt0i/xWGxA7UFchLQntUT6QmBbcL3h+ecT18BzQp9Yd2ZgZfRjZn6Jl4g==
X-Gm-Gg: AZFdTZfsV3RWdLRWcoSPLQN7CE6w9B7HJsz+ZWWmbRD9Ie7pSffljtadcYWdCGxwP4D
	+ZSFNytpdAgn5lESNiIBn3jFCop0tcVDhrf8mN+tPil1lz1ezwCilVx5wbnnu0J4zLkOapR060Q
	Ya6PSuiQ/KFCTMNWQCCbBJ8QsKbPunsCLwjUwnYpmk1Cnuga77i+1KndA/xEfZJY6QWq5ls6JXg
	GdKWAQgusQSiu0vkqIjNQCPS0nQEpb7K9onZP4BLG0/PlA4AxF0qvNgFDDI/mDmV9xiGR03mBEE
	cmECQekTJSFsvfSx2aaxjThEhbUSzP3GrugR8+P0biBir65Hkhi3BftSe06n0YX6ZIQaSY8ZB0y
	UzjHb1SwRlpMoo8PDPjSMzC56qfueYav44wEki8LYsK9VMAA/G0AnsuFdi7D2euWcBQwYGj1WPT
	3ZQyjOjKJKHXvfAguaz32rZW2qgHG02JayvvzLHrsIJIqrX6y8PoE9DBBzCFiDXD/HVkRbFnaFS
	QvCOsxpR7mgANEzfhMUNQJHpKtSjywr/8TCwosEKhwKJKH2nI2Cpo7g5yDNLsqsEaXxA8xt7x17
	WLMcCNBlXhxo4L7CP+9TZmfMkR0hctrJcx8iDoU058W91UUEu7mC0RLXxOlnolISkwokWHnEwYY
	gJB6Ve22izEh7mZ5V26zNEQO+k9q3310Z5YI/Gbapzx+sDEyIbBtELCporqYRP3cq9BjySgPwn9
	3mOBEsM5qPyBy6Eb/+HyD+J3k2uR2XR2kRLG5MaxlN/q8eMHlRrV3EjblufVJ+AbszPiC1PcHng
	e4bOjHBcHZCoj4WFpvpEcC3jB0ahPb1MoZeRnYthXZssRpEJE+OgcyBqGZTyg5VzaDSC81wCBRy
	K1u7JExJZhqPFvn4jewn5XGurA==
X-Received: by 2002:a05:7300:1802:b0:387:4b50:f109 with SMTP id 5a478bee46e88-389e35e3713mr2015233eec.18.1796974411497;
        Thu, 10 Dec 2026 23:33:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/5] wtmpdb: Upgrade 0.80.0 -> 0.81.0
Date: Thu, 10 Dec 2026 23:33:24 -0800
Message-ID: <20261211073327.2956022-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
References: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134325
Content-Type: text/plain; charset="utf-8"

- pam_wtmpdb: always try varlink first

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../wtmpdb/{wtmpdb_0.80.0.bb => wtmpdb_0.81.0.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/wtmpdb/{wtmpdb_0.80.0.bb => wtmpdb_0.81.0.bb} (97%)

diff --git a/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb b/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.81.0.bb
similarity index 97%
rename from meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb
rename to meta-oe/recipes-extended/wtmpdb/wtmpdb_0.81.0.bb
index 7169b1eb95..013923e32f 100644
--- a/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb
+++ b/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.81.0.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=020090a00b69dd2af9ab82eb0003ea2c"
 SECTION = "libs"
 
-SRCREV = "33fe03bad30243f588f588416e81acea9ca669db"
+SRCREV = "2f89826a697814cb3349755e2d1adcd6cfe1d223"
 
 SRC_URI = "git://github.com/thkukuk/wtmpdb.git;branch=main;protocol=https;tag=v${PV} \
            file://0001-pam_wtmpdb-Drop-pam_sm_chauthtok-from-the-version-sc.patch \
