Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9120.1797463030423211145
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 15:17:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=YWPCttgT;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F3653200291;
	Thu, 17 Dec 2026 00:17:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797463023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XrhNS04fqyHigtTTAClMcv4A9MLrHTJ8QeVmgMnUBxU=;
	b=YWPCttgTKVLBKH2RvDvjIKHMOwjHrHOVOebdxk+q91J8ItXXHGdfKSem3+WYErrmmazVoW
	UjIeuwSnC3AF1P3cR/iFve7vPtEsRuIttvkVHY5HLqEMtA81G5JtRCwl/JdvQfCfZvvVkG
	DXtGRYFJwrYchbWjw0WpRqRHvONcljp8huII6ulPvWqa4ia6xFJ6eEi0ZateQ/YndjHcSt
	UIw61NJSbtgJi0LAMlZ9uHp9xy0/95nccmI5Rae+k9XoX/ExyIhVqAbLpdIb4N2XRThBYq
	ROjvth1u885xxixGEm2wbZchNtcL6LnKEFasguD3iGhYqLypWMHy7kiKNukuig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797463023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XrhNS04fqyHigtTTAClMcv4A9MLrHTJ8QeVmgMnUBxU=;
	b=YHnDYLv4nZYDofdWy5ERPRNO65MC0B8XxMFhE6IwQtPmMGjp0GKTDiOjOPpBnqUDIv1JDc
	FzGgs+D+iPkfnpuZf/U5t6FYG4KAW8u7FCLoYL1vpEpIcoNW6Wai0RzL4nSlACcTnCrpjE
	GBWAaUhOxJYXC/TNZvKbem/5rO1jljlTbJjAonD7iiUxpXb8EzQOLrMmwPMgAbxmBDOKRC
	2UkZIj6DvtKPgLd140TJod5w7fwhqptf/BaUb/E0OlHwAeOFndfkX2JhsAl/EWPLO5UK3p
	oS7ku7zEDi2CisXSRmsK+wbZ/Y0q5EwRd0vTfKi7Jcd+Tgq1L5eJrTJpVRLkNw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797463024; a=rsa-sha256;
	cv=none;
	b=Wj5foHpAniBKnOb6ZsvpzsPdA55HhqDB5ebMb9qQUJunW1e2FDbBQVxylcfEENDla9fpPq
	ygTN30Fh3kLjwgzuJA97jJxTrPlVLJRupwdToPgkfE1dAscIAF+nBOufYPofDCvnWDa4FE
	1QX6PChMWiRsL9i4WlbekxhqxC5FFOzkHLvDHYXOtX+D3n/3AnpKewUUOKa0DXacsYsE2x
	Aw5Ipxjl6lvGREHy9VgetI15q6dmij7ouZYdO5moGAZEI7m7XIgSrl5vQIl2TWoTczWvrD
	GrB8HbM6KXmxJo86WEy5jRBczE+WhINIBVEqhqTk0bfYS23krecYyfLZObcQpw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id D220C1BFA49; Thu, 17 Dec 2026 00:17:03 +0100 (CET)
Date: Thu, 17 Dec 2026 00:17:03 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo
 -Z build-std builds
Message-ID: <v3626gjkcopgb2fnauokgxnaiuzc4iq7acqna6ok7vh3fmv3z4@bpqxn25mh3cs>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
 <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de>
 <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 23:17:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134528

On 26-12-16 09:31, Khem Raj wrote:
> Hi Marco,
> 
> I have taken 1/4 and 2/4 into my staging branch, but I am holding this
> one and 4/4 for now.
> 
> This is a generic Rust class, and once it is in meta-initramfs other
> layers will start inheriting it from there. I think it belongs in
> OE-Core next to cargo_common, so please send it to
> openembedded-core@lists.openembedded.org and see what the Rust folks
> there think.

There was a longly discussion on the OE-Core ML. One of the outcome was
that an actual user must be added too, so no dead code is added, if I
get this correctly.

This means rsinit should be moved to OE-Core as well, but we (you and me) decided
to keep rsinit in meta-oe for now.

No we have a deadlock, you wanting me to push the .bbclass to OE-Core
and OE-Core want to have a user for a new introduced .bbclass.

Can you elaborate how we can solve this deadlock please? :)

My idea was to have it in meta-oe first and later on switch it to
OE-Core together with rsinit.

> It also exports RUSTC_BOOTSTRAP=1 for every recipe that inherits it,
> which quietly enables nightly features on the stable toolchain. That
> should at least be called out in the class documentation.

The whole '-Z build-std' feature requires the nightly feature. Therefore
I thought it is obvious. I can add a comment in the class to make it
more obvious, of course.

> Small nit: "dedicate" in the subject should be "dedicated".

:) Thanks!

Regards,
  Marco


> 
> Thanks,
> -Khem
