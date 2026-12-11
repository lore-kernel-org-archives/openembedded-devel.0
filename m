Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7041.1796974418165125840
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mVpoNwzZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso1109387eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974417; x=1797579217; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIde0Xgbh3PbDE1GuuTStLKhLbIO2mMKzRlukzgtIpU=;
        b=mVpoNwzZ7/r/OXO3qfb6xx02NPLk1dGL5XjOvideu8RXYyCkcyxlUbT+V7+/VqC58m
         p4eVjFmt8/qFhdZEZqsx1RY33cmNOWQTQtRS0UvH/ttQjZhqqN43T/VDbfahRQ9r8c7H
         2q4NW2x+YgTaNc4eBvyLWcaIGtzgHBIDHoN1AeNdiBYjHytlGk1gc0t/lEKrlnd8ZBJM
         OHVKwWzR0T+8OR8lDTmk8JneLSgh99mOZF6OCEhNPoOSeraqG+vc4W+7lW6JDD5HchAn
         SOvlkjWCrCUwRAFdmWEuu+8/6JpR3IRkHGEsKqED6PIgI7yOH5oevXsG08RFFkaBhcR7
         iqAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974417; x=1797579217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OIde0Xgbh3PbDE1GuuTStLKhLbIO2mMKzRlukzgtIpU=;
        b=a77PaPk/rlH+uRBlmtLG7Ezk+gBZjKvsxxCo/gy7bt6jm3B9Z4QoIfY8XN7FqZXiGj
         jx0a6eM3qjAmW4IU3OKxvBrm5p9qdj4RJKzNCDzRvzRWjdZfmtQ882D9nqT/dW6h/0sx
         LbVrXqiqVW56hkusOx49gsHLK41sP3tdkNys8Lt96zwQk+96FejyUqia5rXvB6yO4LBY
         xlwWOoMLzUfFP3zP4bjvEVXSpT0kjUDZ/QOCkm0z3fdTX2kqeSkzW/PbOnOtkOZDv/Ca
         K1tebRrEd9Y+Qx4z41XQHQdVW0jNu7lW4MisxQ3fGPZW9/wrDOyAvrzAJmjrolF8DpV2
         DQvw==
X-Gm-Message-State: AB4q+uEw9+gXW2BtsrO2wD7kMHFhbkNok8YmT+laaXiOTwxg+SlhzhSG
	2j838pFZX+4hk0ftopWPUjJr9HY6S5s5mUaWuXFklw9R8Qnq59vo8ux18el138SptYDBpQ==
X-Gm-Gg: AZFdTZdJkE+Di9GW9ArN23kmhY0Y0gZojqDS2LRIwL/h74VkDX/0g/m2a1sl65bUx87
	pT6ILGXW9VPyyq/fEpI1+iWOz7COZMR8oYImubrS6xYDM58sqaqIPbdzbxl2CdcTRB+x3GGo+hu
	HeUiOiNfYGE/CRPg4lBpChYUjvPGH+YN1mwT41TCbj7NCVt41tbYfFJlwGlMH24ZdnxpOHeefAD
	kMsjEB7tYtB1/MZHgqDn1qKg8Uz2zE0Q7r+LDywXX/m8ojBVEjjew70SpUJmhs3qGeMS2U4QlJd
	7+sebxAHadMNBHFSFLrZNXDJFdpn4JRY3VHETWYOEfa694MME8elG92Rs6Vftl7S5aM5xVmOYYJ
	EyDiww2377DKoVtpHGTwXecBIFNRqpNWQijzWQ4ViXBuPDNNsivdgP7HOM7JrdH2Jvo1+3NuFHP
	8Zn/8gysfEbuXNOcv1J5HjAKS5NsONJmglgHy9IAEHCzJrbhKklIqXdfZg9VbGcTsjcKF3AQAs9
	NKAtTWQOwRqYvfiGk8ixR3xhXDejJLzpiPY9HSwNvOY6vdMo4svgVdHrH2QIxLeaw3PipnfzeDR
	S25cfMzz93hqIJJXDyVzHZtNx4MXpzJC/RwdbcQSAoAZQ/t+5SM8mzBQSTahQVWu4VYNI66lXtD
	MGYHYygRZpQUAAozowb38HuhTzMFMJOEppmHgExGaDHzC0E/0PMw39uy66oSdXsjODB0MT+bmQA
	CKNMLVD85aAThprCdB1WoQtTBvUFMKZVe7hkF+9qRWBqN6rVSgoZoyTNpfcwR8ZLxo4Zo09dw8d
	3DsrYwVOna8h6W3o1ZPfLvCQFAxl/mSMzYRYRRFEIRzI6Sa288uAewYgaLgkA7PBVH+mVWV9cln
	r1/SsCBAkeQrOurv2ZF5BRbP/g==
X-Received: by 2002:a05:7300:818c:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389e36af8c4mr1518857eec.30.1796974417339;
        Thu, 10 Dec 2026 23:33:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/6] python3-filelock: Upgrade 4.4.1 -> 4.4.2
Date: Thu, 10 Dec 2026 23:33:29 -0800
Message-ID: <20261211073333.2956062-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134330
Content-Type: text/plain; charset="utf-8"

Bug fix and hardening release:

- soft locks no longer quote a holder from a marker with another hard link,
  or from a marker recorded on another host in a directory that is not
  private to the user
- acquiring a closed or fork-invalidated ReadWriteLock leaves a missing
  parent directory absent
- SoftReadWriteLock and AsyncSoftReadWriteLock refuse a directory renamed to
  <path>.rw

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.4.1.bb => python3-filelock_4.4.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.4.1.bb => python3-filelock_4.4.2.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb b/meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb
index a0dddf8c31..d855159243 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.4.2.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "d56f9fd017c8ca443c70e44615f6c7f02d7396d302520ea9f8af01ce646fc28b"
+SRC_URI[sha256sum] = "e7b6e583ddc6ed5c6989122d4d01ce7b3f7a7fbcf1399397cb6a35b0bec849ce"
 
 BBCLASSEXTEND = "native nativesdk"
 
