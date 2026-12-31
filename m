Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744974;
	b=H0CRS0oW+9BY0uArBYpZveUBMMUU+A1EP334gZERSEsK+kDG7YNGNxdjp2SqQtL67Lb/
	 AiqnIUZXqA34sENCb7AVFKKgv/VBF4bMyoW2HB2Z07vIfEwu9q790HiGU4+eshHsE9Wft
	 O1Wyu+EsJkShypufWASaf4vgUwy5C198eNFGeM0tuqqQJypZVorYxXEJK9uFDw9yZFR+n
	 etHPyV3+KL0WdGuJQVZDfB+AYeUWrlnUiYZELqrfqQegU7kiGL7mhP9rvOx6ccKVlN9Rd
	 JTfxejFRnN8luNlltlIBL09pprpdPMDXicQNePYCB+unJY5Crqur4DU4GB7QJDkf1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744974;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GWjcUSTRXQWciNxJlnKZVgVyDh781A73nzRc+5xLYbc=;
	b=mHYWBlCopE+Tcc0xuIfpEY8bPTZEplgCZw61xy5aKRI4wMWwfbjoQsVaZB4Kq6DwJcLe
	 IpXIsctgOCMGXhltKpYYPt6w5Q7MQFRvD+dEqRSSL+9XtM/FVgHyvy8icI6uljg+vzwox
	 ooJEVxX8zJYsiZdHcSbV+0PIfMWMs8RzKI6gZwv69xfPXFFEuD3R6N67qutrnZ1knEgNA
	 kqlrIU56tss028FXaNjpy3ThZ/VRO3qFtcl1x+i4fUbW3K2Zq0NZlqjKdfcI3ML2v4VQb
	 /okfrEu4XAOpctgMKAGVMZ+rEtik0xJu4kgNdreMMlFy1b3hcL2cHtApjFrLmYm8H6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QMWvD/kn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BA1606A686;
	Thu, 31 Dec 2026 19:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMWvD/kn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FF71F000D8;
	Thu, 31 Dec 2026 19:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744974;
	bh=GWjcUSTRXQWciNxJlnKZVgVyDh781A73nzRc+5xLYbc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QMWvD/knXjF9PKps644JGDIa0iNduOW1OENdOZWvswRqB8ISdVLlXL/PIaXtcVVdO
	 8PNMNmzJ/zGXjWs6wCXdEW1KZcVwQoQugT3ZuOHaWK6LypkxXfREq2mDbnuEBj+0+n
	 oBDtplpju3/Ul9JnsUTUprwGz2W5FWBkFFucEaTY4GnNv6PziAe23FZrRnqR2uF26+
	 BLZgiZEUU90HF7zZiD3f38QYvYy0vDyVpNOypuT4zHnkEfgIYCj5EzjggbEKqGMAML
	 Wil8ZMvaf5lb2qUzWROfIEWs8K1nwcrjeiabmJ9VTX3fZ1/MVnGrfCGDR0Dgbj6AJX
	 RY26QbYRUn1AA==
Subject: Re: [PATCH net 1/3] vxlan: drop the skb state when the encapsulation
 is bypassed
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: edumazet@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Thu, 31 Dec 2026 19:22:53 +0000
Message-ID: <179874497328.2435140.16939606039284328807@kernel.org>
In-Reply-To: <20261229072014.143-2-sbfmt06@gmail.com>
References: <20261229072014.143-2-sbfmt06@gmail.com>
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

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new skb_scrub_packet() call in encap_bypass_if_local()
  (drivers/net/vxlan/vxlan_core.c:2383) zeroes skb->mark when the…
- [High] The fix is incomplete: the route short-circuit (RSC) bypass in
  vxlan_xmit_one() (drivers/net/vxlan/vxlan_core.c:2438-2444) still…
- [Medium] The xnet argument passed to skb_scrub_packet() in
  encap_bypass_if_local() (drivers/net/vxlan/vxlan_core.c:2383-2384)…
- [Low] The comment added in encap_bypass_if_local()
  (drivers/net/vxlan/vxlan_core.c:2380-2382) says that 'nothing that the…

--

vxlan: drop the skb state when the encapsulation is bypassed

This commit calls skb_scrub_packet() in encap_bypass_if_local() before the
packet is handed directly to a local receiving VXLAN device. The aim is to
stop clones from sharing an unconfirmed conntrack entry, which can lead to a
double free of ct->ext. It also stops conntrack state and the mark from
crossing network namespaces.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index cb8c8e1fcc06d..3405eefdca38f 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -2376,6 +2376,12 @@ static int encap_bypass_if_local(struct sk_buff *skb, struct net_device *dev,
>  
>  			return -ENOENT;
>  		}
> +
> +		/* As for a packet that goes through the tunnel, nothing that
> +		 * the sending side attached may reach the receiving side.
> +		 */

[Severity: Low]
This isn't a runtime bug, but is this comment in encap_bypass_if_local()
accurate?

When both devices are in the same netns, skb_scrub_packet() returns before
clearing the mark and timestamp:

net/core/skbuff.c:skb_scrub_packet() {
	...
	if (!xnet)
		return;

	skb->mark = 0;
	skb_clear_tstamp(skb);
}

skb_ext_scrub() also keeps the PSP extension by design, and skb->priority,
skb->secmark, skb->hash and skb->queue_mapping are not touched.

The tunnel helpers iptunnel_xmit() and __iptunnel_pull_header() additionally
call skb_clear_hash_if_not_l4(), and the latter resets the queue mapping. The
bypass path does neither.

Could the comment name what is dropped instead: conntrack, dst, extensions
other than PSP, and the mark and timestamp only across namespaces?

> +		skb_scrub_packet(skb, !net_eq(dev_net(dev),
> +					      dev_net(dst_vxlan->dev)));

[Severity: High]
Does this skb_scrub_packet() call in encap_bypass_if_local() lose the group
policy tag on VXLAN_F_GBP devices when the two devices are in different
network namespaces?

On those devices skb->mark carries the Group Policy ID and the don't-learn
and policy-applied bits. A real tunnel delivers them across namespaces.
vxlan_xmit_one() saves the mark before the transmit scrub:

	md->gbp = skb->mark;

and vxlan_rcv() restores it after the receive scrub:

vxlan_rcv()
  __iptunnel_pull_header()     <- scrubs the skb
  vxlan_parse_gbp_hdr()
    skb->mark = md->gbp;

The bypass path builds and parses no VXLAN header, and md is not passed to
encap_bypass_if_local(). With xnet true, skb_scrub_packet() sets skb->mark to
0 and nothing restores it before __netif_rx().

This can be reached with two gbp devices created in the same underlay netns,
one of them moved to another netns, and a local remote that selects the other
device. Receiver rules that drop specific group IDs would then stop matching,
and rules that allow specific group IDs would drop legitimate traffic.

Would it work to save skb->mark before the scrub and restore
(mark & VXLAN_GBP_MASK) afterwards when cfg->flags has VXLAN_F_GBP?

[Severity: Medium]
Should the xnet argument here also take vxlan->net into account?

The changelog says "Scrub the packet as iptunnel_xmit() does", but the tunnel
path compares each device's netns with the underlay netns. In
vxlan_xmit_one():

	xnet = !net_eq(vxlan->net, dev_net(vxlan->dev));

vxlan_rcv() passes the same comparison to __iptunnel_pull_header().

If both devices are created in netns B and then moved to netns A, vxlan->net
stays B for both. The tunnel path clears the sender's skb->mark and
skb->tstamp in that case. In encap_bypass_if_local(), dev_net(dev) equals
dev_net(dst_vxlan->dev), so xnet is false and both fields reach the receiving
device.

Would this condition match the tunnel path more closely?

	!net_eq(vxlan->net, dev_net(dev)) ||
	!net_eq(vxlan->net, dev_net(dst_vxlan->dev))

It would also need to preserve the GBP mark on VXLAN_F_GBP devices, as
described above.

>  		vxlan_encap_bypass(skb, vxlan, dst_vxlan, cfg, vni, true);

[Severity: High]
Can the ct->ext double free still be reached through the route short-circuit
bypass in vxlan_xmit_one()? That caller of vxlan_encap_bypass() is not
changed and still passes the skb on with its conntrack entry attached:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
	...
	if (vxlan_addr_any(&rdst->remote_ip)) {
		if (did_rsc) {
			/* short-circuited back to local bridge */
			vxlan_encap_bypass(skb, vxlan, vxlan, cfg,
					   default_vni, true);
			return;
		}
		goto drop;
	}
	...
}

>From reading the code (this was not reproduced), the sequence would be:

- tc act_ct without commit on bridge egress attaches an unconfirmed entry.

- The bridge has no FDB entry for the router MAC and floods the packet.
  deliver_clone() uses skb_clone(), so the clones sent to two VXLAN ports
  share the same nf_conn.

- On each VXLAN device with rsc enabled, route_shortcircuit() returns true.
  The rewritten MAC has no FDB entry, so vxlan_xmit() uses the all-zeros
  entry. If its remote is 0.0.0.0, the did_rsc branch above is taken.

- The clones are received on different devices, so RPS can place them on
  different CPUs:

CPU1                               CPU2
nft_ct_expect_obj_eval()           nft_ct_expect_obj_eval()
  nf_ct_ext_add()                    nf_ct_ext_add()
    krealloc(ct->ext, ...)             krealloc(ct->ext, ...)

This needs only CAP_NET_ADMIN in a user and network namespace, the same
access the changelog describes.

The IPv4 and IPv6 path MTU reply callers have the same gap at this commit,
but "tunnels: drop the conntrack entry of the packet from PMTU replies" later
in the series fixes them. The did_rsc path is still unchanged at the end of
the series.

The changelog avoids scrubbing in vxlan_encap_bypass() "because a path MTU
reply needs its tunnel metadata". Would calling only nf_reset_ct(skb) there
cover every caller while keeping the metadata dst? Alternatively, could the
did_rsc call site scrub the packet itself?

>  		return 1;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072014.143-1-sbfmt06%40gmail.com
