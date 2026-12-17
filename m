Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516950;
	b=rNBIYXKPqDV+9jVN2vK/6pMIM/pD9V9+mNnC4tyvsS8+O3hlUtjoLC6qImn3XxA6reNn
	 a01ZNebc8MsNqGZOXpFzvge4SoarAwSgeCSYTb9FqD+uHs1h2R9cEH2R3lJujhzCfB1IF
	 +BH1VYaq9++EaYDjgUEjuYe3PnlMBhRdgF3Q/nZRgw8GtYw6BjtIpzQBV6qbFQQVbEhqW
	 g7ZVLVsGahM9euBh6+vbgZ/ANoqEguBfswyVfRBU8cKkKEzrz/N9HYTViio6ZG/SXrudF
	 3cHbD5OLl3QEOe3vCkBGnXx48Oo55i84Ohza2/DDk0RR+Ku/uqb5MCLr6xNM1KYhcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516950;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YlbWiUq5NjbV05wgms2f1a9EClhXGMSjs+xinZzaTqw=;
	b=QLj8m5eNA8wcPgSasfnG2UVI1M9odgXPkevdp6oEaLuNe4CNNWMRtUL/cvSj7znJIAZ6
	 pUBUhxnKZ9UQn3wxDxYIEHiKQLDpruE4HRgz4VmsnQ7EZkiMdblDQS8Z/vAbj7N7BX4pL
	 PHkwY6EW1L1I1+d4yTiyOhuyu+U6rUBIFvaB1IkzmCltk4KKlAmLoQr2l2fVLL49G3MkR
	 bShYtlI9K1qFzGVRfKinr1+2YaPkES67XMZDgu6uYHrYy1yntN9h5bEPbVzOaaK59j/Vv
	 BZd+HmOnT15RqyWySHqk2gfErtS2kYNBgTdtelpFv9t1CJmvH+AOEPWZ0WZ56k3Vlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuX2oR94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B40606A31D;
	Thu, 17 Dec 2026 14:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuX2oR94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E461F00936;
	Thu, 17 Dec 2026 14:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516950;
	bh=YlbWiUq5NjbV05wgms2f1a9EClhXGMSjs+xinZzaTqw=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=kuX2oR94qrCf90dcG9k76X+bBYwQJsjqjphrPOXqaJvjq1XNpkfo+8X/86m3bVJyG
	 NapI8g3LcwayQLtp0BvphEuHE9srk5mLC999fi2jSDBkRF/Iw6lQcCbgcqRpSLdtf7
	 NqslHPdW0vtT6rvd1OspGMHmFkyK5h1NsBH1aWMBOVz7FDSqq0t7qiYeM1ZG/zXeQm
	 9Am29hcMOu8bUTEZqDt3GNuHn2GKBLFl5PY4n8sXbOi/WQMbdIp9CSkkFxYNsKoEC0
	 uADr7Mlse4Ys/I27VH3MIql6SF4o8rI9QMoFh8z3QEv2abZzJkWtFHzn/h4wEbWjtb
	 rrlhyR2m1WsyA==
Date: Thu, 17 Dec 2026 14:15:46 +0000
From: Lee Jones <lee@kernel.org>
To: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] firewire: ohci: Cancel isochronous work before
 freeing context
Message-ID: <20261217141546.GY87716@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
 <20261211095650.3293141-8-lee@kernel.org>
 <20261217132625.GA164031@sakamocchi.jp>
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
In-Reply-To: <20261217132625.GA164031@sakamocchi.jp>

On Thu, 17 Dec 2026, Takashi Sakamoto wrote:

> Hi,
> 
> On Fri, Dec 11, 2026 at 09:55:40AM +0000, Lee Jones wrote:
> > Closing a FireWire device file without a prior stop ioctl calls
> > ohci_free_iso_context(), which stops the hardware context and frees the
> > DMA descriptors and header buffer without cancelling base->work.  A
> > pending or running isochronous work item can then dereference freed DMA
> > descriptors, a NULL header pointer, or the freed client context.
> > 
> > Call disable_work_sync(&base->work) after ohci_stop_iso() and before
> > releasing context resources in ohci_free_iso_context().
> > 
> > Fixes: 5390813c34d7 ("firewire: ohci: operate IT/IR events in sleepable work process instead of tasklet softIRQ")
> > Closes: https://sashiko.dev/#/bug/linux-0c5cd604-ac91-4eff-9f79-d0184ce723a3
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >  drivers/firewire/ohci.c | 1 +
> >  1 file changed, 1 insertion(+)
> 
> Applied to the for-linus branch.
> 
> Sorry, but please repost the remaining patches, excluding the patches I
> have pointed out, after the next merge window closes.

Sure.  No problem.  Thanks.

-- 
Lee Jones
