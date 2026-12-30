Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671504;
	b=FGyYFUN26cm2fHZtL6hMxRrEheeetKykE2mzEGqxUFkDSxJxtyU8ZcsjwiuEz/UF4a04
	 Eo1yDiulVP0GarjMrVmmjkLcHhrkkuBWiq92Aic82qxGGh+XeDxj5RCJg/O4NYtBoYm9m
	 TyiWlOlj4s2Epe0mTN1SskLk5sH8CV7WHGly8LPYvEPuoTi04bI7uvbtDReNDNmntckF8
	 DqhB3kwpYLd4I9EMJJVYs6Zz3MKhhgz8JbpzIEf10faus7ViwqaerK1Y938JhVc2dONTX
	 JCduEUhsX5BiqgwcjBI8swUu0Ldnr1kcdRee8eT3Hu7EVZtsLuFVlko/+E8C0yZa7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671504;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BF4Q0trTwvWIly2qC0RP/oyAQA54gg3cXV/DHls8T6w=;
	b=UfexTCFw7fPF9bXdz8Qv1kZ+b/4A/zOL26MVMarGbzk7Y0pz1piXugYy3MtLbXuVTZ4u
	 pdIoeWQ/Ll9W0gtY5uQ/LN8oTDIQgRSaC7B02jvG+N7M0S/NbC3uNjPzowHNnbf0etn7s
	 4Yl5s4EFYwJvHQ9G/CgpMNCpChp3DLzDclXdglcl7O00c1UV+zl7Y0l55cwih2adkfO1h
	 CtZkb1ntVIGQKG7Rk0mSUu4tJY/VUn8oEaf+gXBYa1E/KVTUulC7b3jN+iH4q9ty3bNbl
	 r819OGZX4k6mIGTeOtYCNJoIn6C9vzluR2veraeoS15oBuSD7zjWksh6yIbcXOZDcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=monhfRKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0E606A31F;
	Wed, 30 Dec 2026 22:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=monhfRKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DBF1F000DA;
	Wed, 30 Dec 2026 22:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671504;
	bh=BF4Q0trTwvWIly2qC0RP/oyAQA54gg3cXV/DHls8T6w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=monhfRKcfx122kWql4jQteN0Xjtp0ZGqI1uNJLwnmoy1OMkz3ShxsVrQ11hayyx57
	 D6xLpqC+my1sbSv0G0QNyZ/m/0CZaYUOsAqOPk0w4k8O41pY5ouwNcX/74uaXfVV67
	 +Zg3j+rTpWYUvCPuA006+QVfpbODr1hly/8QH6KHW+yX76wAKJ7sP9H3L4uQOj/D9g
	 Udx0O+8pDwNdprWnUzmQ0AzanOJv44ZlFxGGfG3B+n0q+hEYGSB2VWpY4ZJHDy2vl0
	 ODkL7voUuq+VWePsT0Wj76D7vNX0Q8BcriqxascwjzalUADuOYkJ54IRc4eY1ISzKs
	 6vaOn1wACHAkQ==
Subject:
 Re: [PATCH net] ipv4: release fib_info cached routes after a grace period
From: netdev-bot+sashiko@kernel.org
To: mhun512@gmail.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, weiwan@google.com, ralf@mandelbit.com,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 22:58:23 +0000
Message-ID: <179867150320.2435140.9403373778301966781@kernel.org>
In-Reply-To: <20261229222731.36451-1-mhun512@gmail.com>
References: <20261229222731.36451-1-mhun512@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ipv4: chained dst_release() defers seg6 dst_cache past
  ip6_route_net_exit()

--

> diff --git a/net/ipv4/fib_semantics.c b/net/ipv4/fib_semantics.c
> --- a/net/ipv4/fib_semantics.c
> +++ b/net/ipv4/fib_semantics.c
> @@ -143,13 +143,12 @@ static void rt_fibinfo_free(struct rtable __rcu **rtp)
>  	if (!rt)
>  		return;
>  
> -	/* Not even needed : RCU_INIT_POINTER(*rtp, NULL);
> -	 * because we waited an RCU grace period before calling
> -	 * free_fib_info_rcu()
> +	/* Another owner such as sk->sk_rx_dst or sk->sk_dst_cache may have
> +	 * dropped its reference without scheduling an RCU grace period while
> +	 * we still held ours, so release @rt->dst after a grace period.
>  	 */
> -
>  	dst_dev_put(&rt->dst);
> -	dst_release_immediate(&rt->dst);
> +	dst_release(&rt->dst);
>  }
>  
>  static void free_nh_exceptions(struct fib_nh_common *nhc)

[Severity: High]
Can this crash during netns teardown when the cached route carries an
lwtstate with its own dst_cache?

rt_fibinfo_free() and rt_fibinfo_free_cpus() run from
free_fib_info_rcu(), so dst_release() now queues a second, chained
callback, dst_destroy_rcu(). The rcu_barrier() in netdev_run_todo()
waits for free_fib_info_rcu(), but not for a callback queued from
inside it. Previously dst_release_immediate() ran dst_destroy() and
lwtstate_put() before that barrier returned.

With an IPv4 route using LWTUNNEL_ENCAP_SEG6, the cached rtable can hold
the last reference on the lwtstate, and cache_input/cache_output in
struct seg6_lwt can hold an IPv6 PMTU or redirect exception route. Those
are allocated by ip6_rt_cache_alloc() without DST_NOCOUNT, so they are
accounted in the per-netns net->ipv6.ip6_dst_ops. This looks possible:

  cleanup_net()
    fib_table_flush()
      free_fib_info()
        call_rcu(free_fib_info_rcu)
    default_device_exit_batch()
      netdev_run_todo()
        rcu_barrier()
          free_fib_info_rcu()
            rt_fibinfo_free()
              dst_release()
                call_rcu_hurry(dst_destroy_rcu)
    ip6_route_net_exit()
      dst_entries_destroy(&net->ipv6.ip6_dst_ops)

  dst_destroy_rcu()   <- not covered by the barrier above
    lwtstate_put()
      seg6_destroy_state()
        dst_cache_destroy()
          dst_release(dst6)
            dst_count_dec(dst6)
              percpu_counter_add_batch()

At that point the percpu counters of ip6_dst_ops have been freed and
fbc->counters may be NULL, so this is a use-after-free or a NULL pointer
dereference in softirq context. dst_dev_put() has already been called on
both routes, so netdev_wait_allrefs_any() has no device reference left
to wait for and does not issue another rcu_barrier().

The timing has to line up, but the setup only needs CAP_NET_ADMIN in a
netns, which an unprivileged user can get through a user namespace.

dst_release() already resets the dst_cache synchronously for
METADATA_IP_TUNNEL before call_rcu_hurry(), which addressed the same
class of problem in commit 3a0a3ff6593d67, but nothing equivalent is
done for a dst_cache reached through dst->lwtstate.

Going back to dst_release_immediate() would reintroduce the
use-after-free you are fixing, so how should this be handled? Would it
make sense to drop the lwtstate dst_cache references earlier, or to make
sure the chained callbacks have finished before ip6_route_net_exit()
destroys the counters?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229222731.36451-1-mhun512%40gmail.com
