Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890527;
	b=purPOFjhUGKLcPSEhhbOizRTOFHhXeGuC0RlPVChWa5zxa2jlCB79Gfs8cV7NUcpAut2
	 GBZ3ycAXgvKQoOE/0iBJ9eIy2AHngatvQPvHjPai54lZoJCPhZd8Eb8a6tBriAnHD2pN9
	 8h0Qr/i18X9X3WJsG4tbmXRrhe4Sp+ZFQa9HFY+i+xqIrWE7Hrq97tgeKjBV2WDrQsWEq
	 EMNa46nOdSYEj2WiuYl73us8VDhf6+ABksJiiPCxIgeP7402xewTSdvAd5E3Sr48EGESU
	 yqOVZFvq5kWHCzZnSzKqs8butnxf7llyzO3edpiKd4zPhAqSbVfp2uU9/Ih9czfm3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890527;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qh5QMFBnXA2vpetbNr0Ku5Tz69GDkCkDbxuxw4RWe7w=;
	b=Lq9YdFUv7u4kHmL1YRXiKLFfiveymyN5u9zsvpbF0vOBfAygXnu2X/SRa5UoFZqTW+2x
	 bGjS8rLWj/DFEM27DsOvuCMwyla6aFT7wh/MPUPzoWeyK/sKlnJAdK3/8GDI1meyssj1m
	 zmSPuk9FEYF8r8O3SbhuhKy0EJg5gbrz547lSEcMOhzickiHHuNoaXeg2o/KptdAlSwP5
	 Yn0QD2sxauVP5y62WvMwCDB3kUwP4AMJF5iQTr3to4o99goUbmvMq23376FzOx1PCbzDt
	 4jfe7l+RIau1GViZYBNJg9VGwyQLX1lt6kjdjJMLUENg1UMw78zqQBzcP3+KdjNA9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DJ1iGUHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80831606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DJ1iGUHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B48F1F0092B;
	Thu, 10 Dec 2026 08:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796890527;
	bh=Qh5QMFBnXA2vpetbNr0Ku5Tz69GDkCkDbxuxw4RWe7w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DJ1iGUHSfDAaOg+Zyo1aWRZK7w9RDI5C6BAhFGKcxrWEFteUrpi+HnWiWkAE8pZUy
	 b/2cqjaWaaMYi1D5wLfzPCteeGPy4Xr81g6L3DRQbuiaUMDapWZJq0FAsmXlY1ZrPK
	 iy2cN0AktuMR2eznHlqjJxqgnmVFS6CpGKfXZTm0=
Date: Thu, 10 Dec 2026 09:15:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: uugzozefng@proton.me
Cc: stable@vger.kernel.org, Juergen Gross <jgross@suse.com>,
	xen-devel@lists.xenproject.org
Subject: Re: Stable backport request (XSA-544): d03e35d8317a and 9a4a429a9682
 (xen/events & xen/blkback)
Message-ID: <2026121036-hence-suave-9b41@gregkh>
References: <179688860738.736059.16294977363918112958@proton.me>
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
In-Reply-To: <179688860738.736059.16294977363918112958@proton.me>

On Thu, Dec 10, 2026 at 07:43:44AM +0000, uugzozefng@proton.me wrote:
> Hello stable team,
> 
> Please queue the following two mainline commits (Xen Security Advisory
> XSA-544, merged into mainline via a05103f55401 on 9 December 2026
> without Cc: stable tags) for the active supported stable trees:
> 
> 1. Commit ID: d03e35d8317a1bf2d8c0878472c37fb0aa181307
>    Subject:   xen/events: take xenbus device reference for events
>    Fixes:     06f45fe96fcd ("xen/events: add per-xenbus device event statistics and settings")
>    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y
> 
> 2. Commit ID: 9a4a429a9682a019397fe138615ea4aa99c6203b
>    Subject:   xen/blkback: avoid freeing xenbus-device before end of use
>    Fixes:     814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid blocking xenwatch")
>    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y

Thes 5.15.y and 5.10.y trees are end-of-life, don't use them anymore.

> Why they should be applied:

<snip>

I just got off of a 14 1/2 hour flight.  Give us a chance to catch up
please, this was just reported.

greg k-h
