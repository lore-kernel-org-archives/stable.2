Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021849;
	b=HuOGjy0tMtBFqggXBp5IQnJehLSiCshez35Oj3tKncpSPHGgEWx02wfAlfbY4HI+IC1Y
	 7qC0bnpaqYPChEPefoq5HMvVEQA66rALnH865PjQ0jx5MOF/epZmFqgb7o/YoPaPQwHZA
	 DgRmXtZzuM0EJc/6W9o+QEAy6Q8TXSMH58IDxqQSD2tyLaFAysvnzPrMQz1Gox45sekqz
	 02ld106HDpe+Nv0U4FiRV0OFae1Ryot0io3qMrO0yvbu5Frb8sl3znUcYLfhI/hi71cdq
	 3JPf4skHxwkJkWcEeODmFP6bKtNEoi6ffm3B6k7oADR1bdYvDQEjio60P9oAgMvuuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021849;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PtMbAUJ9U7jxfX946mpmfOOO4zuolFjPqvxWlg2NRQc=;
	b=e3+FEHTnKEW3tnbYjvyhNNJot/+wkfaCHe7vrSriVo8TAaZa42lsf3FYiQhpEhh1CPa3
	 nvBjcFq0g2ISkFlALPhTjiBuf/0KPsUlAoG8ox2tvGiVBpBR+I4aodpZTsYwvSANhltZn
	 zDs/V/X0iCDsY4idWX+g02Tud/ZB07HyvwmrY0Cn+EXW5RF7S/6WoHBbtQThpNzY+Sc4y
	 kDN4k9Iqhw4yxuWBuAVzIcg9lfAdx82vcL0eVfuna4Utdx5hHI0JmmYp/BWnt9e+br3Fw
	 l9T6zrbLfggsMRgdqzpWkZO3ETO7V05FyNpgmcqwVszFPOjt2Lv9CxS0NgrDuVDYYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ+wFH9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE0D606A31A;
	Wed, 23 Dec 2026 10:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ+wFH9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB53F1F000DA;
	Wed, 23 Dec 2026 10:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021848;
	bh=PtMbAUJ9U7jxfX946mpmfOOO4zuolFjPqvxWlg2NRQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QQ+wFH9hAcSN6SgHyQHYorbVJF8R2qyByqAS7BZWc2Gvtx6/qKvlcawAhOmBLa6Mq
	 B/mnHaFEf5AoFf3fazXFpa76iKm9olgw+1/B7YPpc+MRAekxqIPIXX9izlhgJ2D01S
	 mJyTn3RvvhfAb90Q7t0g+xU/fhkqaf8NVtAsv48NPxNKpCl+5k2jW96w2529NpNvrD
	 ndh8GapAYwNwF610yKFCBbZtgOpyw8F18wbj4okDQQOK+Uv6MpVfg7VHqACw/O3W9O
	 H6raooFkHUrVZbFQAqkgcJjPIRvy93HrHXQ0ciltr29QiaaOcApd0hFR2VWZIFgISO
	 PvxerOxgXuFoA==
Date: Wed, 23 Dec 2026 11:30:45 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, linux-i2c@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: imx: test the block read flag of the message that
 is read
Message-ID: <ayuipd31_81sS4wP@zenone.zhora.eu>
References: <20261113110501.1142036-1-mehmet.fide@gmail.com>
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
In-Reply-To: <20261113110501.1142036-1-mehmet.fide@gmail.com>

Hi Mehmet,

On Fri, Nov 13, 2026 at 12:05:01PM +0100, Mehmet Fide wrote:
> i2c_imx_xfer_common() decides between the DMA and the interrupt driven
> read with I2C_M_RECV_LEN of the first message of the transfer instead of
> the message at hand. A block read of DMA_THRESHOLD bytes or more that
> follows another message is therefore done with DMA, which reads the
> initial length and does not look at the count byte.

I rephrased here a bit as it's missing the imperative fix.

> Fixes: b460b15b3cc2 ("i2c: imx: separate atomic, dma and non-dma use case")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

pushed to i2c/i2c.

Thanks,
Andi
