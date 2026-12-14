Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253628;
	b=LHgiI+9w1gD93HHanNspb60pk12D0qE3AjQACf1nUawF8P9w7YX36upo1HrDKKtvNamC
	 qSSuBUEjJfREWlrEeVvRRIh9eMRbIZXHvMeAD5JKtzQAE/n0vuw/g1kv6yZFJY8psOcJ3
	 c1QeDVJeGIpH+lku1PYc98GKWHv9kmN9ST/Odcj1+rsGPKJuHfAwKplU3/tiEogWxahtd
	 hDIV1YYTQSRNzQQa1bc84dauqwGD192pWRSfqXwmgcmDc1/UJUEk865FrxcMUCR7bvYq3
	 HczRWGyDOlMr1OTLodmLQcsVPeeKqwmjN/bWepUxnOkO1s0ZXdD58yaOM54i3kKYDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gQEVRJHRIGwYfCPm6f9PK2BTF91R33yY4Q/t3UxRiOM=;
	b=Ncm2Yn8dxgrzw+BcIpKrd2TZjyGPMqM5t3RPdlUylShgnA7cn17l4GGic6NiJmYjWRWz
	 h72ibL1dDVF+XL9SfHo7zWj88JeH8FnfO/5ReNNsXJxtlGJ4Wjb/pW3Ux2vGRHYyohXrU
	 d8CgVVZwcaPL8rjpxxHi3GKxlP3uLjzdmlfi7xiDOqSfVIY7AGqj5kEb24b4nMHkJyxEv
	 qBFU+IDqSYtX1HRG8T894VqBDAexedeGl4mgXBOQ2VFcORO7xFbrEDFSYPVzc1WDEaejD
	 qbVWMuDx0muROworjx0awVE9nRzUherR+kq6JYBNnI6VO/0OyBxFYifuJRnHVlmNDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CZ+KRH+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A423606A339
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CZ+KRH+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B7D1F01564;
	Mon, 14 Dec 2026 13:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797253628;
	bh=gQEVRJHRIGwYfCPm6f9PK2BTF91R33yY4Q/t3UxRiOM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CZ+KRH+mHf5GokBr1wXEUHBUuqRbFE0Ez83cx25LhdrfezgZWfMAnwQHZPU9YQg/3
	 VMwccM9eQ0gWz+E2T4TJNbHzzWy3pIvhF31lEKlAG+pe4aMeN381pkLyjXefpz1+FX
	 LmRiOdr58vMx3a6nGVDp0DqdL0J+p8iu6DUI2hWM=
Date: Mon, 14 Dec 2026 14:01:16 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yongjin Lee <contact@marulee.dev>
Cc: stable@vger.kernel.org
Subject: Re: Request to backport three usbip ISO fixes to maintained LTS
Message-ID: <2026121405-unknowing-tucking-8283@gregkh>
References: <20261214115758.1020-1-contact@marulee.dev>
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
In-Reply-To: <20261214115758.1020-1-contact@marulee.dev>

On Mon, Dec 14, 2026 at 08:57:58PM +0900, Yongjin Lee wrote:
> Hello stable maintainers,
> 
> Please consider backporting Kelvin Mbogo's three mainline usbip ISO
> fixes, in order, to the maintained 6.18.y, 6.12.y, 6.6.y, and 6.1.y
> series:
> 
>   1897852293faca4c2be51e0a19f739622f771623
>   usb: usbip: fix integer overflow in usbip_recv_iso()
>   https://github.com/torvalds/linux/commit/1897852293faca4c2be51e0a19f739622f771623
> 
>   591c1d972d8f19862ecd7279c7ef4df48b0a9b33
>   usb: usbip: validate iso frame actual_length in usbip_recv_iso()
>   https://github.com/torvalds/linux/commit/591c1d972d8f19862ecd7279c7ef4df48b0a9b33
> 
>   74a2287209a858470d15e2996ead2337bd293ff4
>   usb: usbip: fix OOB read/write in usbip_pad_iso()
>   https://github.com/torvalds/linux/commit/74a2287209a858470d15e2996ead2337bd293ff4

Please provide working, and tested, backports for these commits, and we
will be glad to queue them up.

Note, usbip should only be used on trusted connections, so there is not
a real security issue here, so why are you needing these commits in
these old trees?

thanks,

greg k-h
