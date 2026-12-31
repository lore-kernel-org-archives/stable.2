Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744976;
	b=3RCipTGs7du0TehnkUoE0//LeiovLdAKRPUfVvf98hq7Gtz8Y7wzDkH8k8wqQANeR++z
	 KBclj8rW2u9f9GD1TV36JxWdePVsLk5WmF2+KEbfsixAOr6OMzyrDAF//TlhG+opXjX2H
	 uZC5drnge4MSahUi0Axd2sblioUBsJ7ZhDTpR4YVMArfbLhhrV8360v3KuDFsvGDmfI9u
	 6T71vfsvE3G99Z8Nk70i+e/JrZ2CSFWbpK8iIhfAk+S2DE3/72y0UsTs+2vEgxrXl5jWg
	 o/cwYCBt0DbmltwXBn1HCLl9ZEi+ZQcsib7m/qbUQM2tI2eg8y46GCZDJTxlVG3QNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744976;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=076hmuVbXytQkt+5WoFDpmd2tVHJDnErevWmuJVLlZw=;
	b=ZWto17LJsiiBbqkCGdjK6mugn3LzCzeK9PHM2KGZilS9NavdrQ8Ljey271OuWepllFnx
	 flIx3ovGDKObGpsLzZvhSP4zYqe0rJu9REqBmdF5+rHRmXhAbZTV9ZyeIY9A0e6WAw0vL
	 IY6486OESotiS3OF7Wmb4apqiyjsQCe5RepftQwOvoe3CwkddmstBhVxAIF++Vg/ITyHi
	 Xu1pMZ1ax/OOcEf5Q8nT0b5qWlF6NJeMak9KWiESLw6ngDtDE9eR0lGjkmx7ZNMrSNt2A
	 /Cb9p7P5MOpqGOwZVyi+JzKm4cj6WtcujE6IN6aWO7eDxBioQ6wq/CI574vHbsdavzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyAWT1SB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A2606A687;
	Thu, 31 Dec 2026 19:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyAWT1SB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0153A1F000E0;
	Thu, 31 Dec 2026 19:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744975;
	bh=076hmuVbXytQkt+5WoFDpmd2tVHJDnErevWmuJVLlZw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WyAWT1SBsUF5fq0E8Tq2g0m63aNtfCWHuSbRkrZWX2MHkrw7cF2wemMYwK0YsHi1d
	 quLJADbVtapdx0qvynEIAl4uby8w51Ms4N8O/I0S26+f6GGtln0q8K2jNfPYSFczbk
	 dpmeDFxHVU5KcmSUiMuCwTP6I0gJmhHDZtKOOM6rN2iyYWumu1LV7npvt1PIkXFw3x
	 N8S8XYuRWiGdVnYYFpaqVSIE7uVN4JJl/fu22o9XpIXGanF5VePPVziKPLj3L6r+wv
	 RV9KWR4hzL/nZYffNBSbARpEyv0LCCOXZn2RoiQSVKRSljeSgVstEZK5LL3bgJvdco
	 HwNUtAI82KC+A==
Subject: Re: [PATCH net 3/3] loopback: drop unconfirmed conntrack entries
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: edumazet@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Thu, 31 Dec 2026 19:22:54 +0000
Message-ID: <179874497453.2435140.9553773349385762125@kernel.org>
In-Reply-To: <20261229072014.143-4-sbfmt06@gmail.com>
References: <20261229072014.143-4-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the ct->ext double free from the
  changelog stays reachable through a VRF device.
- [High] The fix also misses the VXLAN route-short-circuit (RSC) path,
  another place where a transmitted skb is put back into the receive…
- [High] Regression: the check 'ct && !nf_ct_is_confirmed(ct)' in
  loopback_drop_unconfirmed_ct() also strips the conntrack entry from…
- [Low] Undisclosed behaviour change: loopback_drop_unconfirmed_ct()
  drops the entry from every packet on lo that carries an unconfirmed…
- [Low] loopback: inaccurate Fixes tag and commit claim about unconfirmed
  ct

--

loopback: drop unconfirmed conntrack entries

This commit makes loopback_xmit() drop unconfirmed conntrack entries before
the skb is queued to the receive path. It addresses a double free of ct->ext
in nf_ct_ext_add(), seen when a qdisc duplicates or splits a packet whose
unconfirmed entry was attached by act_ct and the results are received on
different CPUs.

> diff --git a/drivers/net/loopback.c b/drivers/net/loopback.c
> index 1e6d1b7d71ba0..5fcbc2f0fcce7 100644
> --- a/drivers/net/loopback.c
> +++ b/drivers/net/loopback.c

[ ... ]

> @@ -64,6 +65,20 @@
>  struct net_device *blackhole_netdev;
>  EXPORT_SYMBOL(blackhole_netdev);
>  
> +/* Copies and segments of a packet share its conntrack entry.  That is only
> + * safe once the entry is confirmed: they can be received on several CPUs.
> + */
> +static void loopback_drop_unconfirmed_ct(struct sk_buff *skb)
> +{
> +#if IS_ENABLED(CONFIG_NF_CONNTRACK)
> +	enum ip_conntrack_info ctinfo;
> +	const struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
> +
> +	if (ct && !nf_ct_is_confirmed(ct))
> +		nf_reset_ct(skb);

[Severity: Low]
This isn't a runtime bug, but are the changelog's description of the
trigger and the Fixes: tag accurate? The changelog says:

    It is unconfirmed if tc act_ct attached it on egress.

and:

    Packets that the host sends to itself keep their entry, because it is
    confirmed in the POSTROUTING hook.

Locally generated replies to an OUTPUT reject don't seem to fit either
statement. nf_send_reset() and icmp_glue_bits() call nf_ct_attach(), and
nf_conntrack_attach() puts the rejected packet's unconfirmed entry on
the reply as IP_CT_RELATED_REPLY. In POSTROUTING,
__nf_conntrack_confirm() returns NF_ACCEPT for anything that isn't
IP_CT_DIR_ORIGINAL, so the reply reaches loopback_xmit() with its entry
still unconfirmed, and this patch drops it. act_ct isn't involved.

The double free also looks reachable that way before this patch. If
netem on lo duplicates such a reply and the copies are received on
different CPUs, both can get to nft_ct_expect_obj_eval() or
nft_ct_helper_obj_eval() with the same entry. Neither function skips
IP_CT_RELATED_REPLY, so both CPUs could end up in the unlocked
krealloc() of ct->ext in nf_ct_ext_add().

If so, Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct") names one
way to trigger the problem rather than the commit that introduced it,
and it suggests that kernels or configs without act_ct are not affected.

Which commit should the tag point to? nf_conntrack_attach() goes back to
9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem."), and
nf_ct_ext_add() to ecfab2c9fe55 ("[NETFILTER]: nf_conntrack: introduce
extension infrastructure").

Could the changelog also describe the reject reply case, both as a
trigger without act_ct and as host-to-self traffic that loses its entry
with this change?

[Severity: High]
Does this check in loopback_drop_unconfirmed_ct() also strip the entry from
locally generated reject replies?

When an OUTPUT rule rejects the first packet of a flow, that packet's entry
is never confirmed or hashed. nf_send_reset() and icmp_glue_bits() call
nf_ct_attach(), which puts the same entry on the RST or ICMP error:

net/netfilter/nf_conntrack_core.c:nf_conntrack_attach() {
	...
	if (CTINFO2DIR(ctinfo) == IP_CT_DIR_ORIGINAL)
		ctinfo = IP_CT_RELATED_REPLY;
	...
}

In POSTROUTING such a reply is accepted without being confirmed:

net/netfilter/nf_conntrack_core.c:__nf_conntrack_confirm() {
	...
	if (CTINFO2DIR(ctinfo) != IP_CT_DIR_ORIGINAL)
		return NF_ACCEPT;
	...
}

So the reply reaches loopback_xmit() with an unconfirmed entry, which seems
to differ from this part of the changelog:

    Packets that the host sends to itself keep their entry, because it is
    confirmed in the POSTROUTING hook.

Before this patch, INPUT saw these replies as RELATED.

With the entry removed, nf_conntrack_inet_error() can't find the inner tuple
of an ICMP error because the entry was never hashed, and a lone RST doesn't
create a new entry in tcp_new(). nft_ct_get_eval() then reports INVALID.

If a ruleset accepts "ct state established,related" and drops invalid packets
before any general accept for lo, would a local TCP connect() that is
rejected in OUTPUT now retry its SYNs until it times out, instead of failing
right away? Neither act_ct nor netem is needed for this.

Could the drop skip reply-direction packets, for example with
CTINFO2DIR(ctinfo), or be limited to entries attached by act_ct?

[Severity: Low]
Should the changelog mention that uncommitted act_ct state no longer crosses
lo? The condition has no test for sharing, so a single packet that was never
duplicated or split loses its entry too.

For setups that run act_ct without commit on lo egress and use the result on
lo ingress:

- flower matches on ct_state, ct_zone, ct_mark or ct_label no longer see the
  entry, because skb_flow_dissect_ct() returns early when there is no ct and
  post_ct is not set

- receive-side netfilter does a fresh lookup in its own configured zone
  instead of keeping the act_ct entry

The changelog says that packets the host sends to itself keep their entry.
Does that hold when act_ct on lo egress uses a different zone?

net/sched/act_ct.c:tcf_ct_skb_nfct_cached() {
	...
	if (nf_ct_zone(ct)->id != p->zone)
		goto drop_ct;
	...
}

Here the entry confirmed in POSTROUTING is discarded, and tcf_ct_act() only
confirms its replacement when commit is set. The replacement is then dropped
by this patch.

If that state is meant to be preserved, could the drop be limited to shared
entries?

> +#endif
> +}
> +
>  /* The higher levels take care of making this non-reentrant (it's
>   * called with bh's disabled).
>   */
> @@ -85,6 +100,8 @@ static netdev_tx_t loopback_xmit(struct sk_buff *skb,
>  	 */
>  	skb_dst_force(skb);
>  
> +	loopback_drop_unconfirmed_ct(skb);
> +

[Severity: High]
The changelog says loopback_xmit() is "the one place that all of these
packets go through". Can the same double free of ct->ext still be reached
through a VRF device?

vrf_local_xmit() also puts transmitted packets back into the receive path,
and it leaves skb->_nfct in place:

drivers/net/vrf.c:vrf_local_xmit() {
	...
	skb_orphan(skb);

	skb_dst_set(skb, dst);
	...
	skb->protocol = eth_type_trans(skb, dev);

	if (likely(__netif_rx(skb) == NET_RX_SUCCESS))
	...
}

vrf_nf_reset_ct() isn't called on this path, and it only clears the
IP_CT_UNTRACKED marker.

The setup would be a VRF device with a local address, act_ct without commit
on its clsact egress, and a netem root qdisc that duplicates packets (or a
qdisc that splits GSO packets). For locally destined packets, the path after
the qdisc is:

vrf_xmit()
  vrf_process_v4_outbound() or vrf_process_v6_outbound()
    vrf_local_xmit()
      __netif_rx()

If the copies are dequeued on different CPUs, both can run PREROUTING with
the same unconfirmed entry. nf_conntrack_in() keeps an entry that is already
attached, so nft_ct_expect_obj_eval() can get to the unlocked krealloc() in
nf_ct_ext_add() on both CPUs.

POSTROUTING doesn't confirm the entry here either, because nf_confirm()
returns early when in_vrf_postrouting() is true.

This was traced in the code, not reproduced.

Does vrf_local_xmit() need the same drop, or could the fix sit where the
sharing is created or where the extension area is modified, so that it covers
every egress-to-ingress path?

[Severity: High]
Is the VXLAN route short-circuit path another one that bypasses this drop?
When the FDB remote is the any address and did_rsc is set, vxlan_xmit_one()
does:

drivers/net/vxlan/vxlan_core.c:vxlan_xmit_one() {
	...
	if (did_rsc) {
		/* short-circuited back to local bridge */
		vxlan_encap_bypass(skb, vxlan, vxlan, cfg,
				   default_vni, true);
		return;
	}
	...
}

vxlan_encap_bypass() then calls __netif_rx() with skb->_nfct intact.

The caller in encap_bypass_if_local() runs skb_scrub_packet() first, which
includes nf_reset_ct(). The did_rsc branch has no such step.

The conditions would be:

- a VXLAN device with RSC enabled and a router-flagged FDB entry
- a neighbour entry whose MAC differs from the packet's destination MAC
- an FDB entry with an any remote for the rewritten MAC
- act_ct without commit on egress, and a netem root qdisc that duplicates

Copies dequeued on different CPUs would then share one unconfirmed entry in
PREROUTING, and could race in nf_ct_ext_add() as described in the changelog.
This was also traced in the code, not reproduced.

Should the did_rsc branch scrub the skb, or at least drop the conntrack
entry, before calling vxlan_encap_bypass()?

>  	reason = eth_type_trans_careful(skb, dev);
>  	if (unlikely(reason)) {
>  		dev_core_stats_tx_dropped_inc(dev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072014.143-1-sbfmt06%40gmail.com
