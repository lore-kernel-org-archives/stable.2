Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878768;
	b=ml9PsUm/PP76WpEMSg5uE6PnsnezHwAxmbwiCM8SWUnrGeLo8dTw5GnEYINrbZ039AeT
	 oX/YBlWlAsZYHGnGPSmpjeyDwHYlg2w3/Aq0lYBP4j1Ym29xI0q/SdtE6PVlJDY6gPxTX
	 p7Fa/0wOX+VS3TJUkodQYvDe9gFuLoyI7paereDQVtdP3DejXiGRQHh//nyZBhTNI2HeH
	 ao+DfLcdLr5ZFAta+dv5q4kJowQ4job4FutLLtmtPm8FB95ssAHS4acH2Qe7wIS8lTbGl
	 gqimR/0umjEkcdBdhg5UUttD/P1kyx74E8ebZQ9rXOkIOT/tJYhF1Kf2hH+r+l0FRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878768;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dMxnIvF04OTc4GHSpYTCRSasNUxK8KdbK1BUImMADOI=;
	b=u91hukVehK8k/GH691mLcw38KFJjwOv2mRaJtk7cZVqtdytol+Nt4tO/t6dkRBMoAWMF
	 8+PpFjHIK594dlN6j/1Psl+CoXaVP40ErXAWwcXwbUeWoYiyRo0AGe6dGeVxcKVLD4Jby
	 Lj8D7Mu5cwwmcLigtqxskEMn7OrZ6DJjiF67ND6EY2kXWLE/ekV+B6HpGxYSVHZCCXUxQ
	 zdm+SiZdG+JxJUS7A8EjniFXS0KwyJ1DaYSsX8Z9o3kzYCOCoPR+d7pxor+MjX2SbJ0qS
	 Vb1FWo7bJ+8r20kRa4tedOKawhOZM3sRiBOSRfBAzXNqi9DaAoz8cU1BN3auTlyDazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsuomSSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A1D606A31D;
	Thu, 10 Dec 2026 04:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsuomSSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518991F0092B;
	Thu, 10 Dec 2026 04:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878767;
	bh=dMxnIvF04OTc4GHSpYTCRSasNUxK8KdbK1BUImMADOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JsuomSSR4koS7H/Qld5cQZKzQ0ejA4wih4Jtx25eMPPJnvrLo2/si13GnfkIGKgow
	 bnUh+CVtLTHLTz69yzBCvSw/B/M2LZBCz5zKO6/4Hjv7sYO9M+CMw/OT+KLAqSuElC
	 MTs0pyXytAuODp7aOphwdHkrPafOeKjlGCVX7YqExCWG4l2+8bTDhQf5rJTcxW+G4C
	 NFglPVCDHSIy9zUqR2HcxpovioQLd3zdnr/AhZbkmyrfB8wk08lNS5tpZ+exqx0/q3
	 ESgudwXKKWafoTpYVgZVWUkXTFSrio8R1c4kF/+WHLXj0sLMCY0fn+v7ZVsXmMyGpG
	 y1NcVNViXK2/w==
Date: Wed, 9 Dec 2026 21:59:23 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Eric Biggers <ebiggers@kernel.org>, stable-commits@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: Patch "arm64: Drop stdint.h type overrides from
 asm/neon-intrinsics.h" has been added to the 6.18-stable tree
Message-ID: <20261210045923.GA796661@ax162>
References: <2026120251-scarce-wrongdoer-3631@gregkh>
 <20261202201303.GA3614410@ax162>
 <20261202212459.GA2007483@ax162>
 <10739acc-5c60-45a0-9e01-cedea43c1080@app.fastmail.com>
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
In-Reply-To: <10739acc-5c60-45a0-9e01-cedea43c1080@app.fastmail.com>

On Wed, Dec 09, 2026 at 08:54:47PM +0100, Ard Biesheuvel wrote:
> Yeah that looks like it should work: the intrinsics calls are separated from
> the module init code that integrates with the kernel APIs, so that the former
> can omit <linux/types.h>

Great, thanks a lot for taking a look.

> Can you send it out as a patch please? I guess it is still a backport of
> said commit, only applied to a previous incarnation of that driver.

Sure thing. I have sent out backports for review/acceptance now:

  6.18: https://lore.kernel.org/20261210044320.639565-1-nathan@kernel.org/
  6.12: https://lore.kernel.org/20261210044422.704206-1-nathan@kernel.org/
  6.6:  https://lore.kernel.org/20261210044450.729391-1-nathan@kernel.org/
  6.1:  https://lore.kernel.org/20261210044534.765167-1-nathan@kernel.org/

-- 
Cheers,
Nathan
