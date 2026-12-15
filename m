Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343493;
	b=xiI1QNpRJ2DueK0QCoLGNp8IdEBvOVqVF9StWOS/f7KFwjcSsq9fTQQWsLfjir3pQjAC
	 6nmHlYvTq+U3MVb6b/O8Y5EizYat3iZX/scVO1oUWLxW69w9FVkXClC6M8CkRZdWIerhe
	 59EqCwo6nHPdY4YPeUX8ERbyhqyUf41w4zVP3RDbgMEm3Ym8wlaHQ8T9LPPpLMYOE08Sd
	 jFJtPxUQSZbEWNylQONbLV+5MObnzRMumOMyXk0eora7aa45dCu8sE/UdOB0GdtT9KMCi
	 gyoVgfZmFsF1m4hPg1hG22RCybSthM6N0bRy3ZGNsB66Gc+CdYgjOGSKZDwKK6g3kOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343493;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gOsKNzXPB2A3sQj8tUPgLZQKj14foFgNtlL1mqMyHxM=;
	b=hb57VIICyM/Cuo3v0LLjUkpzPV+73DCRed+QforjeSLvahZKT0Kwuo51qHwVCapmhYSW
	 NzlDUDM/j6qeRTTgfLmPdrYckfFh0gTmvOkh8CWAE1ndqVsMYorHM+iVd3rzpuVvJk+Tf
	 PCoIMFgq75pP7akB7oSy3SiL4ugw8WGzeTZWljY/2wd1tcGtvCdLJ6RFx6XXzrm2hbHJZ
	 JKk/1k4D0Vv+LHRbQPgw9396hKyN3tFdFfuAqGvnm6YwyTlUM4r0zUFRzQHeiRZWSmxZI
	 hYjqmVOfv6nA5DWam576SFj66KCdqgJyeqsyuobHxR2PoyGlD38MIuh1TAm//xPpE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq8SW0e1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F54606A33E;
	Tue, 15 Dec 2026 14:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq8SW0e1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D691F01564;
	Tue, 15 Dec 2026 14:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343493;
	bh=gOsKNzXPB2A3sQj8tUPgLZQKj14foFgNtlL1mqMyHxM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lq8SW0e1kKZZilufFxGSiTck7jv/z1qv6dv7DFNDHwz68v0VWpmoftbMcnhDmZx1P
	 mVu5ZP0+wC8MMdzC9VK3hzqvwHJupx2ClqafJs7NRh9kOGYSdnEBx6kM83/UYNQqoV
	 SUj3ohXLaJKUFt/7nLkUXYunDSJvqZ5MN8KkLypTT9Yu+dpk4WETcwpleODUqRpXng
	 hd8+t7FC7xnliRPg0PqpcLfC3GmyHzu4rU5+PRM7XCSk1+Am3pld87S10NNkeR1O0H
	 vzpGUfUgq/c4Q1gn775UGegQnD0px/kMwADQVcQooar/EL44lH8Fz2XQTek+ErdrKj
	 dZfL4iLPfULww==
Subject:
 Re: [PATCH net 2/4] ovpn: validate sockets before attaching peer transports
From: netdev-bot+sashiko@kernel.org
To: antonio@openvpn.net
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 14:04:52 +0000
Message-ID: <179734349230.3136.12237469523361677423@kernel.org>
In-Reply-To: <20261214135827.1480856-3-antonio@openvpn.net>
References: <20261214135827.1480856-3-antonio@openvpn.net>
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

- [Low] ovpn_socket_new() (drivers/net/ovpn/socket.c) now decides between
  its TCP and UDP branches with `sk_is_tcp()`/`sk_is_udp()`, held in the…

--

ovpn: validate sockets before attaching peer transports

ovpn_nl_peer_new_doit() now rejects a socket unless sk_is_udp() or
sk_is_tcp() is true, because sk_protocol alone does not identify the
socket layout. ovpn_socket_new() also switches to sk_is_tcp() and
sk_is_udp() to choose its TCP and UDP branches.

> diff --git a/drivers/net/ovpn/socket.c b/drivers/net/ovpn/socket.c
> index 6cbeb2caaeeca..4765f4063b712 100644
> --- a/drivers/net/ovpn/socket.c
> +++ b/drivers/net/ovpn/socket.c
> @@ -126,13 +126,15 @@ static int ovpn_socket_attach(struct ovpn_socket *ovpn_sock,
>  
>  /**
>   * ovpn_socket_new - create a new socket and initialize it
> - * @sock: the kernel socket to embed
> + * @sock: the kernel socket to embed; must be a real UDP or TCP socket
>   * @peer: the peer reachable via this socket
>   *
>   * Return: an openvpn socket on success or a negative error code otherwise
>   */
>  struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
>  {
> +	const bool tcp = sk_is_tcp(sock->sk);
> +	const bool udp = sk_is_udp(sock->sk);
>  	struct ovpn_socket *ovpn_sock;
>  	struct sock *sk = sock->sk;
>  	int ret;

[Severity: Low]
This can't be triggered today, but should ovpn_socket_new() also reject
the case where both tcp and udp are false? The new kernel-doc says the
socket must be UDP or TCP, but nothing in the function checks that.

The only caller, ovpn_nl_peer_new_doit(), drops these sockets before it
calls ovpn_socket_new(), so nothing reaches this path right now.

Inside the helper, though, the new booleans no longer match the callees.
Those still pick a path from sk_protocol alone:

drivers/net/ovpn/socket.c:ovpn_socket_attach() {
	if (sock->sk->sk_protocol == IPPROTO_UDP)
		return ovpn_udp_socket_attach(ovpn_sock, sock, peer->ovpn);
	else if (sock->sk->sk_protocol == IPPROTO_TCP)
		return ovpn_tcp_socket_attach(ovpn_sock, peer);
	...
}

drivers/net/ovpn/socket.c:ovpn_socket_release() {
	...
		if (sock->sk->sk_protocol == IPPROTO_UDP) {
			netdev_put(sock->ovpn->dev, &sock->dev_tracker);
	...
}

ovpn_socket_release_kref() also uses sk_protocol to choose the detach
call.

Suppose a SOCK_RAW socket with sk_protocol == IPPROTO_UDP got here:

- Both tcp and udp would be false.
- The encap_type and sk_user_data ownership check would be skipped.
- ovpn_sock->ovpn would never be set, and netdev_hold() would never be
  called.
- ovpn_socket_attach() would still call ovpn_udp_socket_attach() on the
  socket, which is the wrong-type access this commit is meant to block.
- Later, ovpn_socket_release() would dereference a NULL sock->ovpn.

Could ovpn_socket_new() return -EOPNOTSUPP early when neither tcp nor udp
is set? Another option is to pass the computed booleans down to the attach
and release paths, so every site uses the same check.

The same mix shows up in netlink.c. ovpn_nl_peer_modify() still tests
sk_protocol == IPPROTO_TCP, while ovpn_nl_peer_new_doit() now uses
sk_is_tcp(). For a socket that is already attached both checks give the
same answer, but the file now uses both styles.

Nothing later in the series touches socket.c, so this mismatch is still
there at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214135827.1480856-2-antonio%40openvpn.net
