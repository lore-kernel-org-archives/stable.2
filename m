Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646275;
	b=cHmBeLVOZzzfqqfkZPC5K2x8t5FNdosULOXLzlWpI48Wh/KEAyENlWY2xFnNu8OiWcw5
	 Yv/Jk+qu6cKaoAfoXf1hjE1yvUHqFl1aLfJoURaTLp8thrAR+dLOtwWmmOskPyPfFrTHt
	 wggAxdwThT2JnGTmi2F/AdQE7WIEH0VXRwow2Z6TlGaAlIJSA4YVzLWhkADTY+up02NG9
	 kjxqzq2XEUWBiMvhLq1t4GUVS3tNPKVP2u+OtMdnuahMKSPsLmewL+R+fXCWYhWL2LF11
	 EjQX8l696OMUjTGi97h5mUQD+pz4urAECP45zHgNuTLFgONtCA3oC1BnMajHTtB1PhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646275;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:
	 Content-Transfer-Encoding:X-Lms-Return-Path:To:Date:X-Original-From:
	 In-Reply-To:Content-Type:Cc:Mime-Version:References:X-Mailer:From;
	bh=9bTkNqGmGHNoEh/oxAoodN+R5tvvEVJfiDYLU4oLA4A=;
	b=E2kOXQI1newo5sDowtshOkt3Wv0tHldS2KgpxzfiLXp+Z9iJSGR6WVx/2Uk57BxnWNXi
	 sgy2eTMyFb7j35Z4bwmj1JVNE8FOCKUr7UrWWfNQ4ogHYisasNAaCBX2o6/bPr5/Dnr7L
	 2kmwOTt7hSLYRm0V4qiB2BCU87VSSyUuTPTVgwSa5bozQnk4sqUWHzeQk9KMjMrpTqfxW
	 IVrnYruQY5o3ZYSiAPbiBbP200s16i9AnHRmjpm/w26Dr7FuJgEfIoSKYLJz0nvwf1ngD
	 On+7U4UL2avpjrOqOodYEx799YYBbUI8omqEXcuqQwlynJjhYSEZXn7wi3/yAPh/DXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AFIHXmsm;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECF4606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AFIHXmsm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796646268; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=9bTkNqGmGHNoEh/oxAoodN+R5tvvEVJfiDYLU4oLA4A=;
 b=AFIHXmsm83Wk/2+IWsbtnrepPIEEtWcrMLIwPsCeIyd0yDGKUz9n0487GZXbqgxs0Rk2rh
 tL8maS6AEyn4+Vnj0XuZM3A5rzk+zmk1VtcYv6mEBiuIm9/iEnFKz9wxRHkLYqUrX/pmXY
 jewCIGxo9FvYfV1VQ4JYS3Oo42yiLvIA30ahX3YogkIhpWjnbplKVW5HHNutK0Dh0K+89U
 1PSyxCU1UR8fDsgQUdWUnEG+DMy62iGMBkDIqMofTNmZj649xVC2t8ywi+vtDqwMoSKyEc
 QLnSzwuSvx/VNM9btn+shkOC/BylhLf6nCATLR9WBk9rrNlY0nW5MfP8P4A6/A==
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Message-Id: <20261207122422.23923-1-zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b16a57a+7a2b9a+vger.kernel.org+zhujia.zj@bytedance.com>
To: "Lance Yang" <lance.yang@linux.dev>
Date: Mon,  7 Dec 2026 20:24:22 +0800
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
In-Reply-To: <20261207083438.84769-1-lance.yang@linux.dev>
Content-Type: text/plain; charset=UTF-8
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207051706.25100-1-zhujia.zj@bytedance.com> <20261207083438.84769-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
From: "Jia Zhu" <zhujia.zj@bytedance.com>

Hi Lance,

On Mon, Dec 07, 2026 at 04:34:38PM +0800, Lance Yang wrote:
> I'd expect such cases to be fairly rare ... A blocker has to be hung as
> well, and we have to run out of budget before reaching it.
>
> If you're worried about missing those stacks, why not just set
> hung_task_warnings to -1 or a sufficiently large value?
>
> I wouldn't expect to see hung tasks all that often anyway. When khungtaskd
> fires, something is already wrong and needs looking into, regardless of
> budget.

In our production fleet, tuning hung_task_warnings up does not really
have a sweet spot, and khungtaskd's dmesg output is often the only
surviving first-scene artifact:

1. No safe "sufficiently large" budget on serial consoles:
   Production servers typically run with 115200-baud serial consoles
   (ttyS0) for out-of-band log collection. When a hot lock stalls, we
   routinely see hundreds to several thousand tasks pile up in D state
   on the same lock (e.g., 3,000-7,000 waiters on a directory i_rwsem
   or cgroup_mutex, pushing load average > 3,000). Any budget small
   enough to keep 115200-baud serial responsive (10, 30, or 50) is still
   exhausted by pre-existing waiters before reaching a newly spawned
   owner near the tail of init_task.tasks, whereas a value large enough
   to reach the tail (thousands or -1) means minutes of continuous
   serial printk traffic, heavy console lock contention, and wrapping
   the dmesg ring buffer (wiping out earlier storage/FS clues). Keeping
   a small per-episode budget like 10 -- as reinforced by the recent
   budget auto-reset and summary-line series -- is essential in
   production.

2. Why post-hoc live inspection cannot replace the initial report:
   We cannot enable hung_task_panic=1 across a fleet (a transient
   storage stall would trigger mass reboot storms). When khungtaskd
   fires, either the contended lock itself (cgroup_mutex, rtnl_mutex, or
   rootfs i_rwsem) blocks SSH and management agents so live login is
   impossible, or the stall clears after a few minutes and the holder
   exits before an automated collector arrives. Often the 10 budgeted
   khungtaskd reports in dmesg are the only record from the incident
   window.

3. Why a hung owner sitting after 10+ waiters is common rather than rare:
   copy_process() appends new tasks to the tail of init_task.tasks, so
   long-lived daemons and worker pools (PID 1 systemd, containerd,
   kubelet, monitoring and storage agents) sit near the head, while the
   task that grabs a lock and stalls in D state is very often a newly
   forked short-lived child (runc/mount helpers, job workers) or a
   dynamically spawned kworker near the tail. We hit this repeatedly in:
   - directory inode->i_rwsem convoys (a newly spawned worker doing
     mkdir/unlink/open(O_CREAT) holds i_rwsem and stalls in jbd2
     transaction wait / wait_on_buffer / wbt_wait, while dozens to
     thousands of pre-existing threads queue behind it in stat/lookup/
     chown);
   - cgroup_mutex stalls during container creation/teardown (blocked on
     kernfs_rwsem or writeback), where long-lived node agents ahead in
     the list consume all 10 warning slots;
   - global rtnl_mutex or bdev open_mutex fan-outs when a newly invoked
     ethtool/sysfs query or partition rescan blocks in D state on a
     wedged device command.
   In all of these, the 10 budgeted reports show identical waiter
   stacks; debug_show_blocker() logs "likely owned by task X:PID", and
   1440648c0fee skips X's stack -- leaving the owner PID in dmesg with
   zero call trace of what X was actually stuck on.

> As for blocker dedup, I haven't seen a simple way to do it. Adding a
> cache, extra task references and per-scan cleanup feels like too much
> code for what it buys us ...

Fair point -- pinning task_struct pointers with get_task_struct() and
cleaning them up after rcu_read_unlock() was overkill for best-effort
per-scan log deduplication.

Since we never dereference the recorded entries, we can just record
plain pid_t values in a small static array inside debug_show_blocker()
and reset the index (nr_dumped_pids = 0) at the start of each scan:

	#define HUNG_TASK_DUMPED_MAX 32
	static pid_t dumped_pids[HUNG_TASK_DUMPED_MAX];
	static unsigned int nr_dumped_pids;

	static bool hung_task_record_dumped(pid_t pid)
	{
		unsigned int i;

		for (i = 0; i < nr_dumped_pids; i++) {
			if (dumped_pids[i] == pid)
				return false;
		}
		if (nr_dumped_pids < HUNG_TASK_DUMPED_MAX)
			dumped_pids[nr_dumped_pids++] = pid;

		return true;
	}

That drops all get_task_struct()/put_task_struct() handling, eliminates
the post-scan cleanup path, and shrinks the helper logic to ~20 lines,
while still capturing a hung blocker on first sight (including 2-hop
chains and mixed waitqueue + lock stalls) and deduplicating non-hung
blockers (such as TASK_KILLABLE FUSE/NFS or io_schedule_timeout owners).

Does this lighter pid_t approach look reasonable to you for v2?

Thanks,
Jia
