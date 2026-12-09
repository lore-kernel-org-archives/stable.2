Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825588;
	b=PesBWQyZmS2bzSWdtmFXedLR3cc6H3vj1M9Jg0IpTL2SB0AvKmib6ZAWQzYRF5gmji+I
	 S0eYPlBrIUQ1dmDjRHiNBbnksmexLqsmdciy1gt1ksjxJFL8hdMhoRUwbGP+sFpIyxVjx
	 DafWydTRubH+DE/4id6/d5z9RTg1dluL5XK5ESwvpY3k5Z4/IQbamP25S7/mkxkf0H2jP
	 J5B8FrUvpGSEGdcycOLhMPztFwYAoszP9rBy9apxNToEM+89vkwDIzRBZSAZu78dIkVdR
	 KZntr/EEKMStY3ZnVTgvL57HX1zPBCMD1FLPJ5bI9ErJH99I1bZ6qEiRCF8PKU0eRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825588;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EEgqRcp97kDBspVoqtRAhwLQ2uWQCQCABKV9xBfihDM=;
	b=tBPnbW+EXPU8BRkYzkX46HA9C8wnZ6jChJ5OkZEAlZH5V+D1mV28xs20xqjJRB9082et
	 kfBLjh+dkqUI3Vzmsq8UIIFpO4+JVqrJpHd/9iIFm/IcS3uzLEkU7XpxaWdPSVeFSw6T2
	 RFfcRSLVNYt7YwunO9mKNHsECS8F4hac8qh5Sb/JGmpFNwwAtI4qPqgzRypoqyTe2Xn5o
	 bmSAFuVcjP5psQzPPOnioh/7FTqL2G8RxpKDp5hzRPIHsm+bYWuZJX1XPUTmMfnN47ZjO
	 Dx6KJqioxe7GpfE2OlGUMJ4R7GcE5Y4ZM2Jyew3RX+G3KtUwSMEBo++uN6dp/n4JG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUxvzgof;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1E877606A68C;
	Wed,  9 Dec 2026 14:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUxvzgof
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D373A1F00A17;
	Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825587;
	bh=EEgqRcp97kDBspVoqtRAhwLQ2uWQCQCABKV9xBfihDM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUxvzgofOdunB6kRbUbjF7nHh/cskvgKbzboNVbervemWYd785kNqRWFOekDS1grD
	 Fuy7NsF3Kjx2Uz8aAmGPQsXryHgj0Z0UZqui1YewdoYztMFjjp9TpsbZ1BTuRB3I8q
	 wETnvf5N7sDO/nUmsr6XoCuTIFgqbdcTO/YUHAehmvjg+WxEbVGcd25QCv150Ol88/
	 a3d4pucD0nykEk9C6BFSbjSlu0vdS3yd3axpdazvElF8pS7NijcV6HOM2AR5PoMbNY
	 ufpL5pPTqG58fA8sCL6WJlKGK589r34jtRFTBVHIlRsUyubbf518CEmrURGPnZg/7r
	 sZDNCeYMGGObw==
Date: Wed, 9 Dec 2026 15:13:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <5tpdzqujvutbsenbr7kji632dxszpusnqfo55xue5o4kqdw335@a7uchaiakf3i>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
 <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
 <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>
 <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
 <9F67C7A6-3C8D-432E-A315-12004E0B389B@gmail.com>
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
In-Reply-To: <9F67C7A6-3C8D-432E-A315-12004E0B389B@gmail.com>

On Wed, Dec 09, 2026 at 01:24:32AM -0800, Dmitry Torokhov wrote:
> On December 9, 2026 1:14:08 AM PST, Bartosz Golaszewski <brgl@kernel.org> wrote:
> >On Tue, Dec 08, 2026 at 09:18:46AM -0800, Dmitry Torokhov wrote:
> >> Hi Bartosz,
> >> 
> >> On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
> >> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> >> ...
> >> > > I'll leave the decision on combining them to Bart.
> >> > >
> >> >
> >> > We can keep them split. Do you want to address Andy's comments in
> >> > another revision? I'm fine taking this series as is.
> >> 
> >> Please go ahead and take it as is. The only code comment was a line-wrap
> >> nit in patch 6/6, which does not seem worth a respin.
> >>
> >
> >It seems, there's a comment from sashiko too?
> 
> It is benign. Uevent will print (null) and nothing bad will happen, but if you prefer you can drop arizona patch.
> 
> I may look into how cleaner test the node (or maybe set it up upon creation) later.
>

Ok LGTM.

Bart
