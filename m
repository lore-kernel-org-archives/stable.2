Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095112;
	b=t3DbEHk5Y86hHnouTrL3ARlRNhy5jwjcUz10yxZZukW2wC31rltxr2Z6QSlOnuk0tIIE
	 1Iev4QKQ+fsGNhv16DKWB6aqDJ7Cf7fAnx12WZjeBFYWUlt6BxAJBi0bFJtlnRjQrrOpS
	 2tf40O5CLcTJb5cZmmqWHRP80M9PeqjbCLk/ZUOd5w9PFlnyJyXMfPuDo/cXYK7yiaBED
	 2ez93qyLlZLyJDBU/7gXp4AOpPmaDh22EVNFIxMVTcokZVLg5o8g7cVF39KLFa3cCgFl7
	 rsKq3Vez7JJ5RgsWU/lKPU0f/jh3eyLiNYBrCV/mAzmJ7CHGvJXmD5e1C1AK8t1DRlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uiUJ3DrcvWRrtNdy+heBVWrC+Y/1sMAIwKvnhPmxx2M=;
	b=iz0mpu1PDysRSczLy46maXnbH62sc/2vp4i8CM9K0xlb4hwbfsnkNVrrxasdLX8HpA3c
	 5x3wFL+B1dYQCl53hqfWHeaGR5YNQPGut7F8lJTsg/KzWayxP0P2efh+RKM66BTJB/PDh
	 4+3xdfbClFo5GiKKLCI+Np6ebp1KglsF6EeusDICZdCdVj6l6Tb+q1SUOaDsYIKMlqpqW
	 y9zA1eZB9yzdNM72NHURDXzJbJAxNDWgHBRVA31P6YzBT9PmJls3yPUXXXhDIbD868/57
	 80fFNiLxeSPoeMLYVzTDQMZ/+8a+Ku/edYfyeMrQNAZFG/JGf/S7rmTAxiWdEQeRpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c7a7PTrJ;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8343606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 03:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8343606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c7a7PTrJ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=s4r8p6jWjR4rBwjHStrKHj02pSzxbYTrFWPMFv6ViDU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095109; v=1; x=1796699909;
 b=c7a7PTrJ+ewPbqEujPGzd3MNcG0IItdGJ+4TpQDtuGpz17gK607DdNnlPEhp5VKKVUo/+lM6
 Ole2tyFVLMBP85spaV7xk3zzo6Ma1woa3gsGbuyFIpn0FhX9gkEDXyQCgQ/YWrkxRX8TWIQ45VL
 6elXgke0OE8+4tx0JOb6Co74=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a363dd6b73c27f7c;
	Tue, 01 Dec 2026 03:18:29 +0000
X-Mizu-Trace-ID: a363dd6b73c27f7c
X-Migadu-Flow: FLOW_OUT
Message-ID: <e0be837d-0441-475d-aee7-401209cfd2a5@linux.dev>
Date: Tue, 1 Dec 2026 11:18:22 +0800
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
Subject: Re: [PATCH net v2] pppox: drop queued packets on channel handoff
To: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, James Chapman <jchapman@katalix.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
References: <20261130101628.1560335-1-nicolas.dichtel@6wind.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261130101628.1560335-1-nicolas.dichtel@6wind.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/11/30 18:16, Nicolas Dichtel wrote:
> diff --git a/drivers/net/ppp/pppox.c b/drivers/net/ppp/pppox.c
> index a6f72c813bef..392320d01abf 100644
> --- a/drivers/net/ppp/pppox.c
> +++ b/drivers/net/ppp/pppox.c
> @@ -74,7 +74,6 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
>   
>   	switch (cmd) {
>   	case PPPIOCGCHAN: {
> -		struct sk_buff *skb;
>   		int index;
>   
>   		rc = -ENOTCONN;
> @@ -92,17 +91,10 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
>   		 * /dev/ppp.
>   		 */
>   		sk->sk_state |= PPPOX_BOUND;
> -		/* Let lockless receive paths finish queueing against the old
> -		 * state.
> +		/* A bound socket is no longer readable: drop the packets
> +		 * queued before the handoff.
>   		 */
> -		synchronize_net();
> -		/* Drain packets queued before the handoff because a bound
> -		 * socket is no longer readable.
> -		 */
> -		while ((skb = skb_dequeue(&sk->sk_receive_queue))) {
> -			skb_orphan(skb);
> -			ppp_input(&po->chan, skb);
> -		}
> +		skb_queue_purge(&sk->sk_receive_queue);

pppoe_rcv() runs concurrently and may have observed the old state, and 
can queue more packets to this queue after the purge, which was the 
reason for the synchronize_net().

Therefore a non-blocking call_rcu() is still required.

