Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70269.1797233317131274120
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DTFAM+u/;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2dca7d39so5992eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233316; x=1797838116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBpXOBfKmlsyK7Dxgy3+g+wiyDUZ/jQek7wIrxOGiec=;
        b=DTFAM+u/7Jp1Xxyihhe+UrXP9xFJNIASTCwZV604seJJxQI+jj68EzWCIOpBLB4ylT
         LUdB3sgwP0Ql5ycXBezMTzgYiobHNxDq+ZlCZOersunwr+1/YMOCNvBzxQW9Z3N8GRmj
         mN/61clLlkgM6IaYMoE0sYFC3ZC18T4aDBmxKkLYr9IYaXu1qmg0ZtPNFDRRolEpwPgP
         eO9fZZpwg+YgmHywPvPklfKRGpMWAQbIL9+A1NFXNYmo8+p92Et9iNfxhj/5sum47iPH
         4eYFGWQxblhzGp4FL5dWHQ7GgO+qqQZXo0gi4GyhsRBpLXEg/V1YBELeaLqOV+y5nyE8
         78Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233316; x=1797838116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBpXOBfKmlsyK7Dxgy3+g+wiyDUZ/jQek7wIrxOGiec=;
        b=AxTuF3O8Q3L624xth/R51vhP5+/Sg+Ilc4IUZ0Yvs+6SpaEGG3uUV9BP9C89EPiiOi
         qZlCOMJshgAQcHqHmOkhDV5EHkmnBjpaWS+urj3l/yj9aHsnb6MgvKfXeWDVU6j1I/rg
         x+eQwWXB+fcC1x0JZtI3sG7JqoP/2ceRYEgnEzgn06etSBjdXoAEl1LyoTWFqb/aRJPx
         Rep985YWMbhd6AtYphz0A/F8IYIoEqKd/HAcwDjeyuU9vSPJAq6MlMe3+RqnHFJVZouW
         Xdiq6X7ZE1BhcfzW/aTG8fjF/uf08+yybpkwAnOB+G1zX6JylXQ6v26/7ObKR9uqwPDS
         jxsQ==
X-Gm-Message-State: AB4q+uEn3efY2qgwv+t6JsngVNNSQrEu6mg5jQqMEzk97pnl3qH+3EEV
	ZDgiGCtFqALQh9vifpcHYenxr7Wqz8GbDb7jZ62ReNFzw2ufWdPR3i+Io9FmuUS8gSQh1/Yv
X-Gm-Gg: AZFdTZfIqyV6VkmjruCGmZrcqGPh1V01PvM3f71QpcDfR2rMq6tKe0Fuadof+ESjsq3
	Y6h6KpWnWZ3w9gr1kuHNMQrWqJgIGy1szfGNudt5ZDDA5ajlikQ8rcpCYR7lqKRxnxNMgbK2h9n
	oj9X7LDbUJgyAcNxFlDNFfzRSSBz//8GeYRI/qY6XLV+khxWKtttwzaQnWxgQBsx2C26+tJLpWT
	X4UgAmV3p8OkhSHgCp48oycte8q9+UN2UpWHqZygCGjPFY1w9b+dnuG3gSjhbFTT7t1ZCxNIBZ2
	tWv81DFoR+nT8kZ9mBpKHuKVBjRy+2JWlryhgoDQxuzR9nGsVr1B0EEFt6Y4Xlqfya8rs+o/IoB
	HMYAg4u36EURblz3PPtwpVJzWCsJhK9OzMMXIP7yBPusP6C/AoupdHHGAplAN75cEbFOpcNGyYy
	nN1HE1k/69/Xvm55DtAFcXZqo4KeXHdyct80TKjewCOC7YAg6t0JtvMwmnlFyQwSPqDXAgvrQ2O
	TscyASzOYcV5xG8rM3Chq3Ps/SUFkxXAmgo0uUDvsHbalbjgi01TYjOxTXMTxnMew1NF5V1ShbX
	PO+FWXVEkgvpmg76y/QyYDeN/AadXHElmIr9L8cmS//AHlRN9vqm9otNe6a1XkkGkeY9iv3PNQ/
	2M6rArX825reQVnXV4Tq1/S2dk6xlmBdoFph1SjfHrbEHSsknMv3sdzDtXjZdWVuu41Ff2u5BQp
	vm62wiIG3d5Fs0jGzjrU7x81uo64u7BSkzJC3HOw6N4wZVN0qmKmNAb35r/c2I/LUmrJ+m07XZt
	eiJuBIYkD6cuby9d79khsb/JbnjjSo6RnNnqoMrow1DFkY9Qdlc5y3VoPRxKUOe+CtSx4Dtl2c3
	l6jJ77HtrogBwrKCVWOlzjCOrJyKezS1ajmtZBczvdnej+Q=
X-Received: by 2002:a05:693c:310b:b0:389:e453:e859 with SMTP id 5a478bee46e88-389fc94d507mr6552585eec.20.1797233316439;
        Sun, 13 Dec 2026 23:28:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm20803004c88.9.2026.12.13.23.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/2] ctags: Upgrade 6.2.20261206.0 -> 6.2.20261213.0
Date: Sun, 13 Dec 2026 23:28:32 -0800
Message-ID: <20261214072833.1844169-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072833.1844169-1-khem.raj@oss.qualcomm.com>
References: <20261214072833.1844169-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134414
Content-Type: text/plain; charset="utf-8"

Weekly snapshot: JavaScript parser fixes for comma-separated statements,
bare values and trailing spreads in object literals, opt-in backtick
macro spellings for Verilog, and undefined behavior in optscript's
bitshift operator.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ctags/{ctags_6.2.20261206.0.bb => ctags_6.2.20261213.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261206.0.bb => ctags_6.2.20261213.0.bb} (96%)

diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb
similarity index 96%
rename from meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
rename to meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb
index 3f934e70ef..1e3d7c268e 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261213.0.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
 inherit autotools-brokensep pkgconfig manpages
 
-SRCREV = "1b84475240138d3d5ab869742551657e6920fee4"
+SRCREV = "96296206a762ee6d49bad215c67816d1b502db22"
 SRC_URI = "git://github.com/universal-ctags/ctags;branch=master;protocol=https;tag=p${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^p(?P<pver>\d+(\.\d+)+)$"
 
