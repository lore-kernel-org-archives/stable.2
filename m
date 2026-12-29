Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508618;
	b=T7szg4QQGLGUx8QxgCnaWBDVvo6SGGOXQPoC2KrKSpqn+CVAjcYCuzt9y6yQFMAO8wo0
	 P85oKwc8WgTNYkhZTQTmmxp45cc6Dyre06lpCsIG4bo1USIrXGNvKniqMqv7Fsw+vnP/M
	 05STar7F3qL+zSzcSUOfHO4Osta+IKDwtUHJgBEvj3uj4T4DZRse8Hxsbq/9HL5aDE7GX
	 KXxbBVs2CXWGqgG23nSYLpWXNNxoQxXQmuTDURQrRdgAGhT3n0POmmMzDeANSjMogiejv
	 HSe642vHhbkXfLwUKcs8GT6FXEkC3zgJr8T64tsjvLTEpQK95jai6xEszXN2F26PIMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b3Qb5ViDXGCfI30qtrIZs5KlgJHdpbN5uRrSstU73CQ=;
	b=SdwZLPJTnO/uQh3AeASi+rfS3/v2iP+AQFktPrDuYSRbCCsZ9b+YJIkqPborHKMxG/gT
	 AzGS0+eK1z4sr6DHYJV2MEZ8C/lk0fEErkU5vZ8FUS0quUre8bGEkKIJkdotiW5y/cVKr
	 PrjbYXYsQMcUPhcPaQU2AnbRM1FDS136RViyOPYwJP7IvtOymWJYyzBPpMhNkBWP1Xmek
	 +R22aDPqj/AapoNEcyVNv+yfOA34v31k+ldF6QAwp/vstSJUEiXc13Bjs8QwVdSGDhzbO
	 xSNI0kfF+2Qv8r9mZeWd6SiKkksspVtuZzMj292h0jDz0/L+MXD5Kc+uW+85EuGRQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lfemLOf2;
	arc=none smtp.remote-ip=95.215.58.125
Received: from out-125.mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103DC606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lfemLOf2
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=99PKNJyhaehPN+FxDl5WbcPE47Z4TUrtVfHxwZ0Mees=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798508615; v=1; x=1799113415;
 b=lfemLOf24OshYXp67u077SHVCiAjNth5KiTwy/43OxgyNd4C4WwquNPAcCsEwL/HjMhuGStt
 xFA2OfqgewA3GTxvH24z8tgv8ROI3l8QWnDiyyC8Y1y3WkSfI9j6msloW9q7GX5NStKBCnxYSm9
 5RKo2Ekp1Wzu4i29G1QG4Dpk=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id d83727d8209f6431;
	Tue, 29 Dec 2026 01:43:35 +0000
X-Mizu-Trace-ID: d83727d8209f6431
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 09:43:11 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] bonding: don't write to a missing Ethernet header
Message-ID: <azMQLzh8NAXTVvwp@fedora>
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

Hi Minjun,
On Mon, Dec 28, 2026 at 08:57:54PM +0900, Minjun Choi wrote:
> In balance-tlb and balance-alb mode, bond_do_alb_xmit() writes the address
> of the slave to the source address in the packet. In balance-alb mode and
> as a bridge port, bond_handle_frame() writes the address of the bond to
> the destination address. Both don't check that the packet has an Ethernet
> header.

Maybe also describe why we put the check before bond_xmit_alb/tlb_slave_get,
which also access the ethhdr.

Thanks
Hangbin
> 
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to a bond or to the ingress of a slave. If
> the linear part of such a packet has only a few bytes left before
> skb->end, the address is written to struct skb_shared_info. It can
> overwrite nr_frags, and skb_release_data() then releases whatever is in
> frags[], which is not initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    bond_dev_queue_xmit
>    bond_do_alb_xmit
>    bond_tlb_xmit
>    __bond_start_xmit
>    bond_start_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Drop packets that are too short for an Ethernet header when they are sent,
> like other Ethernet devices do. When they are received, leave a packet
> without Ethernet header as it is.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducers for both directions do not crash the kernel anymore, and ping
> still works over bonds in both modes, also with a balance-alb bond as
> bridge port.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> The reproducer is not posted here, I send it to the maintainers separately.
> 
> act_mirred itself can't refuse these packets: redirecting packets without a
> link layer header to an Ethernet device is a normal setup, for example from
> ppp to ifb.
> 
> The bridge has a similar bug, I send that fix separately.
> 
>  drivers/net/bonding/bond_alb.c  | 6 ++++++
>  drivers/net/bonding/bond_main.c | 3 ++-
>  2 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/bonding/bond_alb.c b/drivers/net/bonding/bond_alb.c
> index a5a0f19a22a..6cec7148fc0 100644
> --- a/drivers/net/bonding/bond_alb.c
> +++ b/drivers/net/bonding/bond_alb.c
> @@ -1437,6 +1437,9 @@ netdev_tx_t bond_tlb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
>  	struct bonding *bond = netdev_priv(bond_dev);
>  	struct slave *tx_slave;
>  
> +	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
> +		return bond_tx_drop(bond_dev, skb);
> +
>  	tx_slave = bond_xmit_tlb_slave_get(bond, skb);
>  	return bond_do_alb_xmit(skb, bond, tx_slave);
>  }
> @@ -1550,6 +1553,9 @@ netdev_tx_t bond_alb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
>  	struct bonding *bond = netdev_priv(bond_dev);
>  	struct slave *tx_slave = NULL;
>  
> +	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
> +		return bond_tx_drop(bond_dev, skb);
> +
>  	tx_slave = bond_xmit_alb_slave_get(bond, skb);
>  	return bond_do_alb_xmit(skb, bond, tx_slave);

>  }
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 649741a9d8b..9b5b3b5c0a4 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1648,7 +1648,8 @@ static rx_handler_result_t bond_handle_frame(struct sk_buff **pskb)
>  
>  	if (BOND_MODE(bond) == BOND_MODE_ALB &&
>  	    netif_is_bridge_port(bond->dev) &&
> -	    skb->pkt_type == PACKET_HOST) {
> +	    skb->pkt_type == PACKET_HOST &&
> +	    skb->data - skb_mac_header(skb) >= ETH_HLEN) {
>  
>  		if (unlikely(skb_cow_head(skb,
>  					  skb->data - skb_mac_header(skb)))) {
> -- 
> 2.43.0
> 
