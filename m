Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819215;
	b=hOJkmzX5kZIrUHKFFpobH7pxkULF8S0rj9gb8Z7D5OS1P8/eE78gJUjMJ3pM1kbaI0ss
	 jVW7jHOejLFYReOlBenlUHvv+VE1trJ4CVGtg59d+ltrasSTDG225gkkGk5a5UiAVu+aY
	 /NXQwiVZDtH2aNOPvsSjKLd2ktap34RjqqA4IWxVT1d5uSy0egnWNSNhS5PUEYc3LVVad
	 SHZCdf1yMnJ0dNNiEBkslppWiEzeX+e1EWWew6swy9UNhwMnNzgFVVIard4AAbnH+Kmcg
	 WfmIAJ4fiUuLen/9GzMA1ZvFwsBp7YvXKscl5ga/SXG0OU9G2rj3uspXJ3kKYJNQUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819215;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KizH+yDiE8QLz/btRgq0kW8lsCLAW9KwtNbPMiO0sQw=;
	b=iv9CvP+OhwYN6z1IGIYJbixq1zFHLQ+LKS/94jOlX9v5EknJVKOwCP/WLY1mjt17z/1G
	 2pBa+pHMPtuieaoeW+iOZLv5xooPiqD5tp+Awk30SWpUOySfHf5Z47MUA/b5sQqH9EypN
	 /WTM+G9qXvw0BvUaaUgLvgOAbe+DoIKqosQwtBSRMiYlQOpqXSp0bysL6qk9j6EQ+ry6V
	 +3ei59nzYGuBCdwGuGG0NQAHl2KhfTTtDU3mM1Zg8oejDwjgrJihaQysRxy0qFN7k0Fpt
	 GqaZcLo/BvC7BukOfK4nujnXVi2mOC5jwcFNEImzR2waOl2r6yM95QCvDfKlUtyApmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lsqp/aLN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA419606A31D;
	Wed,  9 Dec 2026 12:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsqp/aLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CC81F0092B;
	Wed,  9 Dec 2026 12:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819215;
	bh=KizH+yDiE8QLz/btRgq0kW8lsCLAW9KwtNbPMiO0sQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lsqp/aLNm17vils8N9stpy4C/fjVjYEdulBga3u1CIJsibhIydAsqevv2pGH5Uy6o
	 qU4+XFAib4PnCT3xh9Vs3DeWCafNrj0S6tw6se9HNXEOBKObTZ4kRYJ+3NgE7f/+3A
	 2k67Nn8R7JnHVTvb1b9t+RrVbSuTb3g5kQOpIEXOv+K8xPXyngLFw/YeKQnr4FH0GQ
	 jd1um1SjolzL/j7e2lM6hgVTffzLWHal3knaBAajOW9JXhcLbNMv1xVNWjhVtnpaVf
	 iensfiBxtw8Xcwj/GbLehOzbGCJNw40ktsy3fCgwVsk0DwZmJsXXHPWD7jaFwTZFua
	 QldGkhlaPZcpQ==
Subject:
 Re: [PATCH net v2] tcp: fix scheduler starvation in tcp_sendmsg_locked()
From: netdev-bot+sashiko@kernel.org
To: tahsin@meta.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sgzhang@google.com, joe@dama.to,
 stable@vger.kernel.org
Date: Wed, 09 Dec 2026 12:26:54 +0000
Message-ID: <179681921405.3148.17358329146890884648@kernel.org>
In-Reply-To: <20261206112432.2391601-1-tahsin@meta.com>
References: <20261206112432.2391601-1-tahsin@meta.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the fix calls cond_resched() at least
  once per drain "without restoring the old per-SKB frequency".
- [Low] The commit message limits the upstream caveat to "PREEMPT_NONE is
  unavailable on arm64 starting with v7.0, so this arm64 reproducer does…
- [Low] The subject "tcp: fix scheduler starvation in
  tcp_sendmsg_locked()" understates the scope.

--

tcp: fix scheduler starvation in tcp_sendmsg_locked()

This patch changes __release_sock() in net/core/sock.c so that
cond_resched() is called at least once for every non-empty backlog drain.
If the first backlog batch has fewer than 16 SKBs, cond_resched() is
called when that batch ends, and later calls are spaced 16 SKBs apart.

> tcp: fix scheduler starvation in tcp_sendmsg_locked()

[Severity: Low]
This isn't a bug, but the only change is in __release_sock() in
net/core/sock.c, which is not specific to any protocol. It changes yield
behaviour for every release_sock() and __sk_flush_backlog() caller, in
every protocol that uses sk_backlog (TCP send and receive, MPTCP, SCTP,
TLS and others), not only tcp_sendmsg_locked().

The two earlier commits that changed these lines, 16c610162d1f and
c4e4056b2135, both used the "net:" prefix.

Would a "net:" subject that names the __release_sock() change be more
accurate for reviewers and stable backporters?

> PREEMPT_NONE is unavailable on arm64 starting with v7.0, so this arm64
> reproducer does not apply to current upstream. The fix remains relevant to
> affected stable branches.

[Severity: Low]
Is this limitation really specific to arm64? In kernel/Kconfig.preempt,
PREEMPT_NONE depends on ARCH_NO_PREEMPT and PREEMPT_VOLUNTARY depends on
!ARCH_HAS_PREEMPT_LAZY. sched_dynamic_mode() also accepts only "full" and
"lazy".

Under CONFIG_PREEMPTION, _cond_resched() does nothing:

include/linux/sched.h:
#else
static inline int _cond_resched(void)
{
	return 0;
}
#endif

x86, arm64, riscv, powerpc, s390 and loongarch all select
ARCH_HAS_PREEMPT_LAZY, so this patch seems to change nothing on those
architectures upstream. Upstream, it would only have an effect on
ARCH_NO_PREEMPT architectures (alpha, hexagon, m68k without COLDFIRE) or on
non-lazy architectures built with PREEMPT_VOLUNTARY.

Could the message state this more broadly? As written, it suggests that
only arm64 lost the reproducer.

> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5ed63d2d8976f..8dfe80ed7f6c2 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c

[ ... ]

> @@ -3350,10 +3354,22 @@ void __release_sock(struct sock *sk)
>  
>  			skb = next;
>  
> -			if (!(++nb & 15))
> +			if (++nb - last_resched_nb == 16) {
>  				cond_resched();
> +				last_resched_nb = nb;
> +			}
>  		} while (skb);
>  
> +		if (!last_resched_nb) {
> +			/* The first batch had fewer than 16 SKBs, so
> +			 * cond_resched() was not called. Call it now to ensure
> +			 * at least one call, even if the backlog is not
> +			 * refilled.
> +			 */
> +			cond_resched();
> +			last_resched_nb = nb;
> +		}
> +

[Severity: Medium]
For small drains, does this bring back the yield that 16c610162d1f removed
on purpose? The commit message says the fix works "without restoring the
old per-SKB frequency". However, this block runs every time the first batch
holds 1-15 SKBs.

At this point the socket is still owned by the user. release_sock() drops
ownership only after __release_sock() returns:

net/core/sock.c:release_sock() {
	spin_lock_bh(&sk->sk_lock.slock);

	if (unlikely(sk->sk_backlog.tail))
		__release_sock(sk);
	...
	sock_release_ownership(sk);
	...
}

__sk_flush_backlog() never drops ownership at all.

So every non-empty release_sock() or __sk_flush_backlog() now yields once
while the socket is owned. This covers the release_sock() at the end of
tcp_sendmsg() and tcp_recvmsg(), the one in sk_wait_event(), and this
caller in tcp_recvmsg_locked():

		if (copied >= target) {
			/* Do not sleep, just process backlog. */
			__sk_flush_backlog(sk);

For a one-SKB drain, such as the coalesced pure-ACK pattern described in
c4e4056b2135, the yield rate is now the same as before 16c610162d1f.

16c610162d1f showed that yielding while the TCP socket is owned lets
packets pile up in the backlog while the peer's TLP/RTO timers fire. That
caused spurious retransmits and DSACKs with "super_netperf 4 -H srv -T,10".
c4e4056b2135 reported no regression on that workload, but this patch has
no similar data.

Could the commit message describe this trade-off? Could that workload also
be re-tested on a !CONFIG_PREEMPTION kernel?

>  		spin_lock_bh(&sk->sk_lock.slock);
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206112432.2391601-1-tahsin%40meta.com
