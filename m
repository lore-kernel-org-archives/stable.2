Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644021;
	b=ICyMkbxk21j6SJI1QP7BRXGQ9TtiDSm9pElB4At7BzClVDmPtMd3nbdb//YJeb23bqNU
	 TAoZeRHkl2S6yg+zAeDuO2TaMRjjZoS2J+JhAGTy/5XshOASf+YaGDELP07YfpVjMmQp3
	 FNd0VdE0B5kVQ6hsuf8LViaBsxwRYXGX3j4KY00HWQvWMOEDxkUhovvSwjxDRWeLcJDb4
	 AtnmLDx4wknxfp6TS6Kh9sCntXvamN+uCNvZKhBjm4dzHAAnAZLYrVV6BM5eaRXr4JnHj
	 Tk67PjzshSwoMJq9vOmu/dkiiRu9hth8LyQep/MzRVa3eI5T6jUmk97TylmdrmbHktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644021;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wLf7fBSCtPFrd5QAmKv71weL4XvQb/hZwDkOCTcBzsc=;
	b=zXGJKSCTWMyqmPeRovbUpiPf/oLaXlgvV6sHCXOYc7mzMWph+46mnv2X0TYdnb1SFxPz
	 D5iVOPFtRAD9ncZ9BFnU3+QVmsTAgOFyWVexZ4kUW4sNknum/x7qRX1M6N6TOh5FrFAkK
	 tYa2bAowF3bbdMLcWnrb9WElK2M28RhMPUO9o8sVZuw9bRWmANx64Pq6LyV2wH8t52/p0
	 kjTu3iBv1aq2i7H9lI5Xp9gkLs0bk2DGKiFTKc09sdhLsYJBLEl+qsBhFOUV3fSLupsQ6
	 QqjmKkH/n0Of15QPQYc9BuYDuBdWzTpnVkSY26dPmEyq3VwB9etlTw8h/pq3/SQcuhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpPANfsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FA0606A324;
	Mon,  7 Dec 2026 11:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpPANfsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD691F0093B;
	Mon,  7 Dec 2026 11:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644020;
	bh=wLf7fBSCtPFrd5QAmKv71weL4XvQb/hZwDkOCTcBzsc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kpPANfsy9/G+mKaRk7EYhZzj3lLZR9fpZPbPv+r/+7xWq2zqAbJZl+b10A/kukoYU
	 yaks4P9v2+OPfhuaZ0e2bfeN8/96G4jC+7AmoyJyB+2yDPf3w/3sqnPRbJ4D/l1kHg
	 NIOzpv/O2v2aIe9uMKIz+ghdBrVlJ5fhoQ4fni7NAdWaOV7Gnt+BYLjlDFFp4fYJ7N
	 vBAf87OR/Tj849jKpdZ4gib4HPbdYYP2Sz0t2g4SNpP68d2zlC0VXRWGzaiwp8qwTY
	 u3KquFgKY4EUWAcgm9JPSE+1g1MRUADn7l32dTDjpMwpogXdw2dTc/nZ50DxDJmN3m
	 eq9UDfXNhmavQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id DD2EC198003A;
	Mon,  7 Dec 2026 06:46:57 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 06:46:57 -0500
X-ME-Sender: <xms:r5wWaz8f3M4F8uY5jIfFJI6sWRd6E7opqT7vb7mh4TxkhIp3ROzh6A>
    <xme:r5wWa6i7biMIhH2QLObPUFyNeXzdioVUY-LqKHwPapBVU8YdZIwnJsvXNS9t4gqAL
    kT6qSB5J6Etwap8WGEc1c13njZizIVlLNQBHzb6OQAIHVRJgh_tBTTM>
X-ME-Proxy-Cause: dmFkZTEUr8H6vFnnNSRir4ENdRyUAhWgwOjcJiIGETpV/T3R5O+Fb3UPKIwYCm3VwqKeZd
    VEIfXUj3biiNo1+on/NBwPMJWBCjMFOvjN0K/cXgZ4dM6V8CkZBeH6any3pVPdGkPxsNA0
    amOa/QO/sqnavtWXgBH28hgXULi5YtPeXpmWndGENCi96K9Ogd8pZ4U2O6gANUZeQ+45V5
    hZ4XBwt7tLrvJ37R3QYsttHaKQiEUqycQSQqgsL7meG0y9LelVpRrmeumWKuA/BhAZIsTL
    w6LbN9Z6O7+hgBFuCrVATxDJgn967at0XDfmKZMTD4x9m2X4kzrPWd6OPuhfXsVQlw2iFy
    eYHbbvy7RaXPV9hIOr1aNO206m2XgTjG/s+M7zgfBYBK6YoX1CX4P7l5ccN13aNDRTXPcY
    n3tvDw0SkG4AQTjUX8Rz3yU9+JWfu6VKij1sDbpdlzYRpNSqdBxClDMBX2g4WXssrNuToK
    /ALA5D8BVlVyU9pM6vvyoicUoluUSz+c1PoTqAN2cl5YQHSAWqB2BQNmy0ij/tNoAOvJZo
    fmL/qzh/ZRSexRixg/ObkF6CNrzfElSvSL/sWxL0fMyUaK1i/3MT4DPTeahs+8YAUu/YaU
    u1fH1+/DGvvOSymbYglioNTeIn4ku40u0jy+YzhkxBvBunUe+e14Ar7hAxOQ
X-ME-Proxy: <xmx:sZwWaxg_ZogfscrWFLYWQ0lSj1-n4fbD8ndjGF08fVgHEad1Rz7xeg>
    <xmx:sZwWa3mqBh2HEgn-aVhzG9CWnE5Zh1qq61EWICgFms1VTA16hDwWpQ>
    <xmx:sZwWawXiFbWg0Xd0lEd4XysSWMBFO-X2m5E4_90_jkn9uxrTtCsa7g>
    <xmx:sZwWa8uL_KAPwOfYrQNVl18R8lvooSn0Q91EXY9RX1yKoPWjdsRPNA>
    <xmx:sZwWaz713CO0Qr0rYEAwpIb-4FquoSwWXsN_cRJSgtKFvqskABiNhvvP>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D2C612F8005A; Mon,  7 Dec 2026 06:46:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A1NuX5y_GTEo
Date: Mon, 07 Dec 2026 12:46:27 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: willemb@google.com, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, linux-mips@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Message-Id: <0c07e5d8-de3f-499e-a53e-d5dfcc4950ae@app.fastmail.com>
In-Reply-To: <willemb.1d854c02a7876@google.com>
References: <20261128154953.2664-1-kaloz@kernel.org>
 <20261128154953.2664-3-kaloz@kernel.org> <willemb.1d854c02a7876@google.com>
Subject: Re: [PATCH net-next v2 2/2] net: sgi: ioc3-eth: do not wait for the link timer
 in ioc3_init
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Willem,

On Fri, Dec 4, 2026, at 05:30, willemb@google.com wrote:

<snip>

>      [severity: medium, confidence: high]
>      Leaving ip->ioc3_timer running across resets introduces a bug when
>      ioc3_alloc_rx_bufs() fails in ioc3_error() or ioc3_timeout(). Bot=
h error
>      paths return early after ioc3_stop(), ioc3_free_rx_bufs(), and =20
> ioc3_init()
>      have freed/unmapped all RX skbs and reset the chip, but ioc3_stop=
() only
>      writes 0 to regs->emcr without clearing EMCR_TXDMAEN | EMCR_TXEN |
>      EMCR_RXDMAEN | EMCR_RXEN from ip->emcr. Previously ioc3_init() st=
opped
>      ioc3_timer before that failure return; now ioc3_timer() fires 1.2=
s later
>      and ioc3_setup_duplex() executes writel(ip->emcr, &regs->emcr), t=
urning
>      RX/TX DMA back on against reset ring registers and freed buffers.
>
>      Clearing EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN in i=
p->emcr
>      inside ioc3_stop() (which already runs under ioc3_lock in both re=
set =20
> paths,
>      while ioc3_start() unconditionally sets them again) prevents
>      ioc3_setup_duplex()=E2=80=94even an already in-flight timer callb=
ack on another
>      CPU=E2=80=94from re-enabling DMA on a stopped chip.

Agreed. After a failed reset the timer writes the stale RX and TX
enables in ip->emcr back to the chip within 1.2 s. The same write could
already come from ioc3_set_multicast_list() before this patch. v3 patch
6 clears those bits in ip->emcr in ioc3_stop(), as you suggest, which
also covers a timer callback already waiting on ioc3_lock.

Testing this on an SGI Fuel with the allocation failure injected ran
into two older bugs on that path. The interrupt handler goes on to
ioc3_tx() over the emptied TX ring and oopses, and close frees the old
RX buffers a second time. v3 patches 1 and 2 fix both. Patch 9 also
stops the queue when the reset fails, so the watchdog retries it.

>      [severity: low, confidence: high]
>      On SMP systems, leaving ioc3_timer() running across ioc3_error() =
and
>      ioc3_timeout() also allows ioc3_timer() -> mii_check_media() ->
>      ioc3_mdio_read() (which does not hold ip->ioc3_lock) to race with
>      ioc3_mii_init() (which holds ip->ioc3_lock) on regs->micr / =20
> regs->midr_r.
>      (Missing ioc3_lock around mii_check_media() in ioc3_timer() is =20
> pre-existing
>      against ethtool/ioctl, though this patch widens it to the reset p=
aths.)

Agreed. v3 patch 4 takes ioc3_lock around mii_check_media() in
ioc3_timer(), which also covers the ethtool and ioctl paths, and credits
your report. Patch 12 keeps the PHY found at probe, so the reset paths
no longer rescan the MDIO bus, and bounds the MDIO waits.

v3 also arms the timer only in ndo_open. Probe finishes the PHY setup
before registering and leaves the link setup to the timer's first run
(patch 5), and ioc3_close() stops the chip under ioc3_lock (patch 7).
The other new patches fix the RX refill on allocation failure (8), take
ioc3_lock in the interrupt handler (10), unmap completed TX buffers
(11) and set ETCSR when the chip is started (13).


Thanks,
Imre
