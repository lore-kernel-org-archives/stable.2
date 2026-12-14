Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248157;
	b=tbjVHkYemhVq5WY7d/N5rDQutozIgY5pimWQ5xzOAzhzcO5efZkrVpCzKyku7f651klC
	 rebVkT6X2VN4jEs3cwxr3Y7aq26G+ka844HtcgGWtNy+VLGUfW6B6FW12rlZf84Xjrd+i
	 JGWnAVsAMT6mZydUr6MI4DhDe+na38oh5ntJ9KCDiTQamxfB6CoYBPIf6kL6143rsjlln
	 /gAE+vbxwf5RYTmPXUMjesRV9TwZ8Da1VlJq6RPw8zVOG4Ot+9vZegthmu6pKZ8FzdV6Z
	 T+Qzjy85Ibepw6IFZ5I5VMADit+CMsTwBiRnbmOq5M0lYkynT8c43KtMqJ8owkkkSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
	b=3ibUV3eVB9zU8T2Fp/4ofmABltKg87/2R4wsxZQIAzTcfrO2r5tRR8uD/2HKF8EFFDQ7
	 on0/O7YPq+8vr/j5INps9bWAV/MGMYpWC3sMVMTa8lTt9erMevODRltYn2v6Fe+0e+rGh
	 7yWSSys971kI2JV8Wy4spZGmKBdAmypJo3BZQqxr90RCw7jIBVzE0Fws6a9SzsfTel282
	 Ehg7m5wEZUd5lPHyaqaTjrwMgWyXiMdvBQlGEEUqRJJigvkJiqQg/9af69nG+GEAOW6Lh
	 VB+ussr7HvkZEZWWxd7/yISRv6zsDRdWClKref0mhg/nazwvpcWkOyYpm0c5jQvv/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AB4606A33E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AB4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5a373d85so12708391cf.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248153; x=1797852953; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=Qmr1z4+qFACjg/UmzC/57SkbLfRWv+5CYB3u5X5XLwvIqjZakl6MavTi8bPuCR/d49
         BHIuXepSbNp/93hvcV+feU1JKkIXcJ4G+5QXj7kmsB8f0C5s2otaquzHIRxY++HFSlGS
         OPdtGLnQOHCJseVqAOjaB3K4NXRZfDxCB3JJ5Zd/uTuotbO1v7jzWHj9tOpcYMs8+ubr
         8UyrazCbgeaxp5VBEOsIBhXkExawifUKX5+fGPPNP0lqwm28uZUbYseOVqGFZB7AqhDJ
         uU91a4ZguosPa0E5PowqlzdGf5ZHVQPOEMnhg6RbH0D9GWq1T3GA3Dny1iWdWriEn4gg
         dX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248153; x=1797852953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=UfsNUJI+8FMJ/qFVQGuYL/z9o0HJ5p5Q3DzfJ09BQGsDZs2mnJVKohAikaLhPe5OkP
         5NJGJw71Mxc6oxbHp9OS2b5/BrS5IpyoaeY6dXkejgzXXUwuE9xT9NdQURsGXKGsyvuR
         RPtZ8Dy9ud77rpHwjSZzbq/6xCWJnrHT9GQQhtleKs+Ml8eEtbtEXu/Xs+m8qIcRDhQT
         SwXkVli6GGAqI1Awa6DtDlF+c0wX9FtfO6jQtn5lYf8gLMg6+ue4X2nBlmfH9Us4V10n
         9P7hD3g9bZdTBMDxdeiuyID1SBf94mUY/cKcndq12KoOHIKtTz1dk9MozZBpRbraqR7y
         MsZA==
X-Forwarded-Encrypted: i=1; AL+hErF6PrJmrA9yRoZ1vUH5iB8xqV3II2DXJhzQx9stF+l5jHzp2ki3IE/ryj88fMOKx0WUMxVLX2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XbQKktrDY7/fjSbgMxBpBajNGqY8pGRE8uYlIBaOjpd3vTEZN
	DvzOukjMljDpGPGTRPidBUsM1veavCKPJqarzvKrng1ItFAlW94W2Kif
X-Gm-Gg: AZFdTZeGzPmwkYB/9Gd5s+cYn/t+/6sy69vPAXZMTHURbT3ptJpTssZdYwXfL3O3i+K
	eLy+XKcSv0z4LGxRAFD2peYEMe/89sFzZTWMVnI9bPDk9yT3Jz3xtL0dufSLEBK5P6Kj/Rl7NEI
	FsXR8axOqi75hDqBhz5XWHoNGu3Ic5pdMat32CCoyUVEuD6ogW/kS64W26IKtDkXcpe0U6603Lg
	CQz9dz4SCS5ZpEeZEhKwHEmfyknDSmZ05OsAgoPkZEQ4zvAujyw7x9pILMYPDc/e04XhWYHGxrb
	0IuMNo8ZVsmPdom9y38nk06yQ0YUFde5nG5IYg9cAMtQfSp6n/yCS/kv4YKLsw1rauOFm9IXPc4
	8j9/aIHXzS4Cpj+XF78wTAZJHLeLMyKTwDH0fCswtBcJzW7QCg+mYm4gX7P5XgGstbWnZNchvIx
	j92KqnqL55q01rqOjHPfhLcRvVXYP4lLc3xRhTdbxy0z0mWODdH/eRO3kwr0m0djh290+4jYBFD
	6GFl4gadFNnyPaHg242G4ZnqNNXTVllWpzEtEAQj/ABp6QTlOwCDs+8VL0WkB/LsP2qE7uglQwz
	PLKgkM8+pbtkYj2qqtlixNWX8CPTTft84hucVw1u6WjjD+qBqRZp7Igv/ul3
X-Received: by 2002:a05:622a:1923:b0:55b:b758:9c4b with SMTP id d75a77b69052e-55eab57442fmr96456541cf.13.1797248153483;
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda661sm33947446d6.19.2026.12.14.03.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 03:35:52 -0800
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
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261214113136.500509-2-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> padding beyond the requested size. On a 64-bit kernel, a compat call
> with a 1056-bit zero mask ending at a guard page returns EFAULT because
> it reads four bytes past the mask.

I the issue is actually even bigger than is presented, since the window
is not aligned properly I think this also means some nodes aren't
checked.

> Validate only the significant bits in the last word. Keep the backwards
> walk word-aligned so it also checks unsupported bits on small-node-limit
> configurations.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Looks good to me, have a great day Gregory!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Orthogonally get_nodes() was pretty dense to understand, a bunch of
bitwise operations that I didn't really understand :p (but maybe that's
just all bitwise operations)
