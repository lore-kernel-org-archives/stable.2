Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537715;
	b=T4QMsBAwKzrhWpQCZwupC59Mok+p0gjQvc544tIfON0vLII9e6ciLsqsArGhRgx68FIs
	 DI+V2WxWObtVviYaHdGVLnuLLeWw6A/DRhLPAMeCEak91J5jZaRl5ecmKJZuJl8Dnjehk
	 OTvcxBoZlRKOzNQsInvvH1UYOXVVIsmKvAWZPZl3wD7HuVrH/WJNaVT9xR2Mr7Mvtjdqq
	 fNzkhrn7581T+XtJ64F6e7Qf2HtP/kiNKEIxbsQTJ5wFTR6+u9bEBfCXc2H3TLC7S1bug
	 iie6ql/oBmRE03feSIfGoz+jn9ImG1Y6XFXIssuuLluIGo1ngtjoKNieODB/RnnTaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537715;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lai5zTdy+D07OtBnWr+EdtzI/IhntYR9uCDrs8rUxs4=;
	b=Wr3X6R0G3VCy/ivPkhDVVYx3+yTaVEF/E7uleRJkT3/vRYCAIhKDu8NmSQyMjEALlJW5
	 M5L2Xk4aYnv6RkpGZC6Ub1hNazPLO8mhiZEU3sbzgnqklxtDgj7vwdWum6F4XrRJog5Fd
	 FyHk60VrNBvGOJ3rcBR0rd9SXmOsF1zp7GCvRh8p2vmg/P1xdfNKMbJslA+kL2dk0J1+/
	 s8mi1yWbM+4Bp2meRFU3jl+oETvHDV2vVt1lJ60yItoiAoXYPGtHBxcnLWITQUokPzEf+
	 nHLti2kL3jWLB72V6hPIQDOwKlqU/atxDDosC1SA7S8EyGCwxqK1bZNriNfMCxgIaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hylTtQuh;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E17D606A31D;
	Thu, 17 Dec 2026 20:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E17D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hylTtQuh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=lai5zTdy+D07OtBnWr+EdtzI/IhntYR9uCDrs8rUxs4=; b=hylTtQuh//kCeNPR75NZHxztZ+
	ggmlahvUzg1HtRlO5akJgG2vCiYwHWVms3K58amML+eluqqbQCYlEBHoAtc9gE6MVEJOnB2+DiVcG
	OJdFKwWWwfb9i39brO4PF4W64c0GjnddnqqtlpzO9FjRENqIKTtYijEKe/ZMiXMzzo6w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHfa-005kdV-E9; Thu, 17 Dec 2026 21:01:42 +0100
Date: Thu, 17 Dec 2026 21:01:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
Message-ID: <ac8e4627-fe0b-4976-b999-6c12f8d96252@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-4-suraj.gupta2@amd.com>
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
In-Reply-To: <20261217122704.3807004-4-suraj.gupta2@amd.com>

> +err_reset:
> +	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
> +	if (!lp->use_dmaengine) {
> +		axienet_dma_stop(lp);
> +		axienet_dma_bd_release(ndev);
> +	}
> +	axienet_setoptions(ndev, lp->options &
> +			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
> +	axienet_iow(lp, XAE_IE_OFFSET, 0);
>  	return ret;

I compared this to axienet_stop():

	axienet_setoptions(ndev, lp->options &
			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));

	if (!lp->use_dmaengine) {
		axienet_dma_stop(lp);
		cancel_work_sync(&lp->dma_err_task);
		free_irq(lp->tx_irq, ndev);
		free_irq(lp->rx_irq, ndev);
		axienet_dma_bd_release(ndev);

The ordering is different. Does this matter? Cleanup on error and stop
should be similar.

    Andrew
