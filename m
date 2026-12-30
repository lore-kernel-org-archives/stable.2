Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660914;
	b=MwlUXq7ZMcqBwJQ/54ehXHCdc0w7aIzGwYMo6tfo6HkF9XpdfklVqrXHUZJxTtpTDch0
	 ibB3lBy55vLvIuRQebnBTLyOEeTyzHv4gtgwpD0XL+z8KvALgDBYbBAO8yYtUN5APvWB2
	 CHnjPGFfEvph1MczlKtb5fQGoliPO5K3+L7ICvtCGKjRbyiO5ZjomYG47C05y1Cb5kIsj
	 XPhDf8TgUzfPuQBWHQ2jVm4JLj0cdT9ZZvMrhyicB3Mvz33ezDJ7oaho4WoU9NoEsPuHh
	 q+P0mUX7G1gH1Zmj2NI04vQQ2llzjTewaSV7E7EG4a31Nci3RTDhGTu5aI9uRAyUcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660914;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=r1VbxQF7dmxEtzI8VzjVHRj11D5Gb/XVMrHWn2iTe4c=;
	b=yhBAYHSVjq7fKwkjoAhVF5VqjaD30/tDRSMAVEHV88aT8fhJRV5RWldV52U3Bo/T7DuU
	 TGCqKzm95UMMiZlKJr8fO0by9DgJ1rgAFH16h4mPuB/ejo2+4k8uEQ++mTuV94L0zjyzT
	 s3x8wLYXyMiiVPC08STL2GS5CZWOU2PE/04wjrPifla6lHdnpdxGDwEmk7D8aENnzHc9w
	 I3D7wi+KUCT5IZtXFKdphnCI5cgFdgmHcz1YYRDFCqtA7v8jfNbbtD4r2tpkHKCDBm/M5
	 sAaF6zHhhSpDHkyFnpPE+nrGp+/omaViBJPl7oBOrQio0igHHHUflpwvM1Adh4sOMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWJUeVXo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4170D606A31F;
	Wed, 30 Dec 2026 20:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWJUeVXo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B741F000DA;
	Wed, 30 Dec 2026 20:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660914;
	bh=r1VbxQF7dmxEtzI8VzjVHRj11D5Gb/XVMrHWn2iTe4c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dWJUeVXoZR9huh+urhowKjJoBAgsUY3XrvsUhHvvL3+OfFiEX2Rum9QEdr44Jw9wo
	 nXYsC18+Tuh5iuqFfcHbLfUhsuqZr+VmoU/bo8x4NUTAA3w7BPVauv6ChktSdHKMqJ
	 VPHAqG7Obia+4SzFBJ8G6bDDdr9rcX6iRWhkDdHYmdfKPagw2Vw//TFiK0Vj1wPKMd
	 VeKq9kDjKwJyjWlTRzQYEGbCaRg1oUeUW8+sJYE3XYZ++59GBU2RrcNzgvMDO8UWBE
	 Yr7TYG37zt9pABnxtZmgK+lm+eUdnyOxFJ8FOV00/1te6xhScnBIwNHVwZrx4VAORc
	 fqWuCKVnSs3Hw==
Subject:
 Re: [PATCH net] net: limit the headroom passed to netdev_set_rx_headroom()
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: andrew+netdev@lunn.ch, pabeni@redhat.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, idosch@nvidia.com,
 razor@blackwall.org, daniel@iogearbox.net, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 20:01:53 +0000
Message-ID: <179866091308.2435140.12760991719319077676@kernel.org>
In-Reply-To: <20261228135936.1576-1-sbfmt06@gmail.com>
References: <20261228135936.1576-1-sbfmt06@gmail.com>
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

Critical: 0 (1) · High: 2 (1) · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] The fix is incomplete through a second path that involves
  neither bridge nor veth: alternating VXLAN and xfrm interface devices.

Pre-existing issues:
- [Critical] IFLA_NETKIT_HEADROOM is declared as a plain `{ .type =
  NLA_U16 }` with no range (netkit.c:1257).
- [High] garp_pdu_init() (net/802/garp.c:226-235) and mrp_pdu_init()
  (net/802/mrp.c:314-325) evaluate LL_RESERVED_SPACE(app->dev) twice:…
- [Low] The kernel-doc for struct datapath.max_headroom
  (net/openvswitch/datapath.h:80-81) says the maximum 'will be used by…

--

net: limit the headroom passed to netdev_set_rx_headroom()

This commit clamps the value passed to ndo_set_rx_headroom() to 512 bytes.
The aim is to stop needed_headroom from growing through veth, bridge and
VXLAN stacking until the 16 bit header offsets in struct sk_buff wrap. The
limit matches the one already used for IP tunnels.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..d2626969216d0 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -2796,8 +2796,16 @@ static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
>  	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
>  }
>  
> +/* The rx headroom is only a hint that saves reallocations. veth and netkit use
> + * it as needed_headroom of their peer, and devices on top of the peer add to it.
> + * Limit it, so that it does not grow every time it is passed on, until the 16
> + * bit header offsets in struct sk_buff overflow.
> + */
> +#define NETDEV_MAX_RX_HEADROOM	512

[Severity: Critical]
This isn't a bug introduced by this patch, but can a netkit device still
reach the same overflow in one step through IFLA_NETKIT_HEADROOM?

The policy in drivers/net/netkit.c has no range:

	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },

and netkit_new_link() stores the value on both ends without a check:

	if (data[IFLA_NETKIT_HEADROOM])
		headroom = nla_get_u16(data[IFLA_NETKIT_HEADROOM]);
	...
		if (headroom)
			peer->needed_headroom = headroom;
	...
	if (headroom)
		dev->needed_headroom = headroom;

A single RTM_NEWLINK for an L2 netkit pair with a headroom of 65520 gives
LL_RESERVED_SPACE() == 65536. This needs only CAP_NET_ADMIN in a user and
network namespace.

L2 mode clears IFF_NOARP and uses the Ethernet header ops, so IP output would
take the path from the changelog:

  neigh_resolve_output()
    __skb_pull() with a negative skb_network_offset()
    eth_header()

A later capped update does not lower the value either, because
netkit_set_headroom() keeps the maximum of both ends:

	nk->headroom = headroom;
	headroom = max(nk->headroom, nk2->headroom);

The notes below the --- line mention this gap, but they are dropped when the
patch is applied, while the new comment names netkit as covered by the limit.

Could a range on IFLA_NETKIT_HEADROOM, for example with NLA_POLICY_MAX, land
together with this fix or directly after it?

> +
>  static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
>  {
> +	new_hr = min(new_hr, NETDEV_MAX_RX_HEADROOM);

[Severity: High]
Can needed_headroom still grow to about 64 KiB using only bridges and VXLAN,
without a veth device?

In net/bridge/br_if.c, update_headroom() passes the value to the ports through
this capped helper, but stores the uncapped value on the bridge itself:

	list_for_each_entry(p, &br->port_list, list)
		netdev_set_rx_headroom(p->dev, new_hr);

	br->dev->needed_headroom = new_hr;

del_nbp() recomputes the bridge headroom only on an exact match, so a port
whose headroom changed while it was enslaved leaves the old value behind:

	if (netdev_get_fwd_headroom(dev) == br->dev->needed_headroom)
		update_headroom(br, get_max_headroom(br));

vxlan_config_apply() in drivers/net/vxlan/vxlan_core.c adds the encapsulation
overhead without an upper bound, and vxlan_changelink() runs it again after
the lower device was changed:

		needed_headroom = lowerdev->hard_header_len;
		needed_headroom += lowerdev->needed_headroom;
	...
	needed_headroom += vxlan_headroom(flags);
	dev->needed_headroom = needed_headroom;

Starting with a needed_headroom of H on br0, would this sequence work?

  set the lower device of vx to br0      vx  = H + 64
  add vx to br1                          br1 = H + 64
  set the lower device of vx to a dummy  vx  = 64
  remove vx from br1                     br1 stays at H + 64
  set the lower device of vx to br1      vx  = H + 128
  add vx to br0                          br0 = H + 128
  ...

Each step has only one upper/lower link, so neither the loop check nor
MAX_NEST_DEV stops it.

Mixing IPv4 steps (+64) and IPv6 steps (+84) can reach 65508, for example with
1017 * 64 + 5 * 84. LL_RESERVED_SPACE() of the bridge is then 65536, which is
the state described in the changelog.

Would it be better to apply the bound where the overhead is accumulated, as
ip_tunnel_limit_headroom() does for IP tunnels?

[Severity: High]
Is there also a path that uses only VXLAN and xfrm interface devices, and so
never calls netdev_set_rx_headroom()?

xfrmi_dev_init() in net/xfrm/xfrm_interface_core.c copies the headroom of the
IFLA_XFRM_LINK device without a limit:

	if (phydev) {
		dev->needed_headroom = phydev->needed_headroom;

It does not create an upper/lower link to phydev, so the nesting level starts
again at each xfrm interface. vxlan_config_apply() then adds 50 bytes for IPv4
or 70 bytes for IPv6 on top of it.

The sequence would be:

  create VXLAN A
  create xfrmi X1 with link A
  create VXLAN B on top of X1
  create xfrmi X2 with link B
  delete X1, which also removes B, while X2 keeps the copied value
  create VXLAN C on top of X2
  ...

Starting from 64, 1309 IPv4 steps give 65514, and LL_RESERVED_SPACE() of the
last VXLAN device is 65536. IP traffic through that device would then take the
neigh_resolve_output() -> eth_header() path from the changelog.

This was derived from reading the source and was not reproduced at runtime.

Should vxlan_config_apply() and xfrmi_dev_init() limit needed_headroom too, or
could there be a central bound?

>  	if (dev->netdev_ops->ndo_set_rx_headroom)
>  		dev->netdev_ops->ndo_set_rx_headroom(dev, new_hr);

[Severity: High]
This is a pre-existing issue, but can a needed_headroom update made through
this callback race with garp_pdu_init() and mrp_pdu_init()?

Both functions evaluate LL_RESERVED_SPACE() twice, and each evaluation does
its own READ_ONCE() of needed_headroom. From net/802/mrp.c:mrp_pdu_init():

	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
			GFP_ATOMIC);
	...
	skb_reserve(skb, LL_RESERVED_SPACE(app->dev));
	...
	ph = __skb_put(skb, sizeof(*ph));

net/802/garp.c:garp_pdu_init() has the same pattern, with LLC_RESERVE added to
the reservation.

They run from timers in softirq context without RTNL, while needed_headroom
can be changed by veth_set_rx_headroom(), the bridge update_headroom(), a
VXLAN changelink or ip_tunnel_adj_headroom():

CPU1
mrp_pdu_init()
  alloc_skb() with the old needed_headroom

CPU2
veth_set_rx_headroom()
  raises needed_headroom

CPU1
  skb_reserve() with the new needed_headroom
  __skb_put()

If the increase is larger than the tailroom, does __skb_put() return a pointer
past skb->end, so that the GARP or MRP header is written into skb_shared_info
or past the end of the allocation? Neither skb_reserve() nor __skb_put()
checks for this.

For example, garp_pdu_init() on a veth with an MTU of 68 that is the real
device of a VLAN with GVRP has about 173 bytes of tailroom. A change from 0 to
512, which this patch still allows, raises the reservation from 16 to 528
bytes.

Would reading LL_RESERVED_SPACE() once into a local variable in both functions
fix this?

[Severity: Low]
This is a pre-existing issue and has no runtime effect, but is the kernel-doc
for max_headroom in struct datapath (net/openvswitch/datapath.h) out of date?

 * @max_headroom: The maximum headroom of all vports in this datapath; it will
 * be used by all the internal vports in this dp.

ovs_update_headroom() in net/openvswitch/datapath.c passes the value on only
through netdev_set_rx_headroom(), and internal_dev_netdev_ops in
net/openvswitch/vport-internal_dev.c has no ndo_set_rx_headroom:

static const struct net_device_ops internal_dev_netdev_ops = {
	.ndo_open = internal_dev_open,
	.ndo_stop = internal_dev_stop,
	.ndo_start_xmit = internal_dev_xmit,
	.ndo_set_mac_address = eth_mac_addr,
};

The internal vports therefore never receive it. Could the comment be updated?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228135936.1576-1-sbfmt06%40gmail.com
