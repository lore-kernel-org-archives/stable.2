Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420850;
	b=0SE1gFpsF8p00uxYykJaNxlmwHHclqSzRI0gbaQ7+I63mvrOr9YDWhHhGY1egNO4ffN8
	 VqfQDJEQAuReCUAS3qJPIF+o8YROjsrlXwx292HbnRtoUgjdLOoO0sxCqp2UZom0m0Ag6
	 8YcC4Ax4AKLs48PBUZtge/I9wxZ/T7a6Xux6S0VAyJtUGqUMrlsx9gyq6kgS64YVH3E1g
	 Oab3LhumijIF/Kz5ZsxE9NviZ2jLx9Z4ktfMuV8oWBDjFlqt1YqW35GcSJXuDhAVIbXYg
	 reg8sVP8EgTAnagLkRSGYISYPeinhCqOLHRbdcY3EjiorpRI5BykhY5ZBqMw3e8IJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420850;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ns4sWk0hPqUG2jwLYtiNe9N2E4dyudyG67ZYj8L1ltQ=;
	b=kTk53m3ebhFo7SqCPiaCFayYZ/EyONGqTnowdr3x0kecoHRTbvnPKYCkEhKQIqi5r/K2
	 QnDCclyt+FTh0O33zaNhIIYYQ6gWf/dE+l1wkJVF5ecDQw9sAx/Q86PMi8UsNfITjYHml
	 u22nU5O3I83KPW2bokEtNSnznyaX6Rez2AT0bQ7zdqDhSwbrwnqKXA4ddUPhIHm5UuI6a
	 lnOqQvClT6BHHQRiBdwIjUHz7epmMQH7DsFMfQr1qtMxkJQk1lyzxDpaAvgtqCpYPN+Gx
	 wANnxH1odr0qEpjCpQmfBzl20mO2DzWeq7LJYtfbi73dh/0P/RhkByFCeALLIiACfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=aIZAcps2;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=G73MR0UP;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D05606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=aIZAcps2;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=G73MR0UP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796420850;
 bh=ns4sWk0hPqUG2jwLYtiNe9N2E4dyudyG67ZYj8L1ltQ=;
 b=aIZAcps2qyPekMvUWhOSu2gP6EzZge/xqRHHloOUc72bwpYExXieqRvRvHoMvVpqlJ+5QAnya
 +1SRG8DbTQwb4POROwl1NMolAY4YVIXBlER6LI/x9EX5bsVYsLi9nyrLtm91xoLGyXP2RjtNBag
 evj+ZzP1PHbSIqkNc9nu6yI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796420850;
 bh=ns4sWk0hPqUG2jwLYtiNe9N2E4dyudyG67ZYj8L1ltQ=;
 b=G73MR0UPPH3HenFm9U1qAqGRNyF7Zsc/lKQTAXbJVxKcYyraPB1M5R6/Je/ailUwY/jkSzVvy
 bDVlRnOAqPeLszFX1oKLssZ28JrZKqzfrq3CS0grz9ho0fYJGPs2f0DEG+UXaf94WtEdP+QgCkf
 7F5e/HVO9wgbH8/SvbELcy0=
CFBL-Feedback-ID: 6b1334edb6ab394d097fd9b0:aad22b34ef6d5c547ec309b5e42ac829
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1334edb6ab394d097fd9b0
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <b891300fa908c4729840c65d413e3802193d32a0.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau: fix PCI device reference leaks in dispnv04
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Jaeyeong Lee <lee@jaeyeong.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Date: Fri, 04 Dec 2026 16:47:24 -0500
In-Reply-To: <20261129060000.274231-1-lee@jaeyeong.cc>
References: <20261129060000.274231-1-lee@jaeyeong.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

NAK unfortunately - Yuho Choi actually sent out an identical patch to
this one hour before this, sorry about that!

On Sun, 2026-11-29 at 06:00 +0000, Jaeyeong Lee wrote:
> pci_get_domain_bus_and_slot() returns a referenced PCI device. The
> nForce arbitration and clock paths pass that device directly to
> pci_read_config_dword(), losing the pointer and leaking one reference
> on every invocation.
>=20
> Keep the bridge pointer and drop the temporary reference after each
> configuration-space read.
>=20
> Fixes: 2fa6d6cdaf283c05 ("drm/nouveau: deprecate
> pci_get_bus_and_slot()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
> ---
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c |=C2=A0 6 ++++--
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/hw.c=C2=A0 | 13 +++++++++----
> =C2=A02 files changed, 13 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> index 1d3542d60..15859ec5a 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> @@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int
> VClk, int bpp,
> =C2=A0	sim_data.two_heads =3D nv_two_heads(dev);
> =C2=A0	if ((pdev->device & 0xffff) =3D=3D 0x01a0 /*CHIPSET_NFORCE*/ ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xffff) =3D=3D 0x01f0 /*CHIPSET=
_NFORCE2*/) {
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t type;
> =C2=A0		int domain =3D pci_domain_nr(pdev->bus);
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x7c, &type);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 1);
> +		pci_read_config_dword(bridge, 0x7c, &type);
> +		pci_dev_put(bridge);
> =C2=A0
> =C2=A0		sim_data.memory_type =3D (type >> 12) & 1;
> =C2=A0		sim_data.memory_width =3D 64;
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> index 8b376f9c8..4b29b77ba 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> @@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0x0ff0) =3D=3D CHIPSET_NFORCE) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t mpllP;
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x6c, &mpllP);
> +
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 3);
> +		pci_read_config_dword(bridge, 0x6c, &mpllP);
> +		pci_dev_put(bridge);
> =C2=A0		mpllP =3D (mpllP >> 8) & 0xf;
> =C2=A0		if (!mpllP)
> =C2=A0			mpllP =3D 4;
> @@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0	} else
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xff0) =3D=3D CHIPSET_NFORCE2) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t clock;
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x4c, &clock);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 5);
> +		pci_read_config_dword(bridge, 0x4c, &clock);
> +		pci_dev_put(bridge);
> =C2=A0		return clock / 1000;
> =C2=A0	}
> =C2=A0
