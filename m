Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240024;
	b=SbcAOqJMlkF/x1SpeJ/dVt9QWFrsykE0vF2aBeUC0uU5uFaVCPf/hjjfuzgmHvA6chgG
	 Kqvf16rIrTt0mHAjebRXUNJjdBVYzGm5B8j8p2nL0dPwrDmcT+rZ/c1Y3cS4aWd5pNIfO
	 KJ1vmtAbDGevQCNumo0YqIhFp+YcdI1bAyO7vMZ0417Oev9eSqXUlLpJnRj9fJTShj5oh
	 a2fplidHBESSpJaYj8jDsMQJQ9mD73k1LoOSSFXwRvwG1e4ad/jqrtdcKf+l9jxOvRlIY
	 vOCcBlw3vQRLjzcQyLFta2W1J6YcMQHTpjryWYH2qblAg5dOzbRGxXbdzzNB0OH4vFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240024;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+VJEISK5yEqTeTuyM4Pt1UmSCSlkDZDqIn+6wxDC89c=;
	b=buDggI+XoafS78rXUJPn3v2m2mHI8A2kd84f8oR5ivlbYZdASMjI+ZymnLhELF1kMmaq
	 6irkK9sL5VOfjR1KAP6yPzPETBZvVrhqMGMb1ebrpvHc1ojZr2UhoFl8lGcoQhJCkOGsb
	 ak8pVaLj+yCb/ZUL4xa+OG02izou54mHodKbmHLPRjAl2oism1iKawabCESfBj+OAoqiH
	 7HKIlQq7tA0jYs7mW4SPNK9R7g9eZAQkG7IEse6sHzqThpmYsI2zRrCSDcI4cm+78epHS
	 UoUuZ32uKWbFt4U0ZwaV4gplfb0gzvTsgEYUWNs+O/JLpeBP4qGYbzpeYtgBi3XLhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KwVW/g3A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CE1606A327;
	Mon, 14 Dec 2026 09:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwVW/g3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371791F01563;
	Mon, 14 Dec 2026 09:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240024;
	bh=+VJEISK5yEqTeTuyM4Pt1UmSCSlkDZDqIn+6wxDC89c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KwVW/g3AJ2Bi07gdKzEXFa2ferDqWM/VTKU5/bxo8FWZRyy6linV1gWJGWCNbWJWV
	 omdHEZAKGAi3INwcmS0ot2cu6PKzZ+p/zKU/yxgHMCqlmuNCoaeGCVaY2w5YkpVvFP
	 CSEv9uhX99gDRya5rE4+5po0n7JCk6aoCqXAviz01r1AgUDFwrM0oQ4H0HbHZ4m5zb
	 swiqlwt24Qt9pGwseFdTRQLYbcCST2+YvcgZUjlh3fLBNkXDMKiDqFGxLhw5aCoybc
	 JVpuhqDEYXQQwx7x1OysTWYaeUvsBrMsXD5hUcqr4sE5/SZAvHlA1nMpcI3KUOlq0A
	 XgaX0xiDtxZ4g==
Subject:
 Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
 victor@mojatatu.com, sashiko-bot@kernel.org
Date: Mon, 14 Dec 2026 09:20:22 +0000
Message-ID: <179724002276.3136.13136276041353052247@kernel.org>
In-Reply-To: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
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

- [High] On PREEMPT_RT, net/sched/sch_frag.c:sch_fragment() can still
  deadlock.

--

net/sched: sch_frag: guard against same-CPU re-entrancy

The patch records the task that owns the per-CPU sch_frag_data_storage in
a new owner field. When the owner calls sch_fragment() again, the call
skips the bh_lock and saves and restores the per-CPU state around its
own fragmentation. Calls from other tasks still take bh_lock as before.

Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@tencent.com/
Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezhang@tencent.com

> diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> index 75ee527509196..31590401ecb31 100644
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c

[ ... ]

> @@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
>  
>  	if (skb_protocol(skb, true) == htons(ETH_P_IP)) {
>  		struct rtable sch_frag_rt = { 0 };
> +		struct sch_frag_data *data;
> +		struct sch_frag_data saved;
>  		unsigned long orig_dst;
> +		bool nested;
> +
> +		data = this_cpu_ptr(&sch_frag_data_storage);
> +		nested = READ_ONCE(data->owner) == current;
> +		if (!nested) {
> +			__local_lock_nested_bh(&data->bh_lock);
> +			data = this_cpu_ptr(&sch_frag_data_storage);
> +			WRITE_ONCE(data->owner, current);
> +		}
>  
> -		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> +		sch_frag_copy_state(&saved, data);
>  		sch_frag_prepare_frag(skb, xmit);
>  		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
>  			 DST_OBSOLETE_NONE, DST_NOCOUNT);
> @@ -111,13 +136,28 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
>  		IPCB(skb)->frag_max_size = mru;
>  
>  		ret = ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);

[Severity: High]

The commit message says:

  "A call from a different task is not the owner: it waits for the lock
  and works on its own state"

On PREEMPT_RT, can this wait between two tasks still deadlock against a
qdisc root_lock on the same CPU? The question applies to both the IPv4
branch and the IPv6 ip6_fragment() branch.

The owner holds bh_lock across ip_do_fragment(), and the xmit callback
takes the root_lock of the redirect target:

sch_fragment()
  __local_lock_nested_bh(&data->bh_lock)
  ip_do_fragment()
    sch_frag_xmit()
      data->xmit() == dev_queue_xmit()
        __dev_xmit_skb()
          spin_lock(root_lock);

The reverse order happens when a classful qdisc such as HTB or prio runs
its filters under root_lock, and one of those filters is action ct
followed by action mirred egress redirect:

__dev_xmit_skb()
  spin_lock(root_lock);
  dev_qdisc_enqueue()
    ... tcf_mirred_forward()
      tcf_dev_queue_xmit()
        sch_frag_xmit_hook()
          sch_fragment()
            __local_lock_nested_bh(&data->bh_lock)

On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK,
__local_bh_disable_ip() only calls migrate_disable(). That allows two
tasks on CPU0 to interleave like this:

Task A (CPU0)
  sch_fragment(): takes bh_lock, owner = A
  ip_do_fragment() -> dev_queue_xmit(dev2)
  <preempted before spin_lock(root_lock)>

Task B (CPU0)
  __dev_xmit_skb(dev2): defer_list empty, takes root_lock
  llist_del_all(&q->defer_list)
  dev_qdisc_enqueue() -> act_ct -> mirred -> sch_fragment()
  owner == A != current, so B blocks on bh_lock

Task A resumes
  try_cmpxchg() sees first_n == NULL because B emptied defer_list
  spin_lock(root_lock) blocks on B

Would A and B then wait on each other with no way out? After that,
every later sch_fragment() on CPU0 and every transmit through the dev2
qdisc would hang as well.

The owner check covers a task re-entering itself. The per-CPU lock is
still held across a transmit path that can take other locks.

On non-RT kernels with CONFIG_DEBUG_LOCK_ALLOC, wouldn't these two
orders (bh_lock -> root_lock and root_lock -> bh_lock) also produce a
lockdep circular dependency report?

Could the per-CPU lock be kept out of the xmit callback entirely, instead
of adding the owner check on top of it?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.v2.r0.20261210030600-1%40mojatatu.com
