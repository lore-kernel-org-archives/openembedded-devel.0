Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16727.1797499067056212846
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:17:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@pengutronix.de header.s=20260414 header.b=EpYA+u4c;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D225420075E;
	Thu, 17 Dec 2026 10:17:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797499064;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wVIrw0XaDouIvK514OaCwbwBu/PZfBuV0oyHxVb8o3k=;
	b=EpYA+u4cKYCKUyGHQM6ZJTbHt5wxkyMkLio27q8HlD33DmDXUpjrTmblBVr9kFqJaqh0pA
	noSQS/9JLL/APBr993kZOhO1a814qZ7/BiTd/nEvuQnwhJZYKdeKiM/I0HJQON1scUtkkP
	ONtVDWOPuk2UPsVymom92lc0QqULZFIMeB2OgUOVdEBF5ZmJ4mIFSG9/PikYFwjWbYCkHD
	h1xSfQtSYS6uzj/qV1Hq/gZdsTci1WzsG11rEgm8wwrfVSR+/82Ws5toUth+D05gumXVuy
	oTGLzhYIgKBrU0L1qeghcqWNhVXLDQxrBdYXnhBZsYFLSQkpBeNw2x6blUttIg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797499064; a=rsa-sha256;
	cv=none;
	b=FtOV9DzPmeBzWO1iFgfLaShQ+abKXPfnJ++Syw1O4Us6xfSa20luiHjLA6ioaddQxxA+b6
	JqF9/2wQ0mX8ssN3VT4+Nz/1MtWWmLUf1DQ0goT9qvPetHcqnq6DWzjRXQyAtgml5JjKy/
	qsAbIDaipZjaC6AZlnscTsbYPrUQMInHzQkbX9grk514jTgRAkp+LZf9GikL9w8vTekE7o
	tCbkK3tmVvUkqrGSqm3eHkl9++gmlWx5/xcY3h1ZTxGo6l0Oje4SqCnWJiCEzwHPdrtRz3
	ByrqdTgG7RK3fm9zF4p0WEamGdb2ZKhsQZ0Zarw223KeVhUI9nvRB+btAd7E4w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797499064;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wVIrw0XaDouIvK514OaCwbwBu/PZfBuV0oyHxVb8o3k=;
	b=GfoMOalohrqugbWOXFEBMd2NUqPGWT4z+iPWoFNqW5CRyBGczDLjLzZTdjWiN2ABxYF1X7
	Zf+474N81qjSSut1fclsKwrUNACi3N3Q7e8l+tqBDgGZovfrlz//rCeZ+IPC0z63ktOyFw
	bVf4zTO6McaE3mBslDHQ/13f/AQCIvRhAlOcHN9JYzZQPBA9/cG3nWpxOm/Ji5dGz036z9
	M6oCxvZSHlQpNlcNumyjl0BEvBBHDNxtdrqZVmjB1GAkc6gk7aVkXtqCs7pao6Wh+vEVaT
	tcR43M5uvhWAD8e1rXfqJjBdOAyKcARiaxKVzG8yzTC+7/K/PU63yEEKyCiZ2A==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id B4AE51BFA49; Thu, 17 Dec 2026 10:17:44 +0100 (CET)
Date: Thu, 17 Dec 2026 10:17:44 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo
 -Z build-std builds
Message-ID: <4jtkrx5afyxfn6fod5ddnjxgorshtepwjuleimglubcmtushhg@mtrxf3ghhwbp>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
 <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de>
 <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
 <v3626gjkcopgb2fnauokgxnaiuzc4iq7acqna6ok7vh3fmv3z4@bpqxn25mh3cs>
 <CAMKF1soRXakpQiJFZgiVWnUV3B13QrOKAvTEX8Dcs6+N1iWBnQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAMKF1soRXakpQiJFZgiVWnUV3B13QrOKAvTEX8Dcs6+N1iWBnQ@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:17:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134534

On 26-12-16 16:14, Khem Raj wrote:
> On Wed, Dec 16, 2026 at 3:17=E2=80=AFPM Marco Felsch <m.felsch@pengutro=
nix.de>
> wrote:
>=20
> > On 26-12-16 09:31, Khem Raj wrote:
> > > Hi Marco,
> > >
> > > I have taken 1/4 and 2/4 into my staging branch, but I am holding t=
his
> > > one and 4/4 for now.
> > >
> > > This is a generic Rust class, and once it is in meta-initramfs othe=
r
> > > layers will start inheriting it from there. I think it belongs in
> > > OE-Core next to cargo_common, so please send it to
> > > openembedded-core@lists.openembedded.org and see what the Rust folk=
s
> > > there think.
> >
> > There was a longly discussion on the OE-Core ML. One of the outcome w=
as
> > that an actual user must be added too, so no dead code is added, if I
> > get this correctly.
> >
> > This means rsinit should be moved to OE-Core as well, but we (you and=
 me)
> > decided
> > to keep rsinit in meta-oe for now.
> >
> > No we have a deadlock, you wanting me to push the .bbclass to OE-Core
> > and OE-Core want to have a user for a new introduced .bbclass.
>=20
>=20
> > Can you elaborate how we can solve this deadlock please? :)
> >
> >
> I kind of see the problem. I do question if it should belong to meta-oe
> and not meta-initramfs then

I can move the class of course. I could also squash the .bbclass into
the recipe and don't provide a .bbclass in the first place.

The reason behind the .bbclass was that others may find this feature
useful too, but we could keep it local for now and split it later into a
.bbclass once it's moved to OE-Core.

Both ways are fine for me.

Regards,
  Marco
