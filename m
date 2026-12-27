Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798400038;
	b=0rpy5EElhxnIcJ0lkvwrNdS86Zhd4M8y4/kKuKHU3KmOw/pPTQJxt+93WimFS8T9Ks0D
	 fHG4UgGuqHVj5aljD0tVv/HqQwRMq62CrhkNrmIJMpgwudyym8r3BweTpi5mEYy0NL2IR
	 Fy+f+j59603SWqCcleLJ/fo9CJGOAo357dPu56/ZVqt4HAQuSMnnGh9uyKNFmGLNKhhPL
	 NkXTrR2eZ1w1gB7/WBbYEyMFpuVixjRroLSdQupt7Ef3hYl23tmjzQehGdh/+r2Ddk+4P
	 89RXHHdT7Bj+rLlAlvC1/pOw3zr0gjN30DZ/jLatXz909bumfVr/BWw4Fn2szeHt18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400038;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8c3b/rVoaKKnCPopD8U5Xm75BU874YC0u2CPQtxmckM=;
	b=LtiaqHIa2Gq3PtxxADm33LHpiP2e3KkOPOWL6Rw5UtkFfUp1hAyQDfXshNmIKf5uIFWy
	 lKnrNWFUOY6hwLpEN/oq3bjha+GxbT1BujDHrMkOvAqX3N1Rfo80OYz6gqlg+s4f4lXUR
	 caWh9wjsjMymAkuBASNDavVEm9lu4YNVzuIdsHGWSbaNqBUUgH2/GXAGXD04l/VkdEzE8
	 zoNPrGe9n68uxNdwu2ZgRKUbzP+zNFQYdY0CRsAZUg3mfhahkGc5mPs2zJ5VLXKkDtzt4
	 PhWuEt2pkHWyCKWQe2O5rvkWA0/UnEgYDWFD/bLw0PzN36w2iwcl2IW3kFvQZo9rT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6ppMUnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C3606A320;
	Sun, 27 Dec 2026 19:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6ppMUnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8861F000D9;
	Sun, 27 Dec 2026 19:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400038;
	bh=8c3b/rVoaKKnCPopD8U5Xm75BU874YC0u2CPQtxmckM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H6ppMUnw9mXQb1pM48ijqYIspQTS4ZYu86H1xfTyTfAfuPlzjg1ACQeIbpa7oX3Rt
	 h8lLU21XEOc/YX7hI2KpyzRRqwlom53mevXN3vmIi2j7McrmoKV2F50V8SKphwiMt6
	 D2DpyGIkw8sTFQQjI8eISViilthFEcNcTz6XbsXsqygObudQVdF28sKHjAZNpcTD5g
	 tEi9iv9okM6d2TKQ6SVwS6VOTWRnHe5bGD0ijoYw2q/MkOdvD5edwW1GaPNS4xYZ9N
	 S+hjADAWh3Hhj0K/0e6IY+Is9JpIfYWU5ws9aVIB5aQLYboCMesCI6UbLMQMGgGiZv
	 D8cBb21qvb0yQ==
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+b3e1928dd33a1bd6@bugs.sh, xmei5@asu.edu,
 stable@vger.kernel.org
Date: Sun, 27 Dec 2026 19:33:57 +0000
Message-ID: <179840003731.179043.10983153048550509504@kernel.org>
In-Reply-To: <20261223191903.2113888-3-bestswngs@gmail.com>
References: <20261223191903.2113888-3-bestswngs@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch rejects encapsulated GSO skbs in skb_mpls_pop() and
  mpls_forward() because "simultaneous tunnel and MPLS GSO is…
- [High] The new skb->encapsulation && skb_is_gso(skb) check also matches
  ordinary, non-tunnelled MPLS GSO skbs, so valid packets are dropped.
- [Medium] The patch claims to "keep transport offsets valid", but
  skb_mpls_push(), skb_mpls_pop() and mpls_forward() set a stale…
- [Medium] The patch moves a stale transport_header up to network_header
  without ensuring that a TCP header is linear there.

--

net: mpls: keep transport offsets valid across label changes

This commit moves a transport_header that sits at or before the network
header along with network_header in skb_mpls_push(), skb_mpls_pop() and
mpls_forward(). It also refreshes mac_len in skb_mpls_pop() and rejects
encapsulated GSO skbs in skb_mpls_pop() and mpls_forward().

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c80..82f861f064cb2 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
>  	if (unlikely(!eth_p_mpls(skb->protocol)))
>  		return 0;
>  
> +	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
> +	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> +		return -EINVAL;
> +

[Severity: High]
Can this check in skb_mpls_pop() also match plain MPLS GSO skbs that were
never tunnelled, and drop valid packets?

The GSO unwind helper sets the encapsulation bit unconditionally:

include/net/gso.h:skb_gso_error_unwind() {
	skb->protocol = protocol;
	skb->encapsulation = 1;
    ...
}

and mpls_gso_segment() calls it for a successful NULL return as well as for
errors:

net/mpls/mpls_gso.c:mpls_gso_segment() {
    ...
	segs = skb_mac_gso_segment(skb, mpls_features);
	if (IS_ERR_OR_NULL(segs)) {
		skb_gso_error_unwind(skb, mpls_protocol, mpls_hlen, mac_offset,
				     mac_len);
    ...
}

tcp_gso_segment() returns NULL when it only has to validate an SKB_GSO_DODGY
skb that the device can otherwise handle. For a TCP GSO skb from tap or
virtio_net that gets a label pushed and is sent out a veth or netkit device,
the sequence looks like this:

validate_xmit_skb()
  __skb_gso_segment()
    mpls_gso_segment()
      tcp_gso_segment() returns NULL
      skb_gso_error_unwind() sets skb->encapsulation = 1
  the original skb is transmitted, still MPLS and still GSO

peer device:
  tcf_mpls_act()
    skb_mpls_pop() returns -EINVAL
  the action returns TC_ACT_SHOT

Before this patch, skb_mpls_pop() accepted these skbs. The OVS pop_mpls()
path reaches the same check, and mpls_forward() has the same condition.

Would it be better to test the tunnel gso_type bits here, or to have
skb_gso_error_unwind() restore the original encapsulation value?

>  	err = skb_ensure_writable(skb, mac_len + MPLS_HLEN);
>  	if (unlikely(err))
>  		return err;
> @@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
>  	__skb_pull(skb, MPLS_HLEN);
>  	skb_reset_mac_header(skb);
>  	skb_set_network_header(skb, mac_len);
> +	if (skb_transport_header_was_set(skb) &&
> +	    skb->transport_header <= skb->network_header)
> +		skb->transport_header = skb->network_header;

[Severity: Medium]
The subject says this keeps transport offsets valid, but is the result a
valid L4 offset?

After this assignment in skb_mpls_pop(), transport_header points at the next
label or at the IP header. The same assignment in skb_mpls_push() and
mpls_forward() also leaves it on a label or an IP header.

This stops the unsigned underflow, but for a non-encapsulated GSO skb with a
stale transport_header, the two consumers named in the commit message still
seem to compute wrong lengths.

In net/core/gso.c, skb_gso_network_seglen() now counts zero bytes of L3
header:

	unsigned int hdr_len = skb_transport_header(skb) -
			       skb_network_header(skb);

	return hdr_len + skb_gso_transport_seglen(skb);

so when mpls_forward() calls mpls_pkt_too_big() on a GSO skb larger than the
mtu, the segment size is underestimated by the length of the IP header.

In net/core/dev.c, qdisc_pkt_len_segs_init() only rejects a negative offset
for TCP GSO:

	if ((int)hdr_len < 0 ||
	    !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
		return SKB_DROP_REASON_SKB_BAD_GSO;

	th = (const struct tcphdr *)(skb->data + hdr_len);
	tlen = __tcp_hdrlen(th);

With transport_header on an IPv4 header, doff is taken from the first octet
of the source address. A 10.x source gives a length of 0 and a drop, while a
192.x source gives a 48 byte TCP header. skb_gso_transport_seglen() reads
doff from the same place through tcp_hdrlen().

Should the real L4 offset be recovered for these skbs, or could the commit
message at least describe this limitation?

> +	skb_reset_mac_len(skb);
>  
>  	if (ethernet && mac_len >= ETH_HLEN) {
>  		struct ethhdr *hdr;
> diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
> index e2e5da8d757b8..7ea37016a3e11 100644
> --- a/net/mpls/af_mpls.c
> +++ b/net/mpls/af_mpls.c
> @@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
>  	if (skb->pkt_type != PACKET_HOST)
>  		goto err;
>  
> +	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> +		goto err;
> +

[Severity: High]
Does mpls_xmit() in net/mpls/mpls_iptunnel.c need handling for encapsulated
GSO skbs as well?

It is the lwtunnel MPLS push path. It has no check for
skb->encapsulation && skb_is_gso(skb), and it overwrites the inner metadata
that the tunnel set up:

net/mpls/mpls_iptunnel.c:mpls_xmit() {
    ...
	skb_set_inner_protocol(skb, skb->protocol);
	skb_reset_inner_network_header(skb);

	skb_push(skb, new_header_size);
    ...
}

If the route to a VXLAN remote uses encap mpls, a TCP GSO skb gets there
through:

iptunnel_handle_offloads() sets skb->encapsulation = 1
ip_finish_output2()
  lwtunnel_xmit()
    mpls_xmit()

When the output device's mpls_features lack UDP tunnel GSO, as on veth,
netkit or mlx5, software segmentation then runs:

mpls_gso_segment()
  inet_gso_segment()
    skb_udp_tunnel_segment()
      __skb_udp_tunnel_segment()

That last function pulls to the inner mac header and does:

	skb->mac_len = skb_inner_network_offset(skb);

inner_network_header now refers to the outer IP header, so for VXLAN over
IPv4 the offset is -36, which is stored in the u16 mac_len as 65500.
skb_mac_gso_segment() then uses that as its pull depth, segmentation returns
-EINVAL for skbs shorter than that, and validate_xmit_skb() drops the packet.

mpls_xmit() isn't touched by this patch, but commit 48d2ab609b6b from the
Fixes: tags is the one that added these assignments there. The commit message
doesn't mention this path.

The segmentation failure was only confirmed for UDP tunnels. ipip skbs, for
example from ipip_tunnel_xmit(), don't use the overwritten fields in the same
way and may still segment correctly, so a plain rejection in mpls_xmit()
could regress them.

Would segmenting before the label push be an option here?

>  	if ((skb = skb_share_check(skb, GFP_ATOMIC)) == NULL)
>  		goto err;
>  
> @@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
>  	/* Pop the label */
>  	skb_pull(skb, sizeof(*hdr));
>  	skb_reset_network_header(skb);
> +	if (skb_transport_header_was_set(skb) &&
> +	    skb->transport_header <= skb->network_header)
> +		skb->transport_header = skb->network_header;

[Severity: Medium]
Can moving transport_header forward here in mpls_forward() cause a read past
the linear data?

Only the 4 byte label has been pulled at this point. For a non-encapsulated
TCP GSO skb with skb->len > mtu, the MTU check that follows reads doff at
transport_header + 12 without a length check:

mpls_pkt_too_big()
  skb_gso_validate_network_len()
    skb_gso_network_seglen()
      skb_gso_transport_seglen()
        thlen = tcp_hdrlen(skb);

As an example, take a tap user sending an MPLS frame larger than a page with
a virtio_net_hdr using gso_type TCPV4, NEEDS_CSUM, hdr_len 40 and
csum_start 20. That guarantees 40 linear bytes, and the label stack starts at
offset 14.

If act_mpls pops three labels and mpls_forward() pops a fourth,
network_header is at offset 30. skb_mpls_pop() only ensures
mac_len + MPLS_HLEN bytes for each pop, so nothing extends the linear area
along the way.

Before the patch, transport_header stayed at offset 20 and doff was read at
offset 32, inside the linear area. With the patch, transport_header becomes 30
and doff is read at offset 42, in uninitialized skb head memory. The value
then feeds the MTU decision.

Should this path make sure the TCP header is linear, for example with
pskb_may_pull(), before mpls_pkt_too_big() is called?

>  
>  	skb_orphan(skb);
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223191903.2113888-3-bestswngs%40gmail.com
