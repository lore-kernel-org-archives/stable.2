Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601244;
	b=s8GGc+Y3H9e8jYVKf7VmlgS42VwOpgZm8JK9+0QV3d53YKYmjS3jL8orFvTWxqZkacZU
	 +Jtd5KAWuIR/MX5iEwvccMa5lME0fl2rUfvlenmmQEwv/VBzFPfThOU0oRK/BnJTj6w6y
	 Jd8IuIP+WftQzi9wZi3Q/ic14OLxsHHHwcooTlCyCOGwOVCafog7ziB0jXCly0FGz/5D0
	 p8K1ETPWFIKmdzZNhrZBgUvg40K+aSfOiXXbvP+nnGkOgj02m+XY9hXa2Ub+FJNuSMnUf
	 hzxC7r3EwbX3VDSrQ4hxgI74zsyOnl3tFNlKG0OGjzwTHl7u0WtOKzKPuZGWa5O8kfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601244;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PfPVYQp3JyAzkrMXxhhNMMQzjVvtv3xNNg/uvsJBJHc=;
	b=yEVcwOK6Pw5uTPQ7cXRQYNTKlMH76Zu/pmBK+dz/qsTL/VIa4paIuj+e6+5piel5AbRx
	 969/F1szrOtM7dT+ujDmKmhgWBv1SqcYYp08DECqzw1Z0rU1SL4ilmvEL9Yj4Ivqh+MHv
	 AyuNho76mzn/ObAUyXVxtu7457JpYUPePVZ9XfvwrYR0rVxHEqVg4HK715orVtTGsBD4V
	 keer5fSeHVL8WE9o4XNX3MA9eQQCksJ6sTr40BlxtISdYe0VHdCjjODS8nOnZCnsUGgO8
	 nYStr/fUXNklwy9Tps+wtTNRyfRe2IE88cw4pieNbHInaFWYXGfDkFi/INi29m5/jWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHVUyvYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A31B606A31F;
	Wed, 30 Dec 2026 03:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHVUyvYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFD01F000D9;
	Wed, 30 Dec 2026 03:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798601244;
	bh=PfPVYQp3JyAzkrMXxhhNMMQzjVvtv3xNNg/uvsJBJHc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EHVUyvYuKXozTd8c8dIWZ3GVCEsUR37LtwE8WwlNZIE97H+nKPnnXLsDnYQ2dsH/J
	 5wPr4q08Fx1i/eRPoKNZC+Hsa4jO3vJmW1LAqn1auQVT7LYyWiX7oLiqh0Pw3JStrz
	 wipyBGH/QVWSTKVdTiuP/Jd4uwpqWwWKCSNcZlC7fmcGMwSpcnVFcu2NBE9jpKMIRS
	 cZI/2j+aW10zMMc8MBipJa/XnTGPFcsrXZLBXM8om/yYa0+/XKB0S+GB9fuAuPIAuW
	 uWhon6BDQ+deJdD/VyoxF5xf+3lOI4s3qDNqaU3AlM4O462TTnJeKgeOMxxWf3hSZN
	 nrUyfUyuF3oLQ==
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: antonio@openvpn.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ncardwell@google.com,
 ralf@mandelbit.com, sd@queasysnail.net, kuniyu@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 03:27:23 +0000
Message-ID: <179860124301.2435140.11007307029067656172@kernel.org>
In-Reply-To: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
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

Critical: 0 (1) · High: 1 (1) · Medium: 0 (3) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new ovpn_tcp_setsockopt() makes every non-SOL_SOCKET
  setsockopt() on an attached TCP socket run through ovpn module text…
- [Low] The commit message describes only a per-socket failure (leaked
  TLS context and a sk_forward_alloc WARN on the ovpn socket).
- [Low] The commit message names kTLS and espintcp as the affected ULPs
  and says the old code allowed "a ULP to be stacked onto an ovpn TCP…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ovpn_tcp_close() can race with ovpn_tcp_socket_detach() and skip…
- [High] This problem wasn't introduced by this patch, but
  ovpn_tcp_socket_attach() checks and assigns sk->sk_user_data under…
- [Medium] This problem wasn't introduced by this patch, but
  ovpn_tcp_socket_attach() sets sk->sk_allocation = GFP_ATOMIC and…
- [Medium] This problem wasn't introduced by this patch, but
  ovpn_tcp_poll() can run after ovpn_tcp_socket_detach() has cleared…
- [Medium] This problem wasn't introduced by this patch, but the lockless
  pointer updates in ovpn attach and detach remain incomplete.
- [Low] This problem wasn't introduced by this patch, but the comment in
  ovpn_tcp_socket_detach() says the restored callbacks "were saved in…

--

ovpn: disallow TCP ULP stacking on ovpn sockets

This commit prevents TCP ULPs such as kTLS or espintcp from being combined
with ovpn on the same TCP socket. It rejects sockets that already have a ULP
in ovpn_tcp_socket_attach(), rejects TCP_ULP in a new ovpn_tcp_setsockopt()
wrapper, and checks sk->sk_prot->setsockopt in __tcp_set_ulp(). The sk->sk_prot
updates in attach and detach are also converted to WRITE_ONCE().

> Currently ovpn_tcp_socket_attach() only checks sk->sk_user_data, which
> ULPs leave NULL, and ovpn_tcp_build_protos() inherits tcp_setsockopt(),
> allowing a ULP to be stacked onto an ovpn TCP socket in either order.

[Severity: Low]
Is "in either order" accurate for espintcp, which the commit message names
alongside kTLS?

espintcp_init_sk() in net/xfrm/espintcp.c already rejects a socket that has
sk_user_data set:

	if (sk->sk_user_data)
		return -EBUSY;

ovpn_tcp_socket_attach() sets sk_user_data, so attaching espintcp after ovpn
was already refused before this patch. Only espintcp followed by ovpn was
possible.

Could the "either order" wording be limited to kTLS?

> Attaching kTLS after ovpn and then deleting the peer clobbers
> sk->sk_prot back to tcp_prot, bypassing tls_sk_proto_close() on close,
> leaking the TLS context, and triggering WARN_ON_ONCE(sk->sk_forward_alloc)
> in inet_sock_destruct() when an open TX record is present.

[Severity: Low]
Should the commit message also mention the effect on other kTLS sockets? The
text above describes only a failure on the ovpn socket itself.

Before this patch, setsockopt(TCP_ULP, "tls") on an attached ovpn socket
reached tls_build_proto() in net/tls/tls_main.c with sk->sk_prot pointing at
ovpn_tcp_prot or ovpn_tcp6_prot. That rebuilt the global tables in place:

	build_protos(tls_prots[TLSV4], prot);

and build_protos() starts with:

	prot[TLS_BASE][TLS_BASE] = *base;

Every other kTLS socket of that address family then inherited the ovpn
callbacks that TLS does not override, such as release_cb, poll, the base
sendmsg, and recvmsg when TLS RX is not configured. This lasted until a later
TLS init rebuilt the table.

If ovpn was unloaded in that window, the table held pointers into freed module
text.

The code change closes this path, so this is only about the described impact.

> diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
> index f6a64e04d9af9..8aac85a32f327 100644
> --- a/drivers/net/ovpn/tcp.c
> +++ b/drivers/net/ovpn/tcp.c
> @@ -209,7 +209,7 @@ void ovpn_tcp_socket_detach(struct ovpn_socket *ovpn_sock)
>  	/* restore CBs that were saved in ovpn_sock_set_tcp_cb() */

[Severity: Low]
This is a pre-existing issue, but the comment in ovpn_tcp_socket_detach()
refers to ovpn_sock_set_tcp_cb(), and no function of that name exists in the
tree.

The callbacks, including the sk_prot restored below, are saved in
ovpn_tcp_socket_attach(). Could the comment name that function instead?

>  	sk->sk_data_ready = peer->tcp.sk_cb.sk_data_ready;
>  	sk->sk_write_space = peer->tcp.sk_cb.sk_write_space;
> -	sk->sk_prot = peer->tcp.sk_cb.prot;
> +	WRITE_ONCE(sk->sk_prot, peer->tcp.sk_cb.prot);

[Severity: Critical]
This isn't a bug introduced by this patch, but can ovpn_tcp_close() in
drivers/net/ovpn/tcp.c skip closing the TCP socket when it races with
ovpn_tcp_socket_detach()?

inet_release() in net/ipv4/af_inet.c loads the close callback without the
socket lock, then drops its pointer to the sk:

	sk->sk_prot->close(sk, timeout);
	sock->sk = NULL;

Can this sequence occur?

CPU0                                  CPU1
inet_release()
  loads sk->sk_prot->close
  (ovpn_tcp_close)
                                      ovpn_socket_release()
                                        lock_sock()
                                        ovpn_tcp_socket_detach()
                                          restores sk->sk_prot
                                          clears sk_user_data
  ovpn_tcp_close()
    reads sk_user_data == NULL
    returns early
  sock->sk = NULL

The early return in ovpn_tcp_close() is:

	if (!sock) {
		rcu_read_unlock();
		return;
	}

In that case the underlying tcp_close() and sock_orphan() never run, and the
close is not retried. The sk is leaked with the connection still up, while
sk->sk_socket and sk->sk_wq point into a struct socket that is about to be
freed.

The next data segment from the remote peer would then run
sock_def_readable(), which dereferences the freed sk_wq:

	wq = rcu_dereference(sk->sk_wq);
	if (skwq_has_sleeper(wq))

The synchronize_rcu() in ovpn_socket_release() doesn't appear to help, since
CPU0 loaded the pointer outside any RCU section. WRITE_ONCE() doesn't
serialize against a caller that already loaded the old proto either.

ovpn_peer_remove() calls ovpn_nl_peer_del_notify() before the socket is
released, so a daemon that closes the fd on that notification would run
concurrently with detach.

Could the !sock path fall back to the restored or base prot->close()?

>  
>  	/* tcp_close() may race this function and could set
>  	 * sk->sk_socket to NULL. It does so by invoking
> @@ -554,8 +554,8 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
>  	};
>  	int ret;
>  
> -	/* make sure no pre-existing encapsulation handler exists */
> -	if (ovpn_sock->sk->sk_user_data)
> +	/* make sure no pre-existing encapsulation handler or ULP exists */
> +	if (ovpn_sock->sk->sk_user_data || inet_csk_has_ulp(ovpn_sock->sk))
>  		return -EBUSY;
>  	rcu_assign_sk_user_data(ovpn_sock->sk, ovpn_sock);

[Severity: High]
This is a pre-existing issue, but is lock_sock() enough to protect the check
and assignment of sk_user_data in ovpn_tcp_socket_attach()? The field is
documented as write-protected by sk_callback_lock.

sock_map_update_elem() in net/core/sock_map.c, the BPF program path, takes
only bh_lock_sock() and doesn't check sock_owned_by_user(). It can therefore
run while another task holds lock_sock():

CPU0                                  CPU1
ovpn_tcp_socket_attach()
  sk_user_data is NULL
                                      sock_map_update_elem()
                                        bh_lock_sock()
                                        sock_map_update_common()
                                          sock_map_link()
                                            sk_psock_init()
                                              sk_user_data is NULL
                                              installs psock
  rcu_assign_sk_user_data(ovpn_sock)
                                          psock = sk_psock(sk)
                                            returns NULL
                                          sock_map_add_link()
                                            dereferences psock

The re-read in sock_map_update_common() only warns before continuing:

	psock = sk_psock(sk);
	WARN_ON_ONCE(!psock);

Would this lead to a NULL pointer dereference on psock->link_lock, and also
lose the psock and its sk reference? This path is limited to sockmap
iterators, sk_lookup and sk_reuseport programs, so it needs BPF privileges.

Could the check and assignment here, and the clear of sk_user_data in
ovpn_tcp_socket_detach(), be done under
write_lock_bh(&sk->sk_callback_lock)?

>  
> @@ -591,10 +591,10 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
>  	ovpn_sock->sk->sk_write_space = ovpn_tcp_write_space;
>  
>  	if (ovpn_sock->sk->sk_family == AF_INET) {
> -		ovpn_sock->sk->sk_prot = &ovpn_tcp_prot;
> +		WRITE_ONCE(ovpn_sock->sk->sk_prot, &ovpn_tcp_prot);
>  		ovpn_sock->sk->sk_socket->ops = &ovpn_tcp_ops;

[Severity: Medium]
This isn't a bug introduced by this patch, but should the sk_socket->ops
stores in ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach() also use
WRITE_ONCE()?

They remain plain stores, while net/socket.c reads the field without a lock,
for example in sock_poll():

	const struct proto_ops *ops = READ_ONCE(sock->ops);

There is also an ordering question in ovpn_tcp_socket_attach(). sk_user_data
is published before the strparser, user_queue and sk_cb in peer->tcp are
initialized, and WRITE_ONCE() on sk_prot gives no release ordering for that
state.

On a weakly ordered CPU, could a recvmsg() concurrent with peer creation see
ovpn_tcp_prot before user_queue is initialized? The memory model seems to
allow it, although no concrete occurrence was demonstrated.

>  	} else {
> -		ovpn_sock->sk->sk_prot = &ovpn_tcp6_prot;
> +		WRITE_ONCE(ovpn_sock->sk->sk_prot, &ovpn_tcp6_prot);
>  		ovpn_sock->sk->sk_socket->ops = &ovpn_tcp6_ops;
>  	}
>  

[Severity: Medium]
This is a pre-existing issue, but are the socket allocation settings restored
when the peer is deleted? Just after this hunk, ovpn_tcp_socket_attach() in
drivers/net/ovpn/tcp.c overwrites both without saving the old values:

	ovpn_sock->sk->sk_allocation = GFP_ATOMIC;
	ovpn_sock->sk->sk_use_task_frag = false;

ovpn_tcp_socket_detach() restores only sk_data_ready, sk_write_space, sk_prot
and ops.

If userspace keeps using the fd after the peer is deleted, the plain TCP
socket still allocates with GFP_ATOMIC. Those allocations can't reclaim, draw
on atomic reserves, and may fail under memory pressure.

> @@ -669,6 +669,15 @@ static __poll_t ovpn_tcp_poll(struct file *file, struct socket *sock,
>  	return mask;
>  }
>  
> +static int ovpn_tcp_setsockopt(struct sock *sk, int level, int optname,
> +			       sockptr_t optval, unsigned int optlen)
> +{
> +	if (level == SOL_TCP && optname == TCP_ULP)
> +		return -EBUSY;
> +
> +	return tcp_prot.setsockopt(sk, level, optname, optval, optlen);

[Severity: High]
Can a thread blocked in this call return into freed module text if ovpn is
unloaded in the meantime?

ovpn_tcp_setsockopt() calls tcp_prot.setsockopt(), which can sleep, without
holding a peer, netdev or module reference. Before this patch the proto
inherited the built-in tcp_setsockopt(), so this path never ran module code.

For TCP_CONGESTION, do_tcp_setsockopt() in net/ipv4/tcp.c copies from
userspace before taking the socket lock:

	val = strncpy_from_sockptr(name, optval,
				min_t(long, TCP_CA_NAME_MAX-1, optlen));

An optval backed by FUSE or userfaultfd can stall that copy for an arbitrary
time:

CPU0                                  CPU1
sock_common_setsockopt()
  ovpn_tcp_setsockopt()
    tcp_prot.setsockopt()
      do_tcp_setsockopt()
        strncpy_from_sockptr()
          blocks
                                      peer or interface is deleted
                                        detach takes the socket lock
                                      ovpn module is unloaded
                                        ovpn_cleanup()
          copy completes
    returns into ovpn_tcp_setsockopt()

ovpn_cleanup() in drivers/net/ovpn/main.c flushes the workqueue and calls
rcu_barrier(), but neither waits for this thread.

A compiler may emit the final call as a tail call, which would leave no return
address in the module. However, the top-level Makefile adds
-fno-optimize-sibling-calls when CONFIG_FRAME_POINTER is set, and arm64 always
selects FRAME_POINTER.

Pinning the module only while the socket is attached wouldn't cover this,
since detach drops that pin while the caller is still inside.

Could this hold a peer reference across the call, as ovpn_tcp_recvmsg() does?
Alternatively, could the wrapper be dropped, with the built-in __tcp_set_ulp()
checking a marker that doesn't depend on the setsockopt pointer?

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

[Severity: Medium]
This isn't a bug introduced by this patch, but can a userspace poll() racing
with peer deletion trigger the WARN() in ovpn_tcp_poll()?

sock_poll() in net/socket.c loads sock->ops without a lock and calls ->poll()
later:

CPU0                                  CPU1
sock_poll()
  ops = READ_ONCE(sock->ops)
  (ovpn_tcp_ops)
                                      ovpn_tcp_socket_detach()
                                        restores sk_socket->ops
                                        clears sk_user_data
  ovpn_tcp_poll()
    reads sk_user_data == NULL

which then hits this check in drivers/net/ovpn/tcp.c:

	if (WARN(!ovpn_sock || !ovpn_sock->peer,
		 "ovpn: null state in ovpn_tcp_poll!")) {
		rcu_read_unlock();
		return 0;
	}

The comment there says the ovpn_socket lifecycle prevents this, but nothing
seems to order the lockless ops load against detach. In this case poll also
returns 0 without registering on a wait queue.

Could the NULL case be handled without a WARN(), for example by falling back
to tcp_poll()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1%40b4
