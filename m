Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378966;
	b=3+VPligqRD8+hr5+sqPZnoxaC3r1y+3r7vE/j2262rMKalvpsJ9137bG7ZATr10DbYuB
	 VBI8m6/G+pPaaSIaSvpwiyk7H64cMWPTqMsgQA6pfWWVcKcYP72GuHqtixlpxLKZJ694Q
	 8xwZvoCAw7KAq2R0pe3xMypVt+YI9qeiy/y1/j9fWZWoAen0Uydw3Ga1RRuPtMMPKtyNk
	 0pjz7vUdAMppAmMxdJh/pPArp5o6qli92f0otvuqiyloRMqRCsBZf0e8XnpoAInowAsjN
	 ERUWVzmO4ll2CdQ5Yq17IUTQlMmrAuI+8lE0Eg4m+8WBoq/LQMt5HxV9JX4UuoCzrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378966;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pbaewhdFIdorzfBwl7hsvEnzhnXrrJOoWZ2zJ+BUj7w=;
	b=TbIFYCAg/JONEWSKVMXnq7jJYBw+Ww7ysalBrFgIYE8pEsi3BZKb/3soyuGribDh4yj6
	 cXlnTNiGRM96lM8qNSsoAnSp3CEplaj3BSFM1hXd/ynChe1h0UN1DSJUKObUdRmUFk/2/
	 eOVt5/wBViOXd0YCh7l4x98f85UzkVHQwEh/j6CbHmaoHZlTW4CTaEoh8khGd6UNbpCXS
	 Pw5uwDZ8QgZIQSvNw3kgIOLHpSS0YsMT/f0pYuRz5Ig47OopwNRYKD7nQfQ/TsZ5XQV2L
	 fO+NxVFUq3et8BNa9m1UfGY3yHreHa2fmeyquDXq1rZVnb6RsgO1lZD9V4bJyN7l+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U11b3I9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C1E606A31A;
	Sun, 27 Dec 2026 13:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U11b3I9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96271F000DA;
	Sun, 27 Dec 2026 13:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798378965;
	bh=pbaewhdFIdorzfBwl7hsvEnzhnXrrJOoWZ2zJ+BUj7w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U11b3I9GPSwiGBgOb2e4Q0WhLZ21aMCgl9WGFnSkMamf59ejUC7qhOR5gzDKcP26k
	 qwG8Tku5KMRIhi948MqomJoXuLKwURSO9JGFDO6v9tep6vRiUQJB0okAGNeMxR2LdD
	 E/173KFhPPxHfmH68UDJdW0twyxQxjjqArWU+/L0nhSbPhuCmWc2COnw6G23LgVg65
	 Z01CgMdEsO26t+Y/TucTWwD74YaWVYH8kbdKNb5/gnmHlgpJjHbuq4nSkrQGcwctfs
	 NJL49CMDsGGo8qh7K33RWA6yf+HaHWqtXdeRVjHwnFi/axMoeSNSYfPwkETyiDD/z2
	 +deyLEfOv8t4A==
Subject: Re: [PATCH net] net/sched: act_mirred: clear secpath on egress to
 ingress reinjection
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au, willemb@google.com,
 victor@mojatatu.com, guncraft2000@naver.com, marcelo.leitner@gmail.com,
 dcaratti@redhat.com, ipsec@lists.linux.dev, stable@vger.kernel.org
Date: Sun, 27 Dec 2026 13:42:44 +0000
Message-ID: <179837896435.179043.4871362481905336269@kernel.org>
In-Reply-To: <QDISC-FEVZ.v1.r0.20261223070124-1@mojatatu.com>
References: <QDISC-FEVZ.v1.r0.20261223070124-1@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 5 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ingress to ingress mirred path still queues an skb with an
  active secpath into the per-CPU backlog when the target device has an…
- [High] secpath_reset_release() returns true (released) when the secpath
  is inactive on the skb but its slot in the shared extension chunk…
- [High] xfrmi_scrub_packet() ignores the return value of
  secpath_reset_release().
- [High] The patch fixes one producer of secpath-carrying backlog skbs,
  but the underlying problem is that __dev_change_net_namespace() moves…
- [High] The secpath on an egress skb is not always leftover receive
  metadata.
- [Medium] The commit message describes the same-netns behaviour change
  only for a "mirrored copy", but the unconditional clear in…
- [Medium] xfrm: secpath_reset_release() causes redundant xfrm_state
  refcount bounces

--

net/sched: act_mirred: clear secpath on egress to ingress reinjection

This commit drops the XFRM secpath, along with the dst, when act_mirred
reinjects an skb from egress to ingress, so that a queued clone no longer
pins an xfrm_state from the source netns. It adds secpath_reset_release(),
which splits a shared extension chunk before deleting the secpath, and also
uses it in xfrmi_scrub_packet().

> If the target device moves to another netns while the clone is queued in
> the backlog, receive dispatch can enqueue the clone on a wildcard
> AF_PACKET socket in the new netns.

[Severity: High]
Does this window stay open for other producers of secpath-carrying backlog
skbs, with no mirred action involved?

xfrm_input() in net/xfrm/xfrm_input.c passes every tunnel-decapsulated skb
to gro_cells_receive() with the secpath attached. In
net/core/gro_cells.c:gro_cells_receive() that skb goes to the backlog if it
is cloned or if GRO is off on the device:

	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev) ||
	    unlikely(skb->sk)) {
		res = netif_rx(skb);
		goto unlock;
	}

If the receiving device is moved while such an skb is queued,
__dev_change_net_namespace() in net/core/dev.c reaches dev_net_set(dev, net)
without flushing the backlogs. The existing flush_backlog() would not match
the device either:

	if (READ_ONCE(skb->dev->reg_state) == NETREG_UNREGISTERING) {

At dispatch, __netif_receive_skb_core() then walks the ptype_all list of the
new netns, so an AF_PACKET socket there can hold the skb and its secpath.

dev_loopback_xmit() also calls netif_rx() with the secpath intact. AF_PACKET
drops PACKET_LOOPBACK, so holding that clone would need a UDP or raw socket
in the new netns, which is plausible but unproven.

This comes from reading the code, not from a reproducer.

Would it be better to discard skbs queued for the device at the netns move,
after netif_close() and synchronize_net()? That would cover these producers,
the RPS path and mirred together. The gro_cells NAPI queue would need the
same treatment.

> The clear is unconditional because the target device can move after the
> clone is queued, so a cross-namespace predicate evaluated in
> tcf_mirred_to_dev() cannot see the crossing.  A same-netns mirrored copy
> of an IPsec-decapsulated packet is therefore delivered without its
> secpath and is subject to input IPsec policy checks as a fresh receive
> packet.

[Severity: Medium]
Should this paragraph also cover egress to ingress redirect
(TCA_INGRESS_REDIR)?

The new block in net/sched/act_mirred.c:tcf_mirred_to_dev() tests only
want_ingress && !at_ingress and does not look at is_redirect. For a redirect,
the reinjected skb replaces the original packet.

If an input or forward policy on the target path has a non-optional IPsec
template, __xfrm_policy_check() now sees an empty secpath. In
net/xfrm/xfrm_policy.c:xfrm_policy_ok(), start is set to -1, the loop does
not run because sp->len is 0, and the packet is rejected.

A decapsulated packet that used to pass because of its secpath would then be
dropped, with no other copy delivered. Since this is tagged for stable, could
the message describe the redirect case and its result?

> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 47aae21ea1cb1..b5b30b30d571c 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1206,6 +1206,26 @@ secpath_reset(struct sk_buff *skb)
>  #endif
>  }
>  
> +static inline bool secpath_reset_release(struct sk_buff *skb)
> +{
> +	bool released = true;
> +
> +#ifdef CONFIG_XFRM
> +	/*
> +	 * Split a shared chunk first so deleting the secpath drops this
> +	 * skb's xfrm_state references instead of leaving them in the chunk.
> +	 * The guard keeps secpath_set() in its "reuse existing" branch, so
> +	 * it cannot start a fresh secpath.  On split allocation failure the
> +	 * active bit is still cleared and the references stay in the chunk.
> +	 */
> +	if (secpath_exists(skb) &&
> +	    (skb->active_extensions & ~(1 << SKB_EXT_SEC_PATH)))
> +		released = !!secpath_set(skb);

[Severity: Medium]
Does secpath_reset_release() need to take new xfrm_state references just
to drop them again on the next line?

secpath_set() is called while SKB_EXT_SEC_PATH is still set in
skb->active_extensions. When the chunk is shared, skb_ext_add() calls
skb_ext_maybe_cow() with that mask, and skb_ext_copy_refs() in
net/core/skbuff.c takes a reference on every state:

	if (old_active & (1 << id)) {
		unsigned int i;

		for (i = 0; i < sp->len; i++)
			xfrm_state_hold(sp->xvec[i]);
	} else {

secpath_reset() then reaches skb_ext_put_sp(), which calls
xfrm_state_put() on the same states. That is 2 * sp->len atomic
operations per packet with no net effect.

In tcf_mirred_to_dev() the egress to ingress case always works on a
fresh skb_clone(), so the chunk is always shared there and every packet
with a secpath plus another active extension pays this cost. In struct
xfrm_state, refcnt sits right next to the lock that xfrm_input() takes
per packet, so CPUs handling the same SA would contend on it further.

The helper also does not check the chunk refcount. An unshared skb in
xfrmi_scrub_packet() with another active extension goes through
secpath_set() and skb_ext_add() even though there is nothing to split,
and a plain secpath_reset() would already release the references.

This comes from reading the code, not from a benchmark.

The else branch in skb_ext_copy_refs() already handles an inactive
secpath by setting new_sp->len = 0 without touching the states. Could
this be a small helper in net/core/skbuff.c that splits only when the
chunk refcount is above 1, and passes skb_ext_maybe_cow() a mask with
SKB_EXT_SEC_PATH already cleared?

[Severity: High]
Can secpath_reset_release() return true while the extension chunk still
holds xfrm_state references?

secpath_exists() tests only the active_extensions bit. __skb_ext_del() in
net/core/skbuff.c clears that bit but keeps the slot when another extension
is active and the chunk is shared:

	if (refcount_read(&ext->refcnt) > 1)
		return;

	skb_ext_put_slot(ext, id);

One sequence that seems to lead there:

  - an IPsec packet arrives through a bridge port with br_netfilter active,
    so SKB_EXT_BRIDGE_NF and SKB_EXT_SEC_PATH share one chunk
  - a packet tap or an earlier mirror clones the decapsulated skb, so the
    chunk refcount is above 1
  - the packet is re-encapsulated, and the plain secpath_reset() in
    net/xfrm/xfrm_output.c:xfrm_output() clears only the active bit
  - at tc egress, mirred clones the skb and secpath_exists() is false

The helper then does no split, secpath_reset() does nothing, and
tcf_mirred_to_dev() queues the clone as clean. If the target device moves,
that clone can become the last holder of the source netns xfrm_state
references.

The failure path of the helper leaves the same state behind, so a later call
on that skb would also report success.

This comes from reading the code, not from a reproducer.

Should the check be whether the slot exists in the chunk, using
__skb_ext_exist() on skb->extensions while active_extensions is non-zero?
Alternatively, could the chunk be dropped or rebuilt at this boundary?

> +#endif
> +	secpath_reset(skb);
> +	return released;
> +}

[ ... ]

> diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
> index 657dbc86c31e2..d7e2de02032d8 100644
> --- a/net/sched/act_mirred.c
> +++ b/net/sched/act_mirred.c

[ ... ]

> @@ -299,8 +300,14 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
>  
>  	/* All mirred/redirected skbs should clear previous ct info */
>  	nf_reset_ct(skb_to_send);
> -	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
> +	if (want_ingress && !at_ingress) {

[Severity: High]
Is the same use-after-free still reachable by an unprivileged user through
ingress to ingress mirred?

With this condition in tcf_mirred_to_dev(), an ingress to ingress skb keeps
its secpath. It can still be queued when the target device has an RPS map:

tcf_mirred_forward()
  netif_receive_skb()
    netif_receive_skb_internal()
      enqueue_to_backlog(skb, cpu, &rflow->last_qtail)

The commit message defers this path because rps_cpus is "an init-userns
capability setup". Is that accurate? There is also a per-netns sysctl in
net/core/sysctl_net_core.c:netns_core_table[]:

	.procname	= "rps_default_mask",
	.data		= &init_net,
	.mode		= 0644,

The owner of an unprivileged user and net namespace can write it.
rx_queue_default_mask() in net/core/net-sysfs.c then applies it to the rx
queues of devices created later in that netns, without the capable() check
found in store_rps_map():

	res = netdev_rx_queue_set_rps_mask(queue, rps_default_mask);

So an unprivileged user could set rps_default_mask, create m0, attach
TCA_INGRESS_MIRROR or TCA_INGRESS_REDIR at clsact ingress, and move m0 to
another netns while the skb is queued.

If this path is fixed here, note that in the dont_clone redirect case
skb_to_send is the original skb. The new error branch would free it and then
return TC_ACT_SHOT, so the caller would free it again.

> +		/* drop dst and secpath for egress -> ingress */
>  		skb_dst_drop(skb_to_send);
> +		if (!secpath_reset_release(skb_to_send)) {

[Severity: High]
Can this strip the secpath from outbound ESP packets that have not been
encrypted yet?

On the xfrm offload path, including the software fallback with no offload
device, net/xfrm/xfrm_output.c:xfrm_output_one() only writes the ESP header:

	x->type_offload->encap(x, skb);

Encryption is left to validate_xmit_xfrm(), but the tc egress hook runs
before that:

__dev_queue_xmit()
  sch_handle_egress()        <- mirred runs here, payload is plaintext
  validate_xmit_skb()
    validate_xmit_xfrm()     <- encryption happens here

Once the secpath is gone, the reinjected skb has an ESP header and a
cleartext payload. It may be transmitted again, for example if the target
device is a bridge port, the packet is routed onward, or a tc ingress rule
redirects it to egress. In that case
net/xfrm/xfrm_device.c:validate_xmit_xfrm() finds no offload state and
returns the skb unencrypted:

	if (!xo || (xo->flags & XFRM_XMIT))
		return skb;

Before this patch, the retained secpath led to esp_xmit(), which falls back
to software encryption when x->xso.dev != skb->dev.

This comes from reading the code, not from a reproducer.

Should tcf_mirred_to_dev() separate receive secpaths from outbound ones with
pending crypto (xfrm_offload(skb) set, XFRM_XMIT not set, direction not
inbound), and drop or encrypt the latter?

> +			kfree_skb_reason(skb_to_send, SKB_DROP_REASON_NOMEM);
> +			goto err_cant_do;
> +		}
> +	}

[ ... ]

> diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
> index 52c0dc28ea749..f99613dd2210f 100644
> --- a/net/xfrm/xfrm_interface_core.c
> +++ b/net/xfrm/xfrm_interface_core.c
> @@ -304,7 +304,7 @@ static void xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
>  		return;
>  
>  	ipvs_reset(skb);
> -	secpath_reset(skb);
> +	secpath_reset_release(skb);

[Severity: High]
What happens in xfrmi_scrub_packet() when secpath_reset_release() returns
false?

If the GFP_ATOMIC allocation in net/core/skbuff.c:skb_ext_maybe_cow() fails,
the active bit is cleared but, as the new helper's comment says, "the
references stay in the chunk". tcf_mirred_to_dev() drops the skb in that
case, while here the result is ignored.

The transmit side looks like the clearest case. A decapsulated skb with
another active extension and a chunk shared with a tap is routed into an xfrm
interface whose xi->net differs from dev_net(dev). If the split fails,
xfrmi_xmit2() still continues into the other netns:

	xfrmi_scrub_packet(skb, !net_eq(xi->net, dev_net(dev)));
	skb_dst_set(skb, dst);
	skb->dev = tdev;

	err = dst_output(xi->net, skb_to_full_sk(skb), skb);

The skb then still pins xfrm_state objects of the original netns. If a socket
in the destination netns holds it past teardown of the original netns, can the
final put reach xfrm6_tunnel_destroy() on freed per-net data?

Could xfrmi_scrub_packet() return the failure so that xfrmi_xmit2() and
xfrmi_rcv_cb() can drop the packet? xfrmi_xmit2() already has the
tx_err_dst_release path, and xfrmi_rcv_cb() already returns -ENOMEM when
metadata_dst_alloc() fails. Marking the helper __must_check would also help
catch ignored results.

>  	skb_orphan(skb);
>  	skb->mark = 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-FEVZ.v1.r0.20261223070124-1%40mojatatu.com
