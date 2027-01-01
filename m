Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763456;
	b=nUO8MmNWpL/f8FBFMghIp9PRD9Vfse96+UYZ0sA9wkUI4sa/yW7jIamV5aopCWS5oerf
	 3P/x6Wz26oSlt/XfZE9hjw7OfhGOTDI2SK29T7ijLfQexU2kUELYF1UaKzPxjd63nrQQb
	 i1MJSbH+zlOr7OL+BKIQKyy1Fs2hidSJtTfFE0Tk6VgVHJ4saDIcwg7ulg+ktBfMGRvLe
	 O+65Gqs7ZRgB85ji758dM0PESXdiC3CpYIHSjvyOBnIH0jH7hqfT81SBJny9GxOn5xh3t
	 UHjf07/VRwirPZNK3nomuMZ/tyIcoUcVQnh6qQyD2KNpAJmBioHm+qJ2ozz/Nq7kSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763456;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kPKt+k+8rtOkXyiVIBZBomne4W3awxtPAKcLqDPgIeE=;
	b=LAPZUAtMQjitD+Weftf9nHsS6dq280v1lQvQH35/sEyPSczmMm3C1/pdD++/5byPMAZn
	 6Kp5elD/YaYYVO0k+X8cR7KN1RTNqPgsnY988yKe0cWxIjvC+hSLeqWql0tNmP8J44hoe
	 S77Rdn5WYTSS4yQqaZk3TGjrUdl0OSnUsjOss1XZxRXGVtokBtvaU1LMeCa3CIMVQwCxf
	 grc31STO8GaihQ+lXYpi7mC0A6EM5FDa+lga4C3ZY+70kCisCXhM8NZTnROElo48EMP01
	 0NuUBqM7zZ0YZcJKEBxYuhLBejnw4tjLwYEe86l7NTWo+h8QzZzfcALvSvwr0YXamFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKBhFMhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FDB606A31F;
	Fri,  1 Jan 2027 00:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKBhFMhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CD81F000C4;
	Fri,  1 Jan 2027 00:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763455;
	bh=kPKt+k+8rtOkXyiVIBZBomne4W3awxtPAKcLqDPgIeE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UKBhFMhIsRfvIgA4EFHfr0eOGfaXedHn3qXVvnCsJdn6NEBQEMSofSYhLPX3NBqB7
	 gLsnfMePsYfGGsIHt+5G4L2RsKwnGgifrcDxsgjbeyfiFOCNKdIqIh6DeWq9IR22a4
	 /TDtxvER3WGxmEWeVklQhnxpSLTX03RK7/MuNqvmlEwTXVfyyPWr35xAwpPHTJmZzw
	 w419ny/Is/VoGtyHDByFgi0ZSzD1kvn578n4Mzh0a83wykjXG/IRKn8w6i3iMr3iG2
	 aeFeQUCNu8SoUmKyRhzBy2XYw9x2O5M36E9k/ECzpumMyjUWdINz98fcz2x7jjQIzf
	 iGLONyRkQsopQ==
Subject: Re: [PATCH net] net: qualcomm: rmnet: Drop packets if the checksum
 field is cut off
From: netdev-bot+sashiko@kernel.org
To: kernel@phwe.de
Cc: subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 00:30:54 +0000
Message-ID: <179876345411.2435140.4279717236518038956@kernel.org>
In-Reply-To: <20261229-rmnet-ingress-trim-v1-1-kernel@phwe.de>
References: <20261229-rmnet-ingress-trim-v1-1-kernel@phwe.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 2 · Medium: 0 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: rmnet_map_send_ack() in
  drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c has the same…
- [High] The fix covers only a checksum field cut off at the tail.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the uplink
  checksum code can write behind the end of the packet.
- [Medium] This problem wasn't introduced by this patch, but skb->csum is
  not kept correct for CHECKSUM_COMPLETE packets on the ingress path.
- [Low] This problem wasn't introduced by this patch, but
  __rmnet_map_ingress_handler() computes 'len =…

--

net: qualcomm: rmnet: Drop packets if the checksum field is cut off

This commit replaces skb_trim() with pskb_trim_rcsum() in
__rmnet_map_ingress_handler(). Packets whose CHECKSUM_PARTIAL checksum field
is cut off by the trim to the MAP length are now dropped instead of being
delivered with a stale checksum position.

> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
> index aa5523f4618eb..3abda89a39cfe 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
> @@ -98,7 +98,9 @@ __rmnet_map_ingress_handler(struct sk_buff *skb,
>  			skb->ip_summed = CHECKSUM_UNNECESSARY;
>  	}
>  
> -	skb_trim(skb, len);
> +	if (pskb_trim_rcsum(skb, len))
> +		goto free_skb;

[Severity: High]
Should the trim in rmnet_map_send_ack() be converted as well?

MAP command frames leave __rmnet_map_ingress_handler() early, so they never
reach this new check:

	if (data_format & RMNET_FLAGS_INGRESS_MAP_COMMANDS)
		return rmnet_map_command(skb, port, data_format);

For a flow enable or disable command on a valid endpoint, rmnet_map_command()
passes the received skb on to the ack path:

drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c:rmnet_map_send_ack() {
	...
	if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4)
		skb_trim(skb,
			 skb->len - sizeof(struct rmnet_map_dl_csum_trailer));
	...
	dev->netdev_ops->ndo_start_xmit(skb, dev);
	...
}

If deaggregation is off, the skb keeps the csum_start and csum_offset chosen
by the sender. When the checksum field is in the last 8 bytes, skb_trim()
removes it and ip_summed stays at CHECKSUM_PARTIAL.

The direct ndo_start_xmit() call also bypasses validate_xmit_skb(). Can the
lower device then get a checksum position behind the end of the packet, as
described in the commit message?

Could this use pskb_trim_rcsum() too and free the skb on failure, or set
ip_summed to CHECKSUM_NONE for the ack? If this site is left out on purpose,
could the commit message say why?

[Severity: High]
Can the same warning still be reached when csum_start lies in the headers
that were pulled before this trim?

Both branches of __rmnet_map_ingress_handler() remove the MAP header with a
plain skb_pull():

	skb_pull(skb, sizeof(*map_header));

and rmnet_map_process_next_hdr_packet() in rmnet_map_data.c does the same for
the MAPv5 checksum header:

	/* Pull csum v5 header */
	skb_pull(skb, sizeof(*next_hdr));

If csum_start is inside the pulled bytes, ip_summed stays at CHECKSUM_PARTIAL
and skb_checksum_start_offset() becomes negative.

pskb_trim_rcsum() does not catch this. It returns 0 without a check when
len >= skb->len. When it does trim, pskb_trim_rcsum_slow() only checks the end
of the checksum field, so a start of -2 with a csum_offset of 16 passes.

If the packet is then forwarded to an L3 device without checksum offload,
skb_checksum_help() compares the negative offset as unsigned:

	if (unlikely(offset >= skb_headlen(skb))) {

and would hit the warning quoted in the commit message. With an rmnet egress
device using MAPv4 uplink checksum offload, the hardware would get a wrapped
csum_start_offset such as 0xfffe.

>From reading the code, one way to get there is a tap lower device changed to a
non-Ethernet type, with RMNET_FLAGS_INGRESS_MAP_CKSUMV5 set, deaggregation off
and csum_start = 20. The 14 bytes from eth_type_trans() plus the 4 + 4 bytes
pulled by rmnet give a start offset of -2. This setup was not executed.

Would skb_pull_rcsum() work for these header pulls? It resets ip_summed to
CHECKSUM_NONE when the checksum start is before skb->data.

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but can the
uplink checksum code write behind the end of a packet that passes this check?

pskb_trim_rcsum() only validates csum_start + csum_offset, which a tun writer
can choose independently of the IP header. On egress with
RMNET_FLAGS_EGRESS_MAP_CKSUMV4 and tx checksum offload enabled, the position
is derived from the IP header instead:

drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c:
rmnet_map_complement_ipv4_txporthdr_csum_field() {
	...
	txphdr = (void *)ip4h + ip4h->ihl * 4;

	if (ip4h->protocol == IPPROTO_TCP || ip4h->protocol == IPPROTO_UDP) {
		csum = (u16 *)rmnet_map_get_csum_field(ip4h->protocol, txphdr);
		*csum = ~(*csum);
	}
}

This position is not compared with skb->len or skb->csum_start.
rmnet_map_complement_ipv6_txporthdr_csum_field() does the same based on
nexthdr.

For example, take a forwarded 60-byte IPv4 packet with ihl = 15, protocol UDP
and a csum_start/csum_offset inside the packet. The two bytes at offset 66
would be inverted, 6 bytes behind skb->tail. If there is too little tailroom,
does this write land in skb_shared_info?

The MAPv4 uplink header can also name a different position than the one that
was modified, because csum_start_offset comes from skb_network_header_len().

With MAPv5 there is no write, but rmnet_map_v5_checksum_uplink_packet() sets
MAPV5_CSUMINFO_VALID_FLAG for an L4 header that is not in the packet.

Could the code check that the derived field is inside the packet and matches
csum_start/csum_offset, and otherwise fall back to software or drop?

The patch notes link a separate uplink checksum fix, which was not available
for this review and may already cover this:
https://lore.kernel.org/netdev/20261228121530.1107-1-sbfmt06@gmail.com/

[Severity: Medium]
This isn't a bug introduced by this patch, but is skb->csum still correct here
for CHECKSUM_COMPLETE packets?

pskb_trim_rcsum() subtracts only the trimmed tail from skb->csum. The earlier
header changes on this path do not adjust it:

rmnet_map_ingress_handler(), for ARPHRD_ETHER devices:
	skb_push(skb, ETH_HLEN);

__rmnet_map_ingress_handler():
	skb_pull(skb, sizeof(*map_header));

rmnet_map_process_next_hdr_packet():
	skb_pull(skb, sizeof(*next_hdr));

If the lower device reports CHECKSUM_COMPLETE, deaggregation is off and
downlink checksum validation does not set CHECKSUM_UNNECESSARY, the packet is
delivered with a wrong skb->csum. The stack then recomputes the checksum in
software and may report a hw csum failure through netdev_rx_csum_fault().

The old skb_trim() had the same result. Would skb_pull_rcsum() and
skb_push_rcsum(), or setting CHECKSUM_NONE, avoid this?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can len
wrap before it is passed to pskb_trim_rcsum()?

In __rmnet_map_ingress_handler(), len is a u16 computed from two fields of the
received MAP header:

	pad = map_header->flags & MAP_PAD_LEN_MASK;
	len = ntohs(map_header->pkt_len) - pad;

rmnet_map_validate_packet_len() checks pkt_len against skb->len, but never
against the pad length.

For a malformed frame with pkt_len = 1 and pad = 3, len becomes 65534.
pskb_trim_rcsum() then returns 0 without trimming, and the frame is delivered
with its padding and any trailer.

No out-of-bounds access was found from the wrapped value. Could frames with
pad >= pkt_len be dropped before the trim?

> +
>  	rmnet_deliver_skb(skb);
>  	return;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-rmnet-ingress-trim-v1-1-kernel%40phwe.de
