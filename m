Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939423;
	b=aFE/jsI1dFFhxk5z/8+MuRt620RCbk0Hhgn4x3riB1i4WwIWeRAzjsnDSQDVD6dmBbvh
	 DITT/LJFiPwbVqfp746wZq8PBcm26y1pjMpjVtvZPzW35ZcMo+OOORS4KbBX6GDv6P2R4
	 NDl9Dbm0F1NggdkXT90ILXgwXYkME+by1SxOy06hcs6+3ytKjSw2GnxhA1yifFDkYev+c
	 oP+U1Ct2DYKNaGrRbI0M9FZtYUVOTtmi5jy/GX+THsbCsGBC+s74nxlSqoUTQufCjosU2
	 asAtcMMeCgc4+EACUOvKhBdwyrhfZkWbImyCw/JUoItJe3Nm6KmKNuZRyqRRlfcX4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939423;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gB9+FSKCyCtBqrFicLtD3gRhnW4F0ZTMeLzDkMTQ8Wg=;
	b=fPD/1JwfUjvjXdu1Mrlf1IVd0bC2rEFTAp4TU0pyR5SxZT7JnXg+WkbrVe/Z6kQcRPLN
	 btbPfO2iFK0+FkEiXG50aynTnbC9Za3KBcBMniOa1PrGexbMaBK6ldhBynayXlnug7cmH
	 Op0tCTMAlW/kVTUSCb7D65RRwFKXJkWg2L5UI0D9Mk061aEgQv3ASWzcb8rlbQr4va6ty
	 Xez7LHKdRElukI8nVgl9ZMyDYJU1VWXfV8jyPDfuItKOBMk2rlDJsR0JmByB/1ItQqLxW
	 7Ig6x8pqrJnqWN0hrYODiw3Ls+1EP/iz13Aa90gOez4JqikFtBPVT5BuPytoXE/Mwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMm6m1pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668B2606A31C;
	Sun, 29 Nov 2026 08:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMm6m1pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BCA1F000C1;
	Sun, 29 Nov 2026 08:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795939423;
	bh=gB9+FSKCyCtBqrFicLtD3gRhnW4F0ZTMeLzDkMTQ8Wg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TMm6m1pl2hZfnfeS48ZMmZ8ZDpUMV8znZlPSj/AXBMCUmp30y4cRrRWrEjgJK6zJP
	 P4NN6wZwJMFgQyLh4y/Qyqk1bOl/J5t4b8ckvZ2XWEMjISZz3L3qbgHEOULkRinpG4
	 QfeDaC/DKkbiDNh6nLtQBIa7by2llo4kBoxiadhw8anZRFe9BrkzssAVuVxXumMdk/
	 PtPswG1nZeWSCmybrmcHVmmPzJtqzDZAX8p2FjS84KcMupMJyNrV4wDNhANbu1ahv4
	 ZUnoDmqBf6LC4NqIuZug5Ve8b0LDdoCuvbVO9kOaQz917tmdX8/LdD8sRoMpAHNyZA
	 f/bSzPpExnHXQ==
Subject: Re: [PATCH net v3] ip_gre: fix stale header length after erspan
 version change
From: netdev-bot+sashiko@kernel.org
To: bsdhenrymartin@gmail.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 yanhaishuang@cmss.chinamobile.com, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Sun, 29 Nov 2026 08:03:42 +0000
Message-ID: <179593942201.3146.4096877626483662791@kernel.org>
In-Reply-To: <20261125074617.629026-1-bsdhenrymartin@gmail.com>
References: <20261125074617.629026-1-bsdhenrymartin@gmail.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix sets the GRE header length from erspan_ver alone, but
  the header bytes that get written depend on parms.o_flags.
- [High] erspan_changelink() now recomputes hlen and adjusts
  dev->needed_headroom and dev->mtu before checking the error from…
- [Low] The new comment in erspan_changelink() says
  'ipgre_newlink_encap_setup() reset t->hlen without the ERSPAN part'.

--

ip_gre: fix stale header length after erspan version change

This commit moves the ERSPAN header length calculation into a new helper,
erspan_calc_hlen(), and calls it from erspan_changelink(). The goal is to
keep tun_hlen, hlen, needed_headroom and mtu in sync when the erspan
version changes. The recompute runs right after erspan_netlink_parms(),
before its error is checked.

Link: https://lore.kernel.org/netdev/20261123062752.27920-1-yanhaishuang@cmss.chinamobile.com/
Link: https://lore.kernel.org/netdev/20261124014646.7954-1-yanhaishuang@cmss.chinamobile.com/

> diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
> index 5485586fa0e62..f2103819788a9 100644
> --- a/net/ipv4/ip_gre.c
> +++ b/net/ipv4/ip_gre.c
> @@ -1351,7 +1351,7 @@ static const struct net_device_ops gre_tap_netdev_ops = {
>  	.ndo_fill_metadata_dst	= gre_fill_metadata_dst,
>  };
>  
> -static int erspan_tunnel_init(struct net_device *dev)
> +static void erspan_calc_hlen(struct net_device *dev)
>  {
>  	struct ip_tunnel *tunnel = netdev_priv(dev);
>  
> @@ -1360,9 +1360,16 @@ static int erspan_tunnel_init(struct net_device *dev)
>  	else
>  		tunnel->tun_hlen = 8; /* 8-byte GRE hdr. */
>  
> -	tunnel->parms.iph.protocol = IPPROTO_GRE;
>  	tunnel->hlen = tunnel->tun_hlen + tunnel->encap_hlen +
>  		       erspan_hdr_len(tunnel->erspan_ver);
> +}

[Severity: High]
erspan_calc_hlen() picks tun_hlen from erspan_ver alone. Can uninitialized
headroom still reach the tunnel peer this way?

erspan_xmit() builds the GRE flags from tunnel->parms.o_flags, and never
sets SEQ for v1/v2:

net/ipv4/ip_gre.c:erspan_xmit() {
    ...
	ip_tunnel_flags_copy(flags, tunnel->parms.o_flags);

	/* Push ERSPAN header */
	if (tunnel->erspan_ver == 0) {
		proto = htons(ETH_P_ERSPAN);
		__clear_bit(IP_TUNNEL_SEQ_BIT, flags);
	} else if (tunnel->erspan_ver == 1) {
    ...
	__clear_bit(IP_TUNNEL_KEY_BIT, flags);
	__gre_xmit(skb, dev, &tunnel->parms.iph, proto, flags);
    ...
}

gre_build_header() pushes tun_hlen bytes but writes only the optional
words whose flags are set.

erspan_validate() does not tie o_flags to the version. For v1/v2 it checks
only the OR of OFLAGS and IFLAGS:

	if (data[IFLA_GRE_OFLAGS])
		flags |= nla_get_be16(data[IFLA_GRE_OFLAGS]);
	if (data[IFLA_GRE_IFLAGS])
		flags |= nla_get_be16(data[IFLA_GRE_IFLAGS]);
	if (!data[IFLA_GRE_COLLECT_METADATA] &&
	    flags != (GRE_SEQ | GRE_KEY))
		return -EINVAL;

So IFLAGS=SEQ|KEY with OFLAGS absent or 0 is accepted. For v0 it returns
early and checks no flags at all.

That leaves a few cases:

A newlink with ERSPAN_VER=1 or 2, IFLAGS=SEQ|KEY and OFLAGS=0 gets
tun_hlen=8 with no SEQ in the TX flags. Bytes 4..7 of every GRE header
are then unwritten headroom. This predates the patch, but it is the same
leak the commit message describes.

New with this patch: take a v0 tunnel whose o_flags lack SEQ and change it
to ERSPAN_VER=1 with IFLAGS=SEQ|KEY and no OFLAGS. The changelink succeeds
and o_flags still lacks SEQ, but erspan_calc_hlen() now sets tun_hlen=8.
Before the patch tun_hlen stayed at 4, and the 4-byte header was fully
written.

A v0 tunnel with CSUM in OFLAGS gets tun_hlen=4. gre_build_header() then
puts the checksum word on top of the GRE base header instead of after it.
This one is also pre-existing.

The commit message says this mirrors ip6erspan_tnl_change(). However,
ip6erspan_tunnel_xmit() on the IPv6 side, and erspan_fb_xmit() on the IPv4
side, force SEQ with a fixed 8-byte GRE header:

	__set_bit(IP_TUNNEL_SEQ_BIT, flags);
	gre_build_header(skb, 8, flags, proto, 0,
			 htonl(atomic_fetch_inc(&tunnel->o_seqno)));

Should tun_hlen come from the effective TX flags instead? Alternatively,
erspan_xmit() could force SEQ for v1/v2 (or o_flags could be normalized
per version) as part of this fix.

[ ... ]

> @@ -1509,11 +1517,28 @@ static int erspan_changelink(struct net_device *dev, struct nlattr *tb[],
>  		return -EOPNOTSUPP;
>  	}
>  
> +	hlen = t->hlen;
> +
>  	err = ipgre_newlink_encap_setup(dev, data);
>  	if (err)
>  		return err;
>  
>  	err = erspan_netlink_parms(dev, data, tb, &p, &fwmark);
> +
> +	/*
> +	 * ipgre_newlink_encap_setup() reset t->hlen without the ERSPAN
> +	 * part; restore it before ip_tunnel_changelink() (and its
> +	 * ip_tunnel_bind_dev()) consumes it, and even when the parms
> +	 * above failed, so a failed changelink leaves no stale value
> +	 * for the next one to sample.
> +	 */

[Severity: Low]
This isn't a bug, but is the comment accurate?
ipgre_newlink_encap_setup() changes t->hlen only when an IFLA_GRE_ENCAP_*
attribute is present:

	if (ipgre_netlink_encap_parms(data, &ipencap)) {
		struct ip_tunnel *t = netdev_priv(dev);
		int err = ip_tunnel_encap_setup(t, &ipencap);

Without encap attributes t->hlen is left alone. The comment could say the
call "may reset" t->hlen.

> +	erspan_calc_hlen(dev);
> +	hlen = t->hlen - hlen;
> +	if (hlen) {
> +		dev->needed_headroom += hlen;
> +		if (!tb[IFLA_MTU])
> +			WRITE_ONCE(dev->mtu, max_t(int, dev->mtu - hlen, 68));
> +	}
>  	if (err < 0)
>  		return err;

[Severity: High]
This commits the new tun_hlen, needed_headroom and mtu before err is
checked. Is that safe when the request is rejected?

erspan_netlink_parms() writes t->erspan_ver, t->index, t->dir and t->hwid
into the live tunnel before validating them, and nothing rolls them back:

net/ipv4/ip_gre.c:erspan_netlink_parms() {
    ...
	if (data[IFLA_GRE_ERSPAN_VER]) {
		t->erspan_ver = nla_get_u8(data[IFLA_GRE_ERSPAN_VER]);

		if (t->erspan_ver > 2)
			return -EINVAL;
	}
    ...
}

t->parms.o_flags, on the other hand, is copied only at the end of
erspan_changelink(), after ip_tunnel_changelink() succeeds.

ERSPAN_VER values 3..255 pass the NLA_U8 policy and erspan_validate(). So
t->erspan_ver is left out of range, and erspan_hdr_len() treats it as v2.
The rejected request still changes mtu and needed_headroom. After that,
erspan_xmit() drops every packet through its final else branch.

Now take a v0 tunnel whose o_flags lack SEQ and send a changelink with
ERSPAN_VER=1, IFLAGS=OFLAGS=SEQ|KEY and ERSPAN_INDEX=0x100000. It fails
the INDEX_MASK check with -EINVAL. A valid v1/v2 request does the same
when ip_tunnel_changelink() returns -EEXIST.

In both cases t->erspan_ver becomes 1 and erspan_calc_hlen() sets
tun_hlen=8, but o_flags keeps the v0 value without SEQ. erspan_xmit() then
calls gre_build_header() with an 8-byte length and no optional flags, so
bytes 4..7 of every GRE header are uninitialized skb headroom sent to the
peer. Before this patch tun_hlen stayed at 4 on this path.

For comparison, ipgre_changelink() applies its header-length update only
after ip_tunnel_changelink() succeeds:

	ipgre_link_update(dev, !tb[IFLA_MTU]);

Could erspan_netlink_parms() parse and validate the erspan fields into
locals before writing anything to t? A failed changelink would then leave
the tunnel unchanged.

>  
>  	err = ip_tunnel_changelink(dev, tb, &p, fwmark);
>  	if (err < 0)
>  		return err;
>  
>  	ip_tunnel_flags_copy(t->parms.i_flags, p.i_flags);
>  	ip_tunnel_flags_copy(t->parms.o_flags, p.o_flags);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125074617.629026-1-bsdhenrymartin%40gmail.com
