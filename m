Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892301;
	b=zdka9RiQnHXn140fOnggG9BhqYnp5EuWxAJ+/cKlrgR7PLJM85q5PMXEaAyIRHn1NLPc
	 PNKT8gC7ysY0Hoqspsm43I9QRGVV0Rb98KVBhurMw8i7tVcgpMdQdnrWX7jTa1xv5pZvT
	 g3LvYE1b31mvZzMCCFobWVwpD0f6zo5xZb7oERb6xwUWPgxYMHdjyWwx6oyZ9nKbn7vjz
	 65bR5/SB5hOtS21Zijp+aqIzyqnu/76UQeyQps4LbFgfr7ASVYfV95MFV617okINh8LRN
	 MlPbqDrRLiwDvznuLW7abiy+4BH5NWIlvgbCjql71Yd9Vev9Uu8FP4uNRHiZEH6mFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u0fSzKUFIInnJEj4Ebcm4UfJih75Mf+4kPWPb46z+9Q=;
	b=Rb+Nv1gGApDXUKdLabqf66+qQfGB18SCsOnxwrwzu9b0HWqBwwWE94/FxRakGbIvJBk+
	 +H61+z56ZzqPbz5GPXLyg26S5phhnuxlQ9isx9alPU3HrL9eYm2ACSmFOwaCAfCKtbEpN
	 lJ3KNK/q0j3ggfXNBShAhJRwZ5U+YwUaA6F98EH6k8PLNZTn7TvnC0GtX8DgZS2puJzCz
	 0xjm905+JQmh6b6dz7kmhqCBAccRnLc7FvAYiQC6QFGSDQ/j1FDEyoTIFVlu7Qku/66zl
	 zDzC4np+RmqWObKhyyKXBQW2GJV9xChJtBX6ip9DnIk5f/oVpeTJbOqTxT9qEUoxjcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vEZx0Nii;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C68E606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C68E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vEZx0Nii
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GQnvixkVSA7xY7aGwLH5Q/UYKdr9QwWJKYu9vtAIMu8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892299; v=1; x=1797497099;
 b=vEZx0NiiyxPb24P/bjWgx67HaqYypeLy8G35eWxwUYy4LJqvMaAeaVDEEa8UUqQRV+N4dfii
 O0DFhkz7Z/WitPVWoMa61j6qEkkUIQKBBsTRtQBfKwLa7uo040rIOuVW+Zfvrm+L8ewgUDlERGE
 MPWb7JxovDHkSS69rNisB29c=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fa395b71e65aa123;
	Thu, 10 Dec 2026 08:44:59 +0000
X-Mizu-Trace-ID: fa395b71e65aa123
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
Date: Thu, 10 Dec 2026 16:44:44 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5A9E637A-7D7F-45DD-8C16-9A7611D21231@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 16:38, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>=20
> The dying-memcg stat redirection relies on a synchronization
> contract: an updater that observes !CSS_DYING must land its
> per-cpu increment before reparent_state_local() moves the local
> stats to the parent.  The original code held rcu_read_lock()
> across the check and the update, and the css kill path keeps at
> least two RCU grace periods between setting CSS_DYING and
> reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
> which drains any in-flight updater.
>=20
> The reverted commit dropped the RCU lock from the fast path and
> only disabled preemption later, at get_cpu() inside
> __mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
> between the CSS_DYING check and the update; the context switch
> reports a quiescent state, the grace period completes, and
> reparenting runs before the increment lands.  The delta is then
> stranded in the dying child and lost permanently.  This affects
> local stats only (cgroup v1 memory.stat, lruvec state_local/
> shadow), typically via workingset_refault(); v2 hierarchical
> stats uploaded through the rstat tree are unaffected.
> CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
> schedule point in the window.
>=20
> An alternative fix was attempted: move get_cpu()/put_cpu() into
> the helper and preempt_disable() before the CSS_DYING check, so
> no quiescent state can be reported between check and update.
> This closes the race but regresses the fast path.
>=20
> Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
> PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=3Dy, classic LRU
> (lru_gen=3D0) and preempt=3Dfull.  Correctness used a deterministic
> A/B race test: a debug patch widens the check->update window of
> workingset_refault() updates and counts increments that land
> after reparenting (debugfs "stranded").  The optimized kernel
> stranded 50/50 rounds (positive control); the preempt_disable
> fix stranded 0/50, confirming it fixes the race.  Performance
> used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
> loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
> order to cancel drift.  The fix measured ~1.2% slower than the
> optimized kernel and ~0.5% slower than this revert (1172714 vs
> 1178173 pages/s).
>=20
> The unconditional rcu_read_lock() restored here is only a
> nesting count under PREEMPT_RCU, so reverting fixes the race at
> lower cost than the preempt_disable fix and avoids its
> overhead.  Revert the optimization.
>=20
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is =
not dying")
> Cc: stable@vger.kernel.org
> Reported-by: Muchun Song <muchun.song@linux.dev>

Reported by Sashiko ;)

> Link: =
https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

