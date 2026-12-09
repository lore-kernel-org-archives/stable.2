Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796825705;
	b=v44fHtTCMt9YXzJXvqz07pxIRG/5mTxDngqDsCduQd91P0jcW651q33Zct6qNsKr94Ir
	 0WvQ0l8be1MaKik8n2uNYSEyG4Y+gFEwGNW0XwZwfafc9m//s7yUM6e1/8fLWt1p5bdRp
	 j0IETrAkLUAoK+pHKgFbQhzMKXH9IcBOXWlRHQq+xQPE9cPo/qicaAe/Pm25FFHjR0lBi
	 WMtONWsYhYdfDRu/Dyc9I+5SgiIo//TBMuDgOL5F7yhDP2UiJGf0b4eEJkaTWdWkiQKst
	 r+PxwgqDWqKqXyAO+d7sUehXq4A6tRAzS6qAjimMLOTyh7pyF/g+UehvyvHH8u1iN1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
	b=F2CzyGBh/ocAffPSxoSQfJmubB9VR/ADxIEf+3cebuf7gAqzueG31+oSbGc9C3TXWnhq
	 cgagizw+gWIgdgevtbkRdYK2j0xJe/FRiRkzlZ5PimWd8XY3FPhiZFhLZyiLIJqSsN4g/
	 Z12Im9/E4VgOo+f3p7DAIdtvewTOkqgJwMzc4psnxiHBoDiDZ9qOOQOtvc4O85ioYWBn1
	 PmJn/5ntgDnZmcVhDPlUMsUCZTVCCrv6WuVmC8yiu5DhJ1WMzKYXp7zKZcISlg08wN9YZ
	 dMmHwf3w29Yw1tMuhy+tcJ+M1gy91E4bPwLqJEFCinN6JlxnUYhtZp638AkL06fgLLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B8s03YCq;
	arc=fail smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8726606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8726606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=B8s03YCq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c527383d51eso167380166b.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:15:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825703; cv=none;
        d=google.com; s=arc-20260327;
        b=b2pTHqrASs9zYPeSChfmB078wXdKkWHOLDThQx4JmLVPpdauc/N3WvRk4EzobHCGPe
         aloIjKRsyvTlBV7MHFqvAFEr2hpgzrCGRhIaHEk6ghsvhu/JKRiPrfrofGNX6RiwsCIP
         h7mRVSUeQwN1HFfOy1RtOm1RHYOnMOyUQ3qecJMO0cYMeW3EC1J2uZRUvTyaREQcs7Qj
         rVpDylaM58D7gxSbmFyqFd2PoouP48KfL5tX1ZbbNJO3V8gns/Os8Nra0pYyMg4eZ6wA
         Y2ls80pTWaxaH6sQRT44YYRzni5I5fhEGgpssO2qnn+pX30QyLVYlHmN9z/a4P0MKjFi
         yf+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        fh=ETUd4RmTNByBevRPc7wN9ODqJy/gQncN1kpfhiDaMZs=;
        b=KRB7h85gvc9XLE1v5Oc+Viilj6iDP9EdWqgJi8kF/Uy8fRp0n+AE023u5CCQrxT6NX
         oLL3Lk8MoH+RvIR+kZC7g55T8JP5n6UYEklzSa4PJTwNZ/a+Zc9S4Uhx03slG/Umkujh
         xbsKIJogPD8JxgT+T9Ut5cvofIwcf1zbPiIHr84ES+hkB529q6VO5dI5jit2JOL7MXi8
         dl/+z5IlLBa29PcSKVaXrI5eF8vlodZ5Z1UWnR1nfQf/k67L0mTYrHkDH7yOIAoX3aPs
         gVBHbww3u1pQ4W7WpQCqtcsKgk6rZbrvTSs30nbgNlLOraexXAIVU9iYRBT3C/ekR+8R
         pxVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796825703; x=1797430503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=B8s03YCq4Nt3pQyed/V46+UoAvBD8wZTttSUu+aMZ/rlOS0cPCnGqYF8tYZJCH+k7h
         slJHeFpCr6gFg70jtrS/TTJ5qFfFuM2eCqguHr3kIsZ3wcgSIJR99ZWtbkNNoENjv6Oe
         xCL57kKkbNLuybeChrz0+aM1Wh/p/jV9PCJxMBx0GMKF/+y/CLKOlHiqx7ZKlKnRcZOK
         mmWJZkmwcRzbzGTL6QY9GG2PXzpb+go7bmGZrf+9YG+MgNhzn9rhnRs8IaSikRGpvEqI
         VQqs0Z4qa3k3qeGJvkrBKo6600hbZI8DX1lpOtgMne+VyALIdyF/5t6LYP+WIpyaJJqR
         yXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825703; x=1797430503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=Ttm2CqnmDUQ1WVQnSkVI9q6uZwCKglpD2A4NbF1f2pEHGEYn+eLs1XO3MXRHNYx3vk
         OYycCqOst/0h5o8s5smhz5EG1Y6iRE2gY3h7xEORmH8N99lsiXdtbrBoHZtLq20YXGPF
         pL9QdpStVEO5lPkFvmcKGSxLfRqlUaECrlEamvHfbXRYHaDvNpFf04Agn5tdyix5v+6X
         3gpbaV+EDxyAFBxFdCT6rq9XOOs91uVLTdLrzbyGYNqfCr/QVgBWiBMuF2HNagrACgAT
         fR7BMgZ0OTkB7tUDLEAsrM4CAXF9P1JAc0ATuFFdj7SXx6mKxc0JlkcHpJjkqjAE9osY
         NZCQ==
X-Forwarded-Encrypted: i=1; AL+hErH3WV+LSPiX/yiHBcB3kN3adATJBIklmKMWxNhdtikUlP/4r9HcbeDfjL7OKsBEP5ITS0RDjNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z98l/f3b1w369HUwxM6lCDyxwxhUOevpGkjmZme2JqdR2i2mwLJ
	R71vJ7t+WX5x5VXh5KoKa3x/QVccrSCBwFZPifOob8XStUAisSVKH+9yAdcNRFNup3V/CxsS7GV
	sMysdafmzqZw2ZWyH4+Ifa6DbtIMvkJOmWGHFqFsgHQ==
X-Gm-Gg: AZFdTZcfrZWJwgKMbthnMwoJwwWQRBRlgU1kT3ICJYvpAR3LrBLMwCfAV7tT4JpysGK
	HIKu9IMNAkNzFIuIJG+mZHgRYnreuxQFI/jmY4x6Bc6Kpfa2BN77dilWPcnr3JOmnhu/qlknQnG
	NkDgtWaZglllHbrCGNRySRvi9AmU7p3NlGuW8YGGV+e8S2J2IL5MUd7BarmzcLSTwjvsf01lxVt
	e4638SfJUnxeiGAF5fTdtitYuuG3XzxyiGAqykObRoCy2BJZqUgzPngeFyMSOp7SLYcDBQc/s+w
	VTF5RnZOuQTeap9alDPWX5TIVmUsBHrUIiA6jD+cvRYZY9na407AwbtOIWIVAO0D25M3SMIRd2N
	RG8AlMcVeg9bZsd0i2lJKc2z2aklIo820aQpj2fjonm+SK0ehH9IKg149YlANK7tV9Xt/gQ==
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id
 a640c23a62f3a-c55770c5d8bmr300556166b.33.1796825702988; Wed, 09 Dec 2026
 06:15:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net> <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
In-Reply-To: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 9 Dec 2026 18:14:51 +0400
X-Gm-Features: Aa3M54of9sFUxbX1vFMv5s3G_yQtKJwhxCryslZI2wdLY9RW5jTFjwEwmXApaSs
Message-ID: <CAKTNdwF7QKfU34QmBvm9Yendab9U0eoetqfO2KbhX9Uh7op3hA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed, Dec 9, 2026 at 5:52=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/9/26 12:07, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the GMAC stops its
> > receive DMA before kexec hands its memory to the next kernel. Do it in
> > the glue driver, as it lacks a .shutdown callback and nothing else on
> > the platform bus stops the controller: received frames otherwise keep
> > landing in buffers the old kernel had posted, until the next kernel
> > probes the GMAC and resets it.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
>
> I'm wondering if we should generalize that for other platform glues
> in stmmac, this is generic enough to consider putting that into
> stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
> does its own thing for example, but it's on PCI.
>
> sun8i has a shutdown, it would call the new helper + do its own shutdown
> thing.
>
> Can you implement it that way ?

Sure, let me give it a shot. I can only test the Rockchip part though :)

Best regards,
Alexey
