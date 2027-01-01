Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4106.1798774279798526744
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LzccfLo4;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d1f92f073so5008682eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774279; x=1799379079; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k2IwtQwdH7JKXW+7hDavNGJ9zOxLbqFu7Rv5LrlpLu0=;
        b=LzccfLo4ZPgbV54TqY2hbH8I79vhCjY6yNtbsbE5rD1uI7kjj/jQt67lK8qzrdA8Qi
         AR96kwql6564wkAlo92MT2E166fCJ1DtfYqO5RkngWiObUMPucsTjIrWNWKVSo4JCYBS
         wy+g7Vknq95PWse7CDV39RYFtlrvh3DlwV4lTMYUfvoRtuXpv7sfHvCWvKvhMcV6Ac24
         FmCUYeHsMbdKAGL76EuxRUqwUNwbewqsT8OSPJZUIgCxUiyDJXwX2WTuBUU3PMLiFilJ
         oyIzyUwowHZHFIPL1NgiHCaNOQtZaxcd4+XTOUxxhUlmrmCIIL4OXS5DxjJm9QU4esht
         cbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774279; x=1799379079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k2IwtQwdH7JKXW+7hDavNGJ9zOxLbqFu7Rv5LrlpLu0=;
        b=fBXiR7vZAAfeHcMeDpmJ/KFlVOONrgNTyk/GK4xHi8ZugOr8ygQI3WwZq+190811Va
         vlLcLC+SOCBWy6wh0A658pqqytRzohmQBG7ojou8EfYVfPqq3gwKJXdlPgGPc/vwN+iv
         8kp86WMRYs2cYfmCmGMQNEJivqIGnsP5CsCXNsLWvueD907d/ChtBTDz4/nzxS0MNg9j
         7noahkvCI/RIVqMlMZPXHtcmo2uDjHzagXKGXo1IRoF+O6Ijzrd8b2DGwN4AyKZ0Od1g
         sQDIN4Omza+nQ1szRQMJsde2QpGTTGcO7LTbOL2URE3wMphv7xLZo8gXYR4Im6YmIuxv
         kOQA==
X-Gm-Message-State: AB4q+uF+cAtaFSA1Z5iAD47/uMRDKx9hgs18K5hun8ZGSWXgJ9P8074E
	0uzEqKx4/SafNWaSH6mhCUHwKliHdQX0ymtc5eL7WqtwYLB7Cgbh1FDc2kU3zGarh0g=
X-Gm-Gg: AZFdTZdDoZq1oVcBqzru8H2bTDAWwl69TTEQoV/fKHui8WEg9/BdKbJTUsW4dQxqSwD
	y6LuatLddAfNCVlCS6m9YG9Wj3n9RGEoSL+KIR2vRUL+Jm069EZtgErD4EczEz8PGuZQtIqXRuI
	Dazg8bf3rHYlSdt2QtHC1dOCV45HxxB5O1hOtSEtjrwjECq/ogQr4I+cux5GnxsvCyQFrnG4zu6
	g/4l0jT8/yTrWJC3IWyzMBXSSbpHSscfW8otttDdYvNGIQEArT8wAo04ypNuj+1xgLfeItsJoys
	mFsLIo6DscZl73hAa7976DCupYvM+sLSZowcxLkmxZXRGPgh8OYZwsdyRBUa+APy9wYU5XB5GZx
	EbNxY3PUQGpI72G5ODr2NIyiRaczjOmXwMfIJ9YSIsYtAwythIO9KvWgTFtTVSVtxKxIqSJE2wb
	WdeoYkXsoIa1n3IkblTCWJZn5rEzTd9dQUnb9RA96D1fpGuK/tEl6dA9Noy2pgyqXGW+ApVDIMd
	Gc/ZEHsuERC5FyeKoavbogw7phHJ8bJIST760c73OkcoZ0TML6iBAl53HUDDtXMQA+IqFAhdlYD
	/dCxfnZQB4xkLBlzmMTsaLraUU99YpmvO2HXEg6+FK3bogjVQ5RfQJMHcLlbS3+1udeihBtqodk
	aCH0RER8LI0yHvDVp9b36j9O2Dm7cOYSDP1+s6nP30kJqnPPs89yvCdN9aIYkuno2qRbbxy9cQr
	htauHsS7A1OZmtadIWptgwn54ckazVJdb8uoWJCwYneVbCVy009KKmxehkX6uSxdGwXtNkPi99t
	TRcDPnrqd40LxQqcRXkF6QqIpjMNHmbSq0vSwYii5ElKl9dxSa0eNwt4Z/NLHk/xwLWcrYm/aZb
	eYAibZx8A0eki9meyMmbyvYc4l/8CGVn+kiZ/mQ3bxohwFA=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr49867124eec.1.1798774279099;
        Thu, 31 Dec 2026 19:31:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm70817359eec.7.2026.12.31.19.31.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/3] python3-xlsxwriter: Upgrade 3.3.7 -> 3.3.8
Date: Thu, 31 Dec 2026 19:31:14 -0800
Message-ID: <20270101033114.501451-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
References: <20270101033114.501451-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135246
Content-Type: text/plain; charset="utf-8"

- write() and write_number() write NaN and Inf as the Excel errors #NUM!
  and #DIV/0! instead of raising a TypeError. The option
  nan_inf_to_errors is not needed any more, but still accepted
- new methods write_error() and set_calc_iterations()
- fixes for embed_image(), and for image and textbox links with anchors
- less memory use with sparse worksheets and in add_table()
- images with malformed headers are rejected with a proper exception

License-Update: copyright year updated in LICENSE.txt

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-xlsxwriter_3.3.7.bb => python3-xlsxwriter_3.3.8.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.7.bb => python3-xlsxwriter_3.3.8.bb} (67%)

diff --git a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.8.bb
similarity index 67%
rename from meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb
rename to meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.8.bb
index 911a9ffc43..374901a173 100644
--- a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb
+++ b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.8.bb
@@ -2,7 +2,7 @@ SUMMARY = "Python 2 and 3 compatibility library"
 HOMEPAGE = "https://xlsxwriter.readthedocs.io"
 SECTION = "devel/python"
 LICENSE = "BSD-2-Clause"
-LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5249ec013d324b4f1e23d5b019e679ca"
+LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=c26d682aaa49c43836f47a4f6f3bef93"
 
 inherit pypi python_setuptools_build_meta
 
@@ -15,6 +15,6 @@ RDEPENDS:${PN} += " \
 	python3-io \
 "
 
-SRC_URI[sha256sum] = "2ccfa028fba09a864806f78894f3b225fe8691cf7cdad01c377fbefffafab97e"
+SRC_URI[sha256sum] = "a34a7924a26d8c302d3a05f6324e18c76ff65f7b47efd7d0af585b786b79c007"
 
 BBCLASSEXTEND = "native nativesdk"
