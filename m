Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999375;
	b=EA8bLJohUUB6E26yVlDQratAQk5lh97SgzerUVZDeF0ELKQ1+nKMgspCUR5Az0tcSLNf
	 bLH/t2FrBJJRucmgsRL3mbEEvqZjphtTrmMaZfP3+udkTl4RUebGI4PRvSo6eVs86wRG0
	 P0ZKLpJ5rTGE7SqGHbTuOS/I+otppGe+YihZ4Qj3SaNP6iOIJE+/bhKHEQx2f7zdUljI+
	 utR8ME7XBzrTETqQRXmIxJaqL1Q76+nJ8zKJ86EPaHXkJHVN+zsAym/ppb+pkwNYLOuRU
	 HKXFSgVG+if3xDj/vdAVSAXmLw7jhy6nkukLELq9v6zDODbtQ/WWFnDF1Sz7pHVn4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999375;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M4XoNVImDacMK/7l+ox5nBjcG4VxAGvR70pa8htU1bs=;
	b=0iIBC6HLMXnuxDMHmFGi0Lt0CaDLi0mZT1hL+Unw0TPAcvyb3P5dziexfvQvCyi+sqjf
	 QjYKmQqV05ApXtqIlkshHwnMkCuUdqjx2a+uoKDWNXDFdRbtrjGm3hjVBeFmUyLmSh84k
	 0TkooqfWmGyJl0iDuYqvK/DxO3aQNCh4pcQ7WOROxjMxWFpWahHj4tEhn76Dz9PzeP46A
	 5A9S/5pNuoH1/pf+6A7ch9FvgRB+FugJo/nWLbx0slWTcZbDITa/D/ic/E0cTGtfoyadY
	 VEC/ZETl1xEuTDp/wclq//dEgvMBFm9XW4K0zqB89nVWeAo8/k+KRnGV3TudaKJoAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpB3PAyj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A67606A327;
	Fri, 11 Dec 2026 14:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpB3PAyj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF791F01562;
	Fri, 11 Dec 2026 14:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999374;
	bh=M4XoNVImDacMK/7l+ox5nBjcG4VxAGvR70pa8htU1bs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XpB3PAyjLW8T6Oi9G3yzsR8DCh9aMbAsh8u6FMH9azpYTPbCcFBJxOVSyNsIE6oWt
	 3eYAfdtqMb3wh4839ygc3J1Y+1t+PYRPjGWGVbwvgaDhtivUQZ7TuHaJFjnvuRbm9p
	 rNKiX2w1CCzSeADXRDxGGJTWnZ+mMGveDq4ka/kCxo/6oH+47ONU1NMDQrmRjKOJv/
	 cW1egEgPBUSIFqH8RQBqItHAXWwg98H8aH0giaTcG5yhRMXE72XOLeEfLqchOahWXN
	 cYEy+8uuxHdg3xoYgsUNGgMP4ysPP3G13PepuitrgYKihevrZkh3hsxzLrxCOda6XI
	 61UpY7ObjfKWw==
Subject: Re: [PATCH net 4/4] ovpn: recheck UDP socket family before transmit
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org,
 antonio@openvpn.net
Date: Fri, 11 Dec 2026 14:29:33 +0000
Message-ID: <179699937362.3148.8536187930212102650@kernel.org>
In-Reply-To: <20261210141027.1691668-5-antonio@mandelbit.com>
References: <20261210141027.1691668-5-antonio@mandelbit.com>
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

- [Medium] The commit message names the root cause itself: "ovpn looks up
  the peer by its peer ID without checking that the packet was received…
- [Low] The commit message presents the whole change as a fix for the
  inet6_sk() NULL dereference, which is why it carries Fixes: and Cc:…

--

ovpn: recheck UDP socket family before transmit

This commit makes ovpn_udp_output() recheck the UDP socket family before
it picks the IPv4 or IPv6 transmit path. On a mismatch the packet is
dropped with -EAFNOSUPPORT and the peer is deleted with TRANSPORT_ERROR.
The deletion goes through a new common transport_error_work item, which
also replaces the TCP-only defer_del_work.

> diff --git a/drivers/net/ovpn/udp.c b/drivers/net/ovpn/udp.c
> index 055cdb1bee13b..b61df89453913 100644
> --- a/drivers/net/ovpn/udp.c
> +++ b/drivers/net/ovpn/udp.c

[ ... ]

> @@ -431,18 +432,39 @@ static int ovpn_udp_output(struct ovpn_peer *peer, struct dst_cache *cache,
>  		goto out;
>  	}
>  
> +	sock_family = READ_ONCE(sk->sk_family);
> +	ret = -EAFNOSUPPORT;
>  	switch (bind->remote.in4.sin_family) {
>  	case AF_INET:
> +		/* IPv4 remote on an IPv6-only socket: either IPV6_V6ONLY was
> +		 * set after attach or the peer floated here via another socket
> +		 */
> +		if (unlikely(sock_family == AF_INET6 && ipv6_only_sock(sk))) {
> +			net_warn_ratelimited("%s: peer %u: IPv4 remote, IPv6-only socket\n",
> +					     netdev_name(peer->ovpn->dev),
> +					     peer->id);
> +			ovpn_peer_del_transport_error(peer);
> +			break;
> +		}

[Severity: Low]

The commit message says:

  IPV6_V6ONLY can still be set after the socket was attached, as long as
  it is not bound yet, which leaves a dual-stack AF_INET6 socket unable
  to send to an IPv4 remote.

Is that accurate for ovpn's own transmit path? ovpn_udp4_output() doesn't
go through sendmsg. It does:

ovpn_udp4_output()
    ip_route_output_flow(sock_net(sk), &fl, sk)
    udp_tunnel_xmit_skb(rt, sk, skb, ...)
        iptunnel_xmit()

None of these look at sk_family or ipv6_only_sock(). Before this patch, a
peer on a V6ONLY AF_INET6 socket with an IPv4 remote kept transmitting
without crashing.

That makes this branch look like a policy check rather than part of the
inet6_sk() NULL dereference fix. It matches what ovpn_nl_peer_modify()
already rejects when the remote is configured:

    (ss.ss_family == AF_INET &&
     sock->sk->sk_family == AF_INET6 &&
     ipv6_only_sock(sock->sk))

Take an MP instance with separate AF_INET and V6ONLY AF_INET6 sockets. A
peer on the V6ONLY socket that floats to IPv4 via the AF_INET socket used
to keep working. With this patch it is deleted on its first TX.

This is going to stable under the Fixes: tag. Could the commit message
describe this branch as a behaviour change rather than a send failure?

> +
>  		ret = ovpn_udp4_output(peer, bind, cache, sk, skb, key);
>  		break;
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

[Severity: Medium]

The commit message names the root cause:

  ovpn looks up the peer by its peer ID without checking that the packet
  was received on the peer's own socket

The patch leaves that lookup unchanged and only reacts later, on TX.

In ovpn_udp_encap_recv() the receiving sk is never compared with
peer->sock->sk:

	if (peer_id == OVPN_PEER_ID_UNDEF)
		peer = ovpn_peer_get_by_transp_addr(ovpn, skb);
	else
		peer = ovpn_peer_get_by_id(ovpn, peer_id);

ovpn_decrypt_post() then updates the endpoint based on the peer's own
socket, not the one the packet arrived on:

	sock = rcu_dereference(peer->sock);
	if (sock && sock->sk->sk_protocol == IPPROTO_UDP)
		ovpn_peer_endpoints_update(peer, skb);

ovpn_peer_endpoints_update() takes the new remote family from
skb->protocol. ovpn_socket_new() only checks that the socket belongs to
the same ovpn instance, so the packet can come from any UDP socket
attached to it.

Suppose an MP instance has UDP sockets of both families attached. Can a
single authenticated, not-yet-seen DATA_V2 packet delivered on the other
family's socket now permanently delete the peer here? Such a packet can
come from a legitimately roaming client. It can also come from an on-path
party that re-injects a captured packet before the original arrives.

For peers on an AF_INET socket this replaces a crash. For peers on a
V6ONLY socket the previous behaviour was a working redirect, so this is a
new teardown path.

Floats across sockets of the same family also go undetected. The remote
and local address are learned from socket B, while TX keeps using socket
A's port and binding.

Would it help to drop packets in ovpn_udp_encap_recv() whose sk doesn't
match peer->sock->sk, before ovpn_recv() and ovpn_peer_endpoints_update()
run? That would remove the trigger for both families. The TX recheck
would then only need to cover socket state that changes after attach.

> +
>  		ret = ovpn_udp6_output(peer, bind, cache, sk, skb, key);
>  		break;
>  #endif

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210141027.1691668-2-antonio%40mandelbit.com
