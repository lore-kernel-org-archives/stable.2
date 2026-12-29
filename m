Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566156;
	b=NBLwshHAqaI5+9lMLKr2pwEx8i/DZDjNAtoqkwx/Yh503Qxbv89btB5y5aUqY6fJZzmd
	 2f/K+6dP5PQZtvps3dWF18tfZY06DzmbLwjY0n9Vf0BL4A45txyWMd3NIiYeEbymujp/a
	 lB/2mBlrZxzAyHWMjCSkHjs5baJJfVNIC0/KdfA6lLC7b0LLAhFAK7a72/yIhJBFH6AVf
	 JJiGoaNFdYPtFSU4LUQqJ9onKaqdipsXenF/hOdAbAnJXKsXNkVyBb2rmSpnvA/07n46S
	 zX+f+Jx2R94M6AXpmj+xczL8whQsgM/meVU7kguQxo3VaG6/axn3/xmKtLJ1+G3I7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566156;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ckssNAJEKMAv134H8QIh4600d7qfGAi3LBa7XU4Qhrw=;
	b=WtC5qQDKWdQoO9mDnZHsGtOqt2FhbW3Pxax+00adZnzppAXHj2u8EsWVog8tLD7CSTP2
	 0rqr6y5kjYPGwHlYpYQTcpABAXKMPcvbRetGguGMY9lrMznYSbDhbr00Nu6Js5KWkQfc8
	 MPlrJYZh1mu49POr4rnx3CIYfR4JwafrKsy5xMGwHX1UIH1kRGI/+KpjR2vXuQHUb419R
	 lfIcN1luQ9S3QySDKLt+4AYLjE9VKHQQT5oBtAxqg3K76TtE9b9opd93USFrunO//AnZf
	 yh6w2tdY3NjVe40mFBPRBDDRuTMQsr+ArMkpQLFNLOAZQzBVQy55BlF6nxvRpu/HSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=jubfPfFf;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED1606A31F;
	Tue, 29 Dec 2026 17:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ED1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=jubfPfFf
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jzLBS2Qlvz3x2M;
	Tue, 29 Dec 2026 18:42:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798566144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ckssNAJEKMAv134H8QIh4600d7qfGAi3LBa7XU4Qhrw=;
	b=jubfPfFfNxpENAAZrjcrCunCC+Uz/uUZFxGFOemmLPXvDu+qpvR/inMrNa72XLf8bmQ533
	USdTZuSV/88W20t5RZsT9/1yemBdHupilu8aEpyiWfRxIsU+xxXlyD6/nau3nCjapkgF1d
	HdH7tnRfkAh6EgbU5Oo1UwZ59hV5zk1rIDzE0UJVvdTRQbWURnIJ7N1ieLoCgdWPe9FULL
	dTdfMqxBFL1swXmEt//sEpOPK2779e+MwRVzXs9ACT4H5REgmfvsqHoniFxhbmDXXMzb75
	bAqSeL+FqF1IK0e4zatNlFgSxxaS4x3i2ivVQetpZBdLccvOIbPxo+KlrTKf7A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: luob87709@gmail.com
Cc: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>,
	Antonio Quartulli <antonio@openvpn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Neal Cardwell <ncardwell@google.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
Date: Tue, 29 Dec 2026 18:42:11 +0100
Message-ID: <20261229174213.894639-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jzLBS2Qlvz3x2M

Hi Bin,

On Sat, 26 Dec 2026 19:26:48 +0800, Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> ovpn replaces sk->sk_prot on attached TCP sockets and unconditionally
> restores the saved sk_prot on detach, which is incompatible with TCP
> ULPs such as kTLS or espintcp that also install their own sk_prot and
> cleanup callbacks.
>
> Currently ovpn_tcp_socket_attach() only checks sk->sk_user_data, which
> ULPs leave NULL, and ovpn_tcp_build_protos() inherits tcp_setsockopt(),
> allowing a ULP to be stacked onto an ovpn TCP socket in either order.
> Attaching kTLS after ovpn and then deleting the peer clobbers
> sk->sk_prot back to tcp_prot, bypassing tls_sk_proto_close() on close,
> leaking the TLS context, and triggering WARN_ON_ONCE(sk->sk_forward_alloc)
> in inet_sock_destruct() when an open TX record is present.
>
> Reject sockets that already have a ULP in ovpn_tcp_socket_attach(),
> reject TCP_ULP in a dedicated ovpn_tcp_setsockopt() wrapper, and use
> WRITE_ONCE() when swapping sk->sk_prot.  Also check
> sk->sk_prot->setsockopt under lock_sock() in __tcp_set_ulp() so a
> concurrent setsockopt(TCP_ULP) cannot race with
> ovpn_tcp_socket_attach() after loading tcp_prot.

JFTR there was another patch from May addressing this same issue [1] and
the idea that emerged from that thread is that ovpn TCP should become a
ULP to avoid this class of bugs.

The conversion hasn't happened yet and it would certainly be net-next
material so I think a minimal mutual-exclusion fix for net/stable still
makes sense.

[...]
> +static int ovpn_tcp_setsockopt(struct sock *sk, int level, int optname,
> +			       sockptr_t optval, unsigned int optlen)
> +{
> +	if (level == SOL_TCP && optname == TCP_ULP)
> +		return -EBUSY;
> +
> +	return tcp_prot.setsockopt(sk, level, optname, optval, optlen);
> +}
> +
>  static void ovpn_tcp_build_protos(struct proto *new_prot,
>  				  struct proto_ops *new_ops,
>  				  const struct proto *orig_prot,
> @@ -681,6 +690,7 @@ static void ovpn_tcp_build_protos(struct proto *new_prot,
>  	new_prot->disconnect = ovpn_tcp_disconnect;
>  	new_prot->close = ovpn_tcp_close;
>  	new_prot->release_cb = ovpn_tcp_release;
> +	new_prot->setsockopt = ovpn_tcp_setsockopt;
>  	new_ops->poll = ovpn_tcp_poll;
>  }
>  
> diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
> index b58045d..dc9d10d 100644
> --- a/net/ipv4/tcp_ulp.c
> +++ b/net/ipv4/tcp_ulp.c
> @@ -136,6 +136,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (icsk->icsk_ulp_ops)
>  		goto out_err;
>  
> +	err = -EBUSY;
> +	if (READ_ONCE(sk->sk_prot)->setsockopt != tcp_setsockopt)
> +		goto out_err;
> +
>  	err = -EINVAL;
>  	if (sk_has_decrypt_user(sk))
>  		goto out_err;

This is a hacky workaround (using the setsockopt cb as an undocumented
sentinel for "a non-ULP owner swapped sk_prot and forbids ULPs") and
it's racy against module-unload, as Sashiko pointed out in [2].
Additionally ovpn_tcp_setsockopt hardcodes tcp_prot.setsockopt even for
ovpn_tcp6_prot which only works because tcpv6_prot.setsockopt also
happens to be tcp_setsockopt.

I think we should look at commit 746dbdc5fa60 ("kcm: reject TLS on
attached TCP sockets") which solved almost the exact same issue for KCM.
Even though I find the approach questionable (adding a user-specific
bool into the generic tcp_sock structure and making kTLS aware of KCM),
we could generalize and reuse the flag added by that commit to represent
"ULPs are disallowed on this socket":
- rename it and remove the ifdef guard;
- drop tcp_kcm_attached and its check in tls_init, checking the flag
  directly in __tcp_set_ulp instead (returning -EBUSY);
- set the flag on attach and clear it on detach in both KCM and ovpn.

This could be split into a 2-patch series: first generalizing the flag
for KCM, then using it in ovpn. It has the side effect of broadening
KCM's ULP exclusion, but AFAICS that shouldn't matter because all
existing ULPs are already excluded.

Note that right now ovpn only checks sk->sk_protocol == IPPROTO_TCP, so
a raw_sock could be mistaken for a TCP socket and writing
tcp_sk(sk)->no_ulp (or calling inet_csk_has_ulp on a non-inet socket)
would be an out-of-bounds access. Any patch using tcp_sk or
inet_csk_has_ulp in ovpn should verify sk_is_tcp first, ideally early in
ovpn_socket_new alongside the TCP sk->sk_user_data check to avoid
allocating ovpn_sock and bumping refcounts only to unwind on failure.

[1] https://lore.kernel.org/netdev/20260517155645.3882533-1-michael.bommarito@gmail.com/
[2] https://sashiko.dev/#/patchset/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1%40b4

-- 
Ralf Lici
Mandelbit Srl
