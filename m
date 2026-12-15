Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313842;
	b=ls+If0uaytMg8hhdJymX+rBcUnLh73nPdBZUEXOLMez5GsMoMnJY+xxN/IFDH5CGQVst
	 ZnnuPFtzIsYVq84q3mpvz9e0hENVTZdnbNCNQLxgyttNBeDVX5v6p7uRELkasBv3Pspp0
	 IzRyVj+kELLBMO4mgF9YHC2uCl7JToovlDHytQbDTj+qrsqo/lDk2XALude/z7t3LqvFj
	 WgzfFGYKCUn+lkOErITcvZiNjGsigRKITJNho4q66aqsmygsFus+QSyK/Uj/stwHYVEvA
	 48Ic+rajHwBn4woyM98iKVGP9vMVTllUi2tddr53E0Q9H6cu/7wq8ke0S+iNY/8++6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313842;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-ZohoMailClient;
	bh=v0Szdc04NKyBqPgSg0pBUdLVJFXTCftzbKwDakIKZyY=;
	b=UuuFMRaB0VM+JyGj5GiQsw4rkmocFkVb6mWiJvn1YNtH5O+gSL01ZyVi2WV4oBE2cAIV
	 D5YW8V3C1mqEipwEVSUPcnHvLfZvjFpzrUAjH1ilw/+h9kGhNpz8i00P7ApjFrk15d8kX
	 sg+W6HZ5fawonxr9tZy3Uzq/PMSaRz7Ztn4jyNpQ/EfCr2pr9A55EB0mms9SZKqYolEvV
	 FiMMH/yEZ6p2xoF/BRSdhWaap2t6So3IgRCmVu1dTEY4iMRD2VnhRVi/y4FjKDFfYAm1E
	 tyFnVXzFTwbXKYjV8DpvUS0M3V5o54E/INliZFo53WgyXdq1fH2UD9vU8Ja9qc+IRvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icenowy.me;
	spf=pass smtp.mailfrom=icenowy.me;
	dkim=pass header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=Ryr2PxIA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B14D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B14D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=icenowy.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icenowy.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=Ryr2PxIA
ARC-Seal: i=1; a=rsa-sha256; t=1797313805; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Hkl/wfJ3aEupoS41v82YxHRcdv30iAU+GQfLYMJmV+vsZJlqirqOglb5K6R9ReFp3NRJPmgBCnFHLmSHvAUz4FYjuHgugvTXatCHrMQEphHBrqxkKJ/RWMN6GcgVWdKc5tJxd/o3+Pem1se/rjr6d8VheUGZprzIWouL5V8dIuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797313805; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=v0Szdc04NKyBqPgSg0pBUdLVJFXTCftzbKwDakIKZyY=; 
	b=VpS+M4XPDtowgMYLnr8o9A6nG1KZRk+tlkjJSxnDMiN2TOs8e4WvM7XHpwg+g43m6b5775s4FRXgPaH52+PsSwggwXo7lkUBTvarZmCCKMc3Ykw7EWvdr8KoG0T7HpgC34c2dwuZ/UvYvl1V5fW6PPb3mmpVCQe52ZMUSl/hDjI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=Ryr2PxIAk3JX20kg2oRVo/wVqP0ERGlrrQPIt0pLXJQq17OzP4LsIdyHpGHWkn8eGjFsRbDtxpBnkx+XRQe7nsLv7jIZq+Nz+lK37N0zxRaNfARLg57dKtoyNVlWooAsamSCh92ZwDWaeUXrlRWb8GfYqW508OEIdZYWcuAuPvf+dZJoHMvtLGegVQ5vpDyr74e5AvR7zPjaO53nzZdEGvPLfdIgt/5O+3Z67yUZAba55R5awNwqfcdoTUQPn7EvGIeB2V4wwl87jBIjVw79Qf0r33dMYmxhXE2OSUHdFBYJjvXTA1rk5wuAubZCTk8MjBAgGCGg36ObjSRPy7S+fA==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=v0Szdc04NKyBqPgSg0pBUdLVJFXTCftzbKwDakIKZyY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797313802643443.8193994568718;
	Mon, 14 Dec 2026 21:50:02 -0800 (PST)
Message-ID: <8ecc22b15a588b0d34e39927da4101b383af472b.camel@icenowy.me>
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
From: Icenowy Zheng <uwu@icenowy.me>
To: Jared Kangas <jkangas@redhat.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, Christian Gmeiner
 <christian.gmeiner@gmail.com>,  David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Michael Walle <michael@walle.cc>, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	stable@vger.kernel.org
Date: Tue, 15 Dec 2026 13:49:57 +0800
In-Reply-To: <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
References: 
	<20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
	 <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
	 <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

=E5=9C=A8 2026-12-14=E4=B8=80=E7=9A=84 15:38 -0800=EF=BC=8CJared Kangas=E5=
=86=99=E9=81=93=EF=BC=9A
> On Fri, Dec 11, 2026 at 07:21:52PM +0800, Icenowy Zheng wrote:
> > [snip]
> >=20
> > In fact I think the problem is that PRIME is naturally against the desi=
gn
> > of SWIOTLB: The former is for zero-copy buffer sharing, but the latter =
is
> > creating a staging buffer and explicitly handle the copy from/to it. Ev=
en
> > if the SWIOTLB is big enough, the data will just not reach the other de=
vice
> > because they stay at SWIOTLB bounce buffer.
> >=20
>=20
> My understanding of the subsystems at play is a little shallow, but I
> think that makes sense. Are you saying that a successful bounce would
> still cause issues because the bounce buffer wouldn't be synced with the
> original buffer?

Yes, this is what I mean.

>=20
> > DRM PRIME should have some facility to ban SWIOTLB usage to prevent suc=
h
> > kind of error.
> >=20
> > BTW my previous case is more weird: I have etnaviv importing imaginatio=
n's
> > GEM buffers for compositing then with the 2D accelerator (because 2D
> > performance of PowerVR Rogue is not good even with closed source driver=
s).
> >=20
> > In your specific case, I think the memory is allocated by imx-lcdif, wh=
ich
> > has a 36-bit DMA mask -- do you have >3GiB DDR memory?
> >=20
>=20
> Yeah, the board has 4 GiB memory. Some logs I have on hand from U-Boot:
>=20
>     =3D> bdinfo
>     [...]
>     DRAM bank   =3D 0x0000000000000000
>     -> start    =3D 0x0000000040000000
>     -> size     =3D 0x00000000c0000000
>     DRAM bank   =3D 0x0000000000000001
>     -> start    =3D 0x0000000100000000
>     -> size     =3D 0x0000000040000000
>=20
> It sounds like you've already guessed that the upper bank is the root of
> the problem :)

I happen to have a copy of i.MX8MP reference manual, previously for
scrapping documentation for Vivante VPUs, so I can acquire the DRAM mapping
information from there ;-)

>=20
> I had some difficulties tracing the exact sequence, but I believe what
> happens in my specific case is that Mesa allocates the buffer through
> imx-lcdif's DRM_IOCTL_MODE_CREATE_DUMB ioctl, then later passes the GEM
> FD to etnaviv. Because imx-lcdif has 36-bit DMA/coherent masks, etnaviv
> works fine when it's configured with a 40-bit DMA mask, but if
> of_dma_configure() overwrites the mask to 32 bits, DMA transfers start
> to bounce.

Yes, this is also my guess. When the KMS device is exported as the WSI
device (X11 DRI3 / Wayland zwp_linux_dmabuf), Mesa will use the KMSRO
codepath, which would allocate scanout buffers from the KMS device.

P.S. iMX has so many KMS drivers that I have to check the specific i.MX8MP
device tree to know which one is used.

Thanks,
Icenowy

>=20
> Thanks,
> Jared
