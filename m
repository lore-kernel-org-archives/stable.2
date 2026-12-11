Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984141;
	b=m4OIffPP7qqDaWK42vdw8O3w7xkIUJ6OSvexM07PvZPL1olyztoEBIBBWT+l7ifmlhwa
	 i0pEAR9yZPoB4pUW+wtOAbDx6mnRZBc6H3Rb7d+941DHno7K7PKzX+lznp1Gc1VLbjHWY
	 yMPncy2mWYdWcuRj0uI5N2fhcIeT4fvCS+9ie5ywg0PBxRZW4QPAZ+pcPsDm9DnIBh0U4
	 QCZRSeL7115COsmn3Ba4+MABdwPQJ4YqnN/eAmASrcpGkNASutGcwtElpnn7oZFd9OXRb
	 Bx6qyitWNCgjNhFuGMjIEjon5Q9odLQzwgIvpe+YjjigQM4SZ2toY1IgX8mWU6nb2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984141;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sOHM9o3Ftf9QvTpnQnkmV7GSxalvo33g08iaeBVpqEE=;
	b=XeRM1dZ+6rsO9z7RAnFpPsvrNLpxaa2BNHxvwUzz0GVc/nfqHTk9MLl9rWb+XWfL56W9
	 O1GGFa5NMT1Pb63EgIYLZng/MUmSZbwCqvFICBHvPdCyDW7HPpIcjHx0jRIbSoMGcrhDt
	 qa+p1pXHB4OW0PC9g++cZRjdeg7DPFlpfi2MMKhXbBzeI6irz/Cr/ngIrfhX+fWsaL0Xg
	 S/XiP76aAFQQ4Qwac+8165grrAv8DzSfezUaRgc8FagM7wx/S9eb8q3rc41vmZ4v78bcK
	 HGAVw1zvDO9ivPvzJZOr/qFqgVQHuWO1/pUp8UTIHEm8tV9DpD3xOKrdia+5keRfjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8mCirxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641CA606A31D;
	Fri, 11 Dec 2026 10:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8mCirxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424FD1F00A04;
	Fri, 11 Dec 2026 10:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984141;
	bh=sOHM9o3Ftf9QvTpnQnkmV7GSxalvo33g08iaeBVpqEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y8mCirxj+zLjH5IOlQDQBq6G/8XKLqfplZ5XxyaV84DSqKCSHOR5VMiCHDBEGiuMC
	 tCY5x2s81Scai0osxppYqDCVgaRqfY6TBJIIC/xJITAJLv1ExSQ2/ixWYLFMcSOAz6
	 kUpIDSG/DJJH9BhfUGzkFcmeN/dGPBIeWb/aq1S3yy+4oWfuLg9VRJU7AvSEW/K9y1
	 Uzb6D7KnGp/7NY6FfrC99OnhM7dZqV5dDeGqKl0mcYuEOAzbVv8NzXCd3xdVifH/mP
	 KOCso4JrvHJ9IZ2HCg7SzfAGdpEibn8nB8v90GHM38RN/1MKtU9Ui7qu33JwQk4+fI
	 dQBHBow9v/h4A==
Date: Fri, 11 Dec 2026 11:15:37 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
	Guangshuo Li <lgs201920130244@gmail.com>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
Message-ID: <axvNGj7CYDYah3bf@zenone.zhora.eu>
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
 <axrYCLXNtr99uhjT@zenone.zhora.eu>
 <CAFEp6-2HVNpgd3wNekhJq1RKi0K0Hag_KUxQYOmeN4FZsDUjOw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFEp6-2HVNpgd3wNekhJq1RKi0K0Hag_KUxQYOmeN4FZsDUjOw@mail.gmail.com>

On Fri, Dec 11, 2026 at 10:31:34AM +0100, Loic Poulain wrote:
> On Thu, Dec 10, 2026 at 10:28 PM Andi Shyti <andi.shyti@kernel.org> wrote:
> > > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> > > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2ade1aec9ce5aacedd 100644
> > > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > > @@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
> > >               if (cci->master[i].cci)
> > >                       i2c_del_adapter(&cci->master[i].adap);
> > >       }
> > > +
> > > +     /* Runtime PM owns the clocks */
> > > +     return ret;
> >
> > I think this doesn't work with CONFIG_PM=n and it would leave the
> > clocks enabled.
> 
> Good point. Then If we want to keep the driver non PM dependant,
> we'll need an explicit CONFIG_PM check here to ensure the clocks
> remain balanced.

Yes, we need to make sure that things work also with CONFIG_PM or
enforce the dependency.

Thanks,
Andi
