Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957492;
	b=WDsgkDNU6mhGwEq7JSPOSAKeGP9kOsguvUgCqO45XNvqrjrgIFsEytq41cUx/hbc6yfu
	 lwpivAXqGrhvl6VtBf4Xu8O+yi2HYP5ChYSsE6fa/jPSKNMY/7cQH3KA7FZyk64rqGEDg
	 OpD6Ypzy00fVCb97G/NeqjBKgE75dQFhNYwo9msXWt8roq/IKuapnDxj5cxAI/dfftewo
	 TaZty8Zwz+4K0Np25BXf/DglOaSn5cndP1WbdACFFZpe3TM6x4M8jI6C5fgXMdB81pIRb
	 n5WcuDrp98RaOe19yGncFIDIgAS2KKURJ8va6GlT0ZCq9ScZaHgRUqQEPwURkrerk4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957492;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vlaVMbfubQCOY6bi+Mth/TGjPGz7NhTiGCPSS7Xm5Ds=;
	b=byKZx2bB73k2IZDLRAw0VVDeoRgm14VAoOIpkjUyeiHRSeGaUhLCbG8HCgBYSPthfYr2
	 aFCWDpiW58xTiiEEd7mIbcpJSX4kE7MlEbUL9iMAO2momMC0LWD4+bX3+fwe0N++f5sFf
	 oUhag+UNZSFJHIZ35Fok6asqBHJcWVHx5TazVfv0qqzSXB16MLgJYsRWgO7XVntSgkPnV
	 XLqV+oVA5im+0sFc4B9NwYqkgpxYsfu8hZInhL19Apcfd4iEr7/tcc/p3izncBCqdX/ZU
	 +7wdDmwrmVrGvCiLqHzzEJwtkVbSEOZOQ5H7rWMs04fDIW3AU6OALXvhP2AzFrtlt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=un+aE3zD;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5867606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5867606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=un+aE3zD
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ARYTCbCpNZNbXcuyYXTTM6fWyNYS6sMF7pQuC73LbHI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796957489; v=1; x=1797562289;
 b=un+aE3zD+Dp2yqnUeP34W0lgAMINjltaF17pbYVshzkvHpaMoTZOFLDaONAA7DloWZ8T/GOg
 /JixaO6WVEa48YZloiOR6+1EOIVNKBtYh031AaEz97jPlYzthcO6EKCKe9UU2AqTKNeOHdkaYdi
 EgBm9OeGehNKCL8u8MjjTVUI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef9a4c48053a351b;
	Fri, 11 Dec 2026 02:51:29 +0000
X-Mizu-Trace-ID: ef9a4c48053a351b
X-Migadu-Flow: FLOW_OUT
Message-ID: <21eecec7-57b2-439b-ad18-e13dd9d79a24@linux.dev>
Date: Fri, 11 Dec 2026 10:51:23 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


2026/12/11 03:39, Andrew Morton:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
>
>> From: Hui Zhu <zhuhui@kylinos.cn>
>>
>> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>>
>> [LLM-generated eye-glazing wall-of-words]
>>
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
>
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
>
>
Sorry about that, everyone.

I actually started with a short and clear changelog.  But this is a
revert that gives up the performance gain of the optimization, so I
thought the trade-off needed a fuller description to help review, and
I asked an LLM to expand the message.  That turned out to be a bad
idea: it buried the point instead of making it clearer.  I'll be more

careful about this in the future.

Will send a v2 based on your reviews.

Best,
Hui

