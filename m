Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1964.1796453676644748875
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dXMp53Tu;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso2660339eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453676; x=1797058476; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpuNBP0fla0Lh0zPR0tVIpnzUZplVgiJfF6r4NTWvHE=;
        b=dXMp53TuidTZnaes9i+rZDzZ7LvBbiLIMIX960fBGoXnQUuoByLPyRL3+r0qScCd4W
         HnhfSPo5dQA0Kxbc6qRjwwKFUQnqnhfwmxDSJ5PlBAsIpMhxbJNzPEL2vsSmT14rXs3u
         9dzTilDaqU44V7rC3NCWG8s2ur52TRfXriuyxKZwTrEINTfHFqRJ+7kN8FS9Drb3ZlMJ
         URPMgw3SR5EgbXtgho61bfMulpjFr08tBCcwuVM+zM9Gr8gotVj8uTvpUXy65oV8AtFB
         zvmeYED+bFfbZxXevER5GMQiaN2hSis9XT03oT2Bjw+uBrJDWvWDkfLbCKgsHS+gXx2o
         rUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453676; x=1797058476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpuNBP0fla0Lh0zPR0tVIpnzUZplVgiJfF6r4NTWvHE=;
        b=k0rE6YMQf1ln3O/pM9pI8j8zfzrg7ynmzrLbGilHZ8Fv4a2BFWzL+moQkZjaOF/UOH
         qfu2oNQoUqSz3uh7Nlkiipq3MuPJRY1iflF69xZv2I9eFCPZ9BF095dWS2vLQuOXgYJE
         1EKYqYlG5kdBL6pxbVZsG/rlm89pA/nbYpDmgFDiEWfe1uWkFTMpVLosqOuW48XV7w8x
         iYS60uZL7aS+U80riSTPnMMUqBCFR5MaGPzkhC+o/zPOytvJbgSjIokMlPky38u5U1HF
         ZQyrjSiiaNo/iY1r08sQQreaBsfZhze7K/69c1iyijXHzc38wJaYoRv+C+BUvsW6aTxq
         Z85w==
X-Gm-Message-State: AB4q+uGsx3Om017I832y4iYbH+IzT9KPIQZomJLgP75X0PFNNTr/TqKZ
	F2X3Z5ZwcHBFr7hW7RzFpslw0yR5XdUBuYFhHdkgu5dYe/x6cxPWTBvAM+szwhu7vR4=
X-Gm-Gg: AZFdTZfGutJ/vD9+cguUXDOYO3XMMThTeA7JWNzlXFl5mjs7ms+uuiEh2ePy45hbJfC
	MMcjKjMXW3J5ZEQfASNUt6E2BrjT5QCudjf+YVVGRSjO/1/bVqvYtcSEV6DgBX5g9gKlGRiVosc
	n2w+wdWMyqtrY/uAgl+zYvD6sDXZ+Nf/7tdpCyRh/0rFRrq1vmEr7R+EiemTwffl4fjIb7sDNEV
	znTb+U5xyYt/fcQfD4ensAf+2f2vRwdId5xVeI0NYCajfZ7MRwFl5fc9JmRaaNQ9vU9tt6uCtbK
	C8edMbCsblBvqUnDogU1WpkxBahGEMsO5Fx2ts0ZrA4Sa9+bJUEa/miYXynTACgODeJCjZhwCHg
	JEWbeo86zrXctarEMS52PMbNGqKzGqhuWyd9+BCz58CLrz5QqXb1kHETfEtSqvM4iPI4Ld8k7Ql
	WbG2wZ1HCe3wNuK96ykkBHoYICiSPJFpdR6Wmb9Egtgwb1piZUkxxwt7tvSFjMwBIDfaDNLb9tY
	2Is0aGikn+AsvMDeWZCHK8HJFJHVmVeD9Wh4qRWtXhNHZ6W11w/LfsXhcpAxqilBHiVDAFYCoRE
	T8DO0imuTiqgg5D0Juunc9KWVcaXdSqKNXBDe2B/EcCIy3JDdYjA32sXYI7kVbG3vflcIKaapQw
	qvTg40tUbwX22NnL3D+pkZOJg8+NASTAIWurcJ22rVbBYu7yzGsS2o6FeyzSICrbVU6T5hwJ7Dr
	Qy1Ng6X3ldKYH+uzMpb3wffpi03RokFVajTfquAPqbQgSfaVsVzNPrt0FKdLBc2Kq7MNod3mMlt
	+2xMK7UlL3AZxJmLiICLL+QWh1WqkMlc/mTfyvRI/7rJLJGkG3h4dBeAm16UBdklXMNurhnZmgH
	JoMm
X-Received: by 2002:a05:7300:fe45:b0:387:58bf:9f7f with SMTP id 5a478bee46e88-38758bfa0f9mr2706879eec.35.1796453675971;
        Fri, 04 Dec 2026 22:54:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14911966eec.24.2026.12.04.22.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-perl][PATCH] libmozilla-ca-perl: Upgrade 20261105 -> 20261204
Date: Fri,  4 Dec 2026 22:54:34 -0800
Message-ID: <20261205065434.1022849-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134106
Content-Type: text/plain; charset="utf-8"

Update the bundled CA list from the Mozilla repository as of
2026-12-04; this removes the Buypass Class 2 and Class 3 root CAs.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...zilla-ca-perl_20261105.bb => libmozilla-ca-perl_20261204.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20261105.bb => libmozilla-ca-perl_20261204.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
index 186ae18a9c..e8e1683ee4 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "b29dfd05d0f0038091fab9d7a184e8e476bc24fb5de5963cd23d21d262e0be10"
+SRC_URI[sha256sum] = "f945bd61c5188c36587981d89884f3c4d0e77f5eba759372da405eae71755966"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
