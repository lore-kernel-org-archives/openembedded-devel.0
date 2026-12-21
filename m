Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.48031.1797851341445787550
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 03:09:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=g8ozBn9R;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 27B9E202012;
	Mon, 21 Dec 2026 12:08:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797851339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ud99snIDZOPehvlCSlcmUpOBllLXGiEs0EfpUxUQqJk=;
	b=g8ozBn9RLwRjLKd3gKxe5eKeT/iYBAF4MGl5+ZxHpcwOrvBpDLpVMkhGg+e7VnnWO6ur2T
	sLprSNf9O9d1AroBPmRj2IcD30nqs7zaasdrhYR/B5iaN6Ayl/a2lgSOhB3QREbgTujUVl
	5LTFpESIV2qYqGAQDm7cyXXVbqcKCOhJ64M3wuy1TstnUWQkaGUVrgvtk1SqbOpdGU2yf8
	zWFGidj20a4hE39zl8I29b/w5B2Q9MrATwcDE4E/HzC0b4euMl4RnNI6Tnu0ht3rXJkvll
	OToNbPJIBLNPWmsuG7iqxUXUaKTMpppjVIA70MmiOX7Pql+xDE4t8MwGCyalug==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797851339; a=rsa-sha256;
	cv=none;
	b=CdnzSmdE9mwQ7LOTN3YaE0YyfNW6Ilv+dfutnPBs+JmLUcWPAZpvAQyC9N5lXUsRMo0THk
	S3C3/zSSejz+4YbDqHzuG83upyVwQmflkIde9s/jMUQy6XXGfQbLLm4/2RNWuHNwIBYdge
	eykdCiXMAu6z13hUeTjHIKfbiOpgX7fAGNUdbWHPUrfjcfg/LTpesaOl3voaCdVT86sCPB
	bdcBdTbHVK0e1r0j8VN7+l1C2S1k7AMzyOwuknGWDttRvgyRnjlxuzLtQZkJnv9YnB0EzD
	IyMVtd8h1ZrtonTez/Ez2de5tNeZ3wpDy7XRVl3oCtK6xhXKNhguybVQOZ4fQA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797851339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ud99snIDZOPehvlCSlcmUpOBllLXGiEs0EfpUxUQqJk=;
	b=DgM5x9sWp8MeeEJaLzePqKxHPzPZoNn7/3omyWny2tDtO7dP4O0u3DP0gzCVVK0ro7g3PM
	5zWvodXvB27oM8S0kPrqVfDFCikOEVh5vEDJ3El4bD62QiBFrpk/itZbdUh5D7XyzTvBf9
	cqy9uPR3wEYJ+q7hmaB3vM68Zzc/eMLgqcszIrsQWKnk6L5YDQXPKz7hgqNiBcITg5xbyr
	U11x15/yEyc3q5zn32s0XWiIqM483J+w3ArjNpimVJximz43bJodF5r9XyBFy+hWVkU4NA
	xSDPEPPoD8boYFMCpHKNJGrd2CWoORrkfcpLXBgBILrGsdnwKVl2tqZD5KiXTQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 100A41BF7CD; Mon, 21 Dec 2026 12:08:59 +0100 (CET)
Date: Mon, 21 Dec 2026 12:08:59 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de
Subject: Re: [yocto] [PATCH v2 0/5] rsinit updates
Message-ID: <ivp6kyzy3pel34nhzol2pppnsajuakakhvofk4nmhpgxnqkqmx@grtrabvgjfvc>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
 <20261219160719.424923-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219160719.424923-1-khem.raj@oss.qualcomm.com>
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 11:09:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134757

Hi Khem,

On 26-12-19 08:07, Khem Raj wrote:
> Hi Marco,
> 
> Thanks, this landed nicely. A few small things for follow-up patches:

Thanks for all the further input :) Definitly worth sending a 2nd batch
of patches.

> In delegated mode rsinit-tiny's do_install reads a path with MACHINE in it, but
> the package is still tune-arch. Two machines with the same tune then get
> different signatures for it. Setting PACKAGE_ARCH = "${MACHINE_ARCH}" when
> delegating should fix that.
>
> RCONFLICTS in rsinit.inc compares against PN. With multilib, PN is lib32-rsinit
> and the conflicts get the prefix too, so it ends up conflicting with itself.
> Using BPN there avoids that.
> 
> The deploy dir check compares DEPLOY_DIR, but what's read is under
> DEPLOY_DIR_IMAGE. If someone moves DEPLOY_DIR_IMAGE, the check passes and the
> init isn't found. Comparing DEPLOY_DIR_IMAGE would catch it.
> 
> Since the ptests build with panic=immediate-abort, the first failing test takes
> down the rest of that run. Might be worth a note in rsinit-small, or building
> the ptests without it.

I don't know the policy behind ptest and OE-Core/meta-oe. IMHO ptests
for the rsinit-small isn't very useful at all, except for running unit
tests with different build options. Therefore I thought dropping ptest
for rsinit-small too, what is your opinion on this?

> We haven't exercised the glibc + musl multiconfig path yet maybe it will be good
> to do that set.

Can you elaborate your ideas please?

Regards,
  Marco


> 
> Thanks, -Khem
> 
> 
