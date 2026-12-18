Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576444;
	b=fJYclZgh7OwAYljMtNxBR3B/rqSZsU8ZSYbnIr4hnyRKYkDh+j29Af+NdaCrMn/nPndY
	 /v/UqxiA7uCctJLY7euSiMpmxgLhzPFDQWqRcn5/JxUv6I7j3PudbWG3e1lWrnQU8uzeu
	 eyx6tNt8t5PA1hnK2K/qSH9XV/JMYKa+5BaC9FDLHgdT8dDz/52YJQzyuCzv1Dd0PGIO5
	 lWSvhATJfYROALiAYHmqFlv6ksoCM3R/9VO1jvPJkUuwTWjYVuKgzTga7NbzybEgGMCqz
	 nCS948yi7+iN2gN4dr7tcSkajOIoS3qg1mAxd0DXtF/i0QARHvSSUQB4CQz6Z8RUT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576444;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e2xg3faQY/kEyxhCsCoXlnhp5grucKBA7j2ToHiAxmQ=;
	b=wn3geV5Zq8Tb9Czs0mnPP4SFes1UWkCGzTuQJ97GIJjXTLD6AZ52dTMSdVXlgfsNsI1q
	 4c3VyZpDMOqj8kwzkl6bBWt9Nlm9DYE9YzwPDK/IPh0J7WvbTDHHI8ltGBowRp2EsQk3g
	 np3DnXhHQrOEhOOkVzeVB04ULMx1H1wCNqa5gHhOEZD4Wp2/cZEkhXo1xfkuiIcaHuk+2
	 qo4EJgnHkbL0RDB4YuaVidRruW8irzvOZ4Q5F6oTC5QLVIF94lbdeNwSKh7B1Wu3xpU6K
	 SQK0BpkgiriINxg959k0lZYBPPOKIwYGBQaJtWZcMGgGynAz6mU8yZZ7qIQ9Y0tlyiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1HXN1fq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000DB606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1HXN1fq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EB31F000D9;
	Fri, 18 Dec 2026 06:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797576443;
	bh=e2xg3faQY/kEyxhCsCoXlnhp5grucKBA7j2ToHiAxmQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I1HXN1fqZBHqDIoIYvlzT33P/yLyVJ2H8UqRo7pd6EvW7vcbxGVra4gd1M7f6BxUU
	 VneXVU9BMIbYh5eDAQYE9b/eOAXEZeDgbBL+f9yn8Zj7M6n++Gl5+oQYk39o5jafJ4
	 5SJwomw9Cw0JPwoKjQTWMWCLHBA7dZ5VeKFOkJ6o=
Date: Fri, 18 Dec 2026 07:47:10 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Kiwoong Kim <kwmad.kim@samsung.com>
Cc: stable@vger.kernel.org
Subject: Re: Please cherry-pick commit e510b597d8af to stable
Message-ID: <2026121825-convent-dreamland-0831@gregkh>
References: <CGME20261218043012epcas2p2604ac668cd2f5abc7f322cd50d4685dd@epcas2p2.samsung.com>
 <000001dd8ea8$78f49e10$6addda30$@samsung.com>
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
In-Reply-To: <000001dd8ea8$78f49e10$6addda30$@samsung.com>

On Fri, Dec 18, 2026 at 01:30:12PM +0900, Kiwoong Kim wrote:
> Hi,
> 
> Could you please cherry-pick the following upstream commit into active stable trees? 
> 
> e510b597d8afca2e790e2b5429bc5e01e3386f65
> 
> This patch is to avoid the situation where two UFS queries are in flight, which can lead to UFS UTP errors.
> The situation actually happened with products.
> The patch exists in the RC list for 7.4.
> 
> If it could be merged into some branches from linux-6.6.y to linux-6.18.y, it would be great.

It does not apply to any older kernel trees, so please provide a working
and tested backport, and cc: all of the developers involved in the
patch, and we will be glad to consider it.

thanks,

greg k-h
