Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893578;
	b=rKt0zBd9Ct82bxoqu5TB9owbMQk4siZYGQT62H37Pdv+F4I/mpK1QiimEDNrj2t3PIxC
	 otSsaOLw4sn2qRkoqp+pU2e6DnxrIqU9pFapfzxlIlttH5QVXHF3Iz/uUDrAJrkuo1dBA
	 Xoxk49ITyYdyfoqCl+ACRamoTRrFIq1H+3y4YdZmttsJ8NtW4/UX6zt+uqqCRDP0+uLrT
	 I8P0Q7at/qQ7jCDBDo26ElWHK/o2qKQfkLoEistLW1bwq5OFI3aHTRRXqfIIrX7leTg1U
	 +q8VX61gG8vIcogVgNjXMzPZK2FKAANjrUjEZQy4p8JYztX9NmijvdfEiTheF5KNUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893578;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XLGcdobEwiW/GtZH7iEp3z8o0Ary2f/U87fPoNJqUSY=;
	b=jXNvUeMVMXslRzo4mk96Ev1NuM10S9Mx4AGXaL0AOcKtuQAe2e3dar03iOLNx0qOUnTO
	 1ul3e/7MmRxrZxaKOk9jeR0H+xJLWGjnbjHn3MvWZM0z7LY2V2l0iWrBSgdNdrYMk+408
	 eUpD0GoU93Hnam5S7uk4N5aqbLUtwtcWDS9vu/CTuH4RT6W3VB8K/L0K9mRwk3j5O4ZpQ
	 AMZZkGaX6ofO8yULRTCQVDlH/MLytXhOACZx5fpWzSCdw6hxlV+TudFrMU6kWsAawsvma
	 8Wl0e/o5jG2ofyKFGwgglEEwkTMTQGEGWGtP6qg/oX7wDJdayp4Y4B7NnYd6z1e0iEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Xc/V8xaP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E6A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xc/V8xaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34671F0092B;
	Thu, 10 Dec 2026 09:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796893578;
	bh=XLGcdobEwiW/GtZH7iEp3z8o0Ary2f/U87fPoNJqUSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xc/V8xaPbeakWvnMAdy5OFGT4WMBhupj+D4+5fj03IzYS72gBEZTdLi5HoOHBzyA8
	 hnQUL514/6bNoQCAVTDMw0No5IPWfEZT+TIIXDPz0evhJqdSgUjBL/UO4HEJ2HLDcD
	 dkWdVirftnjRlmVzRbU2xEON0lVRrwcIS3bJYcn8=
Date: Thu, 10 Dec 2026 10:06:15 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: uugzozefng@proton.me
Cc: stable@vger.kernel.org, Juergen Gross <jgross@suse.com>,
	xen-devel@lists.xenproject.org
Subject: Re: Stable backport request (XSA-544): d03e35d8317a and 9a4a429a9682
 (xen/events & xen/blkback)
Message-ID: <2026121009-improper-rounding-0a01@gregkh>
References: <179688860738.736059.16294977363918112958@proton.me>
 <2026121036-hence-suave-9b41@gregkh>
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
In-Reply-To: <2026121036-hence-suave-9b41@gregkh>

On Thu, Dec 10, 2026 at 09:15:23AM +0100, Greg KH wrote:
> On Thu, Dec 10, 2026 at 07:43:44AM +0000, uugzozefng@proton.me wrote:
> > Hello stable team,
> > 
> > Please queue the following two mainline commits (Xen Security Advisory
> > XSA-544, merged into mainline via a05103f55401 on 9 December 2026
> > without Cc: stable tags) for the active supported stable trees:
> > 
> > 1. Commit ID: d03e35d8317a1bf2d8c0878472c37fb0aa181307
> >    Subject:   xen/events: take xenbus device reference for events
> >    Fixes:     06f45fe96fcd ("xen/events: add per-xenbus device event statistics and settings")
> >    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y
> > 
> > 2. Commit ID: 9a4a429a9682a019397fe138615ea4aa99c6203b
> >    Subject:   xen/blkback: avoid freeing xenbus-device before end of use
> >    Fixes:     814d04e7dfc4 ("xen-blkback: defer freeing blkif to avoid blocking xenwatch")
> >    Target stable trees: 7.3.y, 6.18.y, 6.12.y, 6.6.y, 6.1.y, 5.15.y, 5.10.y
> 
> Thes 5.15.y and 5.10.y trees are end-of-life, don't use them anymore.
> 
> > Why they should be applied:

Now queued up.
