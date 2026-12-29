Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568846;
	b=iwsqNKpfJmyMbk0P7ZIsIXzhtDwrOV6oSuJnysmJ+QW5lvYbfjuBTURTiTqldzqFZyC6
	 /uatqTZebApEIcC/ozLXayBROaRgFB8pY9Q+dUrM5ZCv6tSeITFagqwYEPzhB8Z8U/uf2
	 fFFPzfxqxerS02qOVsd7Y+D6Q9YV3SDi7xAyNI+j3w68pEVCKhmfJ7D/x0m9HKUqSaz+c
	 PqJr7JCMrPjv98moXOlh3lQwk0PEumnoHSPI9k90JANsenOVvxGfgigag5EAsfab1gLw3
	 9XtpjInw5333WBcr+tDBC+HyZKacq/CfpYOMc5xo7zbpp76Bw3K/vs9JOp8xLeiDQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568846;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=B2JPPrCYZmKsjK1r2pg18iGJyMmS4w1QwgrdIUarXNI=;
	b=unnyIuSdZaC6uJbC5tD3gf3DNx/XJ+wm0PqalpjF+s2BIXIUCJXxezXdV9HP+P1upYOa
	 5LcVr2gk62yRWsKBjZP3HZGM4uLbIrN/jpWzqH85sPseZmJOBuMEI0oX+742k9snpeud1
	 zeFBjQRf62oW2yjQepnSwny0eFfBWAs4MrN3QZTqnWIgzxH1w7UTLYMp4zctbkCjg08kw
	 e03BQidjsF2MAwr3LMTNAZqlDOU1k/9lh4jCLFcWc7fI8p2ltFuob9IBeGIviDRHohjkU
	 mYW4b/rSrNbn7FLo5vu/Oa05y0mah44/cHozOEn/fJwnHZf9RqaFzqIN0fo1tII3dQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=k8Kk9l8A;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4541606A31F;
	Tue, 29 Dec 2026 18:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4541606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=k8Kk9l8A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=B2JPPrCYZmKsjK1r2pg18iGJyMmS4w1QwgrdIUarXNI=; b=k8Kk9l8AG2NIIjXd0EqK8sF1e4
	B3dz4qTYO7DPlhVyO/K5oiWHw5P44xYorCddBSeOSDi6670ujgxYdHXZPY+GkKnBhOpURKlMfX4l1
	p0fTe99+HXb8joNiLRyDA9QHV7m5j6VTk3Z91xKmIHOljzB4hkFlgBTh6E3YPEQv1E/Q=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xibum-007Uja-Rl; Tue, 29 Dec 2026 19:27:16 +0100
Date: Tue, 29 Dec 2026 19:27:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] bonding: don't write to a missing Ethernet header
Message-ID: <073eb51d-476a-4920-b9d9-e3a5380db082@lunn.ch>
References: <20261228115754.1007-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261228115754.1007-1-sbfmt06@gmail.com>

On Mon, Dec 28, 2026 at 08:57:54PM +0900, Minjun Choi wrote:
> In balance-tlb and balance-alb mode, bond_do_alb_xmit() writes the address
> of the slave to the source address in the packet. In balance-alb mode and
> as a bridge port, bond_handle_frame() writes the address of the bond to
> the destination address. Both don't check that the packet has an Ethernet
> header.
> 
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to a bond or to the ingress of a slave. If
> the linear part of such a packet has only a few bytes left before
> skb->end, the address is written to struct skb_shared_info. It can
> overwrite nr_frags, and skb_release_data() then releases whatever is in
> frags[], which is not initialized:

I wounder if there is a completely different solution.

Can we move skb_shared_info up in the skb? Put it above the usual
ethernet, ip, tcp header? Any such writes then write into the space
between the end of the bad packet and skb_shared_info, causing no
harm. We still send the frame, but who cares, it should get dropped by
any receiver since it is nonsense.

It will need some profiling, does moving it cause extra cache misses?
If there are such cache misses, are they worse than the added test?

   Andrew
