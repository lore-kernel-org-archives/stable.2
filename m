Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602165;
	b=nTrX9RDILIZfOMHIUmPGiUv4gUjTHwl73YFdTRoKNcN+2HqXeL/p0YsAgBTd99PDZhPL
	 JQj9qLg7oUW7AJYH8c5LdXcGZWeXfXAGzAxDeMkxKIZYz0MdPKuxq4GS3c72Di3RCxsjY
	 rJR1jv2UFQS960sVLVPem+YhTHMNJ25weO1a48vlfinsQuscvpUTjIRLb4tr2gMeH+08t
	 AW2ijAWszveQOUEB6Gj629YzuxsGgr6kVr4GdKi/8KBaphu3h7GA49ybhsPEdGBL2IfwW
	 5n/Iex8LO6hvXHiSU3Ru6+AT7NNWQSizjND4o+dOba3pviLO8JseV0OPyzV/pTh0PCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602165;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/XaK2LdyingdG+enVGwaRGzNUzgNImteqizZMCesvnk=;
	b=Kk6hLKmX0gpXoZB3tqQPuKxFFABf2rNoYcZqpawgMHlmyyVk25SgZTmztIw0cbQlAvEv
	 jbTthlhOI48H4/dpuh398PAjBngD0EaHcUYNQyV5xCTemXN6GCjqIEt59MSLA1XgLGW/0
	 cDbHv4SXvbmn10lnL4zCWrMjrd12V6foC1QXrW8fk/VS6lLcuIwxeNuaSiEngCKJWExty
	 4gUhmstiflbVO9BANIYTPHjuVw7AGMGZ3XG1rnQ4jdmhXbOUyk+4JSLJ2pV0Qim34j4p4
	 /TvV/+5QYmeeeFt7VPVrsEV2C7tqTw+NGLXuPgyjZomej4diLSwUrkYx/fXMHGaN8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+mVbMEc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F93C606A68D;
	Wed, 30 Dec 2026 03:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+mVbMEc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA9F1F000DC;
	Wed, 30 Dec 2026 03:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798602165;
	bh=/XaK2LdyingdG+enVGwaRGzNUzgNImteqizZMCesvnk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P+mVbMEcBFiICsSmMAP/AKHvz2HYN+q9KxDL9it56wRdx5SUNqN1J9T1d0fWhx+GL
	 cD8MlqUaFyVSVBykQHZObDNg1naFqPM6eraE+RSXDbJ2RcVadYn9ocn7aZSCiQnAao
	 qly+e4gGZBTRHcY82JOF9n1rusYKIREjgkPRi0CKpV6DUyWn4fnu5u9ivIe0ipXJnY
	 kVPep6mGG/Pq6drdRm+i1afjfMSrldiwX9S3xm7yLfD88Lt57bPfxXtbTnRO1I/uqz
	 FiZYUTJvSqAufwucNusDJpll6rllhnH5FAcWbCf4WHOWfWpTheV7rxilUoh0KXNf2Z
	 vjK8wGiG3hbkA==
Subject: Re: [PATCH net] vlan: require skb->data at mac_header in
 __vlan_insert_inner_tag()
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org, co+48333d2905a05204@bugs.sh
Date: Wed, 30 Dec 2026 03:42:44 +0000
Message-ID: <179860216436.2435140.10124923097756660623@kernel.org>
In-Reply-To: <20261226114037.492521-4-bestswngs@gmail.com>
References: <20261226114037.492521-4-bestswngs@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not fix the caller that the commit message
  blames.
- [Low] The Signed-off-by trailer in the commit message has a stray full-
  width parenthesis after the email address: 'Signed-off-by: Weiming Shi…
- [Low] The kernel-doc for __vlan_insert_inner_tag() and its wrapper
  __vlan_insert_tag() in include/linux/if_vlan.h was not updated for the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but skbs with
  mac_len > ETH_HLEN still pass through the bridge whenever…
- [Medium] This problem wasn't introduced by this patch, but bonding IPv6
  neighbor solicitation probes over stacked VLANs still get the inner…

--

vlan: require skb->data at mac_header in __vlan_insert_inner_tag()

This commit makes __vlan_insert_inner_tag() return -EINVAL when mac_header is
set but skb->data does not point at it. The aim is to prevent MAC header
corruption and a 16-bit mac_header wrap that led to an out-of-bounds read in
the bridge receive path. Callers with an unset mac_header are unaffected.

> Signed-off-by: Weiming Shi <bestswngs@gmail.com>（

[Severity: Low]
This isn't a code bug, but there's a stray full-width parenthesis after the
closing angle bracket in the Signed-off-by trailer. Could it be removed?

> diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
> index c0cfb87d66825..5433c151ca132 100644
> --- a/include/linux/if_vlan.h
> +++ b/include/linux/if_vlan.h
> @@ -367,6 +367,10 @@ static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
>  	const u8 meta_len = mac_len > ETH_TLEN ? skb_metadata_len(skb) : 0;
>  	struct vlan_ethhdr *veth;
>  
> +	if (unlikely(skb_mac_header_was_set(skb) &&
> +		     skb_mac_header(skb) != skb->data))
> +		return -EINVAL;
> +

[Severity: High]
Does this check cause every well-formed frame on the reported bridge path to
be dropped, rather than tagged and bridged?

The commit message points at the VLAN protocol-mismatch branch of
__allowed_ingress(), but that caller is unchanged and still pushes a fixed
ETH_HLEN:

net/bridge/br_vlan.c:__allowed_ingress() {
    ...
	skb_push(skb, ETH_HLEN);
	skb = vlan_insert_tag_set_proto(skb, skb->vlan_proto,
					skb_vlan_tag_get(skb));
	if (unlikely(!skb))
		return false;

	skb_pull(skb, ETH_HLEN);
    ...
}

After a VLAN_FLAG_REORDER_HDR=0 receive and an act_mirred ingress redirect,
skb->data is 18 bytes past the MAC header. If the frame carries a hwaccel tag
whose protocol differs from br->vlan_proto, pushing 14 bytes leaves skb->data
at skb_mac_header(skb) + 4.

The new condition is then always true, regardless of headroom:

__allowed_ingress()
  vlan_insert_tag_set_proto()
    vlan_insert_inner_tag()
      __vlan_insert_inner_tag()    returns -EINVAL
      dev_kfree_skb_any(skb)

The out-of-bounds read and the header corruption in this branch are gone, but
the changelog only says "Return -EINVAL" and doesn't mention that this
traffic is lost.

Could __allowed_ingress() push the real MAC offset, insert at the real
mac_len and pull back by the matching amount instead? vlan_do_receive()
already does this:

net/8021q/vlan_core.c:vlan_do_receive() {
    ...
	unsigned int offset = skb->data - skb_mac_header(skb);
    ...
	skb_push(skb, offset);
	skb = *skbp = vlan_insert_inner_tag(skb, skb->vlan_proto,
					    skb->vlan_tci, skb->mac_len);
	if (!skb)
		return false;
	skb_pull(skb, offset + VLAN_HLEN);
	skb_reset_mac_len(skb);
    ...
}

[Severity: Low]
Should the kernel-doc in include/linux/if_vlan.h be updated for this new
precondition? The comments above both __vlan_insert_inner_tag() and its
wrapper __vlan_insert_tag() still say:

 * Does not change skb->protocol so this function can be used during receive.
 *
 * Returns: error if skb_cow_head fails.

Neither comment says that skb->data must point at the MAC header when
mac_header is set, or that -EINVAL is returned otherwise.

On receive, skb->data is normally past the MAC header, so a caller following
the "can be used during receive" text without first pushing back to the MAC
header would now get -EINVAL.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
bonding IPv6 neighbor solicitation probes over stacked VLANs still get the
inner tag written into the ICMPv6 message?

In drivers/net/bonding/bond_main.c, bond_ns_send() inserts the VLAN tags
before any IPv6 or Ethernet header exists:

drivers/net/bonding/bond_main.c:bond_ns_send() {
    ...
	skb = ndisc_ns_create(slave_dev, daddr, saddr, 0);
    ...
	if (bond_handle_vlan(slave, tags, skb)) {
		slave_update_last_tx(slave);
		ndisc_send_skb(skb, &mcaddr, saddr);
	}
}

At that point skb->data points at struct nd_msg. ndisc_alloc_skb() only sets
the transport header, so mac_header is unset and the new check is skipped.

For a nonzero inner VLAN ID, bond_handle_vlan() then calls:

	skb = vlan_insert_tag_set_proto(skb, tags->vlan_proto,
					tags->vlan_id);

This moves the first 12 bytes of struct nd_msg as if they were Ethernet
addresses, and writes the TPID and TCI inside the target address.

ndisc_send_skb() also still finds icmp6_hdr(skb) at the old start of the
message, which is now skb->data + 4, so the checksum is stored at the wrong
offset too.

Would these malformed probes go unanswered and lead bonding to mark the
slaves down when ns_ip6_target is reached through two stacked VLAN devices?

[Severity: High]
This isn't a bug introduced by this patch, but can skbs with
mac_len > ETH_HLEN still be forwarded by the bridge with a corrupted Ethernet
header when __allowed_ingress() doesn't need to insert a tag?

That is the case when VLAN filtering is off, when there is no hwaccel tag, or
when the hwaccel tag protocol matches the bridge. __vlan_insert_inner_tag()
is never called there, so the new check doesn't run.

With VLAN_FLAG_REORDER_HDR=0, vlan_do_receive() leaves skb->data 18 bytes past
the MAC header. If tc then redirects the skb to the ingress of a bridge port,
tcf_mirred_to_dev() in net/sched/act_mirred.c finds skb->data at the network
header and makes no adjustment:

	expects_nh = want_ingress || !m_mac_header_xmit;
	at_nh = skb->data == skb_network_header(skb);
	if (at_nh != expects_nh) {

br_handle_frame_finish() in net/bridge/br_input.c uses eth_hdr(skb), the real
header, for the locked-port check, FDB learning and destination lookup.

On transmit, a fixed ETH_HLEN is pushed:

net/bridge/br_forward.c:br_dev_queue_push_xmit() {
	skb_push(skb, ETH_HLEN);
	if (!is_skb_forwardable(skb->dev, skb))
		goto drop;
    ...
}

Doesn't this start the transmitted frame 4 bytes into the original MAC
header? With original destination D and source S, the wire addresses would be:

  destination: D[4..5] S[0..3]
  source:      S[4..5] TPID TCI

These differ from the addresses used for the FDB, locked-port and ebtables
decisions. Once this topology is configured, any sender on the VLAN could
trigger it and would control most of the emitted address bytes.

The commit message says broader mac_len normalization across act_mirred and
bridge ingress is left to separate changes. Is this path intended to be
covered by those?

>  	if (unlikely(!pskb_may_pull(skb, mac_len)))
>  		return -EINVAL;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226114037.492521-4-bestswngs%40gmail.com
