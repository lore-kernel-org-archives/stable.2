Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904614;
	b=bvhgBGULU4GbkTjx0O2c+5CbJnQcmcMvSgRNeEAc56gJ728s6WVJzFA8aB8ovZ136cbU
	 KJpG9i6++rGHJHJ1CTK+Oe3JDLyHZ0jbvL3INniDicX5diSwahGZwrA+SISkc2YlcE5wq
	 uEUCaZnv0ionCK7z/CKVuJhUCidT6Z7V1yStRKtksUySDboB96UyNXWlv+3zRgClFxrDv
	 en3dGgVXVi7q2xfHQMWS9F3sCqD0W2coQa2WWBDZU3YpHft20nYy6kBrXcSQ6b2OYTQYW
	 jbjzeQe217I5SBVcW80R+0cRWwIFhuR4Pbbrv3rL1rfVzngzMGOAVVIcGg4qqNdDdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904614;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eIv59aHGVAwU+rdsACiQ7/nEdM5lCbTYwwJOdcdDRmY=;
	b=AE8NICMAbaKtjBaeDKA715HySteO5kHBsDmjuRIjVOZrGXMf5E7BwA8KpYIxVvbtzGX5
	 RcO99BPkElWBDHSbNB1AyWN6mG5w7F7srOB1/W03Om2lVHyfx0onymtiUzucnIue69V3z
	 K4jXuuN9c+8ttCxT7Vz2OgGvcIr528ZXO1Z+GPNrwB5a6wJU04a0A2PSaF68DH/+Sjz+l
	 D+X80h+meEEGEFGg6TJv/KiFlKX1vnLWmzT4x/8Vor9RTbBy01cBV/pfQ7GsbO5qhtupi
	 pvJNajJpEnEWqyDrLfICPZiDQYPL4Jf4TCTjhuuduu5dINdsX62CeB13PAUvmq1zOBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6iPse7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64637606A31A;
	Tue, 22 Dec 2026 01:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6iPse7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E321F000DA;
	Tue, 22 Dec 2026 01:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904614;
	bh=eIv59aHGVAwU+rdsACiQ7/nEdM5lCbTYwwJOdcdDRmY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l6iPse7cZJ+2uWH2WSjslhLpuwAeYA07T3LWYmrNDSIwxKndk1D+dZT6eMRW+2QEa
	 YUFo7+XT5zK6pzje/z/ftj4XMaZXLDMWfIyEiorVCjJcR3S6sZA8wXPnrb4VylDo2c
	 9MSEdngQFFvScLtLr0RfGT+orlhXwBFQEA0zkyvOZAT4OD941xhLhPLJABHlCIIuZb
	 ttVGiayRh0fK5NeefN5Ulcgm0bFTx0enqWVEqRmoCNEilfPSmXBBNlf6H19VyS8qiC
	 Y6z2NAqzcf0X1XJnrDYAExZ4BUe9C4rvQ5EXrLaCeY81M8PEzKiIydmF0rE46oIPxb
	 4zdkxDrXbVRkQ==
Subject: Re: [PATCH] net: wwan: t7xx: Serialize FSM notifier callbacks with
 unregistration
From: netdev-bot+sashiko@kernel.org
To: guomin16600@163.com
Cc: chandrashekar.devegowda@intel.com, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, haijun.liu@mediatek.com,
 ricardo.martinez@linux.intel.com, johannes@sipsolutions.net,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, byu@xidian.edu.cn,
 23159100078@stu.xidian.edu.cn
Date: Tue, 22 Dec 2026 01:56:52 +0000
Message-ID: <179790461285.3133.18189589304295891795@kernel.org>
In-Reply-To: <20261218013857.65431-1-guomin16600@163.com>
References: <20261218013857.65431-1-guomin16600@163.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The fault was found by QEMU Q35 fuzzing, so a reproducer
  environment exists.

--

net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration

This patch turns the t7xx FSM notifier_lock from a spinlock into a mutex.
fsm_state_notify() now holds it across the whole notifier list walk and
the callbacks, so t7xx_fsm_notifier_unregister() waits for any running
callback to finish. The trigger was a fault in fsm_state_notify() seen
during modem shutdown after a PRE_STOP timeout.

> Hold a mutex across the list walk and callbacks so unregister waits
> for both to finish. All callers run in task context and the CCMNI
> callback can sleep without modifying the notifier list. Codex helped
> analyze the logs and draft the fix. Testing was limited to x86-64
> driver builds with W=1.

[Severity: Low]

The fault came from QEMU Q35 fuzzing, so a reproducer environment exists.
Was the fix run against that reproducer?

Documentation/process/coding-assistants.rst asks that AI-assisted fixes be
checked either with the reproducer or by re-running a complete analysis.
The commit message says only build testing was done, yet the patch carries
Cc: stable and changes the locking in the shutdown path.

Running the reproducer would also help check the wider teardown race
described below.

> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> index 52c8f337aa8a2..182b4fab97089 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c

[ ... ]

>  static void fsm_state_notify(struct t7xx_modem *md, enum md_state state)
>  {
>  	struct t7xx_fsm_ctl *ctl = md->fsm_ctl;
>  	struct t7xx_fsm_notifier *notifier;
> -	unsigned long flags;
>  
> -	spin_lock_irqsave(&ctl->notifier_lock, flags);
> +	mutex_lock(&ctl->notifier_lock);
>  	list_for_each_entry(notifier, &ctl->notifier_list, entry) {
> -		spin_unlock_irqrestore(&ctl->notifier_lock, flags);
>  		if (notifier->notifier_fn)
>  			notifier->notifier_fn(state, notifier->data);
> -
> -		spin_lock_irqsave(&ctl->notifier_lock, flags);
>  	}
> -	spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +	mutex_unlock(&ctl->notifier_lock);
>  }

[Severity: High]

This serializes the list walk against unregistration. Does it also cover
the PRE_STOP timeout named in the commit message?

On timeout, t7xx_fsm_append_cmd() returns -ETIMEDOUT and leaves the
command queued. t7xx_md_exit() ignores the return value and goes on with
the teardown:

drivers/net/wwan/t7xx/t7xx_modem_ops.c:t7xx_md_exit() {
    ...
	if (mode != T7XX_RESET && mode != T7XX_UNKNOWN)
		t7xx_fsm_append_cmd(md->fsm_ctl, FSM_CMD_PRE_STOP, FSM_CMD_FLAG_WAIT_FOR_COMPLETION);
	t7xx_port_proxy_uninit(md->port_prox);
	t7xx_cldma_exit(md->md_ctrl[CLDMA_ID_AP]);
	t7xx_cldma_exit(md->md_ctrl[CLDMA_ID_MD]);
	t7xx_ccmni_exit(t7xx_dev);
	t7xx_fsm_uninit(md);
    ...
}

The only kthread_stop() of the FSM thread is in t7xx_fsm_uninit(), which
runs after all of this. fsm_routine_stopping() and fsm_stopped_handler()
never check kthread_should_stop(). So the thread can keep running the
stop path at the same time as the teardown:

fsm_routine_stopping()
  t7xx_cldma_stop(md_ctrl)
  fsm_stopped_handler()
    t7xx_fsm_broadcast_state(ctl, MD_STATE_STOPPED)
    t7xx_md_reset()
      t7xx_cldma_reset(md->md_ctrl[CLDMA_ID_MD])
      t7xx_cldma_reset(md->md_ctrl[CLDMA_ID_AP])
        t7xx_cldma_late_release()
      t7xx_port_proxy_reset()

Can t7xx_cldma_late_release() then free the same rings and gpd_dmapool
twice? Its check-then-free is unlocked:

drivers/net/wwan/t7xx/t7xx_hif_cldma.c:t7xx_cldma_late_release() {
	if (!md_ctrl->is_late_init)
		return;
    ...
	dma_pool_destroy(md_ctrl->gpd_dmapool);
	md_ctrl->gpd_dmapool = NULL;
	md_ctrl->is_late_init = false;
}

It is reached from t7xx_cldma_exit() in t7xx_md_exit() and from
t7xx_cldma_reset() in the FSM thread. Neither caller holds a lock, so
both can see is_late_init == true.

In the same way, t7xx_cldma_stop() in the FSM thread can flush the
per-queue cldma_work while t7xx_cldma_exit() is destroying those
workqueues.

PRE_STOP can also time out while the FSM thread is in
fsm_routine_starting(), which waits up to 60 seconds for the handshake.
kthread_stop() cannot interrupt that wait.

If the handshake completes after t7xx_port_proxy_uninit(), this happens:

fsm_routine_ready()
  t7xx_fsm_broadcast_ready_state()
    t7xx_port_proxy_md_status_notify(ctl->md->port_prox, MD_STATE_READY)
      t7xx_port_wwan_md_state_notify()
        t7xx_port_wwan_create()

Are the re-created WWAN ports then leaked? Their priv points into the
devm-allocated port_prox, which is freed after remove returns.

The t7xx_port_proxy_md_status_notify() call in t7xx_fsm_broadcast_state()
also runs outside notifier_lock, so the new mutex does not cover it.

In the exact ordering from the commit message, the follow-up accesses
seem to hit devm memory that is still allocated. That ordering is the FSM
thread in the CCMNI callback after t7xx_md_exit() has passed
t7xx_cldma_exit(). md_cd_queue_struct_reset() only clears pointers, and
the port md_state_notify handlers only act on MD_STATE_READY. The
overlapping orderings above do not seem to be covered, though.

Would it work better to quiesce the FSM thread before freeing anything it
can reach? Two options are calling t7xx_fsm_uninit() before the port,
CLDMA and CCMNI teardown in t7xx_md_exit(), or not continuing when
PRE_STOP times out. Either way the notifier mutex would no longer be
needed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218013857.65431-1-guomin16600%40163.com
