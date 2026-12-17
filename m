Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511412;
	b=yIOX/u6egjrIyzuHxCfgxdwbbhXGvtGMb91sAje3zHygUlfiuiRieqrD9narGJVVZyKo
	 gjgZ8m6VbqFc3Cn4mr3f9E33Iv0CnWIkbAZdmF/Z8y1jV3faPmPT5qVUyut7V3SGZ91RC
	 D2uWKU9xNW+mToou/ZfREkfWC4iSbndEd0f/hFqlpXdfDUWkGiqmGFASLMuOydVEmfhys
	 qs4QcYa1RXqR75a5+rVSu8lMge5ty0KTtBgsVR0mKOV3Rr+1Z0p60jEJSJdZEWTVjlRSj
	 n0A0ZIY5WvHYvqgLGxwRtnjVLMOsmOzV9V1eUpr11mMe+TKyFEpN9Z6SvDAF5et0viw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
	b=W0l7NQyiWW5VViFdLMy3g+FYIv3TnFepeHDF0OHxiUMfHJX4Qzp2ReoiyuU2I/iJ5+SE
	 JzKFeGGFf+yoq5tSaRRKd1mmGGGPQKIe9t1CTtIW+oPaX19q3+60XbMQePnhnLjrOOXlV
	 5cdHhz5z5u4GB6sQv7WAAOAY1w9tV4X0DXdE6XwtlqxA/AGIe6k4kiVN7yx/iRNteEYKw
	 RIpLIUXjaIifQVyZnxXH8/pCdrl7l2Ga2ZjCrF/b1wRPdHHzPMMK4LKjUNJlHwwtSnouf
	 dBGKl65oyguuYOKEv0WZYbPNX9V47OeKWhhnVogJWGMymeqXfYAYUbGVxNwhsq+0ZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E768606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E768606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55eb0cae896so7147751cf.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511411; x=1798116211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=Qp+kN0ccB/zP9Lp0NlrLW3CwDtU9XDfv1vh4cmwgEZbODFsbuZ9R78qKN/O7ELL1ih
         1E9lmrHxK0ojvLR2yCJZaHtTfxdWEVAyTlXlpt4e24eS8kQgW+gMZVaQpoccB30b4orJ
         9zGL0Sf3hJG9xAR6rNKcXeWyy1R3YgJuoZ51MxezcYYgZ3kpkpxL3QCW+HDgeYFhDMfk
         WxbHP41q0ohwfD18yfdbvy44UMaiDGrKy1+gywHQbqWJ8Q+Kz5il3Ta1p59/+oTQQp3a
         3Ue+f4zV+dr09Qmq0o7Oe5ajOM+aOR/d3ZiWkIDTV/YVDbfjq9btu1gZF8iBH0DPZfxt
         TbFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511411; x=1798116211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=U9qG648mXp7tzUVlbsy8coHOI0sJP2Lg7j0dAVM6r6k07pSosOHdIBO+8Yb2DxDvHi
         YmtUCZx8U4DpfknNMMxEzlJDB588qjYKFDCeMhYVX5ixN3yRR36+20ziVTsoEGP8kz6W
         1oSbXUNzboGxc/6IAxJSAJvg1DgENz80qnLKd8BtJRhSMQp2og3ZSYwtSZxA2mQ3BTkH
         dWUVKA7m7/D9L4bDMgIxPlGTYbuv+18bh97K6Pr2onwQLrHPWKqp4D8D8y3cHz9TenZ8
         zM/plkAQtcRHajYKc8i4Z/C9w0eCE9l2EULDnrQSxSgVw2agnJ87kaEGjHjex0XI8CkR
         5WXw==
X-Forwarded-Encrypted: i=1; AL+hErF17pYVucA8egaX2YOlXtSKvhwD8BHpUfCT8dU9PgMP8NuyNAigd1qf6/MGCp/j1clVFegfn9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY5LD1j6pu34II1J0QmoGYfGvNQyTgCT7MUmnS7mL5tWxbtegc
	CtcuF2M45rSxfOaqAyxWl1tlLNX9OMB6aRrsXT77X7fbGJ/NI0HuC98J
X-Gm-Gg: AZFdTZcWdpHXnZg5dyuNac+fParMY5LqKNDSAztUbG7oTN1BWrEk7h0P3+FysGN8az/
	WmOKVQrVayrMAha4Yc3ECwRCdPSjMe7fVt1Czo4n9miJQ2U3KaOsnlQBJ1ZUcVJEGXNKqjpU0Bw
	tC5yo39/6TfuBg6Hi3fRSK7oGBH3ohH86V4QDAMpirOSreXxlOshhtHXrgdGynU/V6ied+ZZRMx
	6TW5raE6ryvieSj/czRAGWS3btfai8tgDm2cW4Bcdh4vcbd2G9mp654TdM0uv7HDIui9t8+qh+8
	ROzRgLTHWKQ7RYbJesK6GQ7ev5X4IJNQ0MMewoBBsYFCdCxUGM9VDu+uXQ/Z/fjiy8+10qpfLu6
	lLMGJAYdFxPiN7ykKtYhydjUN3ijLRXZG1jkIwKZQVSCIzZndeWCyNP8WrfAGpuk3OimsLWHaUU
	0P9ZiKQBCNF2LPSf4XBiaWbGLTAyv8CH728rjjumXd8KiJs4xeoeRrrCha1xrrHJLtH2eWfGeKi
	WknW96rkLaDaYn7wau40zeg6PxhTd8hcu1lDehh6k3MK1TqrW+0amH05tTi/ajbZjFyILSCnTr8
	HWUS4xhNaBBP1Xua3AAM+NIHrjYO36gNOAT2/oofUcRmdJ3YLHjEcoEjniaFhVedQJF6mVQpFRw
	RCNNbjtPsKfoVWCeTj/0tUaYOUpU=
X-Received: by 2002:a05:6214:e85:b0:923:c228:f9b5 with SMTP id 6a1803df08f44-9245335e902mr31112156d6.10.1797511410899;
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm43233406d6.26.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Date: Thu, 17 Dec 2026 04:43:29 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
Message-ID: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> instead of the application's saved mask for MPOL_PREFERRED and
> MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> Rebinding overwrites the union containing that saved mask.

Wow, compared to the other fixes this ones seems to be pretty easy to
reproduce and also dangerous.

> Update the cpuset snapshot only for policies that store one, preserving
> the user mask and the existing preferred-placement hints.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
> Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

I reproduced this in a VM and verified that the fix works.
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 3e751ebe1337..a126c3292727 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
>  static void mpol_rebind_preferred(struct mempolicy *pol,
>  						const nodemask_t *nodes)
>  {
> -	pol->w.cpuset_mems_allowed = *nodes;
> +	if (!mpol_store_user_nodemask(pol))
> +		pol->w.cpuset_mems_allowed = *nodes;
>  }
>  
>  /*
> 
> -- 
> 2.56.1
> 
