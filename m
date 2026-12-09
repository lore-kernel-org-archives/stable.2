Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807404;
	b=qNSdh8xuGoQuvePEqlTpbss1tkYMADKk3RsTzPNx/nVde9tnYqGrWeG21IyorNW7x4JP
	 gM6Oe8nSTbiPEpfGVaU2D57+Tixscw8KnYwWreEEskezTKTvp6CMmgzscM/FmP+eyOesd
	 rDsYVDXV7mIuYWFmHq6gZ8LC5DPcNsgmgpDPkDTZMCnIfspfylALinrRLaUL/Yn5SrvYo
	 sP4E9LB2H589av0cfel/NbWHG0HMP3d7ncwA+IqfGSKEDg1rLe0UDEWUNA4YHBFtNDzNb
	 DV4gwf1aoysjUxoXkCojzafoPairo8ohsOBvsvnUjbQS/cJNwnkefHHlXR7VgfuCn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C3TEjsDlAqFCwEboITM1ySYG+q1uFYr6+0FXcArJMwk=;
	b=aPKAeOq4EAxiXfRH8gwrsDwNMjB+K+3lCgOh+BeMUb1G0G44pqyumU8qc48EuyoAz4Xf
	 umABOsUT9rYmaFurpsswgyxZLgO4tLaYZqLu7oiDPp41pHqH1FV2VWIsE7lnvxwhrHl7y
	 SPI5uqBdnTwd+1Id84bVWXr8kp6HagSdOmMaBInuHrKXJhxt8rqnJNj/4s6Ae+wFYfUJ5
	 v7YDK/v/Ia2MGJCK/kj/17bwzHgXW0Y6gRG59TcDpFp6PuCl5R2DjVYhpeITqR0dn0tJw
	 VSXne9Ne8hB8YaexM0tUqgyUYahcEB+8oG26yGcUPqw/5YgUbHSPsQdZkFPLefz6SKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaz34Bqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E9A71606A33A;
	Wed,  9 Dec 2026 09:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaz34Bqr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CA3171F00A04;
	Wed,  9 Dec 2026 09:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807403;
	bh=C3TEjsDlAqFCwEboITM1ySYG+q1uFYr6+0FXcArJMwk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iaz34Bqr1MrwE6RVEoBDIBiFM5bw8DsCwlbEVqHK2hk3nK/ZdubI5jwgpbzlJSQck
	 BGDCTxg0haTRgzhrTmqSfUb2rLuColEEzQw+Zbvu/GWSakEy5mxO1AHd2uSw/nQENK
	 7Rnd7wpJN/GwhDUoWFUZ2NWAZtKedbImL/19XEHsovdAi+Bd+Jcb9/7zMPtkh8MULL
	 hdB6mhE6kXGamalubGLdz8v5VsA5v1a1NW+HO9miL3qvuGukV+2DI8YCP0DVZItsLW
	 TYCz9+FweRExk9B+Sa6YcHsFOBmNgqloDueaEWCrsHDEWHqJmniSj/YC0eqwaGKbdc
	 VeV2zg/nRxqnQ==
Date: Wed, 9 Dec 2026 10:09:59 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Kent Gibson <warthog618@gmail.com>
Cc: l1za0.sec@gmail.com, Linus Walleij <linusw@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Message-ID: <fjzzqokz366k7pximugnwfjdyeu45j3ndibvz47w3ycboexotv@wklxbunvfsqc>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com>
 <20261126124751.3184158-1-l1za0.sec@gmail.com>
 <20261209065453.GA62898@rigel>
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
In-Reply-To: <20261209065453.GA62898@rigel>

On Wed, Dec 09, 2026 at 02:54:53PM +0800, Kent Gibson wrote:
> On Thu, Nov 26, 2026 at 08:47:51PM +0800, l1za0.sec@gmail.com wrote:
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> > 
> > Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> > user-space in error path") made gpio_desc_to_lineinfo() return an error
> > when the GPIO chip guard cannot be acquired, introducing a new error
> > path in lineinfo_changed_notify().
> > 
> 
> Resend this patch as its own thread, rather than in-reply-to the patch
> you are fixing.
>

Indeed. This is why I missed this patch.

Bart
