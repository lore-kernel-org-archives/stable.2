Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808247;
	b=YS7f8MLpzWjbq2qhmRZvDyKshM+GUsJACNNAbyIOsJJsn+T272Tywp0LkU2OpUBsFc1W
	 nUUqBc0w6KF46FnTz2r/QglzMzeovQdlYtUkoysUQ+0p+ve32ALgBJNboUzX+90VBczfp
	 uD4vpwl3Uuz6AbKMDXxojZ+JJP2hxWk7kpeyc+0ngOPij9muX5baMp2CmdfFjarkE9bV3
	 TWSCNgzGyz3FBtpuc4rh3xMtiDbE3xXlXlJoOjocREtZB7uFT1CESPFm9/W2L7KnkFSuP
	 obhkJ5M462nGlO6s3/Njnslmgp+3Hx4Tj0QXN30Rb+kUlxHnciE5PFmIgLbvj7GJ4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
	b=TmleHYEgD7TCvCN8JKGggdv+C7VoSN/wZAWyx+IetjTXN0V+csr+jxbOKIUaOVYtxQ1h
	 Cm8VWbyMmtcKOXpVIB111gGLuk1k/6YQCem+5wTvFMKNf65fKap3/ydoj//F6rbQ00+sh
	 vZeRF+wcJlyKjvIkcpdtDDwg3GQzOrth39qrTFxspjUzL4pKm3tuEijqv5Gg2YqiDkmR2
	 Ty4xckzRt9eUmm3jfpTnbywuEb8ExfvWVj/jPrSIb+SD0gNTDYbnhAr0WjkdkLrSI639P
	 1eZl9mUqP68gFAj1W9NE3Raf/y/BF6OBzLZ7mUyX08pR7nGjV4C6M1PIDvWY4d3jOsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA859606A336
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA859606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6486575e9.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808245; x=1797413045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=hkseM6Ed96IGScKgGEwspqww3CeBJGH5BZjfmBRb5mGJsUF3SPer1wFAVLQkZdYAqh
         0Y91uiDMn1eGK0S05rEC5MgJuU+M3lLWChKNysuSYsFSD5piirzao6SD7nt+a6ex7gVS
         Liy3rIGgN5wsX9U/DwoTooYK63s9s2ROq6EpvX2HFF5tNa3k4wpEmk0kQMW285B1hQpR
         QGkBvUWVdvs4cHqsn02ck+mgvJ30A1G5qd5hQ4TN/bJz0pjpmt5C1WV7zYYHsvBtznah
         JoOA1j3WS4z9bKheuAOU0YVxyoomAUv9BrKDH1yKr/2wJk6KdgqbebwaePL75tYVVTQI
         E+rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808245; x=1797413045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=TY7SgyihOKfn9AYwM3MYTd6Y0Bzhb4w7RxEzs6Pz0900eswiPvpFVnxzkoaNEp9bIM
         r0i1SUvi/urNm81adPNn3aQZ81rrXA9PnMaxwkJfrBsSpfdU64nMxSgu8HSuizCDc82R
         lEFbCHQuQNvNF6Jv+SNCr+xd1q/gSM5ETc41C7Qv3pbLVZLx7sWhI0as697sCqXx3PDl
         qWLlqgJ584LEAcOBhPY/Lz96+sYlhYx/PP6rxQMfVKVgjpc29u7QT4Fb0nAdOP0JmHHO
         L1rwU4EQ51u1A/2lGDl4nS25sIGJSiF/Nmxz+OuCeSM4HbkxdG8C+b/elHzK1cJG4o3U
         tYlg==
X-Forwarded-Encrypted: i=1; AL+hErGD8AQ52OL/diR7RM+G46WqNGQG74Zwnart78WoF3MR2eZG55Hytl3Cbc1zGyO6Cs/wQIooris=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rucwUw7vUiHkU1heQTKXQvyefMRBi3tpLFdpyo2UmKFKzX6vx
	PaiAaRitbSyb4C/oIGAc1APaWC+q3QbCyhHJItRPFCexHWAlVbTkVPNl
X-Gm-Gg: AZFdTZdmDMQaIGLQHMEkZunU5IZHBCdPFhmB/5lTh4Ss/s0icFVfMfZBVlG2e9dDBwQ
	cEAbJRAqkYeXd5EUoNznT9rkNJB7fK5oKybVy3Hcg9rZiO0k9Fz00uOV1MuucnNGOEzWaAoUtLZ
	dIvuOP4RKviEGBqeAx4gTB9NVd5DDHYQOYLNzAlwELIJEBrn2MR87GfC0Ib87xqVhwa7Rz2RWYf
	1UNBJ8DjDecPudEx9UTqm8jNUSZ7dbbAn+xHWTlxPJDMNSN0jnMmr0TjGWjcCkAcfL2K5qr9nnq
	Rd+UVqSMX2KlqZuR/BNYH3qvj7HJJZhL8zYnlXmPOzEsmgTqNeEzOgzpeeJBDHPzaGAqLGRR7Ii
	dzMB8VGbqBHiQi7XwifCGMTootE+4/9uzrdIB1iO66WTwq+F6/YwytHotQm8g504AO9MsG8uzvZ
	xccPTZsf08qkNa+S9vmAXmN9KMBfCR3jZbvksu57L3hGIh4ejeVgaYVKinXLO5HGW89XHlOqv66
	e5waKWclWtpBeuU+nm963/mrr0tb38ey7DFG6CbMllLLtrIidNo4SsXgHAJerCQ5Ngaysuzzkny
	chnOdoTFljZlG5szw+AGLVPGwT7MxJUhLP3rP8EVOQDExnpIOxykzTol2dvtBG+sVl39DvVJ5w7
	J
X-Received: by 2002:a05:600c:198a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc0ed0dd74mr34720085e9.3.1796808245012;
        Wed, 09 Dec 2026 01:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm32988415e9.2.2026.12.09.01.24.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:04 -0800 (PST)
Message-ID: <6c69d72c-9dd5-48a9-8b68-09f37c95eaaa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:01 +0100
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
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.
> 
> However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
> overflow to 0.
> 
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
> 
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
> 
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
> sharing is not supported.
> 
> This has medium urgency, as unprivileged user space can stall the system
> for a long time on s390x.
> 
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
