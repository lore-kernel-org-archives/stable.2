Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941355;
	b=M6pT+6mtLRzMsPbkQDPqrr8l9Z3taMHjgLCxb5W4OE4AOgYiqs2mhr6z3MsBZFvXNnma
	 ntYMomlo6loB8eTDFacsNdeVJRZlgVKaK745WOKTK3NEfx250CQKDW9OpRZmy+1G7utuU
	 YB+alX/MJp49QAzc84Gjkh0+r40EuvUinwZcsjO3wtkYmm2pggOHWRL8hKYI6vEc1eS9x
	 i7cgCYiZua1z2c069epMO+6kC90QZkZF2CGNLGxFcQ5TnTlvT2BW9l4KHbxhOE4+OBTjo
	 N/N8EqcEeX6rbUcwJK88HcznVanJ/Vd3LYPOle7gEQkLd6EK+Qb9iJ+nilRandybUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941355;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=q+2qfJD79lQaCNSiCcUaVtB53OR+MeoaDJ3RmAFQxeg=;
	b=nUg7J23WmsuW43nm3k0eC0nZBTLa2FqroMvwd65JGkMsrNpvaTbMOL69NR6eoF3CsrIN
	 //N2a4tnZilX1lthTnWAXxzz8HustoZ4tdHmyZjq7tHzz2hu2DdkmhOYY8PFulZ8LFs77
	 M/v8TlU5iwO9MWRNVMGHosUDqQ8uSN60xmMl2CnPERMlSg+a5l3DdcPcdzjQzGdWzHqHT
	 W2hASCBoYfi5gkFYBCfZdVgP72aJ0Jh24PU4gSy1v52RQtYYSkrxsdonDWZgUeREOTg6x
	 BhNvcMDn0L7IPnxfyVyWVFk+8Lt6lhGN7bjc/7CLqAwF4D0z95Kzv8sdUKNuarNrnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUVslapp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65555606A689;
	Tue, 22 Dec 2026 12:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUVslapp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B691F000DC;
	Tue, 22 Dec 2026 12:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941355;
	bh=q+2qfJD79lQaCNSiCcUaVtB53OR+MeoaDJ3RmAFQxeg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aUVslappmRHPQRsckLONArS70NnLDPmMasAbA5mmnkDe91Y2D0Z0ECHQX5A1gSYa4
	 LSNfTyRvdYUBEaE6FXdQWheog8D2qZh7NltjRaGY1ny7gzyElPWDTQxqICDnVMj51I
	 HZgPvd3q1of00goSz54yU81Mp4kqVTWSXiZx9Gw/K6VOwRtrp9UExBTBXRg3932vEg
	 zPNsaKVWV7EpvIHx33xflJPycgRJNpGBESpmM4X+5UWdYnm5vKe9QTvoiX3f2ztrbq
	 hsxNFPyhamXlLHJysSO3TyR67hB35D7RjUsvNQwbPB0WJ8TBuA2aKbZrSlxx8kmcCZ
	 UdsquDT5zN6Cg==
Subject: Re: [PATCH v3 net] net/sched: cls_flow: pin file with get_file_active
 before reading f_cred
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, brauner@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 tristan@talencesecurity.com
Date: Tue, 22 Dec 2026 12:09:13 +0000
Message-ID: <179794135370.3133.15088519853826572418@kernel.org>
In-Reply-To: <20261219010612.580663-1-tristmd@gmail.com>
References: <20261219010612.580663-1-tristmd@gmail.com>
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

- [Medium] flow_get_skuid() and flow_get_skgid() in net/sched/cls_flow.c
  now take a short-lived file reference (get_file_active() then fput())…
- [Low] flow_get_skuid() and flow_get_skgid() previously did only plain
  loads.
- [Low] The patch adds #include <linux/fs.h> to net/sched/cls_flow.c for
  get_file_active(), declared at include/linux/fs.h:1317.

--

net/sched: cls_flow: pin file with get_file_active before reading f_cred

This commit changes flow_get_skuid() and flow_get_skgid() in two ways. They
now take a READ_ONCE() snapshot of sk->sk_socket, and they pin the socket
file with get_file_active() before reading f_cred, dropping it with fput()
afterwards. This addresses a possible stale credential read since the file
slab became SLAB_TYPESAFE_BY_RCU.

> diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
> index 2ef449706638b..6ff6f2064b35f 100644
> --- a/net/sched/cls_flow.c
> +++ b/net/sched/cls_flow.c
> @@ -17,6 +17,7 @@
>  #include <linux/ipv6.h>
>  #include <linux/if_vlan.h>
>  #include <linux/slab.h>
> +#include <linux/fs.h>

[Severity: Low]
This isn't a bug, but linux/fs.h is added for get_file_active(). The new
code also calls fput(), which is declared in include/linux/file.h, and that
header isn't included directly. It builds today only through indirect
includes.

Should linux/file.h be included here as well?

>  #include <linux/module.h>
>  #include <net/inet_sock.h>
>  
> @@ -208,10 +209,21 @@ static u32 flow_get_rtclassid(const struct sk_buff *skb)
>  static u32 flow_get_skuid(const struct sk_buff *skb)
>  {
>  	struct sock *sk = skb_to_full_sk(skb);
> +	struct socket *sock;
> +	struct file *filp;
>  
> -	if (sk && sk->sk_socket && sk->sk_socket->file) {
> -		kuid_t skuid = sk->sk_socket->file->f_cred->fsuid;
> +	if (!sk)
> +		return 0;
> +
> +	sock = READ_ONCE(sk->sk_socket);
> +	if (!sock)
> +		return 0;
> +
> +	filp = get_file_active(&sock->file);

[Severity: Low]
This isn't a bug, but the old code here did only plain loads. Every
classified packet now does two atomic RMWs on file->f_ref:

  get_file_active()->__get_file_rcu()->file_ref_get()
  fput()->file_ref_put()->atomic_long_dec_return()

A filter keyed on both skuid and skgid pays for two get/put pairs per
packet.

When several CPUs transmit for the same socket, the f_ref cacheline would
bounce between them. It would also contend with fdget()/fput() from the
owning process's own threads.

The commit message doesn't mention this fast-path cost. A lockless check
would avoid writing shared memory on every packet: read f_cred under RCU,
then re-check sock->file after a read barrier.

> +	if (filp) {
> +		kuid_t skuid = filp->f_cred->fsuid;
>  
> +		fput(filp);

[Severity: Medium]
Can this fput() end up dropping the final reference on the socket file?

flow_classify() runs with BH disabled. It uses rcu_dereference_bh(tp->root)
and is reached from __dev_queue_xmit() or softirq. The problem case is when
the owning task's close() runs between get_file_active() and this fput():

CPU0                              CPU1 (BH disabled)
                                  flow_get_skuid()
                                    get_file_active(&sock->file)
close(fd)
  fput()
    file_ref_put() /* not last */
                                    fput(filp)
                                      file_ref_put() /* last */
                                      __fput_deferred()

Because in_interrupt() is true, __fput_deferred() skips task_work and
instead does:

	if (llist_add(&file->f_llist, &delayed_fput_list))
		schedule_delayed_work(&delayed_fput_work, 1);

The whole release chain
__fput()->sock_close()->__sock_release()->ops->release() then runs in the
shared delayed_fput kworker, not in the closing task. close() returns to
userspace before the socket is released, and its address and port stay
bound until the work runs.

Take a TCP socket with SO_LINGER: inet_release() passes sk_lingertime to
tcp_close(). Wouldn't tcp_close()->sk_stream_wait_close() then sleep inside
the delayed_fput worker, where no signal can interrupt it, and hold up
every other deferred fput behind it?

The same thing can happen inside __get_file_rcu(). On a pointer mismatch it
calls fput() on a recycled, unrelated file from BH context:

	if (file == file_reloaded_cmp)
		return file_reloaded;

	fput(file);
	return ERR_PTR(-EAGAIN);

That put could be the final one for someone else's file.

The previous lockless read never took a file reference, so it could never
become the final fput. Would a lockless approach work here instead? For
example, read f_cred under RCU, then re-check that sock->file is unchanged
after an smp_rmb().

The same question applies to the fput() in flow_get_skgid().

>  		return from_kuid(&init_user_ns, skuid);
>  	}
>  	return 0;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219010612.580663-1-tristmd%40gmail.com
