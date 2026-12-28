Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25832.1798440286713492105
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ffr5uQvI;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so5941300c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440286; x=1799045086; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3krtToDZf09rtbAh5Lz+r3P9Tgf1+0p4fD6FnUkKqtI=;
        b=Ffr5uQvIh3xyL5OfgZ+hotV0AqrFmH0EEN6Wg3RBDN6vXw8O6F84dG3XWe8QnxwaS+
         yWHLcCuD1gDvpo1RhYK5sg1G/jdDjYTBEfR2WmdAdbrfUVPnLQRsbcmOwsyr7Vbk21jI
         qvNn5eowI8RDKu25Ls5uFphOSWFAC9LPOkftYonX35jrStaqGAsyoF16hX1BzEYJKTq+
         mRm6ZajPu46VaEv3avIiHfmwyL9+Nu6scJQ4FLEzASiLmK31lg5g7ZepgyQ/Wh3iMbmc
         1U+KizvyzQ229x4duijrQ0F2SBhfv/RgqKsL2ZZhGOkocbxcr+l8Jp6PHB/gRJsIkRcs
         GnsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440286; x=1799045086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3krtToDZf09rtbAh5Lz+r3P9Tgf1+0p4fD6FnUkKqtI=;
        b=T4hZqL8h67/bGZiVTlcwJgoW98HLRlnO12RiNiPoJGI7kzviSmCrl9BkmhpCSzRJtf
         k1RVmwPNJl0hSV3qqiJqTVkGZyYd01raogp2FgUld0gWwtCVIFJobFsgMwg5WXvJWlhE
         R7+Gdv6voko7s8JsI8dhuhGwvHmFwDzownPtRmicbD+ElxMt05cxw6OuolrKIElS2PGI
         YIETu+4K1R3VTrdDto4DXl27e5+BhDh+ZeFZBEhJrxaom6gIqPGVhQtXBBoXJwigo+g3
         kOiS50WtWvKaA+sRJ+P4VMwc4fqDZsdHpodWrTngyUIMMsy6Ei+yZy+oPILlDah/3Af/
         B3HA==
X-Gm-Message-State: AB4q+uFgURr4VECqpM315k0eXfTXU4jPophK1YmwGCg6yXd8t/PFTdX8
	iNI7K9q/0QQjT5b/tEtZTrMZ44BifW0cNqNXWSs1IdHXmrvVM0uzyoiwbotL4wlYLkM=
X-Gm-Gg: AZFdTZeD9DxVOsGXkylCUh5TkGJq//Vo0IV63Cigm6PB7Blkz15YORAZgT4/hUaU229
	YvRHX3bFD63HO+p89czISm5vLU+Y1CI8p4iHY8EKY2mUrck05tiq7/+2F/ys+l3oJMyqnefPNFJ
	B+ydxNe83+pr3W7Xan8GBtnMfHopLYBIC0lKFB8kDyiqQCzPZPHJNeXy9RaY4dXLijjF7vNlS01
	8/fvcKLqZgFHbHOH/7Yv8/A4wEL8ZCi5mS7ElxPyYw+gjw/Xto+lXSZFuBmPPQcAymqnBTv3dJM
	kP6w+LaPQ+2wzP4gFkoIiNLHOi+78dB6xTJnLqFzrk1nhUt2gWG7NCdWDZG4KhKIlOhjABGIrh9
	onQtOIRhxcRSpKJxJFGNYN9oLMie9smXDc8QAfTbJi2QVY9OPmi4P34wzDZS3xot2ZfyQIaTRDL
	Uh6Rylfv/7SyouOZxCz4ZIQi3OTg+BkiEBIlyLxxcmLgsJtbdMmEBLxVHd6YE2TLCTC/1Vx+4B/
	2bnWlantx3KNHfZEMZhHtAqeoCSu1mUfLBm21Mvl1YVFseMXP3rWscsX4ESovn5PxCEVFNzv2ti
	gjkRlPPAtL2Cdyy4084rsTeoL4OvvmvgHb4t2u9gEEjU1gEDFTCWSkjQc+rklRDqSMMkR2fF0ai
	RQfNF60gKoszjn08cY6J1axx40qaQtZileyQwIEwvusSlehr4SsbdOALD2GXr9o0a+fix7/8rxA
	/TeQM8i0tARkcqn4W1GYokd79uwliVgXhq5oMmhndl9zn7CKGNtHxHEpGwCEYdmRRH9Tp5HXkje
	lKb18+UwD90zqnQF4KkooGK0znuHCGDGf52X6Hh6SE80RsmLoh2HEZhEkdZOdQpOGSihmmK0+gO
	+MBi/AVGTigaB1QtdRqQ7JYCOg==
X-Received: by 2002:a05:7023:a5c:10b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1c9b90fc70dmr17969952c88.32.1798440286067;
        Sun, 27 Dec 2026 22:44:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm70205459c88.4.2026.12.27.22.44.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 0/2] meta-networking: Recipe upgrades
Date: Sun, 27 Dec 2026 22:44:41 -0800
Message-ID: <20261228064443.1120111-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:44:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135088
Content-Type: text/plain; charset="utf-8"

- openipmi 2.0.40 has security fixes for the lanserv IPMI LAN server.
- ngtcp2 1.27.1 is tagged on the release-1.27 branch.

Built in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c8b2b4cce8.

Khem Raj (2):
  ngtcp2: Upgrade 1.27.0 -> 1.27.1
  openipmi: Upgrade 2.0.39 -> 2.0.40

 .../ngtcp2/{ngtcp2_1.27.0.bb => ngtcp2_1.27.1.bb}             | 4 ++--
 .../openipmi/{openipmi_2.0.39.bb => openipmi_2.0.40.bb}       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta-networking/recipes-protocols/ngtcp2/{ngtcp2_1.27.0.bb => ngtcp2_1.27.1.bb} (91%)
 rename meta-networking/recipes-support/openipmi/{openipmi_2.0.39.bb => openipmi_2.0.40.bb} (98%)

