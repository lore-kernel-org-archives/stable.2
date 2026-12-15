Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343494;
	b=xzbpIgI2uDyCh8ZlgLX1FHX1To17vmJw/6EIwHNZ+5yZtO7zfpXI85bYj6p/oSAtHz3T
	 j7Kpw//MDYAEBlfrFhLZn3mbvcAzgBptv+8EGHGmPMv87gfgxZdBgqo+8HgyYZBaB1xUv
	 5huS35bpzfXzGU8HT51TRJixWWvBcheygPn5IMg/7fplV4+TpSlD0AMkBtdh9rc4deEPU
	 R9A8BmIvwkCk1ohQmjp5pXVfdNjBq7s53FKEaVMY6xexILqWrrJ+B1E2durAjQHyfHLTV
	 nvdgTnL85/zJVyR/hqj8DWafGy963bb0cVOEEOxmlKfFc0cVM0KiW485K/nI4XGBKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343494;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gBU2Ifm3aotSrdc0WZAk/0ZUEI2IuHn/OdzZDNW3qOI=;
	b=Cee8bP459GNxjJ3bCGwH5PUwym9bo9gEqmLG6byjjWjKW0ej7vaNa7YUT2L0yQ/Td/QX
	 IuFW6heidPQ7ianvA5YM+l2YUzD2pSyLl7CmX2KMPjjWP4Kb6DF8yvmkOnRuLxMz1DxpM
	 Db4EDcvug6TotP9Jp4h9m4+EkWLeXCPGChcOraSC66AHjG3KCseB2m9HxTPPnubuNoAIg
	 sCvaFTooGa9IEspdBKJTKO/twXDT7Mk2Wboh0k8QyoBtuabpZj9huc6TKiWGswYtwVkFS
	 t8GYpYqi7QVQbBeQw8JDfon3MEteq8FKIdxiBuKnyGsZuBaaiwuBJSEgLi07dzjfmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcGiu+qw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94501606A32E;
	Tue, 15 Dec 2026 14:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcGiu+qw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C9C1F01564;
	Tue, 15 Dec 2026 14:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343494;
	bh=gBU2Ifm3aotSrdc0WZAk/0ZUEI2IuHn/OdzZDNW3qOI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DcGiu+qwRqAMradEa/LAcPOgmI/CtwnaK2NDP9tsUFHugurj/mXV1bsDRe4XCBBUa
	 97yKwxKmkn7dzurUVf50tE3iIHs7GJ/sNrrfRblDv4F5IR2PC4v2DEG1mCigh3+6mJ
	 m3JsZgEpZuQ4dgHTR8hpzCNNlLfO6h728Z8BnlwGwo/ut2hTIkbPGYEAd0h+cc2bIx
	 UHMf4MsQGaynIaTeSpch0PAU+zN9/dsajmzAbIxeoV/wjKsxFnvoEZN29Q0Ae9770e
	 ttBunuhvtPGJyyKy4PsVc1B5bcGd++auPhqxN2jQDvXli/DFU7vNJqZWwm5hWleANj
	 qybLGLihC9FLA==
Subject: Re: [PATCH net 4/4] ovpn: recheck UDP socket family before transmit
From: netdev-bot+sashiko@kernel.org
To: antonio@openvpn.net
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 14:04:53 +0000
Message-ID: <179734349339.3136.2817664099477785453@kernel.org>
In-Reply-To: <20261214135827.1480856-5-antonio@openvpn.net>
References: <20261214135827.1480856-5-antonio@openvpn.net>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ovpn: cross-family RX float causes peer deletion in
  ovpn_udp_output()
- [Low] The comment in ovpn_nl_peer_modify() (drivers/net/ovpn/netlink.c)
  is wrong once this patch is applied.

--

ovpn: recheck UDP socket family before transmit

This patch makes ovpn_udp_output() check the socket family against the
peer remote family again before picking the IPv4 or IPv6 UDP transmit
path. On a mismatch it drops the packet with -EAFNOSUPPORT and schedules
peer deletion with TRANSPORT_ERROR. TCP now uses the same shared
transport-error work item instead of its own deferred delete work item.

> diff --git a/drivers/net/ovpn/udp.c b/drivers/net/ovpn/udp.c
> index 055cdb1bee13b..b61df89453913 100644
> --- a/drivers/net/ovpn/udp.c
> +++ b/drivers/net/ovpn/udp.c

[ ... ]

>  #if IS_ENABLED(CONFIG_IPV6)
>  	case AF_INET6:
> +		/* IPv6 remote on an AF_INET socket: the peer floated here via
> +		 * another socket
> +		 */
> +		if (unlikely(sock_family != AF_INET6)) {
> +			net_warn_ratelimited("%s: peer %u: IPv6 remote, IPv4 socket\n",
> +					     netdev_name(peer->ovpn->dev),
> +					     peer->id);
> +			ovpn_peer_del_transport_error(peer);
> +			break;
> +		}
> +
>  		ret = ovpn_udp6_output(peer, bind, cache, sk, skb, key);
>  		break;
>  #endif

[Severity: Medium]
Doesn't this turn the cross-family float described in the commit
message into a way for an on-path attacker to tear down a peer?

The outer IP and UDP headers are not covered by the AEAD. By the time
ovpn_aead_decrypt() runs, ovpn_udp_encap_recv() has already pulled the
UDP header, and the associated data is only the OVPN_AAD_SIZE bytes of
the OpenVPN header. ovpn_udp_encap_recv() then finds the peer with
ovpn_peer_get_by_id() without checking that the receiving socket is
peer->sock, or even that it has a compatible family.

So someone who can observe one fresh DATA_V2 packet from the client
can deliver its UDP payload to the other-family socket of the same
instance before the original arrives. It decrypts fine and passes the
replay check, and ovpn_decrypt_post() calls
ovpn_peer_endpoints_update(), which installs an IPv6 bind on an AF_INET
peer (or an IPv4 bind on an IPV6_V6ONLY peer) and sends a float
notification to userspace. The next packet sent to that peer, which can
be just a keepalive, then hits the new check in ovpn_udp_output() and
ovpn_peer_del_transport_error() deletes the peer.

With a same-family spoof the bind is fixed again by the client's next
legitimate packet. Here the peer is gone and the client has to go
through a full reconnect, all because of a single redirected packet.
For the IPV6_V6ONLY case this is also a change in behaviour, as before
this patch such a peer was not deleted.

The TX check is still needed for IPV6_V6ONLY being set after attach,
and dropping the packet is clearly better than the oops in
ip6_dst_lookup_flow(). But would it make sense to also refuse the
incompatible float on RX, either by ignoring endpoints of the wrong
family in ovpn_peer_endpoints_update(), or by checking the receiving
socket against peer->sock in ovpn_udp_encap_recv()? Or is tearing down
the peer from TX the intended behaviour here?

[Severity: Low]
This isn't a bug, but should the comment in ovpn_nl_peer_modify() in
drivers/net/ovpn/netlink.c be updated along with this change? The
previous patch in the series, "ovpn: reject UDP remotes incompatible
with socket family", added this comment:

drivers/net/ovpn/netlink.c:ovpn_nl_peer_modify() {
    ...
		/* The socket is owned by userspace: make sure it can reach the
		 * remote. An IPv6 remote on a socket without IPv6 state would
		 * crash the TX path in ip6_dst_lookup_flow.
		 */
    ...
}

With the check above, ovpn_udp_output() returns -EAFNOSUPPORT before it
calls ovpn_udp6_output(). That means ip6_dst_lookup_flow() is never
reached with an AF_INET socket, so the crash that comment describes can
no longer happen.

The netlink check is still useful because it fails early and returns an
extack error to userspace. Could the comment give that as the reason,
so that later readers don't conclude the TX path has no guard, or that
one of the two checks is redundant?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214135827.1480856-2-antonio%40openvpn.net
