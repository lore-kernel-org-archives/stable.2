Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819829;
	b=QfGeR9zxAYaEG7zJy9rg/XRk8q5YcJWNHTmBSEOp06OIEx95+QfTIO8nKQEm/i3Tn4MC
	 Zzrbpj913lTXWcLAqAOKvGQhksaTAbucyNTITUjbBl92ROyoD/7Y8uaMAFfAQwMLgqnHr
	 bUJ53cg0mSCGCqU5BwHfumHQNac60rmYZ79gBLSnTmuSpH1TR06ULnzKDEylp3TLG4g/d
	 4Fz8XQ+2reWYyFKF2ep9V6w65ixB3nWqqmvoHgJ8qUe4cvM0nsDlMmVomI0lJjGCdQ7Pg
	 VDwu8hW9pkYslFYJPxBE3vRxgzGn0RMppmvAbSsRbkT2INNUORWS3gj0xL+8RNxkIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819829;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s6kmpZ20UzWEsttLuZpMzgb84et9PBpWr1358U2j13Y=;
	b=0wRI3EJ5riMUj4/+SurwuRe/+kmsIe2HGCTbuTvnQlC43KqW6dGtdyW7VkQUcfz/MvxK
	 vpq/PhURxoOGV2tuyhXsxZJKx5P1ao1phNToDFzqUMb8TsOzP4jHtWvgXkulOPaoKIy18
	 tHPxpkh264ix/oKhiK1meZ0+yZi4rdmstaOR/+7Sx34wTtQdvs4BeYEkQLQJMbifvfraV
	 pSm5/kbFVNva3JUNRUZMkKMtjTv/vjxTmCDiKEh85hkWpzYAP8/5UgNbLxC9r9ltolIuz
	 CMtAnCxVxA3mDhxSqJ0O3WSnSO8x91RRkUQG9MEFKmPGqCECmLQJkuCtEaL7hpt0Rog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=KeKhp+1H;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GNLsCdac;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79C3606A33B
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79C3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=KeKhp+1H;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GNLsCdac
DKIM-Signature: a=rsa-sha256; b=KeKhp+1Huvzhpr6UAxBsYLDyvAb2lfrydDpq9T1Ox/JRkiWhY8uQfn6jQiUL/+1jr74ZYbNHVSmx3ga6PuVVM1L2MF+9sfddR594Eb3DWVOZTUYOi9zkTdp4gukgtfNLTuTtIJiHxpjPXJCsz3vxgTgfIgDKRCQvlUM+kyJN5LL88FAJge5ppris+fSfWhNcDkFC4BAhNiE23bZM9FS4YXv95t1+9JBfeSDyDL3yJMAxEhhM1dyGMDgpawv7m9ewfAs7Y+YWept+Tou46BixMVwRzYMZA+Wik0137RPHLHTm8n2BrKyrgCFI6WS3PlzjkY2A2MrLhcupKEaJjdHSZg==; s=purelymail1; d=atomlin.com; v=1; bh=J142eNbn9OQ417sx59RbmaAG85NE2JGmSngtUxW0/rw=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=GNLsCdacrpQj3g9qtUhLAZ4RHAtM9v8D8etZ5BrWETfjsNd9aOtlBKvhLyXDnX1sJqtL0ArIGtfq6e3fJacrBS9mqG3M1XMd9ISBI+ORmaFHddu/txBzlMX26EChv7WfTM0PKVJ6Bm0h92/VtrFKobAC4tQHcwGcHpYlCBRLRYz6fViDDOAUW9ACW2O9AR1AwIF48b9G43z+NjJLzdfCjsCRvhPeb5eS86vjS+pU5bRbufusLwa0o/knGo/cLlnNOOv46vcqrXUXfSY8hRSxOXpKbdTu3UgoLuRytn4zwtAdZRA3dPuMDnkP5Tr1lrazdkwcn8weJ+12KP+IRqVbnw==; s=purelymail1; d=purelymail.com; v=1; bh=J142eNbn9OQ417sx59RbmaAG85NE2JGmSngtUxW0/rw=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: stable@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1765877235;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 09 Dec 2026 12:36:35 +0000 (UTC)
Date: Wed, 9 Dec 2026 07:36:34 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Lance Yang <lance.yang@linux.dev>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Petr Mladek <pmladek@suse.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Muchun Song <muchun.song@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is
 not hung"
Message-ID: <nnrexj3r44mrfthfk2rf5aptmna4oimq6g5pz3fa6t6opk4lw3@xqnkgg4twfv5>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>

On Wed, Dec 09, 2026 at 07:50:56PM +0800, Jia Zhu wrote:
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker
> task if it is not hung").
> 
> Skipping the blocker dump in debug_show_blocker() when the blocker is
> also hung assumes the outer scan will report it later. However, if
> earlier tasks exhaust hung_task_warnings_budget first, the hung
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in
> our production logs).
> 
> Since hung_task_warnings already bounds total output per stall, always
> dump the blocker in debug_show_blocker() again, while keeping the
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().
> 
> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
> Link: https://lore.kernel.org/r/20261207051706.25100-1-zhujia.zj@bytedance.com
> 
>  kernel/hung_task.c | 15 ++++++---------
>  1 file changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/kernel/hung_task.c b/kernel/hung_task.c
> index b8554aedc589b..04376028e7968 100644
> --- a/kernel/hung_task.c
> +++ b/kernel/hung_task.c
> @@ -146,7 +146,7 @@ static bool task_is_hung(struct task_struct *t, unsigned long timeout)
>  }
>  
>  #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
> -static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
> +static void debug_show_blocker(struct task_struct *task)
>  {
>  	struct task_struct *g, *t;
>  	unsigned long owner, blocker, blocker_type;
> @@ -223,14 +223,12 @@ static void debug_show_blocker(struct task_struct *task, unsigned long timeout)
>  			       t->pid, rwsem_blocked_by);
>  			break;
>  		}
> -		/* Avoid duplicated task dump, skip if the task is also hung. */
> -		if (!task_is_hung(t, timeout))
> -			sched_show_task(t);
> +		sched_show_task(t);
>  		return;
>  	}
>  }
>  #else
> -static inline void debug_show_blocker(struct task_struct *task, unsigned long timeout)
> +static inline void debug_show_blocker(struct task_struct *task)
>  {
>  }
>  #endif
> @@ -238,13 +236,12 @@ static inline void debug_show_blocker(struct task_struct *task, unsigned long ti
>  /**
>   * hung_task_info - Print diagnostic details for a hung task
>   * @t: Pointer to the detected hung task.
> - * @timeout: Timeout threshold for detecting hung tasks
>   * @this_round_count: Count of hung tasks detected in the current iteration
>   *
>   * Print structured information about the specified hung task, if warnings
>   * are enabled or if the panic batch threshold is exceeded.
>   */
> -static void hung_task_info(struct task_struct *t, unsigned long timeout,
> +static void hung_task_info(struct task_struct *t,
>  			   unsigned long this_round_count)
>  {
>  	trace_sched_process_hang(t);
> @@ -274,7 +271,7 @@ static void hung_task_info(struct task_struct *t, unsigned long timeout,
>  		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""
>  			" disables this message.\n");
>  		sched_show_task(t);
> -		debug_show_blocker(t, timeout);
> +		debug_show_blocker(t);
>  
>  		if (!hung_task_warnings_budget && !hung_task_call_panic)
>  			pr_info("hung_task: further per-task details suppressed until warning budget is reset (see sysctl kernel.hung_task_warnings)\n");
> @@ -351,7 +348,7 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
>  			 */
>  			atomic_long_inc(&sysctl_hung_task_detect_count);
>  			this_round_count++;
> -			hung_task_info(t, timeout, this_round_count);
> +			hung_task_info(t, this_round_count);
>  		}
>  	}
>   unlock:
> -- 
> 2.39.5 (Apple Git-154)

Thank you Jia Zhu!

Reviewed-by: Aaron Tomlin <atomlin@atomlin.com>

Kind regards,
-- 
Aaron Tomlin
