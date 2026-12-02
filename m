Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249724;
	b=RpCSBu1igmDi8gNnevf5Pu52x/eb4YAcl0ziFLg5KUWJaA+GJ+3Svc4+Qdz6U0Ox04XQ
	 E+u1xmP/Vu4BWXVy18Ie+nhCqRP7fQamiOqsM+j3li91jUqJEpvSJEhSepwgjabkX0UAH
	 xaunxvQq9GLCbp9pUuDa0WZlR1NxTj0Bl4vlJcYfwVO358PxjwnqzPNcsQw0hJh60DRfh
	 CHNFbAygTW03yIykEZ0Plf4MNapvojv6ddMyA4eAkfqRPskqkDvdCGP4/6eNk/dBn6tDa
	 crYIIswJ9EF5HxTC22M+yGpFrth/6hgM944R/LNhbUzZ6lraED2KKYhhsP0trdDSp/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249724;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=x5BwiB2QuILROl0ik+Xam3njTZ2HJBJwsrA8O3732Vo=;
	b=pnpEg4uptq2bvDp0fMrtZO+AgV9zD/vEBYCYScVPuN97RrfEZqmDqwfiwqDX9JjfGMwd
	 imotpffshBwxnI/K3kbPspX9NkGifbS4hHJD1FRsr/63vhCZ0ONsgVxVW/G/9M95OXEmj
	 U8C1mq7Etx+u2/V5jswSJzrIB21FLbwWbBKLupsWH4v37f1tfUzvFD6os9jFeIB4wOX1s
	 GPJCPetUxxe8EZUfjuinEiRWYut1utAuss3lz4W7bQX22+kmJnttUm0fX7juF1Wuc87D6
	 6kOs7MK7WsZLLpuZ8S7GkYQCdVBxUZxSLgSZJ62x6ccMtT9ClRyuX7qLCrOv46sJskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eP5oyrUA;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86F8606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eP5oyrUA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 109651A18F6
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:15:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3B2E6075F;
	Wed,  2 Dec 2026 22:15:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB88811EA1E07;
	Wed, 02 Dec 2026 23:14:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249717; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=x5BwiB2QuILROl0ik+Xam3njTZ2HJBJwsrA8O3732Vo=;
	b=eP5oyrUAQtSTOE5E6fu/5AePrsAqv9JID64dXC+zw/RUDjmUyYKn2z/jjTIyeNfQC4pPSE
	u1anVoibqouCp6KUhuU3nV02c1t1S83gvXJbqau5baj4BvOTHdcuRCfPr5f/vx6dDhoYt9
	M7AysS5jFKgTQL2SPvTX91dxQGgkyuZCk4qzmmB4OJDtUKklU/NILpM+3BidIObYN4Zmo5
	ZTmcBCDKi3o6j595OB8jeilFCTgzShYhbJjZN58GCMYdkffQVPXoH+ehM/Qlj6zJ9YVoC0
	FgjXksUU/biXVWL1FEEDhXajQlkp6wjg+I/tIZv59FZQW+9MZ5h7y126RfshSg==
Date: Wed, 2 Dec 2026 23:14:53 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <2026120222145313ce2484@mail.local>
References: <20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-v1-1-2250225e6d20@renesas.com>
 <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3

On 25/11/2026 10:15:48+0000, Diogo Ivo wrote:
> Hi all,
> 
> On 10/1/2026 4:10 PM, Diogo Ivo wrote:
> > Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> > I3C address, which is 7 bits. The length of this field was confirmed on
> > the documentation of the RZ/G3{E,L,S} SoCs.
> > 
> > Fixes: d028219a9f148 ("i3c: master: Add basic driver for the Renesas I3C controller")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> > ---
> >   drivers/i3c/master/renesas-i3c.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> > index 28c0927a0179..8b264f72e55c 100644
> > --- a/drivers/i3c/master/renesas-i3c.c
> > +++ b/drivers/i3c/master/renesas-i3c.c
> > @@ -37,7 +37,7 @@
> >   #define  BCTL_BUSE		BIT(31)
> >   #define MSDVAD			0x18
> > -#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(21, 16), x)
> > +#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(22, 16), x)
> >   #define  MSDVAD_MDYADV		BIT(31)
> >   #define RSTCTL			0x20
> > 
> > ---
> > base-commit: 66b734f67a4a0a4c2313afb89033d5ab8b8f7523
> > change-id: 20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-0ba701c9add9
> > 
> > Best regards,
> > --
> > Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> Gentle ping on this patch.

This doesn't apply, please rebase.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
