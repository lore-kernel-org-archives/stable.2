Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523218;
	b=q7M35VDVY2+xIqPlTqa9jAjrjZA17iGQKnKdTPKLISwD8Yqaw+iopXL/3bWq6cAUhJSP
	 u+VUdJVUvMmdnGBuiB7pfB36WSXi/yoaaBN0t2Sscz7DbIImzQrDjczQEBrvt/msLxcvO
	 24rPbbDiB6DyCDn29OxbQizpX01CxT+71MHUMqRn9uas9Jpk3dd8AcnpsbLFrAI8PY9Pj
	 QEeKByZZDrrjDgGPZjXsVVwxLyC6VlHuaSEiC6b3P8MQbNpW3Ps5amyDvOCy3pxy+hImc
	 od23DVY277uYARQiWwrxrpaiYqNR1TDnfR37MO34af0+MSuR/ibMW/Gxy4g8SUPfjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523218;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NpwBiY4foHKYKv8gugsLJREKTdzJjb12MjxiLVvoPBE=;
	b=FEa6l7+9kf94SUnbdYWCFWYVYh1UyjOHocrJm6m6ZIaP/NQKqZY7hzk0uQYNdIUAfINA
	 JS48HGEmFLAlUbmlRivs6eVmkgL0DnE1ES+0BvC2ovzzqXse8k6DDnOBqoxkLvsv9ioSd
	 2ydzfswxi04J1qmtaIXf/tjWRcTZbsZRNcIKW4JLlHtomkqNPkxFJrgCcxlooORyeLb/A
	 feiXpNHEfS9NTKE+nVAd6SrFFRP0go6IWfKndWYFmXyhvfRk2pv8w9ekZYgvMTVL443rs
	 RkkJdh2sWuL4xOaWaFGEl75Fk1peAJhAR0FHBOoacFzzrWG0x4fZDyeAy/4g0tnbZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0nJz+sm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87852606A321;
	Sun,  6 Dec 2026 02:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0nJz+sm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E1B1F0092B;
	Sun,  6 Dec 2026 02:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523218;
	bh=NpwBiY4foHKYKv8gugsLJREKTdzJjb12MjxiLVvoPBE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a0nJz+smvPZUNe9WljMhJ3MOsCMCoS/5+1lVU3ORMx6FlCVbUqManhWhmt6ziUXyW
	 OeY0KoP4QPO3BTGX3LPPUPVxeBF6N1PohRM7wG9Kj+tOWPBtPMIOo+X2KZEODZQWz2
	 yBhF3IOb/ml+QutMHWxW/Droq2i9XkcYDzSfMa/tkTXjCyhc1OBDBJ6Grq1HMVl+vd
	 OToVro3hKQmzkrdVK0jjRXXajVsoL9KgQ9OIsuR21zo05H/1JCxDTFNxa8NMdiQ13k
	 uOgB92/GpdHfbEsneyjjgfICxhT0ME6ovTALprxovSo6Ul4b4gEfd7+SfNPu073NZ6
	 0aBXno6wJTmjw==
Subject: Re: [PATCH net] tcp: fix scheduler starvation in tcp_sendmsg_locked()
From: netdev-bot+sashiko@kernel.org
To: tahsin@meta.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sgzhang@google.com, joe@dama.to,
 stable@vger.kernel.org
Date: Sun, 06 Dec 2026 02:13:36 +0000
Message-ID: <179652321690.3148.12264992033294773363@kernel.org>
In-Reply-To: <20261205012134.1218271-1-tahsin@meta.com>
References: <20261205012134.1218271-1-tahsin@meta.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds an unconditional cond_resched() in
  tcp_sendmsg_locked() (net/ipv4/tcp.c:1271).
- [Medium] The commit message puts the root cause in __release_sock():
  its 16-skb cond_resched() counter is the local `int nb = 0`…

--

tcp: fix scheduler starvation in tcp_sendmsg_locked()

This patch adds a cond_resched() call at the existing 16-skb checkpoint in
tcp_sendmsg_locked(), right after sk_flush_backlog(). Without it, repeated
short backlog flushes on PREEMPT_NONE kernels never reach the cond_resched()
inside __release_sock(), and the CPU hits a soft lockup.

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..5b9e07db6ee26 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c

[ ... ]

> @@ -1262,8 +1263,13 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  				goto wait_for_space;
>  
>  			if (unlikely(process_backlog >= 16)) {
> +				bool restart_needed;
> +
>  				process_backlog = 0;
> -				if (sk_flush_backlog(sk))
> +				restart_needed = sk_flush_backlog(sk);
> +				/* Check for rescheduling every 16 newly allocated skbs. */
> +				cond_resched();

[Severity: High]

Is tcp_sendmsg_locked() always called from a context that can sleep? This
cond_resched() now runs every time process_backlog reaches 16, even when
sk_flush_backlog() found no backlog.

Some in-tree callers seem to reach tcp_sendmsg_locked() with BH disabled.
One is kTLS device offload from the RX softirq:

tcp_rcv_established()
  tcp_check_space()
    tcp_new_space()
      sk->sk_write_space() == tls_write_space()
        tls_device_write_space()
          tls_push_partial_record()
            tls_push_sg()
              tcp_sendmsg_locked()

tls_device_write_space() switches to GFP_ATOMIC because it runs in that
context:

net/tls/tls_device.c:tls_device_write_space() {
    ...
		sk->sk_allocation = GFP_ATOMIC;
		tls_push_partial_record(sk, ctx,
					MSG_DONTWAIT | MSG_NOSIGNAL |
					MSG_SENDPAGE_DECRYPTED);
    ...
}

Another is ESP-in-TCP, reached from xfrm_trans_reinject() under
local_bh_disable() and rcu_read_lock():

xfrm_trans_reinject()
  esp_output_tcp_finish()     /* rcu_read_lock() + bh_lock_sock() */
    espintcp_push_skb()
      espintcp_sendskb_locked()
        skb_send_sock_locked()
          __skb_send_sock()
            tcp_sendmsg_locked()

net/ipv6/esp6.c has the same code. espintcp_release() is also registered as
sk_prot->release_cb, and release_sock() calls it with sk_lock.slock held
through spin_lock_bh(). It pushes queued ESP skbs into tcp_sendmsg_locked()
as well.

Before this patch, the only scheduling point on these paths was inside
__release_sock(), which is reached through sk_flush_backlog(). The socket is
not user-owned in these contexts, so the backlog is empty and
sk_flush_backlog() returns false.

Now any single call that allocates 17 or more skbs reaches cond_resched().
A peer can cause that by advertising a small window, because
tcp_bound_to_half_wnd() limits size_goal to max_window/2. MSG_DONTWAIT
avoids the wait_for_space sleep but does not avoid this checkpoint.

With CONFIG_DEBUG_ATOMIC_SLEEP, will __might_resched() print "BUG: sleeping
function called from invalid context" here?

On !CONFIG_PREEMPTION kernels, should_resched(0) is false in softirq
context, so __cond_resched() falls through to rcu_all_qs():

kernel/sched/core.c:__cond_resched() {
	if (should_resched(0) && !irqs_disabled()) {
		preempt_schedule_common();
		return 1;
	}
	...
#ifndef CONFIG_PREEMPT_RCU
	rcu_all_qs();
#endif
	return 0;
}

Could this report a quiescent state while still inside the rcu_read_lock()
sections held by xfrm_trans_reinject() and esp_output_tcp_finish(), or the
NET_RX softirq? If so, a grace period could end while objects such as the
RX skb's noref dst are still in use.

Would it be safer to call cond_resched() only when sk_flush_backlog()
returned true, or to move it into __sk_flush_backlog() after the unlock? A
non-empty backlog implies the socket is user-owned in process context.

> +				if (restart_needed)
>  					goto restart;
>  			}
>  			first_skb = tcp_rtx_and_write_queues_empty(sk);

[Severity: Medium]

The commit message traces the root cause to __release_sock(), whose 16-skb
counter is local to each invocation:

net/core/sock.c:__release_sock() {
	...
	int nb = 0;
	...
			if (!(++nb & 15))
				cond_resched();
	...
}

The patch only changes one caller, tcp_sendmsg_locked(). Do other loops
that flush the backlog repeatedly still have the same gap?

tcp_recvmsg_locked() keeps looping while the backlog is non-empty, and it
calls __sk_flush_backlog() directly:

net/ipv4/tcp.c:tcp_recvmsg_locked() {
    ...
		if (copied >= target && !READ_ONCE(sk->sk_backlog.tail))
			break;
    ...
		if (copied >= target) {
			/* Do not sleep, just process backlog. */
			__sk_flush_backlog(sk);
		} else {
			tcp_cleanup_rbuf(sk, copied);
			err = sk_wait_data(sk, &timeo, last);
    ...
}

When copied < target, sk_wait_data() goes through sk_wait_event() and
release_sock()->__release_sock(), which resets nb again. If data has
already arrived, wait_woken() is skipped and only lock_sock() runs.

tls_rx_rec_wait() and tls_read_flush_backlog() in net/tls/tls_sw.c also
call sk_flush_backlog() inside receive loops.

None of these loops has its own cond_resched(). With a large len, could the
pattern the commit message describes ("Repeated calls that each consume a
short backlog can avoid cond_resched() indefinitely") also starve the
scheduler on the receive side?

Putting the cond_resched() in __sk_flush_backlog() after spin_unlock_bh()
would cover all of these callers. Could the commit message explain why a
fix in only this caller was chosen?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205012134.1218271-1-tahsin%40meta.com
