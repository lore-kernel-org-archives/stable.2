Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511563;
	b=joYJ2rM4dkF78WAkghtmUqeoC0Ma9FB/x1a9h2Wv6Rw2ZpBBsdZMPPPehnGzEwKjth7A
	 FQ2v+RwOC7aoM8IB0otiEG5iMMtVEgthkz6Xfr24ho8peeAHl4XzETEKMgZfLIrqWDdCp
	 RAAmzaF/xBJlJsCal8Vw5aRUnCW4zGpTLR1YIiC0hmzvHHnxQUVFCpeaoRQuXixhjiKgv
	 ++HQQLVhpjvTE2CnV3Kn4tG9bsh5fB+F/NtPGdlFpHbR+w1gOqsywE3ZCWoFfwr8hwXDB
	 p5VpxZFIAzZ53FlFgEdrneKfPflXZOVz3VsJ2MubZ49EC7vsmDy7ws+wc/BH/6Ypi3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
	b=b2Vr0ZHk+gfFcjWFV4sgE4nGtCViJdNpJLbKvIWrj75rusf0AXbv4x/NRnUFznMFAobz
	 NqLKRsF7N7ij8LPxrAXSi0g87BHM+FTagt4LX4e/6jC8MaozHmcTzDK9gpQueiF4BsUZ5
	 WQjuiw8M8OAuslOodbuzNS1pAQ6kTmwXhaTeJHqwfmZDSapqSUstL6LF1mtaT6IWCbx7E
	 bTrhoIL/Vnr1c3e1DMGogDhj944XiUY7Mi2UpMnCX4MKTOj8rIFqXQoSvjPBkYr219MtZ
	 0HX335buAx5udXQO1VpL3Uy86muCZ/ZM6gOklEvk7hcMumdNTVtr/jORc1L/TdORccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB02606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB02606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92446832f5cso5491486d6.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511562; x=1798116362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=gxS6hURxgpD5tHHse13DW9e36IdZXt6ZU/CwxKabNCz/3n7KtxN6HeKGb24UvsG6y4
         webMeaHCUvmln+mewvtWrUKcn8bMEY7mBKFrNd4qxZtt4iuJynE6xqXEG4FpNTTMZ7mh
         KEXLZQLIS6N+sDifjPkPkfXOau/+74cyjpTkYH4Lvcvq9o/ENajkveVjSX5mIHNCyEBf
         tHOxOPQZLdTePm3/60Yp6LRPVaXWr7nUsfA/sMFTTtFXvuKOp0PgAYe79wDvy5kBPujz
         Wsf3ut3Y+6xUeNh+VhshdcgEAS5ZlXdnU3KVWvFlpMm9mnLTP7fXKrkcDIIUdQE3nmZ/
         4WxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511562; x=1798116362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=1q1y+xjV3AB9awS+LqnR/sQg60We6Vkz8LRyuPLA7GXPJTl9J6NCUZVVJ/cj0No8is
         gHHImrGnoe2XhnyIMPq5EofLWzg8QJ8yI4Z72DRK3Bp8DCnp8Q9wDn7TiNrODaB6dK17
         Gws9KdUBbeBhfkc9TBu4ExDy4vjacUd0OT3MgRJmWXECY4Yso6y3Cswwtg7syQ7d8Ksr
         4WD8csseidBIShEkeJ6d0zjAGZoyK8sxcH/ut8abQ/lvbFJwHTI9CY5CmEyPMni929v8
         aOn67haM5Fm0oeBZQTTdWRPyFmVWPy+B+eakCOlcqJ92iI8HyX+v12QbahR7SE+o2fdb
         dPRg==
X-Forwarded-Encrypted: i=1; AL+hErHvqWrveoqLO4W+7CQG4sTIusFviTz6tfJMbVjsTah12+q+ulO6WavjQZBGG6rcDYIhyJ7WHaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFh2JkfOG8RwtdX4PQYwwSetsFaSQAiIciWF25g+E3GpdpBOXz
	RQadkqNjLS/7hiI7w7TxyzHMGobV499w9S6l2abxlL6Jl0SKrqVFxdJN
X-Gm-Gg: AZFdTZdiHWiNDSifGut7CBUP7CHngS1tObwWmmdtBOlP2NIUwlMnl10l3UN5pgamqwv
	DzH50iZp1yNBvtdlOJ9TLXUWKlXaT/R2brkWHYSHpkqHTVRo1zM1HtP5KjVE+dC95AX7NavtBdW
	rNrczlBOZ7MVVOtdGNj/tiOjD/ATg/+Sq4sFfE9GYCw8zYHUlP6E8YhNZel9O2kCabeCyDxl0RC
	c9oBUSKFoH/uO4aUvuof/Uok37UqQTFmIjFFM/p1wL600zGDQqJ+la9B9tepF8zdNnFwpY6eXnH
	ywIUfJbBCXTowV+XHDtuuoiweuePAaSAuLET3RAw0Eq3PHWg7GkEnsF0k9teXG4cVrmXroma4Jn
	cN9sCfHn8B7C53t7uKq41zI/oBLbOFV8GV9PisijKvZklfuRBdeaSYRixTv4n/lQNre4HY3X+Kq
	v2EVS/kcyQkd0Ahg1i0Cy4e7IKjNcxmycgOeF5c3cnTS69H+6XCqppAGM44uMOEo6rOZEwbWhWB
	Uz1fSrjQDsZfhir76hwVXL45P5Vgm2kAUrkqeroDvqXZdUDe7rmzkneYZ/cfstt55xkqUPyHDRA
	03cZboXztyVYl1uaEGdyv3xvH1+B34FEwZZxaan6d7TIkFqaW4VpBj23cRgox8FmGRc09x+rJas
	x3EdFKA==
X-Received: by 2002:a05:620a:a705:b0:93e:f97f:f245 with SMTP id af79cd13be357-94f122e60ebmr191072985a.30.1797511561721;
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm406375585a.24.2026.12.17.04.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Date: Thu, 17 Dec 2026 04:46:00 -0800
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
Subject: Re: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
Message-ID: <20261217124417.500509-12-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:39AM -0500, Gregory Price (Meta) wrote:
> If tier creation fails during memory hot-add and that node is offlined,
> a tier created for another node of the same memory type includes the
> failed node in its sysfs nodelist. It remains registered after its last
> online node is offlined.
> 
> This requires a new tier and an allocation or registration failure.
> 
> Set the memory-type node bit only after tier creation succeeds, under
> memory_tier_lock and before publishing pgdat->memtier, so failure leaves
> no stale membership.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
> Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced this in a VM by creating a tier with two memoryless nodes
(but still giving them slower memory type the way dax/kmem does)
and failslab to fail the tier allocation. Without this patch the tier
created remained in the nodelist and the tier remained active when the
other successfully created tier went offline. The tier works as intended
with this fix.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memory-tiers.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf619..72a2e6841ff1 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
>  	__init_node_memory_type(node, memtype);
>  
>  	memtype = node_memory_types[node].memtype;
> -	node_set(node, memtype->nodes);
>  	memtier = find_create_memory_tier(memtype);
> -	if (!IS_ERR(memtier))
> -		rcu_assign_pointer(pgdat->memtier, memtier);
> +	if (IS_ERR(memtier))
> +		return memtier;
> +
> +	node_set(node, memtype->nodes);
> +	rcu_assign_pointer(pgdat->memtier, memtier);
>  	return memtier;
>  }
>  
> 
> -- 
> 2.56.1
> 
