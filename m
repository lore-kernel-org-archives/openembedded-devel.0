Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17408.1797695881258593003
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IO7yIMuY;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1230730eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695881; x=1798300681; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sQelWB6BsMoUb8ba5vda8b+GWId2iyIvUKR/5//jK0=;
        b=IO7yIMuYJwlG4+YVLnCCBZwGZ4XMrn9QusY6LsrdrBDJ/bx/cCH2yq0sIW+P8cntt+
         LUG/OAW2AgsvXcUz6+RQ3crz5xZ576LnwkvjKXWvUJHhfeA4B7iVGO5AwbXFbORPYCji
         v5rLE8kAhft+vVbrbGcGoLTurrrO6Yn2uJfVFTpWXLRJA5QdRu6xcX5HsvjOCn4gk1i0
         kuui+u0KThLgZXKbTTJEAKir6bEVdD5h3GxGJeylGghE2e9lmHM1ohRo5cM0FNw9AyI+
         3JEirFDUEpplxyk3PzH2TYlXCjwszwVaYPSPkX7wDnX644zOxG87+TXvTXdAPO2gTk4t
         2vRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695881; x=1798300681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8sQelWB6BsMoUb8ba5vda8b+GWId2iyIvUKR/5//jK0=;
        b=bBwufzF6O/d4SOpY6yudnLJjtJne4lrtGyDXyeZrohg40LvkkhjPwKeKyKIbBvsDF+
         2V+hQxIItC1a22i7F6gMMI/77ncfJf/Wfd0gZVWeNp3Mel+Ad5+XY0b2tfHkjN29X0wz
         uR4TCzuVKTpI68+bXqtmKS3qIq5iW068Rmk8uMOjyNrno4vkCMnjAIo++Ew3nkCqA/Dz
         zoaqIw8BLnmQpa0WXwFSjWe7SK90oRoh1knJ4RtCjDOC04sfH1Lwh3pQ9CPL6CgajorU
         aEdXCbvejzp/SXMioIUR7esF9MJYb93aO4jp/FXum5Hbcfyvtkq6ybMAKlU+4dK9CvV0
         FSqQ==
X-Gm-Message-State: AB4q+uGZvzmfhm5WarXVoMnIavYGnt4IrX7ng6FoMhXQmQ5LwGdvlyTk
	VLT+oojpvDnuITY0/EbxI2pPDjyYvhMbes17vUN4sPu7TGwaTtCCAKSyfviXayq+HDo=
X-Gm-Gg: AZFdTZfvAq8dW5dYBLopbQTD2wDHZMYchI4IVc1HJjEOGEESoHIYewha3jFm2OfKFhT
	v3cmOPVqm4AguWSc9uXsvuIpR+qea5ILRrIjA2oPXyZZettkKU8PGBQSYhbdbJt/DH1BEVfuKc9
	EWhDNGmTrdUY3G3mzfxeHdPPj4uTGc6ChYTmiZy+L+nfUsDY7knE2N/L1PgKgBzJcllriMJfPeP
	6E6zwzyWKQnZdXW6e/+ndPSttEDNgxplQmmYeo1Nsv/xxj7Ztw6ACeX9NWsEXkTWurzTGfu5bLC
	9dy4pRz3LWIhDnH23YQm/1SP9h1vn4UqUa8rqlA3QSMhsg8IWg7YnOmJnwzRbf0gP+FQm5FXTrA
	ab+tlqwS/eJoj3HyQK+vUTtvvMA0XtFUZKRh7phds+jJsjwVW1LZz+LmpbE9bmYXruXnxCZSPnc
	y53EqOXZ8EfCJ6xtvbFJBRha1P7+z1LMdbRYvBqRkwcjCrIbToyTC5GeKuCHdvbGi3C4xgpIPU0
	nWILqDoR3OhEfwAq8jI2mAJ8sCb6P/JrsMh3hIevay1IrgclravZDGjK30sRXXuwzgkLgipS5tn
	Pj//QTqPh/wDIIcgznMibIb06YBpbGwksCG4505MhlUpR+fl2fPy29vaVCOKydUQ4nHH5QA6v2k
	15mHA3dZXZesTQwxPB1GGj4y8YGZutmgad7fPMmwt4TjsTWd6Y8jOXv9ImAp4+hRSnsu1JXd+kl
	ReoGRa6TqLCOZsRVG5nj0I6ilZpvuVW2jE7cSkxq62+glzUg81QvaaUQqdzEca9ni1/gVkw95I+
	SggBkh/pQizYScGuUVjCqhZbdl3hi5Zk1m6hZLG2Pbjyf2WNMRz+Pv6Iy06rCBbdpG0b0ynD8zW
	2A+Ll5lgd866QGDqYPpiCO+ySg==
X-Received: by 2002:a05:7300:4349:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a9a07c789mr3244824eec.3.1797695880563;
        Sat, 19 Dec 2026 07:58:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/13] python3-argcomplete: Upgrade 3.9.1 -> 3.9.3
Date: Sat, 19 Dec 2026 07:57:45 -0800
Message-ID: <20261219155757.423015-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134714
Content-Type: text/plain; charset="utf-8"

- Let zsh match option names (3.9.3).
- Require prefix matches in readline completion; keep subparser exits
  after readline completes a command name; complete the active command
  on compound zsh lines; fix zsh nospace with setopt BASH_REMATCH;
  shellcode integration improvements (3.9.2).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-argcomplete_3.9.1.bb => python3-argcomplete_3.9.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-argcomplete_3.9.1.bb => python3-argcomplete_3.9.3.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb b/meta-python/recipes-devtools/python/python3-argcomplete_3.9.3.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb
rename to meta-python/recipes-devtools/python/python3-argcomplete_3.9.3.bb
index 771fe7a1cf..8b35799292 100644
--- a/meta-python/recipes-devtools/python/python3-argcomplete_3.9.1.bb
+++ b/meta-python/recipes-devtools/python/python3-argcomplete_3.9.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/kislyuk/argcomplete"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=2ee41112a44fe7014dce33e26468ba93"
 
-SRC_URI[sha256sum] = "d69812b827ca8e5fb8fdac2c2732660f23bc5aa79ff2311379ae4d0c547abbe0"
+SRC_URI[sha256sum] = "4a5c5e3fa695b75c0d8691c9240d9720c076f22590009f34f3ee5695f8bef138"
 
 
 inherit pypi python_hatchling
