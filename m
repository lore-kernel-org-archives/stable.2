Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612926;
	b=bz31pIIgUrGau5bpfKf3KesMltMeqCcc9zEM6+Pqy/3jGXwXkc1KPzab8YJBo7uq8zE8
	 098L7HR4U7NEbI9Dyms2dXi3qWGLbmAGTCXuh5XXua7WZoVkQoEsJj6w2zdJYnkOPjbRe
	 42DulzgjNYAWZ8xhj4HcaySq6snx8CL/HT18wqR4vzxZHUFTJSebSiPJS9FAT55DdAjLH
	 34yWx7vXFq+Eorv/xEFilclxJnlWZZrInjcFOIpISqV8Zk6zRop4mHzzZH2jDhUitp/to
	 d5Pmvp95dXWuLD3Hep90/Xw7Z1Ylr03PuJMuhMp+wJiDursAF5Y/PoX8o5h/uTfgMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612926;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GJpisrnBqniMaC4wwlMWpNd8yOa89HN89UBPfyRy3po=;
	b=zyjQkxuh+NN1h0+bkU1lGxe3Jpjds646v3n+xx7I0TVX2ke1vYDZ9rE93UD/7sV/lFYQ
	 1xQC0TZZ+ju/HfaFw1kQHMCrVxHAzH8d93DkVbV2SA2sXU5Zzlc/wQpaNlzHVLPTbKkwK
	 rWwx874Ec1RiorHgpK8aZEmbpeHWsQ5Lvt4ciLSoK6+1v5+eFLSSPEDFkH5ULvsTtZh7n
	 z+LqdUJn4yEqf7KWtkcoqI1ql0JJFTssXWlGKcGaKjh1fD7NEIF60agq1FH+Svnj0jzIn
	 pIqBH4x5wI2/hJwV0xPI6HxIrSpMOcPqWVZAknJX2jxs3cIVO8af/K9XqNIzcQBOb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uh7raRkd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAB5606A31F;
	Wed, 30 Dec 2026 06:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uh7raRkd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86CD41F000D9;
	Wed, 30 Dec 2026 06:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612926;
	bh=GJpisrnBqniMaC4wwlMWpNd8yOa89HN89UBPfyRy3po=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Uh7raRkdpJOoZ5bVzCDjXu1585S8vRgsjEmvTSZ1t7xXJW0mdn1ou6kAjUoOvoXCX
	 uL9z5PX8ovpSzIdyD0TbwPBn1sBhRyeonzoLcEC1cS53eJoGnDAtHEZLyGtdgGXd5o
	 QBbBsWz4aQoBaFT8YtYIEcKJbIdBaSn40DPDZ24glkIoEFG02Jswkp5jE6dykLO7MD
	 UZF3g3IqE58yAcbP9TvbL2JmZQwP3cwG1cRreD7qdBbtCnOKdsZk2dxuG+2zGer3q+
	 s9WRNu7/swKeVf12EahPtI5rLzAw7J9vK8YFkVDW4aGXhIQCQgUvu6vXgasL21FSlS
	 /79uhTjP0me7w==
Subject: Re: [PATCH v2 1/2] net/handshake: pin consumer module across TLS
 handshake callbacks
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: hch@lst.de, sagi@grimberg.me, kch@nvidia.com, cel@kernel.org,
 kbusch@kernel.org, hare@suse.de, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 06:42:05 +0000
Message-ID: <179861292510.2435140.4335849015293942450@kernel.org>
In-Reply-To: <179828528297.375.9735988549923111688.nvmet-tcp-tls-teardown-v2-1@b4>
References: <179828528297.375.9735988549923111688.nvmet-tcp-tls-teardown-v2-1@b4>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 4 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The module pinning is opt-in through
  tls_handshake_args.ta_owner, and most modular consumers never opt in.
- [Low] The commit fixes possible execution of unmapped module text and
  carries Cc: stable@vger.kernel.org, but it has no Fixes: tag and no…
- [Low] Documentation/networking/tls-handshake.rst reproduces struct
  tls_handshake_args in full and explains how consumers fill it in, but…
- [Low] tls_handshake_submit() adds a new -ENODEV return when
  try_module_get(args->ta_owner) fails.
- [Low] The KUnit suite does not exercise the callback contract this
  patch adds.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a successful
  handshake cancellation does not synchronize with an in-flight…
- [Low] This problem wasn't introduced by this patch, but both tls-
  handshake.rst and the handshake_req_submit() kernel-doc promise a…

--

net/handshake: pin consumer module across TLS handshake callbacks

This commit adds an optional ta_owner module pointer to struct
tls_handshake_args and an hp_cancel hook to struct handshake_proto. When
ta_owner is set, a module reference is taken at submission and dropped from
net/handshake code after ta_done() returns, on successful cancellation, or on
error/destruction.

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
This isn't a bug in the code, but should this carry a Fixes: tag alongside
the Cc: stable? There is no affected-version annotation either, so it isn't
clear which stable releases need the change.

The ownerless callback storage in tls_handshake_req_init()
(net/handshake/tlshd.c) appears to come from:

  2fd5532044a8 ("net/handshake: Add a kernel API for requesting a TLSv1.3
  handshake")

and the nvmet_tcp consumer named in the commit message, in
nvmet_tcp_tls_handshake() (drivers/nvme/target/tcp.c), from:

  675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")

The later patch in this series, "nvmet-tcp: cancel pending TLS handshakes on
teardown", has a Fixes: tag for 675b453e0241 and needs the ta_owner field
added here in order to compile.

> diff --git a/include/net/handshake.h b/include/net/handshake.h
> index 8ebd4f9ed26e6..a1e2e2060d6f8 100644
> --- a/include/net/handshake.h
> +++ b/include/net/handshake.h
> @@ -20,8 +20,11 @@ enum {

[ ... ]

>  struct tls_handshake_args {
>  	struct socket		*ta_sock;
> +	struct module		*ta_owner;
>  	tls_done_func_t		ta_done;

[Severity: Low]
Could Documentation/networking/tls-handshake.rst be updated for ta_owner?
That file reproduces struct tls_handshake_args in full and describes how
consumers fill it in, but its copy still goes straight from ta_sock to
ta_done. The field has no comment in include/net/handshake.h either.

A consumer following the document isn't told that:

  - modular callers should set ta_owner to THIS_MODULE
  - tls_handshake_submit() accepts a NULL ta_owner and silently skips the
    pinning
  - a non-NULL ta_owner makes a normal rmmod fail while a handshake is
    outstanding

> diff --git a/net/handshake/request.c b/net/handshake/request.c
> index ff739ee81cb82..fc660ae44901b 100644
> --- a/net/handshake/request.c
> +++ b/net/handshake/request.c
> @@ -256,12 +256,16 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
>  	int ret;
>  
>  	if (!sock || !req || !sock->file) {
> +		if (req && req->hr_proto->hp_destroy)
> +			req->hr_proto->hp_destroy(req);
>  		kfree(req);
>  		return -EINVAL;
>  	}

[Severity: Low]
This isn't a bug, but would it make sense to extend the KUnit suite in
net/handshake/handshake-test.c to cover the new callback calls?

The early -EINVAL tests, handshake_req_submit_test2 and
handshake_req_submit_test3, allocate with handshake_req_alloc_proto_good.
That proto has no hp_destroy, so the new hp_destroy calls in
handshake_req_submit() are never observed.

No proto in the test file defines hp_cancel, so the new call in
handshake_req_cancel() isn't observed either. The existing tests would still
pass if these calls were removed, or if hp_cancel were also called when
cancellation loses the race with completion.

[ ... ]

> @@ -380,6 +384,8 @@ bool handshake_req_cancel(struct sock *sk)
>  out_true:
>  	trace_handshake_cancel(net, req, sk);
>  
> +	if (req->hr_proto->hp_cancel)
> +		req->hr_proto->hp_cancel(req);
>  	fput(req->hr_file);
>  	return true;
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
successful cancel here race with an in-flight HANDSHAKE_CMD_ACCEPT and lead
to a use-after-free read of th_peername?

tls_handshake_req_init() in net/handshake/tlshd.c stores a borrowed pointer:

	treq->th_peername = args->ta_peername;

For the SunRPC client, xs_tls_handshake_sync() in net/sunrpc/xprtsock.c
passes lower_xprt->servername, which is owned by the rpc_xprt.

If the wait in xs_tls_handshake_sync() times out after the request has been
dequeued but before th_peername is read, could this happen?

CPU1 (handshake agent)
handshake_nl_accept_doit()
  handshake_req_next()            removes req from the pending list
  tls_handshake_accept()
    tls_handshake_private_keyring()
    genlmsg_new(GFP_KERNEL)       can sleep

CPU2 (SunRPC connect worker)
xs_tls_handshake_sync()
  tls_handshake_cancel()
    handshake_req_cancel()
      remove_pending()            false, already dequeued
      test_and_set_bit(HANDSHAKE_F_REQ_COMPLETED)
                                  was clear, so cancel returns true
  xprt_put(lower_xprt)
xs_tcp_tls_setup_socket()
  rpc_shutdown_client(lower_clnt)
    ...
    xprt_destroy_cb()
      kfree(xprt->servername)

CPU1
    nla_put_string(msg, HANDSHAKE_A_ACCEPT_PEERNAME, treq->th_peername)

The accept path holds a reference on hr_file, which keeps the request and the
sock alive but not servername. The freed bytes could then be copied into the
netlink reply.

Would duplicating the peer name into the request and freeing it in hp_destroy
close this window?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the documented completion guarantee have an exception for cancellation?

The kernel-doc for handshake_req_submit() in net/handshake/request.c says:

 * A zero return value from handshake_req_submit() means that
 * exactly one subsequent completion callback is guaranteed.

and Documentation/networking/tls-handshake.rst says a zero return guarantees
that @ta_done will be invoked.

When handshake_req_cancel() sets HANDSHAKE_F_REQ_COMPLETED first and returns
true, handshake_complete() sees the bit set and skips hp_done(), so ta_done
is never called. The cancellation section of tls-handshake.rst already
describes it that way.

> diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
> index 7567150c2a4f9..b6be113db4345 100644
> --- a/net/handshake/tlshd.c
> +++ b/net/handshake/tlshd.c

[ ... ]

> @@ -85,6 +86,39 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,

[ ... ]

> +static int tls_handshake_submit(const struct tls_handshake_args *args,
> +				struct handshake_req *req, gfp_t flags)
> +{
> +	struct tls_handshake_req *treq = handshake_req_private(req);
> +
> +	if (args->ta_owner) {

[Severity: High]
Does the unload race from the commit message stay reachable for the consumers
that never set ta_owner?

No consumer sets the field in this patch. The later patch "nvmet-tcp: cancel
pending TLS handshakes on teardown" sets it in nvmet_tcp_tls_handshake()
(drivers/nvme/target/tcp.c), but these callers still pass NULL at the end of
the series:

  nvme_tcp_start_tls()       drivers/nvme/host/tcp.c
  svc_tcp_handshake()        net/sunrpc/svcsock.c
  xs_tls_handshake_sync()    net/sunrpc/xprtsock.c

For them, tls_handshake_submit() skips try_module_get() and
tls_handshake_put_owner() does nothing.

Taking nvme_tcp as an example, can this sequence occur?

tlshd
handshake_nl_done_doit()
  handshake_complete()
    tls_handshake_done()
      nvme_tcp_tls_done()
        complete(&queue->tls_complete);
        <preempted before returning>

connect task
nvme_tcp_start_tls() returns
nvmf_create_ctrl()
  module_put(ops->module)

rmmod
nvme_tcp_cleanup_module()
free_module()

tlshd
        <resumes in unmapped nvme_tcp text>

nvme_tcp_cleanup_module() doesn't appear to wait for the tlshd syscall. With
preemptible RCU, the synchronize_rcu() in free_module() doesn't wait for a
preempted task that is outside a read-side section.

svc_tcp_handshake_done() and xs_tls_handshake_done() have the same shape:
they complete the waiter, drop a transport reference, and then return through
sunrpc text.

Could these callers set .ta_owner = THIS_MODULE as well, or could the
tls_*_hello_*() functions capture THIS_MODULE through a macro wrapper so that
it can't be omitted?

> +		if (!try_module_get(args->ta_owner)) {
> +			kfree(req);
> +			return -ENODEV;

[Severity: Low]
This isn't a functional problem, but should -ENODEV be added to the
kernel-doc "Return values" lists in net/handshake/tlshd.c?

When ta_owner is set and that module is already being unloaded,
try_module_get() fails and this new errno is returned by all five exported
functions:

  tls_client_hello_anon()
  tls_client_hello_x509()
  tls_client_hello_psk()
  tls_server_hello_x509()
  tls_server_hello_psk()

None of their lists mention it, and the handshake_req_submit() kernel-doc
doesn't cover it either.

> +		}
> +		treq->th_owner = args->ta_owner;
> +	}
> +
> +	return handshake_req_submit(args->ta_sock, req, flags);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0%40b4
