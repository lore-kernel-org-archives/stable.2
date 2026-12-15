Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328216;
	b=F/IlLBHrX61/EAIRErnHoyGFWgiNCyNb6FN7WxIil08q50m/zL36ELbWb3RKnPpk4byg
	 bmEqkIwVhXK+9rMLdVdCpM2ZsjOrMsnYV6r+yV4m3BF/NujvHeVn9ErdLwdv5t+Wzk4XQ
	 KFfGBbv2XG//6d6TzMi03zlIMPTjBQ1JzNmRPGfMYHR/ZtiU1RfeKsYTwUiZn9zxkcXrV
	 oL3jxQd10zHUfXa4c7r6D4L/hstNLRAw38BLrFQHxt8Giw9xaGLmpWJG2R1LqppUUC80E
	 iD7zNIglAjJHEdkVYyM0nLRy+Umlkn4kk1OjwUtegLfyOafYgulMQAn5yMCyguE77CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328216;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=104jO6dqDG7yLx3UW1j57/PstOkC1duZG5oOnlGPxYw=;
	b=lHhoKKVOz7c/lcyBvDRmdeEjimPBy8IcI8sWtJTPRBSoNP2aZwUZl+b4rlDeQLqaWNEi
	 5I01v7fGkFucsei9a2HxQxl+QX3Sil0VqCobz/3d/C9TK2Gpk7j0s9Kq0b+vvqXeTQTVj
	 ZwwdKWzo9f8UuLI21j2DwM9AV5jMWZSpO6wO8pw4An1qnmeA7vTg7s9CMm0SSsdLSSgZf
	 WQ9dOL1Zz9WABYrP9ooQstQI5vCL8ZttMDld2fAlroaD7UmBO2NZSACtKsGYtkL3KDeZa
	 QsHU2VYGiNP6ujOBUjQsB3DbvMi0krO9JZwtGZ+7JK0+ZdglnetahmXhup9R5pLV8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muoM3moK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024F4606A321;
	Tue, 15 Dec 2026 09:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muoM3moK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B13E1F01568;
	Tue, 15 Dec 2026 09:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328215;
	bh=104jO6dqDG7yLx3UW1j57/PstOkC1duZG5oOnlGPxYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=muoM3moKlt+YviAE8gn9xrGh9NjE01BUvvIZkbR4q/o68WUhvY8mjO7r5dzAO2DQX
	 NawVwHY3HCyPMPQRr+7l65H6CboR2caQjhvdIMyyex54NdnK5hp/4zdPB69gbOv9Zn
	 GrKCk4vkhKtxIgyUyk6rA2FWevP3ZDINmwjpzeIJ1adabSUXMCk+Ccfz0ufVUIQskN
	 djethYw3xQcbenVsDkhOaHvZYR4mGKi8W2ZMOWDATnk4sNqAjPkgVgXzAn8PgMmRlh
	 wCT/5i7k3EpKThPqlRiDVQgY/UyOhwsKLIojwlfZYb1zW2AJab/FV0SiTQ2dlW9QPE
	 j/7GvmcbZYpvQ==
Date: Tue, 15 Dec 2026 09:50:10 +0000
From: Lee Jones <lee@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 07/11] dmaengine: arm-dma350: Query
 dma_cookie_status() under vc.lock in d350_tx_status()
Message-ID: <20261215095010.GU4353@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-8-lee@kernel.org>
 <ayB16esf0g4TH6g5@lizhi-Precision-Tower-5810>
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
In-Reply-To: <ayB16esf0g4TH6g5@lizhi-Precision-Tower-5810>

On Mon, 14 Dec 2026, Frank Li wrote:

> On Thu, Dec 10, 2026 at 08:06:09PM +0000, Lee Jones wrote:
> > Calling dma_cookie_status() before acquiring dch->vc.lock in
> > d350_tx_status() races with d350_irq() completing the active descriptor
> > and starting the next queued transfer, causing d350_tx_status() to
> > observe a stale DMA_IN_PROGRESS status and falsely return DMA_ERROR.
> >
> > Move the dma_cookie_status() call inside the dch->vc.lock critical
> > section.
> >
> > Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> > Closes: https://sashiko.dev/#/bug/linux-524816d7-ed1c-4f2b-b4c3-65a7e8bb45a3
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Thanks for all of these Frank.  Your efforts are appreciated.

-- 
Lee Jones
