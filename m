Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70373.1797233313305947308
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FfVkhkTu;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5158526c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233313; x=1797838113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/cPfI7O3LOslGWuJ1kJoNOF50bsRUDjBk3RVGvXqkc=;
        b=FfVkhkTuybhmQ/DCH1X7efFTDVJ3blEbHOy1bhVRIg5exG/jaVIyxYNy/VduMaiapA
         N2SIloA8VV8RcH+XKJKX1cPw7zvlCOeOfT7VWdB7vIG0UYSkjd3cB469WldjOI/xVQ67
         PSU9QX4ylt5X7ADUwMMxaPWPBeQH2rm7wW/MyZUyqqVly/sPYjOML+FNSUstbim5ci+c
         ZVFI2ZgdMLXSflE/oecpZ3g8t36E8y6K0Zn+kGsuUD+P7oDZaEhR48sAHe0i/lnHuP3B
         DeDSOH23bp2IWTczlPDZIRQkyZl3LqndcrpYz//NmFQeAGjJrI+86rWYYWqoypnHjTnk
         ha6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233313; x=1797838113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/cPfI7O3LOslGWuJ1kJoNOF50bsRUDjBk3RVGvXqkc=;
        b=LuTYR6Hq673T1BSkOpeZvhJ1D9Uz3n4tNNN+QYQJjkRU8kCDWNHT4k+A1xZMrUFBuB
         pTKf/e6fq0xeBm8POzujlVjNDxUhpJ9HF/29/B851XkI5kXVIdsBfaJ8gk4VVopRkvdW
         FPSEg03Mque/25GLvCPKH5mMQ3tXPOJXf6TsuefObl461dzXy4o3YChACr+LeGSWY8E2
         t+hjleLPWeySp15jKrD/9zwXGGnp5wlQ7AhGROEAO1yq6C9PQ1AF4DvhkAA+h0GHfewJ
         mhC0JhlpZA6/5tMo46YNywOPP6LfOUzh3Kd9xrYO9LmrSxrcMmp2iSvPTX3DhKd6umrj
         enAw==
X-Gm-Message-State: APuU4Z83bIEgIsibWtkOn82bB31HiO0t2/7l46kRry3ik5fzGS/xZlch
	1OiX4qpS2yjwVPzHjob9bwaR9+E2u0G67YJo/wjBjSS3fhOJ9haJ9JHx1dYIwFgZknMpXjmd
X-Gm-Gg: AZFdTZc7Q4+kAhF0FLPWeIcfcDESNYpEzScuuW2ZS362cv0f2Nxq3uLCbFJmk6Gun31
	OCY1dT0Lds/DETvkGE93PKZB/Oip8irS4d6BeJYV9w8mMM+V8yc3E3znxRjCpc3zttKESpVi/hK
	3YCHgUttXRX67Q1Mb3Esg/Jh+qIRBdAv5lnW4fcHp6a/rC/nw3b8zCFG06QdS/qHLlmpPlFbzbK
	PySHGGpoS0aWUhSQn3X7z1pGiUf/7tJT4VQbnsftnLmWCbWuJP0jjswQkCSjivNMn0GorZCuawr
	Dk05WSfKGTS670890L+wIdTIc/OwkRGGJABF1AjFElkHvdadXbtxiMg9lzbSAdoc54QtnD0yh6Z
	idlUtq5pW24I1HEBlOouHTvGf2ZGjoirNhIk03NFoDteOJ2IfAHa2jcebdyI+kfJyHOradEQbSp
	CQF/S0txiBA5V4fC5NgGkHo2NTtGf521WQEKaso/lOjezQtd2bVWcyruy7Mt+q0I5bQMu1WNcnI
	LSCj4NsMHTLLjhj2PoFG1Ygm4s5iK/LWP9vwwf1QgdK5iA500Vd4HqI9ejVZd5wWulynCTMiRfE
	6MO0S7CLCNLu1kmIxwoxri2s8HSXdLb7+pJ8kiklwxkAMamPm47ULxbQSJlUDhc7H3NzKIxSUtR
	ymfUL8uIYzqqEJ1kSo797fQ4eJVyZTPaXvmTWZ9Jtty3NE3duxIgYoagCBpYfcEKur+FdOv4ZmV
	aFYpu5gqPuC6rxiM1v0xTeuviYjtSqlw7fIl+WOkooDde+PjqiOxnqbCZvShrFTmIvpYuN1IwCQ
	atQsp89nbu162AuTiM6goAFHr+AUwGNmNtnEcBVO4i66HYxgrKbpXW3I/7qry35rOWTLhC+V/vS
	BnsmtNT/pUVBAFTiilRxLeEQug==
X-Received: by 2002:a05:7023:c9d9:20b0:1b7:78dc:ad96 with SMTP id a92af1059eb24-1b778dcb059mr552850c88.30.1797233312481;
        Sun, 13 Dec 2026 23:28:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b770a2858bsm8215983c88.6.2026.12.13.23.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/2] memcached: Upgrade 1.6.46 -> 1.6.47
Date: Sun, 13 Dec 2026 23:28:28 -0800
Message-ID: <20261214072829.1844144-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072829.1844144-1-khem.raj@oss.qualcomm.com>
References: <20261214072829.1844144-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134411
Content-Type: text/plain; charset="utf-8"

Proxy fixes (crash on an empty mutator run, source IP binding for
backends, nagle disabled on backend connections) and SASL auth now
closes the connection on failure and rejects empty user or password.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../memcached/{memcached_1.6.46.bb => memcached_1.6.47.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/memcached/{memcached_1.6.46.bb => memcached_1.6.47.bb} (95%)

diff --git a/meta-networking/recipes-support/memcached/memcached_1.6.46.bb b/meta-networking/recipes-support/memcached/memcached_1.6.47.bb
similarity index 95%
rename from meta-networking/recipes-support/memcached/memcached_1.6.46.bb
rename to meta-networking/recipes-support/memcached/memcached_1.6.47.bb
index 292865e0b9..5b31a5a775 100644
--- a/meta-networking/recipes-support/memcached/memcached_1.6.46.bb
+++ b/meta-networking/recipes-support/memcached/memcached_1.6.47.bb
@@ -20,7 +20,7 @@ RDEPENDS:${PN} += "perl perl-module-posix perl-module-autoloader \
     "
 
 SRC_URI = "https://www.memcached.org/files/${BP}.tar.gz"
-SRC_URI[sha256sum] = "a2a91689bfef6b773d7c7d4ddeaf9ceaf6b765e496fe62126db04c5251d0c33e"
+SRC_URI[sha256sum] = "1a8ecf423b528147f8fb7a1ef36228e09e705ca58f8f8aa2efc09e7d43b5b13e"
 
 CVE_STATUS[CVE-2022-26635] = "disputed: this is a problem of applications using php-memcached inproperly"
 
