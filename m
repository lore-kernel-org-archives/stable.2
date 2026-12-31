Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678841;
	b=AesRXi/xk9nZswX3a85JlCxhaaDkt027OtkxWSSh7/S0ARbtVA0W46M/kQnlaPpbrUOL
	 +yk/+KjHZtfNsUuE7VSv9f5rkjYlJE7mp7j32sxZyNBp4mBa5qSFXxD5sUSFk7BU92BI6
	 Aa52PgVtdcBx90s1MoXNI0kYLcgt5gT1+M8UUzUxLhEjuYJ3WZRQjOBAgz6dP47kj6x35
	 eKryriJC5aDQcWpHpjGQ++1nHJFKsMt48A2NAnxioTxCMPBujFcYcEygssp+cUa8S/vFU
	 2ZBiI4y5olIrV9RFE9IxJ4NOsOWoa5Bp8VMqBVFBqvIadaDNrgwkYL3SxyZqR/V6xNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678841;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=UiE7YEwPLlPsxVtfLPu3C+Nck8f8dhyU9tYxUjQ4tII=;
	b=SonKMioBv6SAwRdeNlp1ssR8CQcJysJDt5zxU0A6gpe0FhPK+bIszn4gzJhWRqV3Rv3E
	 P1rAdz0GxagnHPMTEhCQoejxLUnuAcTxCYMRX3drlsaVeVNzOzyleehjBDLvegjloY0ux
	 ElUL+bSEQx0lvBpDS7hUGiDc5j15+p3xb+jXbyybaZh0rA8hK3HYE9/01v9GuYbHUbgO4
	 i5xsxP2ovMhTbkdRaHtAsAvajbIzH+c5cxGe9koB4Hu/bXhUJy0nmEi2sWikMY/HDNLts
	 zMVnlWD8890dAon0KZ9ZYgIQYkNCodz+ARNXBTfQ26bbBa4ijS+rDNtU9R68MAsiodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2N6peizA;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF2D606A31F;
	Thu, 31 Dec 2026 01:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2N6peizA
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 88A9F14001A3;
	Wed, 30 Dec 2026 20:00:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Wed, 30 Dec 2026 20:00:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798678839; x=1798765239; bh=UiE7YEwPLlPsxVtfLPu3C+Nck8f8dhyU9tY
	xUjQ4tII=; b=2N6peizA3smvN5gOhaLiOzXACngWQo6xUJR0v24aFH7UUL/jsKc
	NFN7gyPtk8mJKuJORwOoR9vhhtV/rs7AqFs2IRFAeDkhwotqhTRhTsUIeDqJ9bcv
	oFHRCNJzPWhyat2hFkvfzw7HlQSqPkM+7taq24EN6cop/b+vkOnvrCzxAuB0OA0u
	bWLxz+7jAlbV0YRqcGdcu5lAdyWdmSpb2NP1A8i/dFpo7/Jn7kFgNIhWnJjTdjoQ
	1lqyapvUQpctfPqFw+4SL5/htib0SU/ggvwbcWhKTG16Ng4q1pfR2X4A4cnp8eiq
	wVdojy7TdQyAgxTg2YS9o8wDGod5LgQHPQQ==
X-ME-Sender: <xms:N6k1a37dZ6gir952o_iXrEk9539tuUjmRrCpN5Fpd_kvx2gAXE4uFA>
    <xme:N6k1a4vtkTbSmgwwbUaUlmZl4XQjRpigFY_pQpbh2_3ielDKHfMnpDR4F_j9hT1Im
    k74fIQfJV6Dv7tdFfljUiH5_fGt9wLiG3KwtvNpovlK3gklo-mWBGuFzQ>
X-ME-Received: <xmr:N6k1a50_AqbnOQp18yKUeG1rPAKSZSXPHhDUhekjr1x6WcMFBlBBguxE9qIbNnEsvALqTfJkIuCzD3C8Nzi4_VfPSZFwm9tr6Y8>
X-ME-Proxy-Cause: dmFkZTG0I0lEpRT1K2VERK7soFJ/+cYtGsSU+mZw/NE20q5JBeDeO081PlgLRAVEsoJzl6
    X1NwK5G9X5+zXeuftWSA/GiY1d0ATiUouiypJxmfjmPKoTcW2uTZ3eiNI/sihI4S2wLgKu
    GT+q1Gk98qRUOdCJVIUtrnTYVyvUV3c90wIve1W7G5I5byG1FJc1yRtF9v3/xWBwSIcB15
    UCYS++7qSuOZ0tTxB88AVOArZzhHeolZKAmp9Qikelys8RXRik+goO65SVNcLXlz82nkVy
    xoa0IQA+Mw2n5NfwCp0/F3HhRblIrtiI+jSABViWdyJG3+BFut3NxS4qF6UQLMTiZQGPda
    oRg9aUCLMciJFRmwdK2vux9P7/hUPKzsPOlegezhHYCGbfHhDoAjeA2YJQvn9OptNSn61m
    eHF5KpdLKRxWb012BxOf3Nf4ifDn2kOd6MUCaqMtS6Gw99glur1aHD7catoFTp0mQgmqwX
    mPcsSp6pg/DYYH3iNOsVZ9Iwaeg3rTS7L8mpdjGfyTjU+hLN1hXT/4lumau6G1YHfZrwQ8
    Lo0NYEA44/Li2Ra6uRvDBXYbdTJIF25u5st/7IfQuZvSLTN0GthrjWm6Nom0f+HqjoJjHH
    Oh1WXPx0C/vynm+LOmAamEGNiobSJXbPstzRPiZ4vfCi2QpNLDbPJJ7E5bQg
X-ME-Proxy: <xmx:N6k1axphhrGP2PDfRfD8wcdNMAIzRzFHfvSkm_FI4CMDoExkc_G6Aw>
    <xmx:N6k1a5JK96ckvaR1jk7U4hexealnZBWIoyTdPpsaXcx2Sg5ewfGgew>
    <xmx:N6k1a9S94DYszcG-5enKbNke6kilD5Wb78PQkfPuBK26RqesBIcKFQ>
    <xmx:N6k1axNZRum3VUV9l8wDTZq7rSHi1LrKzn69r3IniYJ7Ox5iXY06qw>
    <xmx:N6k1azpSlCP9IW8VFq_rY8dUv6xk2tXhy6ICmzSz9-DrGyCzLaLumXXI>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 20:00:37 -0500 (EST)
Date: Thu, 31 Dec 2026 12:00:38 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Yuansheng Yang <0xbeac@gmail.com>
cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S. Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
    Paolo Abeni <pabeni@redhat.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
    netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: macmace: free IRQs and DMA rings in
 mace_close()
In-Reply-To: <20261230071235.1412991-1-0xbeac@gmail.com>
Message-ID: <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
References: <20261230071235.1412991-1-0xbeac@gmail.com>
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


On Wed, 30 Dec 2026, Yuansheng Yang wrote:

> mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> and dma_free_coherent() for both rings.
> 
> Removing a device that was never opened frees unrequested IRQs and NULL
> DMA buffers. If mace_open() fails to allocate mp->rx_ring, its error path
> frees mp->tx_ring and both IRQs without clearing mp->tx_ring, so
> mac_mace_device_remove() later double-frees them. Re-opening after close
> also fails request_irq() with -EBUSY.
> 

Thanks for fixing that bug.

> Move the free_irq() and dma_free_coherent() calls back into mace_close()
> and clear the ring pointers and DMA addresses after freeing. Allocate
> the DMA rings and disable PSC DMA before requesting IRQs in mace_open(),
> and call mace_dma_off() again after free_irq() in mace_close(), so an
> in-flight or early mace_dma_intr() cannot access unallocated or freed
> rings or re-enable RX DMA into buffers about to be freed. Also pair
> netif_start_queue() in mace_open() with netif_stop_queue() in
> mace_close() so the TX queue does not remain stopped across reopen if
> closed while a frame was in flight.
> 
> This issue was discovered by static analysis and verified by manual code
> inspection; it was not dynamically triggered. The fix was compile-tested
> with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
> (`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
> and was not tested on physical Macintosh hardware.
> 

I can test patches for this driver on the relevant hardware. But I have a 
couple of questions.

> Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> v2:
>   - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
>     to recipients.
>   - Disable PSC DMA before request_irq() in mace_open() and again after
>     free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
>     on freed rings (Sashiko).

This patch adds a redundant call to mace_dma_off() in mace_close().
Also, the existing driver does so in mace_open(), so I'm not sure what 
you're trying to say here. I can't find a review from sashiko-bot.

>   - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
>     clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
>     NULL rings, and unwind in reverse order on failure.

The physical addresses are used by the chip not the interrupt handlers. 
How does clearing *_ring_phys help when there is no NULL check? I don't 
get it.
