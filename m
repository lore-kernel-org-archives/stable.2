Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419419;
	b=HUI3P+O1TJx45rrDrlxT791mlp6/UX79ewY8i54QxPHKfRYikpxxG9bqt2O2h/CW3ZOf
	 p/sO7nBg9GqZBNNvr0Qg4shYp4MdwyPFxh/DrtH+GHhJHrx5aJjhBrBTt2m/lQ1iBSOxN
	 jZGx+vmPptaB5DNXi1J3s/0DGhdrxJ1EeUd1H16PGzJzir9CABC8ubDRBiubFU+XePe3o
	 SCR6Q+O2OZSP0Hu3Faz/WvEgkx4Rgjj4zlt/+OA2HcoLi78KG/Ba4Qc5UqLDnJL474HOS
	 NFLZWkK0wHMKD+4EpfikZjSEwRt5nOS6WDBwLaxo7F2+e0DiJO78vbk+guj5sWb8Mog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419419;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HXRAMpwAo/AEbk6g+2lwkhel5D4grD3zfZ/kYcj1Kyw=;
	b=tD7fO1fzPVgSWVIThtF9Blc5q5RIshofqwaF0vCxHUEjgiY5wObi28i2NGPYIbyJlCmI
	 op0MhVQ8ibgH8GH2ExPv4oAjYWdxH+unRQ71RCFEnY68HQ9oMeleqjjK63WQze3EWSyI1
	 i3nvGjRa+iaQzQ3GI+qwnUudAwtWTsFICzoM+wWROq6FwBIjXWZuImTTRwIMTOhqo+T2U
	 KbCm1V4W6LkIu8p1VqP5N0wi0BsWM0e1vXf0bgYZfTui2mEZgWESN7s7e4XIGnSKaSki3
	 Hu9L5VFQPJ76bmtP9mNfiw1iVkEiqWx0SNtGA4C9UfUECBp8GSyQxO2TzDot2C7HfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXMCslZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75695606A31F;
	Mon, 28 Dec 2026 00:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXMCslZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA541F000D9;
	Mon, 28 Dec 2026 00:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798419419;
	bh=HXRAMpwAo/AEbk6g+2lwkhel5D4grD3zfZ/kYcj1Kyw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hXMCslZdn0UYEYzfIO7m94BXtfGo+2TsCDZGgGBRHOd+bFZbUmqRak7U+b/7mxN6Z
	 u8ECnXOyJ7vASfAQir/OvJwE64rH1qnwmwuOUS/ghdc4MauD2n+d3iaTFpKLG5X+Nm
	 IDH9kKQMWdKXpxEDeJwhCCILBWZIHVHqGF3aCCnal2/4B73BmY8R/MpvUlGFAOA1sD
	 H1W88+iFKLcgz/ltIN+G80wMPIEks7hcAaZgI3vwyyq5aWIms6tE0OUk868RqWPmoC
	 +JMNjAXnRsAcD9s6kYt08b7SxY6O096RdNrnxGKZmY5nx+NLUm1K86maiGwEjUSjjF
	 MuuGoDOoc3UNQ==
Subject:
 Re: [PATCH net] net: do not parse a link layer header that is not in the skb
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch,
 horms@kernel.org, netdev@vger.kernel.org, co+13e83f91cbf498cb@bugs.sh,
 stable@vger.kernel.org
Date: Mon, 28 Dec 2026 00:56:58 +0000
Message-ID: <179841941804.179043.10780793240561255853@kernel.org>
In-Reply-To: <20261224003554.3267917-1-xmei5@asu.edu>
References: <20261224003554.3267917-1-xmei5@asu.edu>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 3 (1) · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in dev_parse_header()
  (include/linux/netdevice.h:3589) uses dev->hard_header_len as the…
- [High] The leak this patch claims to close stays reachable on devices
  that parse with eth_header_parse() but have hard_header_len == 0.
- [High] The new check in dev_parse_header()
  (include/linux/netdevice.h:3586-3592) reads dev->hard_header_len and…
- [Medium] The new check in dev_parse_header()
  (include/linux/netdevice.h:3589) does not handle an unset or inverted…
- [Medium] net: dev_parse_header() breaks raw TX taps with zero
  skb_mac_header_len
- [Low] The new comparison in dev_parse_header()
  (include/linux/netdevice.h:3589) reads dev->hard_header_len with a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  __build_packet_message() in net/netfilter/nfnetlink_log.c (lines…
- [Medium] This problem wasn't introduced by this patch, but act_mirred
  still hands Ethernet devices frames that have no link-layer header.

--

net: do not parse a link layer header that is not in the skb

This commit makes dev_parse_header() return 0 when the MAC header in the skb
is shorter than dev->hard_header_len. It is meant to stop eth_header_parse()
from reading past a short frame after act_mirred has pulled the MAC header,
which exposed slab bytes to userspace through sockaddr_ll.sll_addr.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..4c4e36d86d0fa 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3585,6 +3585,10 @@ static inline int dev_parse_header(const struct sk_buff *skb,
>  
>  	if (!dev->header_ops || !dev->header_ops->parse)
>  		return 0;
> +
> +	if (skb_mac_header_len(skb) < dev->hard_header_len)
> +		return 0;

[Severity: Medium]
Does this check in dev_parse_header() also drop the address for valid raw
frames seen by a TX tap? skb_mac_header_len() is network_header -
mac_header, so it only says how long the link layer header is when the
sender placed network_header after it. Some raw TX paths leave both at
skb->data even though the full header is present in the linear area.

One case is net/ieee802154/socket.c:raw_sendmsg():

	skb_reset_mac_header(skb);
	skb_reset_network_header(skb);

	err = memcpy_from_msg(skb_put(skb, size), msg, size);

The user supplies the complete 802.15.4 frame, but the span is 0:

raw_sendmsg()
  dev_queue_xmit()
    dev_queue_xmit_nit()
      skb_reset_mac_header(skb2)     <- mac_header == network_header
      packet_rcv()
        dev_parse_header()           <- 0 < 2, returns 0

mac802154 sets hard_header_len to IEEE802154_MIN_HEADER_LEN - 1, so
mac802154_header_parse() is no longer reached for any frame sent this
way. That parser goes through ieee802154_hdr_peek_addrs(), which already
checks its reads against the skb tail.

The other case is net/packet/af_packet.c:packet_snd() for SOCK_RAW:

	if (len < reserve + sizeof(struct ipv6hdr) &&
	    dev->min_header_len != hard_header_len)
		skb_reset_network_header(skb);

Short raw frames on devices where the two lengths differ, such as ipgre,
mac802154 and firewire, then also reach the tap with a zero span.
dev_queue_xmit_nit() only corrects network_header when it is outside the
data, so it stays equal to mac_header.

In both cases packet_rcv() and tpacket_rcv() would now report
sll_halen = 0 for outgoing frames whose address was parsed correctly
before this patch. This isn't a memory safety problem, but it is a
user-visible regression for packet captures, and the patch is tagged for
stable.

The zero span here looks the same as the one left by act_mirred, so
skb_mac_header_len() can't tell the two apart. Would it be better to
compare what each ->parse() reads with the linear bytes available from
skb_mac_header(skb) to skb_tail_pointer(skb)? That should stop the
out-of-bounds read, but a longer headerless frame from mirred would
still have payload bytes reported as an address. Is that acceptable, or
should that case be handled in act_mirred?

[Severity: High]
Can this check in dev_parse_header() reject complete, valid headers on devices
where hard_header_len is larger than the header on the wire?

The kernel-doc for struct net_device describes the field as an upper bound:

	@hard_header_len: Maximum hardware header length.

Several Ethernet drivers add TX framing overhead to it. For example,
drivers/net/usb/smsc95xx.c:smsc95xx_bind() has:

	dev->net->hard_header_len += SMSC95XX_TX_OVERHEAD_CSUM;

which gives 14 + 12 = 26. On receive, the MAC header is always 14 bytes:

usbnet_skb_return()
  eth_type_trans()                 <- pulls the 14 byte Ethernet header
  ...
  __netif_receive_skb_core()
    skb_reset_network_header()     <- skb_mac_header_len() is now 14
    packet_rcv()
      dev_parse_header()           <- 14 < 26, returns 0

On such a device, wouldn't packet_rcv() and tpacket_rcv() report
sll_halen = 0 for every frame?

nfnetlink_log and nfnetlink_queue would also stop emitting NFULA_HWADDR and
NFQA_HWADDR, since __build_packet_message() and nfqnl_build_packet_message()
skip the attribute when dev_parse_header() returns 0.

The same pattern appears in smsc75xx, dm9601, sr9700, cdc_eem, rndis_host
(14 + 44), thunderbolt and br2684 bridged mode, plus any vlan or macvlan
stacked on those devices.

ipgre looks affected too. ipgre_tunnel_init() derives hard_header_len from the
output GRE options, while the MAC header span in __ipgre_rcv() follows the
options actually received. A tunnel with only an output key has a bound of 28
but receives 24 byte headers, and ipgre_header_parse() needs only the first
16 bytes.

The commit message doesn't mention this change in behavior, and the patch is
tagged for stable. Would it be better to bound each parser by what it reads,
for example ETH_HLEN in eth_header_parse() and sizeof(struct iphdr) in
ipgre_header_parse()?

[Severity: High]
What happens in dev_parse_header() when a device uses eth_header_parse() but
has hard_header_len == 0? With an empty MAC header the test becomes 0 < 0,
which is false, so ->parse() still runs and eth_header_parse() copies bytes
6..11 from past the end of a short frame.

It looks possible to build such a device with CAP_NET_ADMIN in a network
namespace:

- Create an IFF_TUN device. drivers/net/tun.c:tun_net_initialize() sets
  dev->hard_header_len = 0.

- Set its link type to ARPHRD_ETHER with TUNSETLINK while it is down. This
  changes only dev->type and dev->addr_len.

- Stack a vlan or macvlan on it. vlan_dev_init() and macvlan_init() copy the
  zero hard_header_len, and both device types parse with eth_header_parse().

If act_mirred then redirects a short frame from the egress of an L3 device to
that vlan or macvlan:

tcf_mirred_to_dev()
  mac_len = skb_network_offset(skb)       <- 0
  skb_push_rcsum(skb_to_send, mac_len)    <- pushes nothing
  ...
  __dev_queue_xmit()
    skb_reset_mac_header()
    dev_queue_xmit_nit()
      packet_rcv()
        dev_parse_header()                <- 0 < 0 is false
          eth_header_parse()

Does this leave the disclosure described in the commit message reachable?

drivers/net/usb/cx82310_eth.c:cx82310_bind() also sets hard_header_len = 0 on
an Ethernet device, without any special configuration.

This comes from code reading only, no reproducer was run. A length check
inside each ->parse() implementation would cover this case as well.

[Severity: High]
Is it safe for dev_parse_header() to load dev->hard_header_len and
dev->header_ops separately here? The check only holds if both values describe
the same link type, and bonding and team can rewrite them under RTNL while the
device is up.

net/ethernet/eth.c:ether_setup() stores the parser before the length:

	dev->header_ops		= &eth_header_ops;
	dev->type		= ARPHRD_ETHER;
	dev->hard_header_len 	= ETH_HLEN;

Consider an empty bond that still has a tunnel type with hard_header_len 0
from a previously released slave:

CPU1
bond_enslave()                       <- adding an Ethernet slave
  bond_ether_setup()                 <- keeps IFF_UP, no dev_close()
    ether_setup()
      dev->header_ops = &eth_header_ops

CPU2, sending a short frame on the bond from an AF_PACKET SOCK_RAW socket
dev_queue_xmit_nit()
  packet_rcv()
    dev_parse_header()
      0 < 0 is false                 <- old hard_header_len
      eth_header_parse()             <- new header_ops

CPU1
      dev->hard_header_len = ETH_HLEN

Can the out-of-bounds read happen again in that window?

drivers/net/team/team_core.c:team_setup_by_port() has a similar pattern,
writing header_ops first and hard_header_len afterwards with plain stores.

READ_ONCE() on each field wouldn't help, because the pair has to be
consistent. Moving the length check into each ->parse() implementation would
avoid the dependency.

Commit 03390aa32e66 ("packet: use consistent hard_header_len in non-ring send
paths") dealt with a related concurrent change in the AF_PACKET send paths,
and also cites bonding device type changes. The race above was found by code
reading and has not been reproduced.

[Severity: Medium]
Should dev_parse_header() also handle a MAC header that is unset, or that lies
beyond the network header? skb_mac_header_len() is an unchecked subtraction
returning u32:

include/linux/skbuff.h:skb_mac_header_len() {
	DEBUG_NET_WARN_ON_ONCE(!skb_mac_header_was_set(skb));
	return skb->network_header - skb->mac_header;
}

If mac_header is still 0xFFFF, or is greater than network_header, the result
wraps to a very large value and the new test lets it through. In the unset
case ->parse() would then read from skb->head + 0xFFFF plus the field offset.

The commit message describes the problem as calling ->parse() "without checking
that a MAC header is present", but the unset case isn't rejected here.

nfnetlink_log and nfnetlink_queue test skb_mac_header_was_set() before calling
dev_parse_header(). packet_rcv() and tpacket_rcv() don't.

I did not find an in-tree receive path that delivers such an skb to a device
with ->parse(), so this may only be a hardening question. Would adding a
skb_mac_header_was_set() test before the length comparison make sense?

[Severity: Low]
Does this read of dev->hard_header_len in dev_parse_header() need READ_ONCE()?
packet_rcv() and tpacket_rcv() reach it without RTNL, and the field can change
on a running NBMA or broadcast GRE device:

ipgre_changelink()
  ipgre_link_update()
    dev->hard_header_len += len;

The AF_PACKET send paths already use READ_ONCE(dev->hard_header_len) since
commit 03390aa32e66. Could the read here be annotated in the same way, with a
matching WRITE_ONCE() in net/ipv4/ip_gre.c:ipgre_link_update()?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
__build_packet_message() in net/netfilter/nfnetlink_log.c expose stale buffer
bytes in a similar way?

It copies hard_header_len bytes starting at the MAC header:

	if (hwhdrp >= skb->head &&
	    nla_put(inst->skb, NFULA_HWHEADER,
		    skb->dev->hard_header_len, hwhdrp))
		goto nla_put_failure;

The only conditions are that the MAC header was set and that hwhdrp is not
below skb->head. When hard_header_len exceeds the MAC header plus the packet
data, the copy continues past the packet.

Two cases where this seems possible:

- An NBMA GRE tunnel with output key, checksum and sequence plus GUE
  encapsulation has hard_header_len = 20 + 16 + 12 = 48. A minimal received
  packet spans 20 + 4 + 20 = 44 bytes from the outer IP header.

- An rndis_host device has hard_header_len = 14 + 44 = 58, so a 42 byte
  Ethernet/IP/ICMP frame would be over-read by 16 bytes.

The GRE case needs CAP_NET_ADMIN only in a network namespace. This was found
by code reading, no reproducer was run.

Could the copy be limited to skb_mac_header_len(skb)?

[Severity: Medium]
This isn't a bug introduced by this patch, but should act_mirred also stop
handing frames without a link layer header to Ethernet devices?

For a filter at the egress of an L3 device redirecting to a mac_header_xmit
device, net/sched/act_mirred.c:tcf_mirred_to_dev() computes a zero mac_len and
pushes nothing:

	mac_len = at_ingress ? skb->mac_len :
		  skb_network_offset(skb);
	...
		/* target device/action expect data at mac */
		skb_push_rcsum(skb_to_send, mac_len);

The check added here protects dev_parse_header(), but other readers on the
target's transmit path still treat the start of that frame as an Ethernet
header. One example is macvlan_queue_xmit() in bridge mode, which reads
eth->h_dest from skb_eth_hdr(skb).

The equivalent BPF path, net/core/filter.c:__bpf_redirect_common(), drops such
frames:

	/* Verify that a link layer header is carried */
	if (unlikely(skb->mac_header >= skb->network_header || skb->len == 0)) {
		kfree_skb(skb);
		return -ERANGE;
	}

A change in mirred alone wouldn't replace a check on the consumer side,
because nf_do_netdev_egress() can also forward a frame with mac_len == 0 to an
Ethernet device.

Related to this, is the Fixes: tag pointing at the right commit? Before
70cf3dc73132 the push/pull condition was:

	if (skb_at_tc_ingress(skb) != want_ingress && m_mac_header_xmit) {

With that condition, an egress to egress redirect from an L3 device already
passed the headerless frame through unchanged.

> +
>  	return dev->header_ops->parse(skb, dev, haddr);
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224003554.3267917-1-xmei5%40asu.edu
