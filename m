Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982248;
	b=bRDM37bf9tGj4CjidhonaGfQFwrEhY/vNOxSpXfL70lQ4s0I89hEgUQN9NxmOBs5OdAO
	 Pow4tpAEAT55LglYxJG9fOfz9/BnAGOCc61rRT09OOz034dC32abq56rKNFf1j0BqKqRm
	 gR27qB9uxgQqnlM4wn2sWjX4T32bfNI6Lsp8lLsebU55KIdtlBTrC9Gy+RyFP8JpWwVEF
	 p/Bi8E9v5OQOuyu6B4c4IPzzPX95r1zbN1n1+ocZka/QrztyWXREMPY+zlz23VSVQAju5
	 m/IFHajjTsImzjk4RBJKVaFxLw/A7KHZgCEjdB8rKVh3SzDL6tYzKFPp2abOoeYBIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982248;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ppN9JQkNoZZkiqWzclXPGQPBPZon/4IFKfqF6i2QEHE=;
	b=v1dFNwfZ8RIO6QprqAzLJxR/mTVbENAOYIbhrez27aoqtUKziX+L384TDJJ/6hT6kCfr
	 KwaHBWwzO6TgtCDshU0G4oG86paQUWgPacLfJxKxY4TNoMCC5vCVA/gUlLUmJEmvxVE6m
	 iwZ6dLz7HcDoaK6siWItjLBE46aE819qv+ke8epMCQ8QeSy8Im4UwpHM7c+mOGy5t2nc2
	 RLwL4TF/ZOxRiz1MTbDUhBvSlGK9C04nODnzBTPww/SGKchhzeqhGi+k48XyL9z4F/p5I
	 Uj/fe2QFm/nDwlxMczAELGRbV69A05mFd5BURritxDXoPYIvMLmOMXhkdnUlHzp+ZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4VWxYu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83BC606A31A;
	Tue, 22 Dec 2026 23:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4VWxYu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57FF31F000D9;
	Tue, 22 Dec 2026 23:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982248;
	bh=ppN9JQkNoZZkiqWzclXPGQPBPZon/4IFKfqF6i2QEHE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X4VWxYu0lJC9efSS1djC+nicNQRRUtzUTHI20/kBHocQXct5t4B8AeFiC4SBS5cmD
	 +JakqZF+r5bIBndC23pgr9kZR74d9YLT943zBcgEBfW0C7zWse4aIOECXy2L/sGXOs
	 LyB53i9G8P80xUx0+o+adnkwz7GOdAbSkzVcVuRUL5XnpfRV5Wb9mkEj3+aLO0uME0
	 8yVLuVNLF1ROq/Xf3OAsR5cpS5q8Sy+8jSLJyb/oRPxi6KxGMRwOkljfCjQzb+tk0S
	 u0F853WRtRsv/4OO6Z7nRTk2AzMMCZLZIhEytr8eP3nIVGaldLD/FMXEDsPdeZcNew
	 uG6Q5s7PdpU5Q==
Date: Wed, 23 Dec 2026 00:30:44 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <eichest@gmail.com>, Wolfram Sang <wsa@kernel.org>, linux-i2c@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not
 acknowledged
Message-ID: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>

Hi Mehmet,

On Tue, Dec 15, 2026 at 07:29:50PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
> -ETIMEDOUT after DMA_TIMEOUT. Patch 1 makes i2c_imx_stop() wait for a
> late interrupt handler, which could otherwise end the DMA wait of the
> next transfer.
> 
> Tested on a Colibri VF50 with PREEMPT_RT: 500 NACKed DMA writes failed
> with -ENXIO within 31 ms. A handler delayed by fault injection after a
> NACK failed the next write 300 of 300 times with v4 and never with v5.

Sashiko's review's still make some sense to me, can you please
check them out or at least reply back?

Thanks,
Andi
