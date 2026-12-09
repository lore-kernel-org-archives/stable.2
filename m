Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821622;
	b=zTAuaHuq+4Y5qchC7xvbRZwn6CGg/8koKKWNWeInXNd80zNssYmm4S9fXa+AyXD2VTM2
	 JfN4CTig3g7YUs/fU6uZXwXSJuISVw+wEhpGWVEx+fMXy4H5AYp7+v3GgQe7gS6Dk2NJJ
	 Dju+9l5Knndkg2WcNRTuu+hQPzaJFaLGeC4Wv7d8v1UORHWut8x9BvFZ1LAksDIAS420r
	 meCOINXnTuSmsfXKrv3Ntons/So+IzeDN+FPuA28n0qBDAB1QLC3GQNGgIT+fgniSVvXi
	 fdQMo7BHpwbgLa9xe8RJWEOe312FkJuGNwbiAqycwQwwL0avcQpJqAhcKlJGTaElC5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821622;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TDyedNauQY7Xg4kdqvnomRChVsEISttdX7a00hc9DWQ=;
	b=Ywngi63OFRSQvvDEO31/tVEevGlwxA4m62zUTSJU6z2YGEl6K/NJAuu3AKhDJhJPNbpV
	 ylxOIAPxTJ+Kc/BMJR62scKJxrSLpS8wFN8JwbOCdfJn4t9TttDe9FDupNoecT4oXu7A0
	 3e6jPP4k7vf9xS4yWPnR9vKrDxhk4dpqdAGbQZBCE62ITaChUdES06aDgq8SSjM8HytDG
	 lWD1rkQW3K0jp4BBdU5PyS5FWqucssvlQAFh2rPVnbeLOjmxdlzBKU/EoRSmNWn31MM8M
	 hqgdcjsIpeIL64K2WwhupKSBHsZirYdOEUnsB7pv6jhp+Dl79EW+LLltJc4VBhOqJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpqfqyIE;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55721606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55721606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpqfqyIE
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eAbWQwkZiyeXKDFfrznhB/HDtGhEoE4NNXgWLp5LvF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796821618; v=1; x=1797426418;
 b=TpqfqyIEqTO15X9W+dau6/FxwJX/3+SMB6U5d19hrCwZPVzvN7/USML5lb1AtZ7YoLfU4TkE
 xSXBLYXnZcNpFU0Lh+NTgd7y+00MLar6mFll4vPcTAeFtVSROUXKOu1x5JmVo5G3sAqT2hnj50U
 S43aCeNMblo+vznWF6NK6TXQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e5fbc1d5f7a422f;
	Wed, 09 Dec 2026 13:06:58 +0000
X-Mizu-Trace-ID: 0e5fbc1d5f7a422f
X-Migadu-Flow: FLOW_OUT
Message-ID: <3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
Date: Wed, 9 Dec 2026 21:06:49 +0800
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
Content-Language: en-US
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>, Muchun Song <muchun.song@linux.dev>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Leon Hwang <leon.hwang@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/9 19:50, Jia Zhu wrote:
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker
> task if it is not hung").
> 
> Skipping the blocker dump in debug_show_blocker() when the blocker is
> also hung assumes the outer scan will report it later. However, if
> earlier tasks exhaust hung_task_warnings_budget first, the hung
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in
> our production logs).

Thanks for digging into production logs!

> Since hung_task_warnings already bounds total output per stall, always
> dump the blocker in debug_show_blocker() again, while keeping the
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().

Nit: only detailed non-panic reports are budgeted. We still print
summary lines after budget exhaustion.

I'd say "Since non-panic per-task reports are already budgeted".

> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---

Otherwise, looks good to me.

Reviewed-by: Lance Yang <lance.yang@linux.dev>
