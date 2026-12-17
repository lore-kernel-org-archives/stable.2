Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505032;
	b=jZN7dVQifffik0iAD/WjurzUDmuXuGfmyFESxACVj7KrbhNH8iuLoE1zkGIv4c/q6Q2T
	 kwftjH8tub+AcqX7D+wmuuEMtW4DLhX9hEsSIeBHZCMRlUM5JzXRKKUSEDG1vBlwF/vig
	 ELcgRO2SA5+rbheRjo12AyxSEr2cq5xJXLMWaUKZXVqSABkHFNRy/0HXWTIsRl+y6E/G/
	 Hv5xj9FZvBDO6Y22npOgWNxiOxN029CICxUhqZWCtOyuYqcC1UCuP6UvQfcIC8kKmmnXG
	 kLPtFMAhfcVNY6HGLX2KomzGlf6eufMHzRDXLm5JNxByh2WzNoo9gA5EzgU4TlGNW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wwawEpL9jysFfsVtZ3lstKDE0O/MnbgIr8rMpVu8AY4=;
	b=XtHjBGBSC0gK8eB0/DMWOXbt1y+bSw6IfkgRunan1+0YaEZMkuTLkS9cMNrnKn2daQOF
	 RKbEd1tUMFPL+4m30NZ4osz/ILV2gaxExAzCmDrCllGaxxuJr7EIHBfQq8unzN/2iB3s1
	 Zu/0mMs9advr5FVPx6g9Dk9yuCaPfmgrlNEdN1KpbUNIbdhJbBsHKE+z/drY+mx0EUmNV
	 /TXNnSJDcmWfEuIdZVPpfELIseb3Sejsqj4X53lbnU4npsWhguRsPCSEfKsWW/XWx4l4w
	 ROaXtRx2chB63WrXQGoXX+7/9NeUweiFwFXnKOeCc9UujlNgvaofBA96o/19XAw7KOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el4zDmWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADA8606A33A;
	Thu, 17 Dec 2026 10:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el4zDmWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6B91F01565;
	Thu, 17 Dec 2026 10:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505032;
	bh=wwawEpL9jysFfsVtZ3lstKDE0O/MnbgIr8rMpVu8AY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=el4zDmWqKvXCNuA7JZkYnVUaidvq+HP6DoWz+Ei7lQlHJN4ImqCLMVZ+Ci25UbYID
	 JHWEUYsYG9loJeX4b4H35uN9VLhAyA24pAMI++oCoIXBfu332T623y0obR1AOn8n4Z
	 K96UeP5oM8cpna+RvLsxawYeBlW6MicgFD9cqgPvsWoLAPiTnx+awXeMg4TjfZMy2k
	 YNgtQtov/iAIUeDt3FE2tdgPWqMms5c6lY5u+RbLig9svxma38KqdOBE5/u0t3wtvA
	 pSJLLUDuEVB5abWjNEDVi2CZbebZmA836z9emRn91xdtSOgnnwClOZlyWMskiGWCZR
	 4SwzrKzkop/6g==
Date: Thu, 17 Dec 2026 10:57:07 +0000
From: Lee Jones <lee@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, mfd@lists.linux.dev,
	imx@lists.linux.dev, Frank.Li@nxp.com, stable@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/2] mfd: mxs-lradc: Pass parent IRQs to child drivers
Message-ID: <20261217105707.GW87716@kernel.org>
References: <20261209172634.330445-1-festevam@gmail.com>
 <20261217105638.GV87716@kernel.org>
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
In-Reply-To: <20261217105638.GV87716@kernel.org>

On Thu, 17 Dec 2026, Lee Jones wrote:

> On Wed, 09 Dec 2026, Fabio Estevam wrote:
> 
> > The MFD driver stores raw DT interrupt indices in IRQ resources but
> > registers its child devices without an IRQ domain or IRQ base. The child
> > drivers consequently receive the indices as if they were mapped Linux
> > IRQ numbers. IRQ index 0 triggers the platform_get_irq_byname() warning:
> > 
> >   0 is an invalid IRQ number
> > 
> > The children then try to recover the indices from their resources and
> > map them against the parent OF node. Besides duplicating IRQ names in
> > the parent and children, this relies on invalid platform IRQ resources
> > and fails when IRQ 0 is rejected.
> > 
> > Resolve the interrupts with platform_get_irq() in the MFD parent and
> > store the mapped IRQs in the shared LRADC data. Drop the child IRQ
> > resources and duplicated name arrays, and have both child drivers
> > request the mapped IRQs directly. Map the MMIO region once in the
> > parent and share the mapping with both child drivers through
> > struct mxs_lradc, removing the child memory resources.
> > 
> > Tested on an i.MX28 EVK. The mxs-lradc-ts driver probes successfully,
> > touch events are reported, and the touch-detect and LRADC channel 7
> > interrupt counters increase as expected.
> > 
> > Cc: stable@vger.kernel.org
> > Suggested-by: Lee Jones <lee@kernel.org>
> > Closes: https://lore.kernel.org/linux-input/CAOMZO5CgTzo6GuXptD4mFTN=UsJJqpkixDW1Q64gqZGrij8+uQ@mail.gmail.com/
> > Fixes: a85a6c86c25b ("driver core: platform: Clarify that IRQ 0 is invalid")
> > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > ---
> > Changes since v6:
> > - Rebased against 7.4-rc2
> > 
> >  drivers/iio/adc/mxs-lradc-adc.c          |  53 +------
> >  drivers/input/touchscreen/mxs-lradc-ts.c |  35 ++---
> >  drivers/mfd/mxs-lradc.c                  | 184 +++++++++++------------
> >  include/linux/mfd/mxs-lradc.h            |  12 ++
> >  4 files changed, 115 insertions(+), 169 deletions(-)
> 
> With only a few days left of the cycle, I think the smart thing to do
> would be to merge this after the next merge-window.  Then we can let it
> sit and soak for a bit before it hits Mainline.

Please [RESEND] this based on v7.5-rc1.

Sorry for the fuss.

-- 
Lee Jones
