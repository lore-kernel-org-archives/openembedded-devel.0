Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43056.1796073580217792541
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=03yzP0fP;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5293109b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073579; x=1796678379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+33ZxtlxRjIyKE5Wo5KAsbqXFNffFkbz8hxol9QXGo=;
        b=03yzP0fPYXwDqOHgQozENyG6JRF+nPIqrnD/OHUEiH7b2i1WpZT3OLb+Zf+i+x52yL
         cZXhrw8A36PJzzEdXvmrfR8qP+OWJAI0Ik+QshoE8A1xnLR1CZJmGD3KtMXniyA/lsFC
         jFqPp8YrTiFi5a/IsafeXrFcTjlR7hxCBpfQj5k+uzh7xy7malv4kZPHZpdMGc++q1AA
         SV90CYrnIuWvnO79ZPONDeVHsUwnESzdYOe20ImSxCw3y624nJIAGb2VTMJ4X4BSfQaK
         i1jdp5or9Lc+Pnc8ONK2H9BIVlC3cCHfnKlunnvf1ej2Q8N26UB86iOxcoxqdXNkTlpy
         oJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073579; x=1796678379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+33ZxtlxRjIyKE5Wo5KAsbqXFNffFkbz8hxol9QXGo=;
        b=DMoRhJBfG7KEb5qqV+Z1rwl4AXQnAb25YD5DNMBTlyZPu7N1Ce0RAOgZ5qbkRv763X
         5Xre5GDg+T7FqUOErRtHDuWpCn5sLiaX5rx4pPxHL2ki6iggA1rnXNiNRqKCIFy/0BJx
         pXP7Ot97W+3h/IhZPbxGAvA51bYRgnXddnUXGiOb8sN+JDZ3epbxwazcaigJ8H7vNTxH
         N9/KxnaTpYQuIe+PoUH5QfuHMSMpJOEeVQq5sRZCnPH8nqENOvmr+zG4ARJlSlwz6vM9
         jd0AITA3IS94UIfpW9ct1z+w443Pw7AL82oRj4Gvu1YRSmH/WLtGJYTftJIusVhkWZuj
         De+A==
X-Gm-Message-State: APuU4Z8A3rmXtElGqqudzohB/XBfRoJtyt5C/0NYabuhK22w1yePYdrm
	aSfDPF9PNq3dNZNeQOW8EfEYOTZYhiiEWOHWSjVqZ7e+QEl+JAa+R0X4lzbAqM26
X-Gm-Gg: AZFdTZcHxMHPmSkDL2Vlf/KTsQcDGsIU+J4jHlkDtt+hztWvUcasOcZfb4Tbt/+vniE
	aFrnqC0Ov/Zq/FoEbouevIayprs6fF5hM5SaB82viILr38ab26r8Tw5dedgH8r8Q59H2Wuc+Aa7
	psm40u2HRe4seweCv7boU6Yn9hAd0LDD5H9McgYJnBJ7NdvhgaEqQFv7PzmzQilE96Zsl4g5CuJ
	R+Pnm5CaHwMOE+HlUWHUXNXZMO61KhKRThDZayXf+oQjFNlfIRjCzANS3SfFgZoYfI8c4QA+H9C
	FsvgTZBhQsvEUjCAFoVn49xc4Br86di+Zm7ZJWEP28yfXgPJ8NmMuwvVY722rnLTCLgXPQEodwZ
	zJLK2YTKmv5JHt6eVECgO05p+DgA1B5xfVRxlyP9M7CI1AVdk1j7f3PXkZVtASALZ8qzlhjYshx
	kyYpSSebBLeizoI5gc67aHbYLO2VYwhTIgsoAeH6FNlyAAXUx5B2BsMf40kcYuZ/MkaRuEtaplI
	epUQZlXldMPxVXPjNmKWMejhoAU3pY9/5/oKOw7LG8wpaRTufu0fy28fLdUH9RMVXOO8NMSV2Uh
	yRogF82Frt94g5K26oFwPcOG1TnvFxt8DtXI/3RJprd5jG59tCn74rARrv8IytBFrfJ2fK9c0N2
	KzykW877CcFx2EzVrIwfB5BW/ujO6qpiu9CA90+pi5hzMvs3hfkVhVChdnUkrLNW0M1PUWtBOGR
	kZz5MhjRjFGKYmuX5hxktJhPGrfNuE4tWmCvx28LXxWNoaNc5dvAnblJF/aSkWhcUmVYkXfPtht
	TGlFluumaSzly3kOixG0BnrykdiTaskI7NWF3oZFSCBDF0HQ+6EgvjRwFXPufbIMvzGdd4g368B
	vXJS8w==
X-Received: by 2002:a17:902:e5c5:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f03f215a7amr282512855ad.37.1796073579505;
        Mon, 30 Nov 2026 13:19:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm33997205ad.28.2026.11.30.13.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/4] python3-xlsxwriter: upgrade 3.3.4 -> 3.3.5
Date: Mon, 30 Nov 2026 13:19:31 -0800
Message-ID: <20261130211931.1887381-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
References: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133611
Content-Type: text/plain; charset="utf-8"

- Excel 2010 3_stars, 3_triangles and 5_boxes conditional format icon
  sets
- the strikeout font property in charts and textboxes
- strings that look like rich string XML, such as <r>abc</r>, are
  escaped instead of producing a corrupt file
- fractional chart and textbox font sizes are no longer truncated

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-xlsxwriter_3.3.4.bb => python3-xlsxwriter_3.3.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.4.bb => python3-xlsxwriter_3.3.5.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.4.bb b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.4.bb
rename to meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb
index a6895e15b6..bb51be2780 100644
--- a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.4.bb
+++ b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.5.bb
@@ -15,6 +15,6 @@ RDEPENDS:${PN} += " \
 	python3-io \
 "
 
-SRC_URI[sha256sum] = "3512f4210622d4040e0f2882e2caf7263a3fd8be876704304314f0e275377fea"
+SRC_URI[sha256sum] = "428f41ab403564b0c4572112aa1f6ff92bbe2a4a75eb2f18e4e631b8d3645808"
 
 BBCLASSEXTEND = "native nativesdk"
