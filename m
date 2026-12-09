Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830996;
	b=q74sC+QymawoSzIh2wf++JG/d9aeYpNK1pqzcmVx1Q7qw1vNiA9/APppbFr7UVlQLuxu
	 D43iQDveHURTo4p5ZoxvvXF6Ml3xDe2nqBUP+LaCv/rNn32C64nWOL0xTp2fT++tgMh3N
	 nKtfXgSzy+fU3QiMBmzDEm2wbhSbDAPqzdpQqMvRKan9gZslrcOmQ7xvnaVCZ16iwMFSz
	 Idz1Am8dhjvo06y6YR3xMggJa+lNjNLH5XLkJdIgVywu0E42XG+BVWxZv7CxWuLB5mR50
	 5+tNXKqBTWx384sLetmqsarcpH8krVF2cgVofH5jeNk69K3zMVl7QWeI8WZeO6c5pdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830996;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHsYEwTvhRVIRPt02WuJ/jzgl+zIOUJP90YE8T+yy1Y=;
	b=Lkd1UFBVnrwiHinpKDqV5w4pSnrZXDWzGSSN7iJ6QJtBqolX9aadCQze2q/KwQlGhu7j
	 gsbZ9K+ckVYYZwWPY0pV+AgBQcoE46JXa1z4YVjvJYf8noK8Yun1nziDvxapgeMmXdLjv
	 A+Yi6ctvund9ELCGk7Nk8MzikQTKFgP5o8PvghkeXaSVX4y/rbFkmWKqAiHpWQJmWB78k
	 Bn23NxNVTRozUVIqIUUYV9YyShRmRZCfgnrrRAPb2y/YHbTbUoKp2uNJ/yyMzntwiINKK
	 FNWePHEPryQJauQMHZFH0SqdVs3+p1EI1bIH70NlQ23N0hneq7D0qeE2NzwqspxSgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZSg6SDqP;
	arc=none smtp.remote-ip=91.218.175.192
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8F4606A338
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 15:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8F4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZSg6SDqP
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BPN7eEC4nu7tk2lhEVtmQOnGk7U7GuiIoZCnZM/vp10=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796830991; v=1; x=1797435791;
 b=ZSg6SDqP+snjmcMMvcp2MM2nd+TQ86/q0S3IfXMI8NAYtndn9qk5pcmTIrxnep9x5LzH5GuI
 I4MzB1yOkvVz/ibdGlMq72SBgc1NClFDLa6o/UB+XaEEg4PSdUgBcYjRwW3oIkYiUh1f8qUhcXB
 28ghY7MxdI07a3T7mZ8xTe7I=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ac59f1116f23eae;
	Wed, 09 Dec 2026 15:43:11 +0000
X-Mizu-Trace-ID: 7ac59f1116f23eae
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: Leon Hwang <leon.hwang@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is not hung"
Date: Wed,  9 Dec 2026 23:41:57 +0800
Message-ID: <20261209154232.82285-1-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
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
Content-Transfer-Encoding: quoted-printable

On Wed,  9 Dec 2026 19:50:56 +0800, "Jia Zhu" <zhujia.zj@bytedance.com> wro=
te:=0D
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker=0D
> task if it is not hung").=0D
=0D
Looking back at the discussion in [1], this patch reintroduces the=0D
duplicate task dumps that commit 1440648c0fee intended to eliminate.=0D
=0D
I'm fine with the occasional duplicate dump. The warning budget can run=0D
out before the blocker gets its own report, so it makes sense to print=0D
its stack alongside the blocked task.=0D
=0D
We can revisit the duplicate dump issue later.=0D
=0D
[1] https://lore.kernel.org/all/tfzs3z7yjs6ppobm53hxwjzhhptgq2aqc2obylblz5r=
k7mdstg@bkas4xcq66xk/=0D
=0D
Acked-by: Leon Hwang <leon.hwang@linux.dev>=0D
=0D
>=0D
> Skipping the blocker dump in debug_show_blocker() when the blocker is=0D
> also hung assumes the outer scan will report it later. However, if=0D
> earlier tasks exhaust hung_task_warnings_budget first, the hung=0D
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in=0D
> our production logs).=0D
>=0D
> Since hung_task_warnings already bounds total output per stall, always=0D
> dump the blocker in debug_show_blocker() again, while keeping the=0D
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().=0D
>=0D
> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")=0D
> Cc: stable@vger.kernel.org=0D
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>=0D
> ---=0D
> Link: https://lore.kernel.org/r/20261207051706.25100-1-zhujia.zj@bytedanc=
e.com=0D
>=0D
>  kernel/hung_task.c | 15 ++++++---------=0D
>  1 file changed, 6 insertions(+), 9 deletions(-)=0D
>=0D
> diff --git a/kernel/hung_task.c b/kernel/hung_task.c=0D
> index b8554aedc589b..04376028e7968 100644=0D
> --- a/kernel/hung_task.c=0D
> +++ b/kernel/hung_task.c=0D
> @@ -146,7 +146,7 @@ static bool task_is_hung(struct task_struct *t, unsig=
ned long timeout)=0D
>  }=0D
>=0D
>  #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER=0D
> -static void debug_show_blocker(struct task_struct *task, unsigned long t=
imeout)=0D
> +static void debug_show_blocker(struct task_struct *task)=0D
>  {=0D
>  	struct task_struct *g, *t;=0D
>  	unsigned long owner, blocker, blocker_type;=0D
> @@ -223,14 +223,12 @@ static void debug_show_blocker(struct task_struct *=
task, unsigned long timeout)=0D
>  			       t->pid, rwsem_blocked_by);=0D
>  			break;=0D
>  		}=0D
> -		/* Avoid duplicated task dump, skip if the task is also hung. */=0D
> -		if (!task_is_hung(t, timeout))=0D
> -			sched_show_task(t);=0D
> +		sched_show_task(t);=0D
>  		return;=0D
>  	}=0D
>  }=0D
>  #else=0D
> -static inline void debug_show_blocker(struct task_struct *task, unsigned=
 long timeout)=0D
> +static inline void debug_show_blocker(struct task_struct *task)=0D
>  {=0D
>  }=0D
>  #endif=0D
> @@ -238,13 +236,12 @@ static inline void debug_show_blocker(struct task_s=
truct *task, unsigned long ti=0D
>  /**=0D
>   * hung_task_info - Print diagnostic details for a hung task=0D
>   * @t: Pointer to the detected hung task.=0D
> - * @timeout: Timeout threshold for detecting hung tasks=0D
>   * @this_round_count: Count of hung tasks detected in the current iterat=
ion=0D
>   *=0D
>   * Print structured information about the specified hung task, if warnin=
gs=0D
>   * are enabled or if the panic batch threshold is exceeded.=0D
>   */=0D
> -static void hung_task_info(struct task_struct *t, unsigned long timeout,=
=0D
> +static void hung_task_info(struct task_struct *t,=0D
>  			   unsigned long this_round_count)=0D
>  {=0D
>  	trace_sched_process_hang(t);=0D
> @@ -274,7 +271,7 @@ static void hung_task_info(struct task_struct *t, uns=
igned long timeout,=0D
>  		pr_err("\"echo 0 > /proc/sys/kernel/hung_task_timeout_secs\""=0D
>  			" disables this message.\n");=0D
>  		sched_show_task(t);=0D
> -		debug_show_blocker(t, timeout);=0D
> +		debug_show_blocker(t);=0D
>=0D
>  		if (!hung_task_warnings_budget && !hung_task_call_panic)=0D
>  			pr_info("hung_task: further per-task details suppressed until warning=
 budget is reset (see sysctl kernel.hung_task_warnings)\n");=0D
> @@ -351,7 +348,7 @@ static void check_hung_uninterruptible_tasks(unsigned=
 long timeout)=0D
>  			 */=0D
>  			atomic_long_inc(&sysctl_hung_task_detect_count);=0D
>  			this_round_count++;=0D
> -			hung_task_info(t, timeout, this_round_count);=0D
> +			hung_task_info(t, this_round_count);=0D
>  		}=0D
>  	}=0D
>   unlock:=0D
