Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510105;
	b=QpqZh1z1r06eucfPyLNvOaf92hyR+rpy0g6R6odGVjQUU0YBJ/rRUMrRe+ZZl/9bZJZy
	 /SGxK6S9qfPrSXtvEOT0fH8eASdoSLmEuFBMAoWNZsJ4ayGnG3DK4tfVKmD21m2Q5ZFkc
	 rNPI07s+Z3Q7Y79ktJr7umUPIQCRLt/g/bg2M4a7VRiG3itTKZaCQBGZM+R/B+vdo/UJp
	 xcJ6jfL6HtXSrlmQG5ImVQWK/zAGh9GX7I73vrjXESbqjQxei2LjrUlGTL5ZXcXi6BDA8
	 9f1rtwE0Wl+7jKO1pnKz0fBDbO69j173fYFsyYHHI1CO5P0kU1m162CXnsFlOYzfw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
	b=ZRsv586Y+wUoJLROQ3oQ3BjD5aKZXXsEgApsjkIhzsd6vb7TPQWMg0ND+2HQ9MCKYJRe
	 RgmPKLzxTcbQ1oJRtk3AJbEQzwVuoaa+suaoMctKCv7SnA6tJ/v0DN3HbBFZGsJgmRHh6
	 GKVlyO0DalXxhSNfFM0M9RttfgX4ErDoGergAWv4Q7dwhl/+msrqu5Npz0l/G78A+yZIl
	 z220PcGUhWGIw+/lukMMf+OpuuPBsABl0WpGp1JhnBFE39oZJhI09feEcBBdPDWt1mibi
	 A1gk1rrOfYn0FJe7JjKcMRMrWAS3Y0LLFknfdnUgOTkzGTqEBv6WIWIM7hkq8Xhgktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ci3sG7cd;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AB4606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AB4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ci3sG7cd
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f20b304c0so57533885a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510103; x=1798114903; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=ci3sG7cdkhlLJbmgg4DN8I5edFrFGbBA724ZsPjiPrk8hrvGNfk/f9EgfnZ8wJ8BM2
         XdioZiO2Vh0+Cm51s3GcnoBYB6dFaoqbd8TSB50xsX4m88rPEeG/Se8/1D6Vch4QcZwD
         hxGNpqQaFubxSw7xbcGw/WWT3iPzavvA+h04hIVDNONYxWTkLTHCslP9/zmZKy/ONoJU
         bTtrRv51Zt5Kap9/vMptqwlmr9WBY7QqdN07AhQC59Y9cbJY/a+ybVLdS7Z+f8IItf2t
         kT/FiQ3Caut2ltKWgDEUnAguYpnqhghdEoor5NJK5gUzWo5LEWA612rWx8p6vLfOzJHV
         1vOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510103; x=1798114903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=YAH5vSEefivOkAesgoEQlECpy0N814jYymr6WqGjcBF8qjH2kAzNbgsBDEzDTtOkvo
         UIZZ4LOTqxzKTOUAugkn9hXEjnX8yhg5uMNANbsqpIprYJrDtU6WVCTnQzqsZdr7RJ8T
         I01dsVB1VG3Qh4aT/ElbvwXNrsYfT7wKyV6ytD6eIoRqZXjNNB3JZC62xgjLfI15JnsK
         OzSdsLrxtAEvlKZHdS8Ik2qx/2HwAo/ReEcYMXP+L1RuFPHcU6drx9NoKn7x0rhe5XUM
         evQYYnWVCzz+h7JqkSc3fgPD50flnfERaYclkO2zVsUcfDZQ/JXvtUeIr3NUhnjLEV8S
         NbMw==
X-Forwarded-Encrypted: i=1; AL+hErFJKiLU+rhLQ+QopdUlp4fmuXWErRiV4Ic6IvcTH91h3mCfE/iSmDyhNq7PHeA7su/Ual4rv7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK1oBbRZeUe/lDjA0x3kALBwgAh34GqGMYR1MU4/eHxG9wq5g/
	fa/m+sAAa9A2ZeM0vH4G1QFXYo5LrfztdX8SNqYAVyASJfKHiOJV2uMx
X-Gm-Gg: AZFdTZduFatKurhxBMAx9Y7iqdyUKdpeiEfYhtnIrwVDA2DwZPddD7IP7aANASFdPzi
	6pg/8fRi9mrfhA4W4LJOxwviOzFs3VdsGPr4nCHphQxd01knKEkqKqizqfj02wPYolODiwXJpDE
	QrUBPS1WQplsyDIV1jYTqFd6Hu73wFSWgfwDQDclNhC0Vz6Ht9Q9pbvzNZ1qiS+7lFflxrC+WTF
	8nsmlgDEGtjcLzIEqCMkhpY2w/Ois292whQeVP8iKJOrbo2oItl3QmlbMk30wT2yiTItU9o9p3y
	PrW3qPEYdERFoEnMc1VLQU9YmH/FMfE18177nPXAKEhb/a3myibFhk/oyrTktIIQyKrVLUaRAo9
	mkJM0vABY33Q/gRbo1NXjvXxnU5PZLR6CGSzNMnYZZMLa0GXdOWeeebjbBZh97tQQTwZn+C3z29
	cGmJw8HDknDhSZ0a1xPugj8Kh2verRT7YvPc6UhdBwcWoKUlWBM0GWOSTR1fKeoBEA7Te9b+2I1
	3nDCkUpEyG8WgmiR1TDRARP6W9rOtiSwf8i2kL4cRoekVt/fx8c7/432ashhPGqqfH4ufkGOyay
	EgRDKmCDpHOvvQIeEppiZ2hWvbb6N4ZOBaLX/2JSC3f9H18QEl+hVUaqw2b/dstQmk24Se1gOEP
	pKU2UgA==
X-Received: by 2002:a05:620a:a881:20b0:949:75de:b222 with SMTP id af79cd13be357-94f1161e0d0mr190006485a.26.1797510103119;
        Thu, 17 Dec 2026 04:21:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm42790356d6.14.2026.12.17.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:21:42 -0800 (PST)
Date: Thu, 17 Dec 2026 04:21:42 -0800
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
Message-ID: <20261217121958.500509-10-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
 <20261214113136.500509-2-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261214113136.500509-2-joshua.hahnjy@gmail.com>

On Mon, Dec 14, 2026 at 03:35:52AM -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> > set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> > padding beyond the requested size. On a 64-bit kernel, a compat call
> > with a 1056-bit zero mask ending at a guard page returns EFAULT because
> > it reads four bytes past the mask.
> 
> I the issue is actually even bigger than is presented, since the window
> is not aligned properly I think this also means some nodes aren't
> checked.
> 
> > Validate only the significant bits in the last word. Keep the backwards
> > walk word-aligned so it also checks unsupported bits on small-node-limit
> > configurations.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> > Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Looks good to me, have a great day Gregory!
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

I also tested this and reproduced the bug / fix in a VM.
- set_mempolicy() with a 1056-bit mask ending at a guard page returned
  EFAULT, and
- set_mempolicy()/mbind() with a stray bit past maxnode in the last word
  returned EINVAL.
With this patch both succeeded:
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Orthogonally get_nodes() was pretty dense to understand, a bunch of
> bitwise operations that I didn't really understand :p (but maybe that's
> just all bitwise operations)
