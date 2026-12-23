Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008274;
	b=T3ni/GWXr85G7r9yE4QeJvShz3YvR09vjhCyo0BcM6Rvc4gEXJOmhn8Rrwu8wLzIlBXB
	 eVeTu4AEhVlm80RkaRysO6s4qvbVfau/QcdkM268sUdSOYbs6AjfSb/NxogED6TQJclOy
	 WuZ/0K5NZ4xrFTMkbmi3sBV9KwNxrhzpxsaBRe6k4kKS+V88ehrsV75ozwzMWPm4lrKmc
	 UJ6VKOU2K6NzSYiv2wTPkvnnSn8eMyeSk29uxxh1KUKf08CPONadGu0Uxu/sGObHpoGWr
	 Izb8aG2IS92ShC+KmZX3DT2uWUSg9wCMcTUSM+THPx4R1AXP05DyhH3QkDUZaxRLcaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008274;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xjolLaavZ1n/jvP5ieRZ6hweZVhq+L/razk/uh0ICVQ=;
	b=0g7ykIOA3kbaU9HnOHNRskVvkGsQ2+3WjgyySMWQjHd+5MMIgUuxiwyWl4zxP4lF0/ri
	 2L0Xl6ZOjruC8ZVGtDXznF7ou2uQWBBwUt0GPErsX4AxwWghmRZzZBQzeSnEMnDOXKziz
	 /AweSEIL/jej8uSd6FvCvJB5kXNbJCOWjAjo/y9HfnSk1SLHstdSocoLom40mDyK6ElRR
	 Rq0mnlXiceG+xAqYN0R9+3xi3VBk2mXaL2VN5lOlNVLrsUFGI0oygsypC5Iu/1Z+xVXuK
	 Bn/oyXqnnLLMxDnS61qU/5DicLW2HPvaeTB/coGvg5AV8NnR9Izq4F4DXSXjoLrSC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZ0UqM7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D59606A31A;
	Wed, 23 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZ0UqM7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEC81F000D9;
	Wed, 23 Dec 2026 06:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008274;
	bh=xjolLaavZ1n/jvP5ieRZ6hweZVhq+L/razk/uh0ICVQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZZ0UqM7geZhV20NnORioAji5pJd63f2yxd4bxmm8g7sNyKy2ALRkmiXswGj59PMG6
	 rCuMEEWlg/WXecKDWbMX3OIbXkyDdtf52IvohTV5zYLzG7izZs7juCRAAIt6tTTF3J
	 ffnuPLDNVGj8sS90TFjf74ye+QowBGtCxiHT+g8D2+aJmeNVxuw4FIm3fn3yIlZs7/
	 UD4Zikzf9KtIf+h4Wtbl8SCclxvHlJu5ez2DO+hx5RDI8OquVsUdswS6lsWG22muGU
	 NpodRZFIlK4Vbtcy/FLZ4xf4yDSiasDk7gpUPeTr7ttQUvj3uIr4NQWoPqj6CaNXry
	 4PRprk8ip2Bjw==
Subject: Re: [PATCH net] net: openvswitch: use
 skb_set_transport_header_careful() in check_iphdr()
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 dev@openvswitch.org, linux-kernel@vger.kernel.org,
 co+8aaecb7730dc51f3@bugs.sh, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 06:44:33 +0000
Message-ID: <179800827303.179043.11543833525860653936@kernel.org>
In-Reply-To: <20261218064338.469489-1-xmei5@asu.edu>
References: <20261218064338.469489-1-xmei5@asu.edu>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The fix is incomplete.
- [Low] Error handling now differs between IPv4 and IPv6.

--

net: openvswitch: use skb_set_transport_header_careful() in check_iphdr()

This changes the IPv4 transport header store in check_iphdr() to use
skb_set_transport_header_careful(). On overflow it returns -EPROTO,
which mirrors the earlier parse_ipv6hdr() conversion. The aim is to stop a
truncated 16-bit transport_header from pointing back into skb headroom
after a POP_NSH plus RECIRC chain pushes skb->data - skb->head past
U16_MAX.

> diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
> index 5fbeb0cca9dce..46c26a693b958 100644
> --- a/net/openvswitch/flow.c
> +++ b/net/openvswitch/flow.c
> @@ -201,7 +201,9 @@ static int check_iphdr(struct sk_buff *skb)
>  		     skb->len < nh_ofs + ip_len))
>  		return -EINVAL;
>  
> -	skb_set_transport_header(skb, nh_ofs + ip_len);
> +	if (unlikely(!skb_set_transport_header_careful(skb, nh_ofs + ip_len)))
> +		return -EPROTO;

[Severity: Critical]
Is this enough to close the problem described in the commit message?

The same trigger (a POP_NSH chain plus RECIRC that pushes skb->data -
skb->head past U16_MAX) also reaches the mac_header and network_header
stores in key_extract(). Those still use the non-careful setters:

net/openvswitch/flow.c:key_extract() {
    ...
	skb_reset_mac_header(skb);
    ...
	if (ovs_key_mac_proto(key) == MAC_PROTO_NONE) {
		...
		skb_reset_network_header(skb);
		key->eth.type = skb->protocol;
	} else {
		...
		eth = eth_hdr(skb);
		ether_addr_copy(key->eth.src, eth->h_source);
		ether_addr_copy(key->eth.dst, eth->h_dest);
		...
		skb_reset_network_header(skb);
		__skb_push(skb, skb->data - skb_mac_header(skb));
	}
    ...
}

Both fields are u16 offsets from skb->head. The only truncation check in
skb_reset_mac_header() and skb_reset_network_header() is
DEBUG_NET_WARN_ON_ONCE(), which does nothing in production builds.

Suppose the NSH pops move data - head (call it D) to D >= 65536. With
MAC_PROTO_ETHERNET, mac_header becomes m = D - 65536, and eth_hdr() reads
key->eth.src/dst from uninitialised headroom.

The __skb_push() then pushes about 65550 bytes. That moves skb->data back
to head + m and grows skb->len by about 64KiB. skb_network_offset() now
returns 14, so check_iphdr() and the new careful setter both pass. The
IPv4 and L4 key fields are then parsed from the NET_SKB_PAD headroom when
m <= 30.

Wouldn't that leak the same uninitialised heap through the upcall key and
the packet payload?

With MAC_PROTO_NONE and next-proto IPv4, mac_header and network_header
both become D - 65536, so skb_network_offset() returns -65536.
check_iphdr() then sees nh_ofs = 0xFFFF0000 and check_header() returns
-EINVAL. key_extract_l3l4() maps that to success:

			if (error == -EINVAL) {
				skb->transport_header = skb->network_header;
				error = 0;
			}

A recirculated flow with a ct() action then reaches this in
ovs_ct_execute():

	nh_ofs = skb_network_offset(skb);
	skb_pull_rcsum(skb, nh_ofs);

nh_ofs = -65536 is treated as the unsigned length 0xFFFF0000, so
BUG_ON(len > skb->len) in skb_pull_rcsum() fires.

OVS_PACKET_CMD_EXECUTE and OVS_FLOW_CMD_NEW are both GENL_UNS_ADMIN_PERM.
Can an unprivileged user in its own user and network namespace trigger
this panic?

nsh_pop() in net/nsh/nsh.c also advances skb->data and calls
skb_reset_mac_header() and skb_reset_network_header() without bounding
data - head.

Would it be better to bound data - head (plus header lengths) once? That
could be done at key_extract() entry or in nsh_pop()/pop_nsh().
Alternatively, careful variants could be used for the mac and network
header stores too.

[Severity: Low]
The commit message says this returns -EPROTO "as parse_ipv6hdr() does".
Do the IPv4 and IPv6 branches of key_extract_l3l4() handle -EPROTO the
same way?

The IPv6 branch treats it as a soft failure:

			case -EPROTO:
				skb->transport_header = skb->network_header;
				error = 0;
				break;

The IPv4 branch only maps -EINVAL:

		error = check_iphdr(skb);
		if (unlikely(error)) {
			memset(&key->ip, 0, sizeof(key->ip));
			memset(&key->ipv4, 0, sizeof(key->ipv4));
			if (error == -EINVAL) {
				skb->transport_header = skb->network_header;
				error = 0;
			}
			return error;
		}

So the new -EPROTO is passed up as a hard error through key_extract()
and ovs_flow_key_update(). execute_recirc() then drops the packet with
OVS_DROP_ACTION_ERROR, while the equivalent IPv6 packet continues with
an L3-only key. transport_header is also left as it was on this path.

ovs_ct_handle_fragments() ignores the return value of
ovs_flow_key_update_l3l4(). If it ever saw -EPROTO, the skb would continue
with a transport_header that is neither just past the IP header nor equal
to network_header.

It's not clear this caller can actually get -EPROTO. The reassembled skb
inherits the layout of a head fragment that already passed check_iphdr().

Should the IPv4 branch handle -EPROTO the way the IPv6 branch does? If the
difference is intentional, could the commit message say so?

> +
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218064338.469489-1-xmei5%40asu.edu
