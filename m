Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723830;
	b=zTJv2awtNZanbL+5Xhkl9SKEGSpH0IzrC+gEdjxoVfIzVlNeZ56aYIfDh5K86gCANOGG
	 8Ocrftwp8KmR1IF3A23VpPhs29N0POihgc0fqNpDEgsEFKa2hgwg6iRofBAgGBehI8ThR
	 VbvH4Xv7TZb4i4IYCmaEZltqJdP9tmyQpG/lR8lwG3Ij599gxHoN5tMVY/M1IN3D5TiRd
	 RepvHymmpnAWEmtL/oqTnUNqWZ5V4inrj5uTwzBCKZToEa+G/EfJaVN+nf8q4ihj7EnQ+
	 bgclp84N6c/3ksZi7rGdqbpdsLiEUqzVkteBs3UpjOxpS7LbP5GZ7T1uNElXKxi0/Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723830;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:X-Lms-Return-Path:
	 X-Original-From:References:Content-Transfer-Encoding:Cc:Mime-Version:
	 X-Mailer:Subject:Date:Message-Id:Content-Type:To:From;
	bh=F2/8peDe5X6sdjHoKf/bvyh+vkHHK2MQNDyLJATf4jc=;
	b=2HXxQoYntN4WU74dDX4ayW6mvW3Wz6fSlnDcc5knEMvo3JGzhJqndgQnlivGn6RyX8XM
	 H3zMhmyt5p4TBA+1FysJn8H5rfp4YNFq/+aooi7Aa5LpUcFZN5/r+LQyUVV+IfEp2/xkb
	 YeQfbd1m4pu3YwLuUTUNI0lMvbXK73LmtPmezguO1dvDKkYNr7i9vhIjz7hRx9Xelox8k
	 HyN0mWlGVFndNptIrhyWhsQseA+7nxxv7fBIps4sPYUE7G+IY6ay8aSQV+DznIVjE+UDw
	 uSWWx+0266OOyCKzCDp/EofqzF5vd8eFUkKAi+mRbrcJzk2oISoui5VzV+cPdXADjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Pb9LYHzG;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20034606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 09:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20034606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Pb9LYHzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796723824; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=F2/8peDe5X6sdjHoKf/bvyh+vkHHK2MQNDyLJATf4jc=;
 b=Pb9LYHzGw8rwAWSuKPfNYCJSCPPAPBc89nVBjFqzQ6SrvUl7w2T5LAh4Ft/mYmXq8xomQS
 2NP1A+1MY2Tlta92e1tv6WGvpG5HfTPFplXOg71zPIB4h9rLCWK1JxzWyNwK+dNhEtAfz0
 gsqWaQN/rUepfSpY8eKBVI2tyEUhO6EzruFzC8NdKYgp/+3/4mfFukyhwcu+FxhCD6kUde
 3Uyx1hMhuTMgilUpFKMUZj7K+lO6rPXAjxhNCUbmxAh5df14AcluS4nsax5q1n486Fili5
 mE9majDA+sB6Jee5sLspDSuuO6KujjLRZThdlaNx4TgcRrqhoGtEBlCEUT2kOg==
In-Reply-To: <20261208063851.94364-1-lance.yang@linux.dev>
X-Lms-Return-Path: <lba+26b17d46e+797ba8+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
References: <20261207051706.25100-1-zhujia.zj@bytedance.com> <20261207083438.84769-1-lance.yang@linux.dev> <20261207122422.23923-1-zhujia.zj@bytedance.com> <20261208063851.94364-1-lance.yang@linux.dev>
Content-Transfer-Encoding: 7bit
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-kernel@vger.kernel.org>, 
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
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Date: Tue,  8 Dec 2026 17:56:58 +0800
Message-Id: <20261208095658.55907-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Lance Yang" <lance.yang@linux.dev>
From: "Jia Zhu" <zhujia.zj@bytedance.com>

On Tue, Dec 08, 2026 at 02:38:51PM +0800, Lance Yang wrote:
> Well, thousands of tasks piling up behind a lock? Something has already
> gone seriously wrong ... I'd be looking into getting a crash dump from an
> affected machine at that point :)
>
> We have hung_task_detect_count as well. You could monitor it and have a
> local script grab a snapshot when it spikes, while we can still capture
> useful debug info. Expecting blocker tracking to cover all of that feels
> like a bit much to me ...
>
> And TBH, your reply looks kinda LLM-slopped to me ... !!!
>
> Using LLMs to write code? Fine by me, as long as you understand every
> line and have actually tested it.
>
> But for discussions here ... would you be happy if I let my agent take
> over my inbox and review your patches for me?

Because you doubted this happens in practice, I used an agent to search
our internal production systems for matching incidents and draft the
English for me as a non-native speaker; I reviewed the reply myself
before sending. If the structured formatting came across poorly, I'll
keep it plain, but using tooling to gather real incident data and help
with English is completely different from letting an unattended bot run
an inbox. Let's stick to the technical issue.

The thousands-of-waiters case was only answering your question about why
hung_task_warnings=-1 is unsafe on serial consoles. Even for large
non-panic hangs that exhaust the budget, commit 36dd57d0ae96 ("hung_task:
log summary line when warning budget is exhausted", which you suggested
and reviewed) explicitly targets keeping dmesg diagnostics useful "during
system-wide hangs" without relying on panic or crash dumps. More
importantly, triggering this bug does not require thousands of
tasks: once 10+ (or a few dozen) waiters block behind a newly forked
lock owner within the same check interval, any small serial-safe budget
is exhausted before reaching the owner, while the machine is nowhere
near needing a full crash dump.

On v6.15 through v6.17, dmesg captured the hung lock owner's stack out
of the box under default settings; since commit 1440648c0fee in v6.18,
it logs "likely owned by task X:PID" and drops X's stack completely.
This is a degradation of in-kernel diagnostics, and asking users to
write custom userspace scripts around hung_task_detect_count does not
fix it.

> Yeah, much simpler. Still feels kinda half-baked to me, though ...
> PID reuse within a scan comes to mind.

Blocker tracking already explicitly trades strict guarantees for low
overhead ("a practical hint" in your commit 194a9b9e843b): since
semaphores lack ownership, sem->last_holder can outlive the acquirer
across an RCU grace period and hit task_struct slab reuse. Cyclic PID
wrap within a single scan is far less likely, and at worst skips a dump
rather than dumping an unrelated task.

> And I still wonder why khungtaskd has to do blocker dedup in the first
> place. Afraid we won't find a good answer anytime soon ... quite a few
> people have tried, myself included.

khungtaskd didn't do blocker dedup until commit 1440648c0fee (which you
acked) added the partial task_is_hung() check and introduced this
budget-exhaustion regression.

We rely on DETECT_HUNG_TASK_BLOCKER for hung-task analysis in
production, and losing the owner's stack once 10+ waiters pile up
leaves us without the root-cause trace in the very cases where we need
it most. I just want to get this gap fixed. How would you prefer to
move forward: a small pid_t list, reverting 1440648c0fee, or another
approach?

Thanks,
Jia
