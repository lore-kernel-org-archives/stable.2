Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157759;
	b=i92G7lMAWXiWMeWewSL00DGgYQPjLfO0rW6OdgfyXn00Ej3Bkzp8UlipE3yXIugbVODx
	 oz9fRKWeWw2oQL1iRK07zAX5GBImnffOXXuZgBizGzk12QLM+dPGIasNrDKX/F8AKeMZA
	 1vtnp2uGupJ/dUIaXfjIxZRnste8H7pGooYdntnCg0RgfVuFELYNx2nX6mrdKHM5EqRp1
	 2QMnbaLmU4JCv6OhgTjxgJXHzwZgHTJhDKLBCE+lsGYi07k3eCdPBUOpprmee2DSmQyVB
	 9aKbNWBQzZrGhSYcN4ps4uDLeocz+7lFcsrnyOYn9vCSvc2iyS+WaGTuitMXGDNK+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157759;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iWFQOl31uJVROynz7lTsb8PXZZ68EXtp4PEKS4EVnpA=;
	b=brxc5OLGRX0up4Qcd69KGegpT+2B19BS9B7wgpAoymnJkjSA2lONcu8GAToZaY0fz5nI
	 IPXhO59JZ6UR+S1eOhbih+0j1jAK/Ww7lfb9FmbxUnJ49RE3jwJ81afRWtFwaVYjupVU6
	 HWFrNFLDbEcIjLWlkrTkvqBNcl3Fxb63HFdtlqp4ZhyeLMNttuLSwZ+pAL+BEX8oS1D/+
	 Ag1CD/ZwHrRhZZRsfzCGDJCX1OYhUJUJEJPb8fNli90EBddOfM77sblT0icCJxVbmZ/Pk
	 kpLk7l95JeomJkiY0VAKtxN4wdx+QNO3/TQcWEBN6vr9h4jISiqrQlBCl8bInxC/Xmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXci03yz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94365606A31A;
	Fri, 25 Dec 2026 00:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXci03yz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975541F000D9;
	Fri, 25 Dec 2026 00:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157759;
	bh=iWFQOl31uJVROynz7lTsb8PXZZ68EXtp4PEKS4EVnpA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gXci03yzfWJGJVWK3OeXW5nwzQvkyBoCUBgZ+caK3ATggLJFWNRrxhUasuhQzUqdq
	 sHMjPxejZjkII9VKwQ6KFwiW4NFVsbIb2uOoGunMa39Ras2douZoHBVuU6P/uFB/NI
	 xzIH6mCAYBHnYPNe3gjQHGPE+E5SwbNr9GTCAajEnm6QTveYd4aXDQIJE53p4x79EF
	 9Vn2J7n43nGiDA0JOalcPd/BVrT0J7y77JiRMuOuq+LtqRZAiLVCddHp5gt9bnCfm5
	 ZiXZmfpZ94fMjk8Bhx8Ft+g6D/LNVHjwC2ISWHoC0IooiwnKX+NfV2onQ017xtB79I
	 F3iQke0wkNk6A==
Subject:
 Re: [PATCH net] vxlan: cap the headroom inherited from the lower device
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+f777b57e052ecd7e@bugs.sh,
 stable@vger.kernel.org
Date: Fri, 25 Dec 2026 00:15:58 +0000
Message-ID: <179815775817.179043.13943823604814365959@kernel.org>
In-Reply-To: <20261222001522.2075833-1-xmei5@asu.edu>
References: <20261222001522.2075833-1-xmei5@asu.edu>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

vxlan: cap the headroom inherited from the lower device

This patch caps the needed_headroom that vxlan_config_apply() inherits
from the lower device, using ip_tunnel_limit_headroom(). It also widens
the local accumulator to unsigned int. The aim is to stop a bridge plus
veth feedback loop from growing needed_headroom until the 16-bit skb
header offsets truncate.

> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index d11028b374721..d3e219d8104ec 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c

[ ... ]

> @@ -4061,7 +4061,7 @@ static void vxlan_config_apply(struct net_device *dev,
>  	if (flags & VXLAN_F_COLLECT_METADATA)
>  		flags |= VXLAN_F_IPV6;
>  	needed_headroom += vxlan_headroom(flags);
> -	dev->needed_headroom = needed_headroom;
> +	dev->needed_headroom = ip_tunnel_limit_headroom(needed_headroom);

[Severity: High]
Does this fully close the loop described in the commit message? The
amplifier is in the bridge and veth code, and neither puts a bound on
the value it propagates:

net/bridge/br_if.c:update_headroom() {
	list_for_each_entry(p, &br->port_list, list)
		netdev_set_rx_headroom(p->dev, new_hr);

	br->dev->needed_headroom = new_hr;
}

drivers/net/veth.c:veth_set_rx_headroom() {
    ...
	new_hr = max(priv->requested_headroom, peer_priv->requested_headroom);
	dev->needed_headroom = new_hr;
	peer->needed_headroom = new_hr;
    ...
}

Other upper devices still inherit the lower device's headroom and add a
fixed amount with no cap:

net/8021q/vlan_dev.c:vlan_dev_init() {
    ...
	dev->needed_headroom = real_dev->needed_headroom + VLAN_HLEN;
    ...
}

vlan_transfer_features() does the same thing on every NETDEV_FEAT_CHANGE
of the real device. drivers/net/macsec.c:macsec_set_head_tail_room()
does this:

	dev->needed_headroom = real_dev->needed_headroom + needed_headroom;

Using only VLANs, with no vxlan device, this sequence looks like it
works:

  1. Enslave veth A to br0.
  2. Create VLAN V1 on A (h+4) and enslave it. update_headroom() sets A
     and br0 to h+4.
  3. Create V2 on A (h+8) and enslave it. A and br0 become h+8.
  4. Delete V1. del_nbp() only recomputes when the departing port's
     headroom equals br0's (h+4 != h+8), so nothing shrinks.
  5. Recreate V1 (now h+12), enslave it, delete V2, and repeat.

Each round adds 4 to the headroom with no nesting, so MAX_NEST_DEV never
applies.

Macsec cannot be created on the enslaved A, because macsec_newlink()
returns -EBUSY when a foreign rx_handler is present. It can be created
on A's un-enslaved peer B, though, because veth mirrors the headroom
onto both peers. That gives a feeder that adds 32 per round.

Once br0, A or B reaches about 65520, LL_RESERVED_SPACE() reaches 65536.
At that point the failures listed in the commit message look reachable
again:

  - neigh_resolve_output() passes a negative skb_network_offset() to
    __skb_pull(), and eth_header() then faults.
  - packet_rcv() leaks uninitialized headroom to an AF_PACKET reader.

Creating veth, bridge and VLAN devices only needs CAP_NET_ADMIN in the
netns, which an unprivileged user namespace provides.

Would it make more sense to cap the value where it propagates, for
example in update_headroom(), veth_set_rx_headroom() or
netdev_set_rx_headroom()? Another option would be a cap in every driver
that inherits needed_headroom, not only in vxlan.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222001522.2075833-1-xmei5%40asu.edu
