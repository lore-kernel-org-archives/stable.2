Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455557;
	b=MmX61h6T+v+TIl4532fmDAlB7VlJPWUBkve583TGLcFfuGqNpfivrzL0RqDdppLdRhGb
	 Yxjh8kUtinn8CwV4uYpVHom9yBAOtBsoart04OvUJjmgaI56v/7qaSfWY/0SFPLEh8GBJ
	 k1xW+vDab7SpzKRDAt0intUTX5CUQtdA8IE2nEUg9vkeJGKDbKv34vkHZh4e//4guosU1
	 QjS3t9/UZVe6BUBt3PGdAjv1wXnXs/iYdwLU5/QptWsB+CJ9m2U2VEF4WzNG9biQBGni0
	 d/0X/KLs039ZaweG/w2fHXtxdvujM4d7UUh5AVwmk8iNjghaYXocK8Kcf5SD00GkDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455557;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=70QtFdeg7NrrCSQGlbEbSjd5CsR00Ohb8ekGxTb0nQE=;
	b=uOJHpVLBNJ9tbJW2tyV+/3pul6yUPtfWgpXXe5qo7jGB6b78eA8J82z3/X4bCREH3vu8
	 gCYsEupmLIfCzcbO7JvOlzJbv7FYDAeq5MSanuGqZxKq0BaAM+i0u0qH48xEAKc/4bkLh
	 fDG5fmieaSKLdvHgay/y2yyHEg3qcNp9Gow5uYNMnrtH5OCt3/SMQp6v5c0pjbEJCfwd2
	 fRb68KQUGRR3evhHZDogGd3nS+M7aMhIIMm2u0pjtOK6DCUlhdK6xCpZdI697jjW2xqzi
	 p0B2vfNcYfbHiVcnO962DyJ3q/2A66WKt/iO9K1tUDgLjlndKoAqksGJQNnUqolxCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CE5xM8vY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA764606A322;
	Sat,  5 Dec 2026 07:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CE5xM8vY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98BB1F0092B;
	Sat,  5 Dec 2026 07:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455557;
	bh=70QtFdeg7NrrCSQGlbEbSjd5CsR00Ohb8ekGxTb0nQE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CE5xM8vYfnNOP+rduXwD5mGsV9GeHYMIGmjenA+jAFF5aMENCJn2OP/V5SymxS/r5
	 g+lj9mUVialZN2jVLVHW9HhGr0ejI7lLnPsrwaKDMs9/8jEE9TKD/REan0DwVvnA+V
	 laroxRrzSxxFMbHhkTMV9VpUEtA0ZqOHmp5k5u4lFBpMmMt6qYcGAL78CweeWM7o57
	 jv6SoFMwoOrS9qo+WZ5Omgb95NBXn8OLJPg4AXyx7pfPCWFkVfGVs67IeWybfDs/MQ
	 shTUbUcgCZK/LUzBlkZaut0odN7gvjqyAxbZNEIfYlXR8eejetIQjVXSGBl/ysZA5j
	 WKkJgvLXWJEmA==
Subject: Re: [PATCH net v2] net: mpls: clear stale inner state on pop
From: netdev-bot+sashiko@kernel.org
To: ljp1205831794@gmail.com
Cc: aconole@redhat.com, almasrymina@google.com, davem@davemloft.net,
 dev@openvswitch.org, echaudro@redhat.com, edumazet@kernel.org,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com,
 jiayuan.chen@linux.dev, josef@toxicpanda.com, kuba@kernel.org,
 littleddfu@gmail.com, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, jiapenglin@tencent.com, stable@vger.kernel.org,
 corvus@tencent.com
Date: Sat, 05 Dec 2026 07:25:56 +0000
Message-ID: <179645555620.3146.4545655418016880741@kernel.org>
In-Reply-To: <20261204070712.82311-1-ljp1205831794@gmail.com>
References: <20261204070712.82311-1-ljp1205831794@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] net: mpls: Fixes trailer cites partial fix instead of originating
  commit

--

net: mpls: clear stale inner state on pop

This patch extends the inner state invalidation in skb_mpls_pop(). It now
also fires when the recorded inner network header sits before the current
network header after an excess pop. In that case inner_protocol is cleared
and inner_network_header is set to the current network header, so
ovs_fragment() no longer picks up a negative or stale positive offset.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..81d101efb8cec 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6865,12 +6865,15 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
>  	}
>  	skb->protocol = next_proto;
>  
> -	/* The last label is gone, so the inner header recorded by
> -	 * skb_mpls_push() no longer describes this packet. Drop it, or a
> -	 * later push keeps the stale offset.
> +	/* Clear the inner state when the last label is gone or the recorded
> +	 * inner header precedes the current network header. Point it at the
> +	 * current network header so consumers cannot reuse a stale offset.
>  	 */
> -	if (!eth_p_mpls(next_proto))
> +	if (!eth_p_mpls(next_proto) ||
> +	    skb_inner_network_offset(skb) < mac_len) {
>  		skb->inner_protocol = 0;
> +		skb->inner_network_header = skb->network_header;
> +	}

[Severity: Low]
The Fixes tag points at 78a86d75a70e, but that commit did not
introduce the stale inner_network_header. It only added the
inner_protocol clear in skb_mpls_pop() for a non-MPLS next_proto. It
also carries its own Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO").

The stale offset that ovs_fragment() copies into network_header comes
from 48d2ab609b6b. That commit started recording inner_network_header
and inner_protocol on push, but never updated them on pop.
c66549ffd666 ("openvswitch: correctly fragment packet with mpls
headers") then made ovs_fragment() consume that value. The excess-pop
case handled here, where every POP declares an MPLS next_proto, was
reachable before 78a86d75a70e existed.

With only 78a86d75a70e cited, the stable and CVE tooling will treat
trees that have 48d2ab609b6b but not 78a86d75a70e as unaffected. This
fix would then not reach them.

Should this be Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
instead, or both tags? The hunk is written on top of the
78a86d75a70e condition. Older trees would need either that commit or
a small adjustment, and a note for the stable maintainers below the
--- line might help.

[Severity: High]
Does this fully close the excess-pop path into ovs_fragment()?

After an excess pop with an MPLS next_proto, skb->protocol stays MPLS. The
bytes at the current network header are no longer an IP header. They start
MPLS_HLEN or more bytes into the original IP header.

invalidate_flow_key() only touches key->mac_proto, so key->eth.type still
says IPv4 or IPv6.

ovs_fragment() then does:

net/openvswitch/actions.c:ovs_fragment() {
    ...
	if (eth_p_mpls(skb->protocol)) {
		orig_network_offset = skb_network_offset(skb);
		skb->network_header = skb->inner_network_header;
	}

	if (skb_network_offset(skb) > MAX_L2_LEN) {
    ...
		prepare_frag(vport, skb, orig_network_offset,
			     ovs_key_mac_proto(key));
    ...
		ip_do_fragment(net, skb->sk, skb, ovs_vport_output);
    ...
}

With the new assignment the offset equals mac_len, so it passes the
MAX_L2_LEN check. ip_do_fragment() or ip6_fragment() is then chosen based
on the stale key->eth.type, and the shifted bytes get parsed as an L3
header.

With one excess pop on an IPv4 flow, iph->ihl comes from the high byte of
the original IP ID, which the sender controls. ip_do_fragment() only checks
hlen against the MTU:

	hlen = iph->ihl * 4;
	if (mtu < hlen + 8) {

Nothing bounds hlen by skb->len or skb_headlen().

Could the following setup crash? It uses an Ethernet-framed flow (mac_len
14) that outputs to an ARPHRD_NONE port with hard_header_len 0. A TUN-mode
tun is one such port, and ovs_netdev_link() accepts it. Set MRU=68, make
the garbage ihl 15 (hlen=60), and use a 70-byte frame after the pops:

do_output()
    70 > mru + vport->dev->hard_header_len (68 + 0), so ovs_fragment()
  prepare_frag()
    pulls 14 bytes, skb->len is now 56
  ip_do_fragment()
    mtu 68 >= hlen + 8 (68), so it continues
    ip_frag_init()
      state->left = skb->len - hlen = 56 - 60, wraps to 0xFFFFFFFC
    ip_frag_next()
      skb_copy_from_linear_data(skb, ..., state->hlen) copies 60 bytes
      out of a 56-byte area
      skb_copy_bits(skb, 60, ..., 8) fails
        BUG()

For non-linear skbs, wouldn't the hlen-byte linear copy in ip_frag_next()
also read past skb->tail into tailroom or skb_shared_info? Those bytes
would then go out on the wire in the fragment headers.

The commit message says:

  Ethernet ports can also retain positive stale offsets, so a
  negative-only downstream check is insufficient.

This path still treats a partly consumed packet as IPv4/IPv6. Would it be
better to refuse to fragment, or to validate the L3 header, once the inner
state has been invalidated? Pointing inner_network_header at the current
network header does not seem to stop this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204070712.82311-1-ljp1205831794%40gmail.com
