Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648568;
	b=atJsDGmYA2tDAEPEJ45CfeR9YbpJjLfsqwgyBZ+p4B1FVMcCxskhnL7SAxAQouClrryG
	 gWkY2eSLzpRBYFM9dblnJZbzuAzpVC6uqu2hUvsvLuncUiP8bBC8cNZzo1ZiMVEjDgtEe
	 vtGmYsh16ga/6yz6WbC+xoU4bfIzPyYfF4kx6uHulSZCckJOhth7tpM14+d3+jhvtbva2
	 woO5g0gkUROEPTiIXJvt5JI0+9ZRZTlWH479JUv/mBPeRvkuq91pAU+TUwBMTGJ1MfOR5
	 /j4u8t/3OXyDs4UsCZp6zHPxd5uy4wj9D4p0AsxuULS/2zMkPhsJ5FAkkr7EpXx8ivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TelGRLjpg180fcUMjLpGrk1LtynB1Ua2mD+OdM4uB/w=;
	b=PykciCBZFcVAR4RCng1nHKNpEVYnqbg9XvbzPnl7Cs9QgAQlZ31Tip4Q7iyY9qcElj/3
	 z1jV1MHXVwgYUDfLIYJUDnTd57nJNGuW+l/hO/Bz1LJwCK+KoSM8pV09r+ptlpf1icnM/
	 ylV0n/Kl3KW7CLB9Y12CJbnck3KIfR5JwY9O2VTzhtiLfQ48M8UF8MgrvM2sKOMFCZnUL
	 uUabMEjgg5pD2xNX//ChM+U+azY5f0dgB0BRsp3i8paxTBkUz1LXb/Kn8rxc3ccQr6UFS
	 1eFRfhVvjxZw6sF4doDZCIiJHj45b2qXmOqAueAbyw61+CLbOqs3THJD1wbOzodg3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VCt3fUVf;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98182606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98182606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VCt3fUVf
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xiwee-00DKOH-3M; Wed, 30 Dec 2026 17:36:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector2; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=TelGRLjpg180fcUMjLpGrk1LtynB1Ua2mD+OdM4uB/w=; b=VCt3fUVfp2904VJKgf81emzsmH
	Q4wasJYAd3hsaBH8MHx77MFJKMo6tg7aGBtbcqd/wmpJbVVNF4wfx8xceFQigywhxEpfYdAxMZCRE
	qE1Jk4FXDhGfBqOsebP+GQdnKJFQDCcy2gc4jNUW8otqHTgvdR3vLzYswO26hAf0DqUUP8657gHvM
	k/dMsGf8jsVnqB0HwKS1C3f7g553sMr2aF4JCfTqby5OeCAbZN1AmJfITp48RaHShD7n8cvZIJwuT
	THBrZgAHMfsdzkTLaFFcFPOl/JsLHerg6BBhR68v4dmNQpfv8L1uQb8jDABlgvIXyrBT8hpxRxb+c
	DN0ZJMMQ==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xiweY-0001yd-Gg; Wed, 30 Dec 2026 17:35:54 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xiweT-00AD8E-IW;
	Wed, 30 Dec 2026 17:35:49 +0100
Message-ID: <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
Date: Wed, 30 Dec 2026 17:35:48 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in
 listen()
To: Arnav Garg <gargarnav2007@gmail.com>, sgarzare@osdev.it,
 bobbyeshleman@meta.com
Cc: decui@microsoft.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 stable@vger.kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org
References: <20261230082915.47911-1-gargarnav2007@gmail.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261230082915.47911-1-gargarnav2007@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 09:29, Arnav Garg wrote:
> If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
> its transport. listen() is fine with that, so you can end up with a
> listener that has vsk->transport and vsk->trans set.
> 
> The virtio receive path doesn't expect that. It skips the transport check
> for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
> struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
> went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
> struct hvsock, so a loopback connection to the listener takes tx_lock on
> top of hvsock::vm_srv_id. That starts with the local port, so the lock
> looks taken and the CPU gets stuck. Any local user can hang the guest.
> ...

I'm not sure we need a full reset on listen(). Could the whole fix be
simplified to

@@ -1986,6 +1986,12 @@ static int vsock_listen(struct socket *sock, int
backlog)

 	vsk = vsock_sk(sk);

+	/*
+	 * If a transport is inherited from a failed connect(), drop it.
+	 * No point invoking transport->release() for unconnected sockets.
+	 */
+	vsock_deassign_transport(vsk);
+
 	if (!vsock_addr_bound(&vsk->local_addr)) {
 		err = -EINVAL;
 		goto out;

?

thanks,
Michal

