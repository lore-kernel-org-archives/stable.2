Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745528;
	b=M2chNX89ZgivMGvH1wiPS036sLTknpjSgJ3HVuoJzJHLyqInzmS54ZVWYMXqja4Oingy
	 tjRyjfGd1pGdLAxA34PSjpJIff3jRgbhWLu9ISSHHxl+yla0oBbx4+ZKM5A/DYOfHYPwX
	 KtaDUv47lEf73eLptwdeF3oqZdm0a8Vavj05BzQYP4xbRKbUROMm8eZPmEFU7EqQBC3qK
	 N5223sOphPQSm1a0/JAuHXbJFlKe+UBAzTE7YERUvHKSiOAGY/XuQKxx8oI4nlwlxYpcc
	 oeOjQqLjsMqFpYovVDQNKY03Oz1XIdh+yam/AIqgao7N2ip4hD/ib+3nqGHhbBFZbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745528;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VVdg63Dhd5dddZAlW4nElMlYFurT2RCH48lvqDimmD8=;
	b=zIxzhLqdIR2Y7YQsKKiqTDwgVW/sConed1dxjtR1o/ZJAKAp3tr23sc5ScVhRsAm+1+o
	 gkJpwp6mmUz+MpDJzuIERIgSKvCBT2iJL9ZYmzTFm/3lnkCwBWxgkYh3rc1Pw2bdSvlp1
	 nt4YsTCZLqUndhvUrRnA1BlVkXjSBvzu8VBV8fZrS+K0LIQT/uuiioB1QwlzHflB4KX7h
	 FronSph2ZWZ4IwJdvRzwqrxBWHPPfg4Ip17Pr8Z8f8cHtD+UAJUQSlEc+oyjMo3+FrnLA
	 dqdFomHaAXDTmcB1R8pfc7UCZ69c4u/xZDKfAvfxEr58PxfrqKjt3lKhiUDRQZr0OqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esPPcz44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7AE606A31F;
	Thu, 31 Dec 2026 19:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esPPcz44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D9B1F000CA;
	Thu, 31 Dec 2026 19:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745527;
	bh=VVdg63Dhd5dddZAlW4nElMlYFurT2RCH48lvqDimmD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=esPPcz44LyTryyqqa9pxN9yndz73pJZS+LKsKcFzEsnoKen99sqB2l37ynvRsg+OV
	 2udQRiHkGxCrM75J9x6MQA44GP8T+g0AEjbDkF+t0DCabnP1KbD7RVCKa29amSrKV3
	 QXRwWaq/SHFTpg2ZlR48muGxYrcImYigh8o8gnAHlPpTdjLJKe2hOUxy9W0tRlB9F1
	 H3n2Dx+YKmyALI7fKr+TKla4aKED5q0w+Bo+2ElYPTQkDzmelyKpjjaoV2Yzci62jH
	 Iv3Hcnd5rH0PXpW4PJ3b8P2WmzA8+P2I3Rf6uEfYbs/2pJ0SYlQUBHa+5rUN5fpDhn
	 KC2HUEyCL96MA==
Subject:
 Re: [PATCH net] wireguard: receive: let the stack verify inner checksums
From: netdev-bot+sashiko@kernel.org
To: qingfang.deng@linux.dev
Cc: Jason@zx2c4.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 wireguard@lists.zx2c4.com, netdev@vger.kernel.org, antonio@mandelbit.com,
 stable@vger.kernel.org
Date: Thu, 31 Dec 2026 19:32:06 +0000
Message-ID: <179874552661.2435140.14070526321097347259@kernel.org>
In-Reply-To: <20261230072926.25330-1-qingfang.deng@linux.dev>
References: <20261230072926.25330-1-qingfang.deng@linux.dev>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not disclose the receive-side cost of
  this change.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the per-peer
  byte counters have a data race.

--

wireguard: receive: let the stack verify inner checksums

This commit stops WireGuard from marking decrypted inner packets as
CHECKSUM_UNNECESSARY and stops advertising NETIF_F_RXCSUM. Inner packets now
reach GRO with CHECKSUM_NONE, so the stack detects TCP/UDP checksums that were
already wrong before the peer encapsulated the packet.

> diff --git a/drivers/net/wireguard/receive.c b/drivers/net/wireguard/receive.c
> index 824bbefce61c7..c154dfda53c84 100644
> --- a/drivers/net/wireguard/receive.c
> +++ b/drivers/net/wireguard/receive.c
> @@ -373,14 +373,6 @@ static void wg_packet_consume_data_done(struct wg_peer *peer,
>  		goto dishonest_packet_type;
>  
>  	skb->dev = dev;
> -	/* We've already verified the Poly1305 auth tag, which means this packet
> -	 * was not modified in transit. We can therefore tell the networking
> -	 * stack that all checksums of every layer of encapsulation have already
> -	 * been checked "by the hardware" and therefore is unnecessary to check
> -	 * again in software.
> -	 */
> -	skb->ip_summed = CHECKSUM_UNNECESSARY;
> -	skb->csum_level = ~0; /* All levels */

[Severity: Medium]
The correctness argument looks sound, but could the changelog also mention the
receive-side cost of removing this? It currently says only:

    The inner packet then reaches GRO with CHECKSUM_NONE and a zero csum_level
    so the stack can verify checksums as usual.

With ip_summed left at CHECKSUM_NONE, dev_gro_receive() in net/core/gro.c no
longer sets a non-zero csum_cnt:

	case CHECKSUM_UNNECESSARY:
		NAPI_GRO_CB(skb)->csum_cnt = skb->csum_level + 1;
		break;

Inner TCP packets, and inner UDP packets with a non-zero checksum that GRO or
the socket validates, then need a software checksum pass over the payload.

For GRO-handled traffic, that pass runs inline from the per-peer NAPI poll:

wg_packet_rx_poll()
  wg_packet_consume_data_done()
    napi_gro_receive()
      dev_gro_receive()
        tcp4_gro_receive()
          skb_gro_checksum_validate()
            __skb_gro_checksum_complete()

This is the serialized per-peer stage, not the decrypt workers that run in
parallel across CPUs. TCP traffic that a WireGuard gateway only forwards is
also summed in GRO now, where it previously was not.

Since this is tagged for stable, would it make sense to describe the tradeoff
in the changelog, ideally with before/after single-peer receive throughput
numbers?

>  	skb->protocol = ip_tunnel_parse_protocol(skb);
>  	if (skb->protocol == htons(ETH_P_IP)) {
>  		len = ntohs(ip_hdr(skb)->tot_len);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can the
per-peer byte counters lose updates?

Later in wg_packet_consume_data_done(), the packet is accounted through
update_rx_stats() in drivers/net/wireguard/receive.c, which does a plain
read-modify-write on a u64:

	peer->rx_bytes += len;

The handshake receive worker calls the same helper for the same peer from
wg_receive_handshake_packet():

	local_bh_disable();
	update_rx_stats(peer, skb->len);
	local_bh_enable();

Disabling BH only excludes the local CPU, and the two contexts share no lock.
If a handshake message is processed while data is flowing, can this happen?

CPU0: wg_packet_rx_poll()           CPU1: wg_packet_handshake_receive_worker()
  loads rx_bytes = X
                                      stores rx_bytes = X + handshake len
  stores rx_bytes = X + data len

In that case the handshake bytes would be lost.

peer->tx_bytes looks similar. wg_socket_send_skb_to_peer() in
drivers/net/wireguard/socket.c updates it under only the shared side of
endpoint_lock:

	read_lock_bh(&peer->endpoint_lock);
	...
	if (likely(!ret))
		peer->tx_bytes += skb_len;
	read_unlock_bh(&peer->endpoint_lock);

Doesn't that allow wg_packet_tx_worker() and the handshake senders to update
tx_bytes concurrently?

On the reader side, get_peer() in drivers/net/wireguard/netlink.c passes
peer->tx_bytes and peer->rx_bytes to nla_put_u64_64bit() with plain loads and
no exclusion against these writers. Can those 64-bit reads tear on 32-bit
systems?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230072926.25330-1-qingfang.deng%40linux.dev
