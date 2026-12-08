Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711940;
	b=EajCd2LvMn0S4o2JtM/B4MnePP3mtGqBYKpRZwCdPVPBdgxyGxVcSvuWPLpQGf4I1FH+
	 Tuq4fcl1dnp9TNR93mELCiUBX/MejrEsBMftjIhv8/0yHnBSwsfeaQvirWUEy2iKaZ358
	 sNWovtg7UE7qrfiri+3tCLmWoAORnoOKX969Atoh8ee9TgVAoaqaW5IwO6gr8kewwiTgW
	 yUMeuldzG4MQF+LyFM5NpnEfTaRAijEXi5y6Mrps4koG1o+NMlhU/MRMbvWdAlNna/gI7
	 OTscXlEgSKYliNtG3XXzVjsmVnpfxwDC1UJSmrKo1YYkKgiw3G2kDJBfVlnULgi28cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711940;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zUjLCFYPa2Pwra2J3RO+noek+XKzxSkdziHbiHuHbrs=;
	b=wIdX2tRVfk5UeZpxInfSozJPqGcclws9Mcmx76FaKZgzPkV5cB2Vn6VYb8AdC1sS+VNw
	 KC6sKhnAj2FvjZ1VFMA837EGbJtPpoTTDl/0tGL+vjf55RdrLAF0Lc6CeUqKXQRT6buVk
	 MW5iXebvXn7E2lhV5tz37rSKXaS+4UoPn+iCEazP6LHuQkU3I9Jw1ZaIArFqAxId3r5u8
	 H0Y4lGQlLnEMq67Jio3t+GtqPxXXY82kqWiuFQSAdHrIwOc1FSs76VvQ40EStUV97rm81
	 rCEVCULSegJDi1YObwtAIFZR0hM4RcDlHc2of/rJ0zUZHOlJ+D/E2RSeqo/eUY8pTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tjs2w1cX;
	arc=none smtp.remote-ip=95.215.58.62
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48983606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tjs2w1cX
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nVlpZeFTJ73kM7EnMTn0vpx8owqp6tEN5iT5aUWsS7Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711938; v=1; x=1797316738;
 b=Tjs2w1cXnlMfkiGTRa+lPi8vpdDANEgKYo+vsBqqP3ZekOCWfG3b9/qc743IFpJFNmkpmCMy
 rQ+MTYn4nGYin6UWtPzm3Ho3BoveNv9J1ViSAFvdf6S1vQj1ZPYACKvK+UDjRVCakFn7NHRYC9L
 Uw+O2WUUnqup61h9cZcYCDR4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 63d3fef28b7e8483;
	Tue, 08 Dec 2026 06:38:58 +0000
X-Mizu-Trace-ID: 63d3fef28b7e8483
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: zhujia.zj@bytedance.com
Cc: lance.yang@linux.dev,
	akpm@linux-foundation.org,
	mhiramat@kernel.org,
	pmladek@suse.com,
	senozhatsky@chromium.org,
	atomlin@atomlin.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Date: Tue,  8 Dec 2026 14:38:51 +0800
Message-ID: <20261208063851.94364-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261207122422.23923-1-zhujia.zj@bytedance.com>
References: <20261207122422.23923-1-zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Mon, Dec 07, 2026 at 08:24:22PM +0800, Jia Zhu wrote:
>Hi Lance,
>
>On Mon, Dec 07, 2026 at 04:34:38PM +0800, Lance Yang wrote:
>> I'd expect such cases to be fairly rare ... A blocker has to be hung as
>> well, and we have to run out of budget before reaching it.
>>
>> If you're worried about missing those stacks, why not just set
>> hung_task_warnings to -1 or a sufficiently large value?
>>
>> I wouldn't expect to see hung tasks all that often anyway. When khungtaskd
>> fires, something is already wrong and needs looking into, regardless of
>> budget.
>
>In our production fleet, tuning hung_task_warnings up does not really
>have a sweet spot, and khungtaskd's dmesg output is often the only
>surviving first-scene artifact:
>
>1. No safe "sufficiently large" budget on serial consoles:
>   Production servers typically run with 115200-baud serial consoles
>   (ttyS0) for out-of-band log collection. When a hot lock stalls, we
>   routinely see hundreds to several thousand tasks pile up in D state
>   on the same lock (e.g., 3,000-7,000 waiters on a directory i_rwsem
>   or cgroup_mutex, pushing load average > 3,000). Any budget small
>   enough to keep 115200-baud serial responsive (10, 30, or 50) is still
>   exhausted by pre-existing waiters before reaching a newly spawned
>   owner near the tail of init_task.tasks, whereas a value large enough
>   to reach the tail (thousands or -1) means minutes of continuous
>   serial printk traffic, heavy console lock contention, and wrapping
>   the dmesg ring buffer (wiping out earlier storage/FS clues). Keeping
>   a small per-episode budget like 10 -- as reinforced by the recent
>   budget auto-reset and summary-line series -- is essential in
>   production.

Well, thousands of tasks piling up behind a lock? Something has already
gone seriously wrong ... I'd be looking into getting a crash dump from an
affected machine at that point :)

We have hung_task_detect_count as well. You could monitor it and have a
local script grab a snapshot when it spikes, while we can still capture
useful debug info. Expecting blocker tracking to cover all of that feels
like a bit much to me ...

And TBH, your reply looks kinda LLM-slopped to me ... !!!

Using LLMs to write code? Fine by me, as long as you understand every
line and have actually tested it.

But for discussions here ... would you be happy if I let my agent take
over my inbox and review your patches for me?

>
>2. Why post-hoc live inspection cannot replace the initial report:
>   We cannot enable hung_task_panic=1 across a fleet (a transient
>   storage stall would trigger mass reboot storms). When khungtaskd
>   fires, either the contended lock itself (cgroup_mutex, rtnl_mutex, or
>   rootfs i_rwsem) blocks SSH and management agents so live login is
>   impossible, or the stall clears after a few minutes and the holder
>   exits before an automated collector arrives. Often the 10 budgeted
>   khungtaskd reports in dmesg are the only record from the incident
>   window.
>
>3. Why a hung owner sitting after 10+ waiters is common rather than rare:
>   copy_process() appends new tasks to the tail of init_task.tasks, so
>   long-lived daemons and worker pools (PID 1 systemd, containerd,
>   kubelet, monitoring and storage agents) sit near the head, while the
>   task that grabs a lock and stalls in D state is very often a newly
>   forked short-lived child (runc/mount helpers, job workers) or a
>   dynamically spawned kworker near the tail. We hit this repeatedly in:
>   - directory inode->i_rwsem convoys (a newly spawned worker doing
>     mkdir/unlink/open(O_CREAT) holds i_rwsem and stalls in jbd2
>     transaction wait / wait_on_buffer / wbt_wait, while dozens to
>     thousands of pre-existing threads queue behind it in stat/lookup/
>     chown);
>   - cgroup_mutex stalls during container creation/teardown (blocked on
>     kernfs_rwsem or writeback), where long-lived node agents ahead in
>     the list consume all 10 warning slots;
>   - global rtnl_mutex or bdev open_mutex fan-outs when a newly invoked
>     ethtool/sysfs query or partition rescan blocks in D state on a
>     wedged device command.
>   In all of these, the 10 budgeted reports show identical waiter
>   stacks; debug_show_blocker() logs "likely owned by task X:PID", and
>   1440648c0fee skips X's stack -- leaving the owner PID in dmesg with
>   zero call trace of what X was actually stuck on.

Sure, we run into all sorts of problems in the real world. Sometimes we
just haven't found a good answer yet ...

As a maintainer, I care about how much code we have to carry and what we
get out of it. A small/easy/simple change that solves a real problem? More
than happy to take it :)

>> As for blocker dedup, I haven't seen a simple way to do it. Adding a
>> cache, extra task references and per-scan cleanup feels like too much
>> code for what it buys us ...
>
>Fair point -- pinning task_struct pointers with get_task_struct() and
>cleaning them up after rcu_read_unlock() was overkill for best-effort
>per-scan log deduplication.
>
>Since we never dereference the recorded entries, we can just record
>plain pid_t values in a small static array inside debug_show_blocker()
>and reset the index (nr_dumped_pids = 0) at the start of each scan:
>
>	#define HUNG_TASK_DUMPED_MAX 32
>	static pid_t dumped_pids[HUNG_TASK_DUMPED_MAX];
>	static unsigned int nr_dumped_pids;
>
>	static bool hung_task_record_dumped(pid_t pid)
>	{
>		unsigned int i;
>
>		for (i = 0; i < nr_dumped_pids; i++) {
>			if (dumped_pids[i] == pid)
>				return false;
>		}
>		if (nr_dumped_pids < HUNG_TASK_DUMPED_MAX)
>			dumped_pids[nr_dumped_pids++] = pid;
>
>		return true;
>	}
>
>That drops all get_task_struct()/put_task_struct() handling, eliminates
>the post-scan cleanup path, and shrinks the helper logic to ~20 lines,
>while still capturing a hung blocker on first sight (including 2-hop
>chains and mixed waitqueue + lock stalls) and deduplicating non-hung
>blockers (such as TASK_KILLABLE FUSE/NFS or io_schedule_timeout owners).
>
>Does this lighter pid_t approach look reasonable to you for v2?

Yeah, much simpler. Still feels kinda half-baked to me, though ...
PID reuse within a scan comes to mind.

And I still wonder why khungtaskd has to do blocker dedup in the first
place. Afraid we won't find a good answer anytime soon ... quite a few
people have tried, myself included.

Cheers, Lance
