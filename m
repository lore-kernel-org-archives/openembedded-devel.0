Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5982.1796108246959509529
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:57:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uIG6t8Aa;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38644aedba1so19287615eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108246; x=1796713046; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZIePQQ+if3KfjXqiusXt19sH+56+D1bwQF2FRfKICIE=;
        b=uIG6t8AaSw4PC5v0fvc98r9fsX+2rV/lc/j5AScoztcMg0TeXjsGGFKCHY/ebB4xE8
         P55ZOWW9Z2hBivDHUK5OMj/iIViDiqIZ5Zbot4lgJyAzSKYGXOx7qTR2FPiaia09lSGy
         YBPzgEQQ2yOPbckKIlZ56djUE4150oIrm7g6N5VhlHDAlGEb5S510rPQdT6LfV4Fstwq
         VE8xI2tlVTU+O5SP2bDap+M8+dkfo645HWhZJJUt1bPi3fIir29gCa83dVnooND8t7Gf
         QqL9SdI5nHW3KtE1d7FOcqXzgJ/oPfo2GyrS1shi6+1xXjLoh/VfRy+W+tRmL5irctbX
         OElA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108246; x=1796713046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZIePQQ+if3KfjXqiusXt19sH+56+D1bwQF2FRfKICIE=;
        b=zUuVfd0ePO06Jbulkz3ky1s+PDSVwTrd6Phw7S1ySFPd7ttjqUk7EYi/vDMkouTw39
         Cwol5c0jC8x+KcXst45zm1YNqzbBLRLDpgz8ZDKJU+PFp4coNJjltS5Nmy/06fuK2AKc
         zJ1Cca3lZ1Pz9QhR3GG3w9MBtrVQ6B9yykgzeHqm0ncYaY+zjZvLzCZY3yFRMW1xp7vE
         2CVR7OuS7Uok2Satc6yPKx7zykhOkoR20uswGY7gUsGMJMGK9CXXfVP9yoG2DhJDtsou
         xSPcyuGpb5BDTCREFhN5U9W+7jFaNmAhMZlYjJD9uI75sFBlVP3mDB9uPFJuVUfsIjXY
         QCyQ==
X-Gm-Message-State: APuU4Z/v8RQEH1Ab0/U6OzsZiaKWmJ0m4P4Afl+EcfbwGME6Z4m0orP9
	qBUNWbrIhVcemSW4NjMPdYLUQlFiS8CdS6RuYQP5+AtaNM/pjMA5U0L8duT2ttud
X-Gm-Gg: AZFdTZd1oZUvq7KMTnhax0M7V6OalpBcZN2MXeodTNC93wYc9ExIEGmFXBM1WDR2Ti8
	ouM/xVvb2xN+Ya1VWc2TKwpAdS8GY8qxAVd4QGXW+3v0QM8f0gAxwPKX6nbJsV4MdlZc8vkAwcT
	l+bTHO2ZiXyPE/8KTXydPDcgMLgRSQyIFOaWsudsX9H+gMeYDYQt2Hj2T2u7PkHxaHo+solLUC1
	VTYuqMeuLYI8MN3eGJampSN8dmDaDljQqCgpTMUm73T6wumGCCygqJORM69ni+wZqGg1uY/fEk4
	ybNVLs1PFHpCZMrA4dOtBlDDVVuIpg2/3ndMNFVZexsS6M91+cPHgRWKMLJCcJcgBxslyXwKz2u
	pm+sdoHRkjIEJn5atVIFGqFnh8wnodavRoG6+rr5VOxR0w3pF66sbqT0q1YPa4xK6KApiA/VK9R
	dNC4wTnfBfwbFo6f4s5wwHPvrW7UxxRGhwIkApAtHjsoi7ac1H090bJiwW4yq11MVIH/BGpIJZ4
	Tr2HOh814zo1+e5rKzNYvYWGtexB1XWefTj17ZTGSqd/LOieZLZzOL+/qZYBWOOIW9ok6Wm1fQj
	1oul8zlt9YFyy6uELaZgya3uCNK4DaFgkmzYsO9bvVfgmrwwPXKE+hfNBdR2AgkP4oMrSDJkA9X
	TvCMeXavvRm82rmiDXe4fUa7KnjGyF1Tju+WKYI/A4XlpWY3Vn6lM4zNvleGsCI3XIl+oIjf1Uw
	V2M0H/PgUa/qRTRTcU6DUV7RDUx+fqu3X1D9CDPOrlpieANechqEhEWI28suw39nK3kyaEjTRxC
	XA+lbkm/AQtABXg7aUcLupzfosGtgibtqKZVFdS5MOHZz+TRu1d4h9t/yDiLY4PJ75V64NfVBrp
	RIJd
X-Received: by 2002:a05:7300:6881:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-3869ffb51abmr32152884eec.33.1796108246058;
        Mon, 30 Nov 2026 22:57:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm72122062eec.18.2026.11.30.22.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:57:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Tim Orling <tim.orling@konsulko.com>
Subject: Re: [meta-perl][PATCH 3/5] libauthen-sasl-perl: add perl-module-tie-handle to RDEPENDS
Date: Mon, 30 Nov 2026 22:57:24 -0800
Message-ID: <20261201065724.893019-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201021139.2312947-4-tim.orling@konsulko.com>
References: <20261201021139.2312947-1-tim.orling@konsulko.com> <20261201021139.2312947-4-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:57:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133741
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:11 PM Tim Orling <tim.orling@konsulko.com> wrote:
> -RDEPENDS:${PN} = "libcrypt-urandom-perl libdigest-hmac-perl"
> +RDEPENDS:${PN} = "libcrypt-urandom-perl libdigest-hmac-perl perl-module-tie-handle"

Two more are missing:

lib/Authen/SASL/Perl.pm, two lines above the require this patch fixes:

  use bytes;
  require Tie::Handle;

"use bytes" is compile time, so Authen::SASL::Perl still fails to load
without perl-module-bytes.

lib/Authen/SASL/Perl/OAUTHBEARER.pm and XOAUTH2.pm both do "use JSON::PP",
so those mechanisms need perl-module-json-pp.

With perl-module-tie-handle in RDEPENDS:${PN}, it can also be dropped
from RDEPENDS:${PN}-ptest.

-Khem
