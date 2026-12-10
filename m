Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919468;
	b=bMtZwdoWAxJH4YB1PoXq6fP5W8AjUMwWsJxXXETO7NZHC9waDhSJBjRCuZUFJuT3MDvz
	 C2ORoy2HALTbRwCZy07coqH41l4iP5/lZPtx3gIEr6+sI5GvQ/Dj59hSbZLKbQjiSAGOA
	 pmEUT6SV1Q0uXUpReC2ClcCM6/tIZRrjYz1RzGEh2LIPgzgXEKRkut85yZRIkE2FD4v95
	 cQu8frpqVtTcv7TycFUqwHiqRdq/Lb1lLQTcT+uIHsa22tquaNTbreUHfS19yzLP6u8Hv
	 tKYhj0CpYJ1SBbSgUnsxH97GSvKPM6d0XH5RcxC6OQ2KmImw5iazQ7N6WrkTTf4nbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919468;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
	b=RH1zTQoiPlb6HrR/iwdHF1VJRnyO/jl8ZHCrLT6K/lFOHzXL8OZziko79mOMOB1M8Ouz
	 MtTy8IC20CwmX0pjk/VfrDaPuzjUSv/IcEbRiY+/0H6HPHn6hWe3ksWyiX3C/gAAAJi96
	 S43q//3aq17n8B/DcylO76/BK4Y1f/ILyrAQINSNLkWSkrf3OBG74vrzWZXw27gVT3KqO
	 F9lTc5ddnl/xgvv9WaKp7EyzslDmeyf6EY1KGnwY94ZZKxHar0CGwJkaO0aiEr62gKGSg
	 idBIMJeKT9XganPvOpON8nbM2/PUP45T+G+ac/BpkTYZldUzmhSuDaP1vFZhj2lYNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=Y8rzDa7t;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=I130oqhv;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F9E606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=Y8rzDa7t;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=I130oqhv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796919461;
 bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
 b=Y8rzDa7tRcqDnyOaqu2c64dgcNbXDg89mwpSGNOJUTon3uJl2tv49Q1mI0K2T+krg5pasazOv
 q5PEX8vyFw1ifiio+sU5vMgXniLzQJ8ndpp1RMQfId+VnmMyq5K+kz1hSTNxNp3pZQvjFHt4P1j
 Pr97uXSGv0gfOybXn2ZFo8k=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796919461; bh=on1kG8w29ep/62FZ0KTL5oEyeVWYFciO1/MF7B1ftmA=;
 b=I130oqhvjNvSPp/z4wbtf9vMKbU5z+FvIyYBF5GXFYJGm2vQuZtBsqsh7FGUGfj8TqzjI5qZf
 u39krRPpYl7mHC1PhX4lMOd+U+Ec2TSgoQaNIMuYHOidoUne6KfyXHPe33nOsgEX1KU8pt3vA5a
 P30QOA/ziSLcyhkvDE4aUQE=
CFBL-Feedback-ID: 6b1ad0a571db577736cbaae7:4d19e7deb3422223a4f1fe8c4e75cb37
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1ad0a571db577736cbaae7
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.50
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Minxi Hou via dev <ovs-dev@openvswitch.org>
Cc: netdev@vger.kernel.org,  Minxi Hou <houminxi@gmail.com>,
  aconole@redhat.com,  davem@davemloft.net,  dev@openvswitch.org,
  echaudro@redhat.com,  edumazet@kernel.org,  horms@kernel.org,
  i.maximets@ovn.org,  i.maximets@redhat.com,  jhs@mojatatu.com,
  kuba@kernel.org,  linux-kselftest@vger.kernel.org,  matttbe@kernel.org,
  netdev-bot+sashiko@kernel.org,  pabeni@redhat.com,  shuah@kernel.org,
  stable@vger.kernel.org,  willemb@google.com
Subject: Re: [ovs-dev] [PATCH net v7 1/3] net: openvswitch: read the
 datapath features once when sending an upcall
In-Reply-To: <20261127173039.ovs-features-v7-2-houminxi@gmail.com> (Minxi Hou
	via dev's message of "Fri, 27 Nov 2026 12:43:13 -0500")
References: <20261127173039.ovs-features-v7-1-houminxi@gmail.com>
	<20261127173039.ovs-features-v7-2-houminxi@gmail.com>
Date: Thu, 10 Dec 2026 11:17:39 -0500
Message-ID: <87se059kkc.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Minxi Hou via dev <ovs-dev@openvswitch.org> writes:

> queue_userspace_packet() decides from OVS_DP_F_UNALIGNED whether to copy
> the packet with skb_zerocopy(), and pad_packet() reads the same field
> again after the copy. A concurrent OVS_DP_CMD_SET can clear the bit
> between the two reads, so the copy leaves a nonlinear skb and the padding
> calls skb_put_zero() on it. skb_put() asserts that the skb is linear, so
> the kernel oopses, and a host built with panic_on_oops goes down.

panic_on_oops can also be set runtime, so maybe rephrase to something
this like:

 skb_put() asserts that the skb is linear, which can oops on certain
 system configurations such as panic_on_oops being set.

> OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
> network namespace provides, so the window is reachable without
> privileges on the host.
>
> Read the field once and pass that value to pad_packet().
>
> Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if
> linear copy was performed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
>
> v7: the comment now says which decision it guards. The code below it picks
> hlen, the number of bytes skb_zerocopy() copies into the linear part, and
> never chooses head room. Sashiko pointed that out.
>
>  net/openvswitch/datapath.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index b2a0b09fd4a5..8124b298c75f 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -439,9 +439,9 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
>  	return size;
>  }
>  
> -static void pad_packet(struct datapath *dp, struct sk_buff *skb)
> +static void pad_packet(struct sk_buff *skb, u32 features)
>  {
> -	if (!(dp->user_features & OVS_DP_F_UNALIGNED)) {
> +	if (!(features & OVS_DP_F_UNALIGNED)) {
>  		size_t plen = NLA_ALIGN(skb->len) - skb->len;
>  
>  		if (plen > 0)
> @@ -461,6 +461,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  	size_t msg_size;
>  	size_t skb_len;
>  	unsigned int hlen;
> +	u32 features;
>  	int err, dp_ifindex;
>  	u64 hash;
>  
> @@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
>  	    (err = skb_csum_hwoffload_help(skb, 0)))
>  		goto out;
>  
> +	/* A concurrent change to the features can land between the linear copy
> +	 * length (hlen) below and the padding after the copy, which would pad a
> +	 * nonlinear skb and trip SKB_LINEAR_ASSERT. Read the field once and use
> +	 * that value for both.
> +	 */

This comment seems a bit difficult to understand.  I'd rephrase this
like:

/* The zerocopy decision below and pad_packet() must see the same
 * features to avoid pad_packet() tripping the SKB_LINEAR_ASSERT.
 */

> +	features = READ_ONCE(dp->user_features);
> +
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
>  
>  	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
> -	pad_packet(dp, user_skb);
> +	pad_packet(user_skb, features);
>  
>  	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
