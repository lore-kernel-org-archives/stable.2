Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845399;
	b=QzcC6/uUZErb+gKdkKKfv+lMs3UrwvElYdgPaZjzL4cS953kWx2ovoENcwCKnEmzCBvP
	 4UA27at/PG+Wkecv/dPeRhXouS/yTJl6FSrUV+EB1APdlrr0nI1j1TvThCYOyG10OTW2e
	 apgH8sBBMO/nGoSjRW29/cdE5dviHa/Zph3sWDNcSxgr16NI0M31pYAwhVpHEMABs2QyW
	 1kEkj+0xlM9nMKn+wLXHH41OxNgHQ2x7VbgVqN66xprJ1cMv4i9ENRtq6JVXdR9i/qoxr
	 m7kivZpiLiuDIuQYNYQQOTBoh0/YrU21oaR5OLaf21H+xeHBYWBbLOTdV4GJDogCvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845399;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/nYufpsjgLzkTeX9CtFU34SPYYGstmuG0LuZwueIPUM=;
	b=vkUS79jnTNnxy+iX7uLmMQfv3KD2xzcxZE4GjUmbF224p38rQ66ideAXEox4BNWZEzsZ
	 DuQ6sOecULGJgluAqFA1gT6+mfCRZz32B0rDI11vbX3RV6V1gxr6FLXD/b/N31hAMUWIv
	 PI0531Z8lAfmUzAJmpS52koBq8Wc5jLQodkyGV12wMl89Q8fQxs49OpOSs/kMHnNqAkCB
	 lg50MI1L12hNtCVGLSSFrfn4JltWL8eOZ2BC+dHpg4tS1JW7zLRj1JDPz+UvySsWDzJW3
	 5iIxlW8BkrBQ2ODr0ytguJOjVRBwejQ+bZvb2ZRz3jfE3aqxhuJt4qI7syqMe+1KFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LMtIpq7M;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C30606A31F;
	Fri,  1 Jan 2027 23:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LMtIpq7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/nYufpsjgLzkTeX9CtFU34SPYYGstmuG0LuZwueIPUM=; b=LMtIpq7Mfx7ZLxCTSxf4tD8YmE
	yVKq2O1voPJmNPubWAcusRH6yMRpVXcY2ov3vlUxzAXisUFM0vOxjR5N4fnW7RuCuIE+Ia7sU6GQB
	NVuwExwdZYhNgevPoVixhhd8e6GjYM69i6JEyY+kphMU4EeY+ezbGwzMk1ahftfbnyVU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjlr5-007uJM-PY; Sat, 02 Jan 2027 00:16:15 +0100
Date: Sat, 2 Jan 2027 00:16:15 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: james@jamessawyer.co.uk
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Hannes Frederic Sowa <hannes@stressinduktion.org>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] macsec: drop transmit frames shorter than an
 Ethernet header
Message-ID: <3a2426e8-e593-40c3-aa92-58c53e9cf6e7@lunn.ch>
References: <20270101-macsec-short-tx-v1-1-9f97a4b40706@jamessawyer.co.uk>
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
In-Reply-To: <20270101-macsec-short-tx-v1-1-9f97a4b40706@jamessawyer.co.uk>

On Fri, Jan 01, 2027 at 10:21:47PM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> macsec_encrypt() works out the plaintext length by subtracting the SecTAG
> and ICV lengths from skb->len, and passes the result to the AEAD as an
> unsigned length. This assumes that the frame holds at least the two MAC
> addresses. If it has fewer than 12 bytes the result is negative, the AEAD
> is asked to encrypt almost 4 GiB, and it runs off the end of the
> scatterlist:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:memcpy_from_scatterwalk+0x132/0x350
>   Call Trace:
>    <IRQ>
>    crypto_aes_gcm_encrypt_nonlinear.isra.0+0x8c7/0xf30
>    crypto_aes_gcm_encrypt+0x7a/0xc0
>    macsec_start_xmit+0xfe5/0x2100
>    dev_hard_start_xmit+0xc6/0x510
>    __dev_queue_xmit+0x146a/0x3650
>    tcf_mirred_to_dev+0x906/0x1220
>    ...
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Two senders are known to get such a frame to a macsec device with
> encryption on. AF_XDP in copy mode only refuses empty descriptors. A tc
> mirred redirect from a layer 3 device, such as a GRE tunnel, passes on
> packets that have no Ethernet header.

Lets fix these sender, rather than penalise all the other parts of the
kernel which gets it correct.

Passing a L3 packet to macsec is wrong anyway, what can it do with it?

If AF_XDP is in copy mode, what passed it an invalid frame? Keep
tracing backwards and find the point where it ingresses to the
kernel. That is where the length check should be performed.

> Commit 1d5e2c57e9ff ("macsec: reject frames that decapsulate into runt
> Ethernet frames") added the ETH_HLEN check on receive.

This makes sense, we should never trust anything we receive from
another machine.

Please also check the mainline list. I'm having a similar discussion
with somebody else trying to indiscriminately scatter length checks
all over the network stack, turning it into treacle, rather than fix
the problem at the source.

	Andrew
