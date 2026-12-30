Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619311;
	b=JBXX+6wVcThxbqd5zkDGbH9uOp1uVUQWj/3QDegzBwCvzAeLpLojEtdhzbpA15tDSzhD
	 slYD04hx78HqR9kHHerG9B0BQQpLBI87l1V+KLxpVoQDcBWYot6ljZMIcYssJX+Md5qfW
	 ej4JBWCGlHLWj/cRHRNcVaCaDBtlWXLVBj5wsIUKcSCVzOIVoOtIhK6GJr2BxTUZZROPl
	 ClHdD2vHcXr2zP7KKgYsHCLzgGaHolNzBsy1LGAM2E0TgD5jDX8xme8coCHwywF0HUMJE
	 vk0tv9hQhHy+A81kzoy3Bg+yJdJV/d5qsfp1qfjeP/CsIIZlWfJeDDPrvxmaTosPc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619311;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1hXjDqrJO0Qty07m+EhR99ojpwteaEUe+A6IQ++4Tr8=;
	b=djhv4blrT5b5fVdhPqt3UYmkdb33WtReZwn3bhNFE4F9gD+/6biVVUqgVRF8uWWmmC8P
	 kXvylwLLHL0BCz3D7OIojNMcTileODwnNQLpeXFYbRB2SfRx9rfqo9e8gLdxRMX8bStY9
	 W0YH6wq3Mrgg7+2UNeliL9A0+TmitNAOKHKdR+cKv+l+yFml6LNALapgAQ6PZmSplYKPl
	 KHcIQRU762ezdYLetvl2KXZpOi/L6nYxAHDiHVtuuHzHDhpvOQyBGbLLE14NhTfanTKkl
	 mmg29/XucWkZ2VgEQUoVwJXq0SaE7R4v9fmJdBGAqvP9P53IA1W3qFruMptMUIVAGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJt0NHkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B24606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJt0NHkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565971F000DA;
	Wed, 30 Dec 2026 08:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798619310;
	bh=1hXjDqrJO0Qty07m+EhR99ojpwteaEUe+A6IQ++4Tr8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dJt0NHkzizV1wJQKVgJ4QRKn3kfEqlCh37qLoGK1utgqZElUvwhmcy1KZ1cErYqcm
	 gT/GTN0NvKEe4rVYyyJuMs0/f3flnp8tTTFoapg2K1LVJApN2UEUVuC3TwOFYRnzSW
	 SOCbOzCK22nwJZMHCr2lM5UieRb3WhMRlQdxpbWc=
Date: Wed, 30 Dec 2026 09:29:03 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Justin Patman <justin.patman@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: Backport status inquiry =?utf-8?B?4oCU?=
 =?utf-8?Q?_CVE-2026-146366_=E2=80=94?= Linux 6.12.y
Message-ID: <2026123029-preview-throbbing-acb3@gregkh>
References: <CAD0gbJx-+ZBGNzzLrQ30ejNWi3VMYq+aHj3qhjnv9a=cVh9+YQ@mail.gmail.com>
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
In-Reply-To: <CAD0gbJx-+ZBGNzzLrQ30ejNWi3VMYq+aHj3qhjnv9a=cVh9+YQ@mail.gmail.com>

On Tue, Dec 29, 2026 at 12:14:24PM -0600, Justin Patman wrote:
> Hello Linux Stable Kernel Maintainers,
> 
> Could you please provide guidance on the current backport status of
> the following publicly disclosed kernel vulnerability?
> 
> CVE-2026-146366
> 
> Patch: mm/rmap: avoid reusing batched TLB flush generations
> 
> Upstream commit: 40e0fcedf9c39c3a4a0100323c101506b4206394

You can see it yourself in our public stable git queue for the next -rc
releases, right?

thanks,

greg k-h
