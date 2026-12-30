Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612928;
	b=OP0jcLEXP/UrDhOil0MugR3dGy1KDNDewO/LN2B4C95Bguey58Td48T7nQO5CPWCYJQP
	 pc/wYL5+WMvN6HHMub0U2Ef2CN14gAbUILn/V7uichVMinoKQlhCgbwYiaM75UdjsfX5F
	 bfYfu5LyJRoc4Ppg+Ju0iAyZthWswGx+gFy5qspPryGlap9SG0PeogXsmMQqmpgnkdnLg
	 iGJze1eNqZoi3u9JG1Jp4g/wTyi9KbZk39su6D+0M8dT8gVdrl3JDJU2HDW3RdPUG9Gv2
	 pCUVsESQ9j/Q+dr3XnLqqI20yIsbeYXI8cnhd4YhHcDGPWMBIswPhYICl0ib2cMj1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612928;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v0y4xz+Yj3q6+rr2IyHfP1DwrOGduOixNd2V3zruqVA=;
	b=ApxWJnZCgdJutaq0fm6yUvrCfo3+mHnV0S8o29HOpdHTi4ds2eGsQnEpFQwV0NfRTs+7
	 XbOsLKwYPpR351dkWPaTVWwDH8A54YUCYACOJ6FlZx1Y0q/MWtMafbnpQICiY/pLmjlJj
	 8aJGN3ctTYEaOmbCVXOPG6hY69886pztGPUVwJa9RDkJFc0WOpq5q/xEk/rRbG/n2eXyN
	 8exWZIs/5LJaJE8NhPH6vufphy4gZmQkqGfhYZ3CAnajx0TAMZf2Lo/IDKq+rWHAClVME
	 bU+yGsQD4K02OaeeH5M/jLziTZ1qZ/hzbA5B8wS9IfYkkk5CbuytJtPSczgWHfF0VrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/Quob6+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B40606A684;
	Wed, 30 Dec 2026 06:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/Quob6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7EB31F000D9;
	Wed, 30 Dec 2026 06:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612927;
	bh=v0y4xz+Yj3q6+rr2IyHfP1DwrOGduOixNd2V3zruqVA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K/Quob6+h3eRh2+j8gQBVOJzFIrcD2cntIklUHiWF7fujwnIZZA6xTAtAP/0zZVJb
	 0zARiSkH/cEZ44wm5GtnMcPljCSbsf6ZMLnKpqLVbZK/otCQFDmqsU/Jzr9O9v4X3n
	 veG2vgVJJ7qSaVzuJu5kV17j6dLBysDCZ4TpdAzK3gZWzlCioW3gdkW8y25g7LjVMU
	 CWuc3ksccpa+vuMOnPFQp0bsSLkzvIyBqQpkuwu7CjLmQ0h3DiCy+TGjBuXQPNMZRV
	 30303km8Q2GiSTE6R1/ISK6EAvCIEI/ZXBRMStrWhu4kOLHnfSIlVlH7mTOk2bc35R
	 w01iPPtaltjfw==
Subject:
 Re: [PATCH v2 2/2] nvmet-tcp: cancel pending TLS handshakes on teardown
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: hch@lst.de, sagi@grimberg.me, kch@nvidia.com, cel@kernel.org,
 kbusch@kernel.org, hare@suse.de, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 06:42:06 +0000
Message-ID: <179861292649.2435140.8105510629116486077@kernel.org>
In-Reply-To: <179828528298.375.3071958466544341285.nvmet-tcp-tls-teardown-v2-2@b4>
References: <179828528298.375.3071958466544341285.nvmet-tcp-tls-teardown-v2-2@b4>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 1 · High: 0 (1) · Medium: 0 (1) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] nvmet_tcp_tls_handshake() arms queue->tls_handshake_tmo_work
  after tls_server_hello_psk() has already published the request, and…
- [Low] The commit message describes the ignored tls_handshake_cancel()
  return value in nvmet_tcp_schedule_release_queue() as an existing bug…
- [Low] The new comment in nvmet_tcp_schedule_release_queue() says a
  failed tls_handshake_cancel() means the race was lost to…
- [Low] Documentation/networking/tls-handshake.rst reproduces struct
  tls_handshake_args and explains how consumers fill it in, but it omits…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on a TLS port
  configured with treq 'not required', nvmet_tcp_try_peek_pdu() does a…
- [Medium] This problem wasn't introduced by this patch, but
  nvmet_tcp_alloc_queue() treats every non-zero result from…
- [Low] This problem wasn't introduced by this patch, but
  nvmet_tcp_alloc_queue() discards the return value of…

--

nvmet-tcp: cancel pending TLS handshakes on teardown

This commit makes nvmet-tcp port removal and module exit cancel queues that
are still waiting for a TLS handshake, using a new nvmet_tcp_shutdown_queue()
helper. It also checks the tls_handshake_cancel() result, pins the module
through args.ta_owner, and holds lock_sock() while socket callbacks are
installed. nvmet_tcp_exit() now waits for nvmet_tcp_queue_list to drain before
flushing nvmet_wq.

> In addition,
> nvmet_tcp_schedule_release_queue() ignores the return value of
> tls_handshake_cancel(), leaking the handshake reference when
> cancellation succeeds and tripping WARN_ON() when it loses the race
> with nvmet_tcp_tls_handshake_done().

[Severity: Low]
Could either of these symptoms occur before this patch? In the old
drivers/nvme/target/tcp.c, no caller seems able to enter
nvmet_tcp_schedule_release_queue() with the queue still in
NVMET_TCP_Q_TLS_HANDSHAKE:

  nvmet_tcp_tls_handshake_done()
    sets NVMET_TCP_Q_CONNECTING or NVMET_TCP_Q_FAILED before the call

  nvmet_tcp_tls_handshake_timeout()
    does its own cancel and sets NVMET_TCP_Q_FAILED before the call

  nvmet_tcp_state_change()
    is only installed by nvmet_tcp_set_queue_sock(), after the state has
    become NVMET_TCP_Q_CONNECTING

The first paragraph of the commit message also says that queues in this state
do not have nvmet_tcp_state_change() installed.

The branch appears to become reachable only through the
nvmet_tcp_shutdown_queue() callers added here. Should the message describe
this hunk as a prerequisite for those callers, rather than as a separate
existing bug?

> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index cfc0e462d81fa..c23c32b7b496e 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c

[ ... ]

> @@ -1468,16 +1469,29 @@ static void nvmet_tcp_release_queue(struct kref *kref)
>  
>  static void nvmet_tcp_schedule_release_queue(struct nvmet_tcp_queue *queue)
>  {
> +	bool canceled = false;
> +
>  	spin_lock_bh(&queue->state_lock);
>  	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
> -		/* Socket closed during handshake */
> -		tls_handshake_cancel(queue->sock->sk);
> +		/*
> +		 * If tls_handshake_cancel() fails we've lost the race with
> +		 * nvmet_tcp_tls_handshake_done(), which will release the
> +		 * queue once the handshake completes.
> +		 */
> +		if (!tls_handshake_cancel(queue->sock->sk)) {
> +			spin_unlock_bh(&queue->state_lock);
> +			return;
> +		}

[Severity: Low]
This isn't a runtime bug with the current callers, but is the comment in
nvmet_tcp_schedule_release_queue() (drivers/nvme/target/tcp.c) complete about
who releases the queue after a failed cancel?

nvmet_tcp_tls_handshake_timeout() can also win, because it cancels before it
takes state_lock:

	if (!tls_handshake_cancel(queue->sock->sk))
		return;
	spin_lock_bh(&queue->state_lock);

In that case nvmet_tcp_tls_handshake_done() never runs, and the timeout
handler releases the queue.

handshake_req_cancel() also returns false when no request is found for the
socket, where no completion callback is pending.

And nvmet_tcp_tls_handshake_done() only schedules the release on error:

	if (status)
		nvmet_tcp_schedule_release_queue(queue);

So the early return relies on the caller having already shut the socket down,
which makes nvmet_tcp_set_queue_sock() return -ENOTCONN.

Could the comment state these conditions?

[ ... ]

> @@ -1960,6 +1979,7 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
>  	pr_debug("queue %d: TLS ServerHello\n", queue->idx);
>  	memset(&args, 0, sizeof(args));
>  	args.ta_sock = queue->sock;
> +	args.ta_owner = THIS_MODULE;

[Severity: Low]
This isn't a runtime bug, but should the ta_owner documentation be updated now
that nvmet_tcp_tls_handshake() in drivers/nvme/target/tcp.c is its first user?

Documentation/networking/tls-handshake.rst reproduces struct
tls_handshake_args without the field:

  struct tls_handshake_args {
        struct socket   *ta_sock;
        tls_done_func_t ta_done;

The text there also doesn't mention that a modular consumer needs ta_owner to
keep its ta_done callback mapped until it returns.

In net/handshake/tlshd.c, tls_handshake_submit() can now return -ENODEV when
try_module_get() fails. The kernel-doc for tls_server_hello_psk() and the
other hello functions doesn't list that value.

The field and the return value were added by "net/handshake: pin consumer
module across TLS handshake callbacks".

>  	args.ta_done = nvmet_tcp_tls_handshake_done;
>  	args.ta_data = queue;
>  	args.ta_keyring = key_serial(queue->port->nport->keyring);

[Severity: Critical]
Can queue->tls_handshake_tmo_work still be armed after the queue has been
freed? Further down in nvmet_tcp_tls_handshake()
(drivers/nvme/target/tcp.c), the timeout is queued only after the request has
been published:

	ret = tls_server_hello_psk(&args, GFP_KERNEL);
	if (ret) {
		...
	} else {
		queue_delayed_work(nvmet_wq, &queue->tls_handshake_tmo_work,
				   (unsigned long)timeout * HZ);
	}

The accept worker holds no queue reference of its own at that point. If the
handshake fails before queue_delayed_work() runs, this sequence looks
possible:

accept_work                      completion and release_work
nvmet_tcp_tls_handshake()
  kref_get()
  tls_server_hello_psk()
                                 nvmet_tcp_tls_handshake_done()
                                   state = NVMET_TCP_Q_FAILED
                                   cancel_delayed_work_sync() (not armed)
                                   nvmet_tcp_schedule_release_queue()
                                   kref_put() (last reference)
                                 nvmet_tcp_release_queue_work()
                                   cancel_delayed_work_sync() (not armed)
                                   nvmet_sq_destroy()
                                   kfree(queue)
  queue_delayed_work()

The arming can also land between the last cancel and kfree(queue), in which
case kfree() frees a live timer. An unauthenticated peer can retry this by
connecting to a TLS port and making handshakes fail.

The kernel-doc for handshake_req_submit() in net/handshake/request.c warns
that completion may happen before submission returns, and requires the caller
to hold a reference on sock->file.

The submission order is older than this patch, but the commit message
describes closing this kind of failure:

> allowing nvmet_tcp to unload while
> the delayed work still points into unloaded module memory.

In the sequence above the queue is already off nvmet_tcp_queue_list, so it
doesn't hold up the new wait_event() in nvmet_tcp_exit(). The
flush_workqueue(nvmet_wq) call doesn't wait for an unexpired delayed work
timer either.

Would it work to arm the timeout before submitting and cancel it if submission
fails? Another option might be to hold an extra queue reference across
submission and arming, while also preventing arming once the handshake has
completed.

> @@ -2067,6 +2087,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
>  out_destroy_sq:
>  	mutex_lock(&nvmet_tcp_queue_mutex);
>  	list_del_init(&queue->queue_list);

[Severity: Medium]
This isn't a bug introduced by this patch, but can a valid TLS client be
treated as plaintext earlier in nvmet_tcp_alloc_queue()
(drivers/nvme/target/tcp.c)?

	if (!nvmet_tcp_try_peek_pdu(queue)) {
		...
	}
	/* Not a TLS connection, continue with normal processing */
	queue->state = NVMET_TCP_Q_CONNECTING;

nvmet_tcp_try_peek_pdu() returns a positive length when it recognizes a
plaintext icreq, but a negative errno on errors or a short read:

	if (len < sizeof(struct nvme_tcp_hdr)) {
		...
		return -EAGAIN;
	}

On a TLS port with treq "not required", a TLS client whose first segment
carries fewer than 8 bytes gets -EAGAIN and takes the plaintext path.
nvmet_tcp_try_recv_pdu() then rejects the TLS record with "unexpected pdu
type" and the connection is dropped.

Should the caller handle negative results separately from positive plaintext
detection?

[Severity: Low]
This is a pre-existing issue, but does nvmet_tcp_alloc_queue()
(drivers/nvme/target/tcp.c) log the wrong error when handshake submission
fails?

	if (!nvmet_tcp_tls_handshake(queue))
		return;
	/* TLS handshake failed, terminate the connection */
	goto out_destroy_sq;

The return value isn't stored, so ret is still 0 from the earlier successful
nvmet_sq_init(). If nvmet_tcp_tls_handshake() fails, for example with -ESRCH
when no handshake agent is listening, the cleanup path prints "failed to
allocate queue, error 0".

Could the result be assigned to ret before branching?

[ ... ]

> @@ -2212,7 +2240,7 @@ static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
>  	mutex_lock(&nvmet_tcp_queue_mutex);
>  	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
>  		if (queue->port == port)
> -			kernel_sock_shutdown(queue->sock, SHUT_RDWR);
> +			nvmet_tcp_shutdown_queue(queue);

[Severity: High]
This isn't a bug introduced by this patch, but can one idle client keep
nvmet_tcp_remove_port() (drivers/nvme/target/tcp.c) from ever reaching this
shutdown?

On a TLS port with treq "not required", nvmet_tcp_try_peek_pdu() does a
blocking receive from accept_work. msg_flags is only MSG_PEEK, and nvmet-tcp
never changes the default unlimited sk_rcvtimeo:

	len = kernel_recvmsg(queue->sock, &msg, &iov, 1,
			iov.iov_len, msg.msg_flags);

If an unauthenticated client connects and sends nothing, accept_work sleeps
here indefinitely and the port accepts no further connections.
tls_handshake_tmo_work isn't armed yet at this stage.

Port removal then waits for that worker before it shuts down the accepted
socket:

nvmet_tcp_remove_port()
  kernel_sock_shutdown(port->sock)      listening socket only
  cancel_work_sync(&port->accept_work)  waits for the blocked peek
  nvmet_tcp_destroy_port_queues()       not reached

The configfs unlink path holds nvmet_config_sem for write across
nvmet_disable_port(), so other nvmet configuration writes would block too.

Would a bounded sk_rcvtimeo for the peek, or a non-blocking peek driven by
data_ready, address this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0%40b4
