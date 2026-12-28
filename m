Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440792;
	b=Kxgx8oJCa3jFXlfVG9UW52IZ9iGz8q7L3UcVUOYg0tBuXyMrh33n5dp4JeVTXtGr2qx7
	 WIKOCwYsj1pP7Uvly/JS7JQciUqmSeqqIt2lI7gC3lGrpeZAyksLfICUSN7nRDXc3jaSG
	 O+HSQVnkt0HUz0Dz3SgAy6Mv3CWghbRoNnJegjby5J5Kw0YbvFwJxIbpVBCYeQOp+o2P0
	 mjqlPx2+mQ552oua0QUkLrgXWnyF0kTQkZWTU6X91tzQ5RAIijDlzXs/6tyxlGZnKE/51
	 yRrAPpraMqpD+XJFp6INZcAQMAcic98eTr9KR2LEfEy7lgDjamZvwpQaycU834UF3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440792;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OP1zU2RkNT5SCvD+5M0ZqWtQvvK1sdL5eRX6+bKvEZY=;
	b=eSzPWn2hlESdX2Hj5vh3xk7fyZN0JBPoxnjZPjtHMb9Bd+p5erA8DSnYr4sHY/sIKwUm
	 mNu32MijnmP9lZ1zXep2MkOZntoXYrqAE4l95E62YxSLgYo2XZY80cRPC+71tA9+u5qi4
	 uCL8Ae4QAsNPXMkiwXO0Cd6/VwinfXTx5OLXfIVByi7SILYGsxCi6vRMyVt35ahppR8QT
	 Tk7WdDFGlgk2LRr2bD4zdpnNFX0k3W9tyxuJnUxCTivqywCG3gJvS3rYK8PHawm9BpYlT
	 XTGTyvmZdtHvJL6a+5Qw3TYOxgUqknuJhRE3yHtA/ePa/49M/eUzpTfkxA1rRGl7DYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3In8V18;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E89606A31F;
	Mon, 28 Dec 2026 06:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3In8V18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8661F000DA;
	Mon, 28 Dec 2026 06:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440791;
	bh=OP1zU2RkNT5SCvD+5M0ZqWtQvvK1sdL5eRX6+bKvEZY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N3In8V18zZltwkEnHh+TZzpSEAYOA18UJKjjI5NHikDuVJRqyKIIyccAeZbnIL4M4
	 b/LX6GDuKhZhZGYXE5Y6LNI1s7FMjgAMzPDp0niCSAqAr9ZgWuLv1NkVtie5fUPB1v
	 0WlitRXEiAiRKgW/llvXC73ZZctMYdWGV+Qh6sIjS3BV0Mk/1kLjRD0omfxOuKkf24
	 rUnjY0wpQq8SXCauwfvj5/GofjMEOkXCtw0HhO/BR6XjSX607U5r7s6kx8JK0CTC47
	 P81bDyJD+JIoaNjEswLye6v6bzlSv8IZGTQEz+IMuvzLr6c1DKg/5NNf59YrNt7OGm
	 0+1fZ/GNVxMrg==
Subject: Re: [PATCH net v9 1/4] net: openvswitch: read the datapath features
 once when sending an upcall
From: netdev-bot+sashiko@kernel.org
To: houminxi@gmail.com
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com, jhs@mojatatu.com,
 kuba@kernel.org, linux-kselftest@vger.kernel.org, matttbe@kernel.org,
 pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org, stable@vger.kernel.org,
 tgraf@suug.ch, willemb@google.com, zoltan.kiss@citrix.com
Date: Mon, 28 Dec 2026 06:53:10 +0000
Message-ID: <179844079025.179043.8878103012046089647@kernel.org>
In-Reply-To: <20261224065246.3615325-2-houminxi@gmail.com>
References: <20261224065246.3615325-2-houminxi@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comment added in queue_userspace_packet()
  (net/openvswitch/datapath.c, lines 498-502) says "hlen is the number…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  queue_userspace_packet() in net/openvswitch/datapath.c can still be…
- [Low] This patch makes queue_userspace_packet() in
  net/openvswitch/datapath.c read dp->user_features with READ_ONCE()…

--

net: openvswitch: read the datapath features once when sending an upcall

queue_userspace_packet() read dp->user_features once to choose hlen and again
in pad_packet() to decide on padding, so a concurrent feature change could
make pad_packet() extend a nonlinear skb and hit SKB_LINEAR_ASSERT(). This
commit reads the field once with READ_ONCE() and passes that value to
pad_packet().

> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index b2a0b09fd4a56..0454311377fbd 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c

[ ... ]

> @@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  	    (err = skb_csum_hwoffload_help(skb, 0)))
>  		goto out;
>  
> +	/* Keep the hlen decision and padding test on the same feature value.
> +	 * hlen is the number of bytes skb_zerocopy() copies into user_skb's
> +	 * linear area. If the value changes before padding, pad_packet() can
> +	 * extend a nonlinear skb.
> +	 */

[Severity: Low]
This isn't a functional problem, but is the description of hlen in this
queue_userspace_packet() comment accurate for small packets?

When the payload fits in the destination tailroom, skb_zerocopy() ignores
hlen and copies all len bytes into the linear area:

net/core/skbuff.c:skb_zerocopy() {
	...
	/* dont bother with small payloads */
	if (len <= skb_tailroom(to))
		return skb_copy_bits(from, 0, skb_put(to, len), len);
	...
}

For example, with OVS_DP_F_UNALIGNED set and a head_frag skb,
skb_zerocopy_headlen() can return 0, yet a small packet is still copied in
full and user_skb stays linear.

Could the comment instead say that hlen sizes the linear area reserved in
user_skb, and that skb_zerocopy() attaches the remaining data as frags only
when the packet does not fit?

> +	features = READ_ONCE(dp->user_features);
> +

[Severity: Low]
This is a pre-existing issue, but should the other side of this lockless
access be annotated as well?

At this commit, both writers in net/openvswitch/datapath.c still use plain
stores under ovs_mutex:

ovs_dp_reset_user_features()
	dp->user_features = 0;

ovs_dp_change()
	dp->user_features = user_features;

The packet path readers in ovs_dp_process_packet() and in output_userspace()
in net/openvswitch/actions.c are also still plain loads.

If an OVS_DP_CMD_SET, or an old-version OVS_DP_CMD_NEW, runs while a packet
is being processed under RCU only, can KCSAN report these accesses as a data
race?

This appears to be resolved later in the series. The commit "net:
openvswitch: do not record user features when the change fails" moves both
writers to WRITE_ONCE(), and "net: openvswitch: annotate lockless user
feature readers" converts the remaining lockless readers to READ_ONCE().

>  	/* Older versions of OVS user space enforce alignment of the last
>  	 * Netlink attribute to NLA_ALIGNTO which would require extensive
>  	 * padding logic. Only perform zerocopy if padding is not required.
>  	 */
> -	if (dp->user_features & OVS_DP_F_UNALIGNED)
> +	if (features & OVS_DP_F_UNALIGNED)
>  		hlen = min(skb_zerocopy_headlen(skb), cutlen);
>  	else
>  		hlen = skb_len;
> @@ -598,7 +606,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  		goto out;

[Severity: Critical]
This isn't a bug introduced by this patch, but can the skb_zerocopy() call
just above this point in queue_userspace_packet() still reach
skb_over_panic(), without any race on user_features?

upcall_msg_size() reserves only OVS_CB(skb)->acts_origlen bytes for
OVS_PACKET_ATTR_ACTIONS, which is the length of the actions as supplied by
user space. ovs_nla_put_actions() can write more than that, because the zone
is always emitted when CONFIG_NF_CONNTRACK_ZONES is enabled, even if the
original ct action had none:

net/openvswitch/conntrack.c:ovs_ct_action_to_attr() {
	...
	if (IS_ENABLED(CONFIG_NF_CONNTRACK_ZONES) &&
	    nla_put_u16(skb, OVS_CT_ATTR_ZONE, ct_info->zone.id))
		return -EMSGSIZE;
	...
}

Each empty 4-byte OVS_ACTION_ATTR_CT is therefore dumped as 12 bytes.

If an action list has a userspace action with OVS_USERSPACE_ATTR_ACTIONS
followed by enough empty ct actions, the dump can use up the tailroom meant
for the packet data. The dump itself still succeeds, since it is bounded only
by the total tailroom, and the later nla_reserve() only checks room for a
zero-length attribute:

queue_userspace_packet()
  upcall_msg_size(upcall_info, hlen, OVS_CB(skb)->acts_origlen)
  ovs_nla_put_actions()
    ovs_ct_action_to_attr()        <- 8 extra bytes per empty ct action
  nla_reserve(user_skb, OVS_PACKET_ATTR_PACKET, 0)
  skb_zerocopy(user_skb, skb, skb_len, hlen)
    skb_put(to, hlen)              <- hlen larger than the tailroom
      skb_over_panic()

As a rough estimate, a 1400-byte packet with about 290 empty ct actions looks
sufficient, though the exact numbers depend on the config. This comes from
code inspection and has not been reproduced.

The actions can be supplied through OVS_PACKET_CMD_EXECUTE or
OVS_FLOW_CMD_NEW, which need CAP_NET_ADMIN only in the user namespace that
owns the network namespace. That is the same privilege level the commit
message describes.

Would it make sense to size the reservation from the real dump size, to emit
the zone only when it was supplied, or to check skb_tailroom(user_skb)
against hlen before calling skb_zerocopy()?

>  
>  	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
> -	pad_packet(dp, user_skb);
> +	pad_packet(user_skb, features);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224065246.3615325-1-houminxi%40gmail.com
