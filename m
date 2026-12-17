Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488404;
	b=xIn5GKY4rJoJ+MjbF4UWQBD+uIQcV5H8vNzIfdLoKo4igMAXz8i3FcjrgLUClcrdmQ4g
	 JBRX/c1BJLQ7rYrCC9BQ/fUgH3t/M2NJm1ixrIfi4/4w/sQBlkeuLibrz5jgAhPaMjToD
	 taycxxkeBrauLOc8tSQhL80a4+AfmlJPqQ1w7/OHH4s41DLr+cmk2zGhxNypPGD34rdtK
	 9+cKJLfzFb+pMiGOp+iCdr6+EiadFYUZ0YFfngyj7yrxTd+vmmBy7vU6K6Y0c538ZRXMP
	 JkwLMWKOkKaTaAgbFYb40M2HBa/7uWOqAYGVSyP2Byqvh6Gdxf6iGr8kq+TAu6Wfkyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
	b=kOD0+dqNAs6L3qDcEGjQJskP20OCQ0mjOvmzHL747RKuCz1PBiwp7/sO7nhuoR9VZrkh
	 gGHWWwYnRYx8Ijjmbvr/vt/ixqRdqAb7wgu0eg33xda/5PqePDVfVpHYY5mVNSAI7biZW
	 3SAZfRbntttNsS8p7Bb3zKsyFJQui1p3KJEdkuWfgOzQHVrQhNz/TN1o76YnThCsFZkSH
	 hIm6GkIc+2uJ7bV6tX7xhP/x7UGdXVMQx00SMDVhJ1Fv5ORCwHBGE5VndlkzKEfEcpGy1
	 qaGkD0nEeYuUjqiaXaEhbyGfRtFtE7A6WQb/6/UUYpWckLjnmy3h4d2XULa4kWrONbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f24f0btM;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3149D606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3149D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f24f0btM
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e717f7c9fso5055091cf.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488403; x=1798093203; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=f24f0btMbYyEXA3x0l2s67vH9dJLPg5Gs8hlpI7JiIk3+6Z2/FGaGYKfoOv/Krra/s
         LVL8cJtzALlTLUFGId/SwpXZpQZUUopCHBOR7/kzfsFtZdobUqVTosw691RKCB6A60FM
         h1iUi2jTeZ38fTRguuFsjEDgFfFWTX9myjfRClBp2wrz+7xp2IOg2UUsagNoJM2L3yQU
         d2Sjeay/ct9uxskzozJHJ3q+ZkQyJpCCvvIF7jCP/UeoqVnGvG0ikZBGceN6+4L305+q
         ZQhX15fV49gfcqiwS11vmQI+/4V8AdYoJCMj6ZLDQxITtEiufIW5dXFLUwyOiONvK4Lo
         NFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488403; x=1798093203;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=igjJhM6Ta7kp81YSP7FpCOlMAiSWieqmcA77sCM4MDRmilE8qwWjqXzQjZ0KIfX//c
         DdCcbLsdzm8rJ/LEX467d1E5KiqxfnrMhY8SzTttGm6OMzGXSoZETl5XxuY772a9MnRV
         yjzxN10NW5Shn3Nft2l1DgTXxBT7lJFY+021578GUQ/YLmDo0VuFeyL3dBdfILrDI6/9
         4T9V5oZ+6CO2moH777WAiGa1N2j6KYkG+zK91C8PkPiplueyeMYtIXmvU7EGH5qMPM+l
         +6X12FIL4C6FckTL9I4Kt+uVdkwOPDeQBIxhzT/vMDb1Cj5FYz5EEsp4IGpgEurNK0ra
         ul/w==
X-Forwarded-Encrypted: i=1; AL+hErFvr/1R7RSXnxtSgNQBGpn9UtANZ+5NcwjpdrO5EphJm6T400MGLMT5l4CC0xW7W+0BUxcc6oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxJVDm0bK4lG/QYgM/LoBOttZ/ruDaUjbETi5OCiwKliUATdZx
	lSYZJQX3izxMgbYk8WU4MaQ3J7tUn8gmVpfYdEonTP9CLsLNoM72ZVL3xinkhzqR61g=
X-Gm-Gg: AZFdTZfS7QDcnDX3vIOIn0DhhEvqvhG1nTyb1GXB79O4T+FEAeg2kOI4yCh10ajIimA
	b0cJGnhtbwSfppCyjU2lSSJlF+0KC1x5YO3HknKfeNf1jV2JS4JyFtdSKf4UUBKTddj+J5q98a7
	kH0fd98WPgHaxMxnYZ2iOZTODWox8ugPi7ex+J5Hei1v3Sl55MoQy2+2CZb6/nx4Hz9LeaAiKMa
	qNxpgt0bvkHMm9JboXClCD56MVJTE68aNNh5GSRoC4Oxpa2fOvqOoKnVkDphgn+aUi54bLKjb9f
	NjiNM7f/f0wyrv18SovD09MaC0uppozuGIRTN+uc1HCe5AeIVym8VkhIyoeNE4iDKlq+5UXGzYu
	6U4BJNo+MX/7KEsljsguHrHD2x0txczOnNEd6PZxZAPQOFAP8vwSbT4GJscPZYRHdzkSyuutmiF
	23BuMb7H6Zk9pU7hBxoTc3nDEyizIXrYiBUojJOjtXLAgeqhDSR+CvoAd0+GYr4chIZCmTUplBh
	EjEO3AVqbjJq8QRkbWYFXbvr1MlipxOAxMVKdVR9bWBWHAiAo/rQKMvdDaErE7xuXEac3He5e0H
	bTWZJwDqaNCHIrdySSz9wVQYv3XzL5jN6FeIXumXfcVzTKJZ0reegvNXMsSX+w+PRArHVt9WLUm
	fyRxGPZFmzE6/pSSk/+LwOtgp2DQ=
X-Received: by 2002:ac8:650d:0:b0:55e:e89:9ef3 with SMTP id d75a77b69052e-56050ae2883mr8413071cf.55.1797488402868;
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm36824626d6.16.2026.12.16.22.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:20:01 -0500
Message-Id: <179748840132.2329398.10969343167292660801.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When splitting a large file folio, __folio_freeze_split_file() drops the
> new folios beyond EOF from the page cache. As i_size_read() cannot nest
> inside the i_pages lock on 32-bit, it reads i_size early, before
> unmapping the folio, relying on the folio lock to serialize against
> truncation.
> 
> However, i_size can grow without the folio lock, and shmem maps large
> folios across EOF. Consequently, a task can grow a shmem file through
> ftruncate() and store beyond the old EOF through an existing mapping, or
> through a GUP pin, while we are splitting the folio. We then drop the
> written pages based on the stale i_size, losing data.
> 
> Let's fix it by reading i_size only after unmapping the folio and making
> sure that nobody else holds a reference, so nobody can write to the folio
> anymore. For that, we now freeze the folio before taking the i_pages lock,
> like we already do for anon folios.
> 
> This has low urgency, as it is hard to trigger in practice. But do CC
> stable as we can lose data.
> 
> Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

This did not seem hard to trigger, i reproduced it on the first
iteration of a (somewhat contrived) test purely in userland that
raced /sys/kernel/debug/split_huge_pages against ftruncate() on
a highly shared file.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
