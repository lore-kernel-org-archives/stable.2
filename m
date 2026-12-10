Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888296;
	b=Q7Ae69icfNJP2eIUCm2aonBLjzrtgh7BFZmJnjkvvSQ+GlPIZAUXpqi73LXIjb1Qg4uX
	 Sll+xO/tBwH2cjbOI8ANettAx/D66tebGmnmKfPIKJEq71QMeiUCoC9/QphEtiscngkJa
	 8zkns17yt66CMsnynZ5PifryrbGRcKSgugNlrHcMZeAtVXdJS2pou1PaMtlSdA9CQjHU2
	 pVn9Y+4kmSjxN507cqMoZOouoVlfQM+x6WUhNrMyJl8WnqveHp0InEVQRVRJ/fv4T0iVK
	 dN/qZwq9b3qyHtMV7D78FQy6BR6VnCt77QpHKolqfiWsx8SfzfA2yt2fRACPnE3mrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888296;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XdnSVbQM/1sVFgWysKDQDHzCPF4anEipbU/VOjXobuE=;
	b=1i+T/q+aKYugKgKi7hRZKipbM+a86UeicZvayqbotWOwToyIfBcneMd8gDMUOxendOFc
	 ehMddqhkcrtexHI0ciUyz2OxwKdGdj8WrstrBx2nJ64qaJGF+fw6ynraJ+AvuLkWoo7EN
	 /IVVZsAWm40CqTf9cW4FwuOQvYuNdHd/yHvjripAvTKJENgInuI98xxu5Dppk/0FOgNot
	 5zNkk5928runfJ27OSYPhvp4TFRwnrvkHfZ+gSH0eeNsiba5ay5OGw4ZH4sCYwTSjpf7s
	 HdPuANb95wRcU3k5lcEDIWIxPoX7LgBl5mDnhxZ6nVWxpTwxjo4XDjlgs9GLwfrVGXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L3rmab+q;
	arc=none smtp.remote-ip=91.218.175.100
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E229C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E229C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L3rmab+q
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d1LSvKZtZGPzi2+2VIL/GrPp0uN2v5ShwnkmMCYpofA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888294; v=1; x=1797493094;
 b=L3rmab+qRgVlDOFnUUmYf+meLzpLrB8EZoA94JWvGg6oxpIxEHMfgEXWoR7KvyuBLddy7dtP
 jTvQfrfBJzuYPhw/5ZqOvAiN03xJmbtxLcQXATHaWSrzHvc5m08FXtAqL/cpZyQZshJQUeHmIWz
 G8kcod/obLk+RvelDgKG3U1E=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 585aba0ffc7dffcd;
	Thu, 10 Dec 2026 07:38:14 +0000
X-Mizu-Trace-ID: 585aba0ffc7dffcd
X-Migadu-Flow: FLOW_OUT
Message-ID: <e3464693-9577-424f-a3ce-f13ef8c9cd6f@linux.dev>
Date: Thu, 10 Dec 2026 15:38:06 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is
 not hung"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jia Zhu <zhujia.zj@bytedance.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>, Muchun Song <muchun.song@linux.dev>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Leon Hwang <leon.hwang@linux.dev>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
 <3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
 <20261209222642.9ae664db5cbd51681ea2684c@linux-foundation.org>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261209222642.9ae664db5cbd51681ea2684c@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/10 14:26, Andrew Morton wrote:
> On Wed, 9 Dec 2026 21:06:49 +0800 Lance Yang <lance.yang@linux.dev> wrote:
> 
>>> Since hung_task_warnings already bounds total output per stall, always
>>> dump the blocker in debug_show_blocker() again, while keeping the
>>> task_is_hung() helper now used by check_hung_uninterruptible_tasks().
>>
>> Nit: only detailed non-panic reports are budgeted. We still print
>> summary lines after budget exhaustion.
>>
>> I'd say "Since non-panic per-task reports are already budgeted".
> 
> This?
> 
> Since non-panic per-task reports are already budgeted, always dump the
> blocker in debug_show_blocker() again, while keeping the task_is_hung()
> helper now used by check_hung_uninterruptible_tasks().

Yes, thank you!

