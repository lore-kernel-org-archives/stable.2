Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941582;
	b=ejx37Z1hOM+fAU1qE3kUBqgrcNKJaxy3e0l3QEfZ7trSuSGdTgSYhhxzqnEOM2SMCw9u
	 kLHJzFiHzIg6C0HnLV8sPcMO375huWwu7amoiz8Se2F/Z/oJiOLocpqWWl1jJQlhaR1gg
	 B6JP5subGRz21j5EQeHo4dgdKurDkRCSzOQmg4DfmW/YN3iOqoI/qkrKQ6FMiZuaYz7/o
	 rvVIhCu40shG4RuImT14lnuw+efKplNaJOMOd4iA8bNZ2WeNk3yyxVyTAZ5HiH3Ej3e/G
	 qtl06bjwarmnopsz+5e8/4iKzJPyMUfFqIlTy64XM8FAYVJL8snhlAY+EfSInBfOqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941582;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7199eotTsSLmQfmsJfqmmOTGUyztWiRDYweulQee5gc=;
	b=ffRzAkd2qdap//FVY4TasNwrJiN/kTAVoAKf7LfXuZpuXs3XeZqIFtph/8lv3mMADA4x
	 h/P12rCcU3IOte1+bSvTbHkSCit6vZWCa3BVrnT8qUsEIhmJPIZOPuJFRBaW8HXPkEiXb
	 4R8hElki46vlHKgyTvKBoSJimRUW4EZGKnu1RYuJX55nVRcZJ7CPJJ1Qxu8uiq1Se2lin
	 KrgFDL221q2YsACtXvcEolzkF7xznrNeRkPvqyzJI+4CESMSNblQAEWy1OTktqbXn8QQK
	 +bdmI7Zv9EPuWXuZCkuYc1vanuXi0gt2JLikMb7pJVcrpoAvcfT66ETaMU78fMKTD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LQe+CSyR;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4077C606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4077C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LQe+CSyR
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z9+tbwH6rER2i6CI3vc9F30jroiSerA3eubBwbNGwYU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796941579; v=1; x=1797546379;
 b=LQe+CSyRtCTbkirFK5nsc6g2hxwy/sBVQjR4cvlcSGpN3Xw/9oXTtU7Dh3Pk76ADM7xWwsje
 mGXdcw6xWApULprEq6kLAVUGPEXLEDsbQo8Ev9CEH1tOpHzbJ0yxzdUIOMoGl1t7aGdCoqN+wGR
 GRwuv0c5WBwjpzr1Af+8UhcU=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f960c889fb661be;
	Thu, 10 Dec 2026 22:26:19 +0000
X-Mizu-Trace-ID: 7f960c889fb661be
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 14:26:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsm2AJF5bQbWe-P@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>

On Thu, Dec 10, 2026 at 11:39:41AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
> > From: Hui Zhu <zhuhui@kylinos.cn>
> > 
> > This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > 
> > [LLM-generated eye-glazing wall-of-words]
> >
> 
> argh.
> 
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
> 
> The first thing we humans ask is "why should I care".  So tell us! 
> Right there in the first paragraph in three lines or less!
> 
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:
> 
> : A memcg stat update which races with removal of that memcg can be lost
> : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> : 
> : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> : 
> : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> : check and the stat update.  The grace period which the css kill path
> : waits for ends, reparent_state_local() moves the memcg's local stats to
> : the parent and the update lands in the dead memcg.
> : 
> : Disabling preemption across the check and the update also fixes this,
> : but it measured 0.5% slower than the revert.
> 
> What do we think of that replacement?

Yes this seems much better and concise.

> 
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
> 
> 
