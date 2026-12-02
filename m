Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248542;
	b=YB8y/aHDprSysfuGLSsZa5fq82rt/Pb7chZ40ZiXgcVtFhAhzq2iYR2/HGqa/7rbSO2z
	 ax7vAuHaFckVQpD4D8nPJ4mgpcdaKRr4WW0vsfjnZ1A+lXJSGrTas6rX0cRgBLuzgYZ+c
	 RvJ6ta+OnwAE8RLOZJwSzEofx/3qxyAPY/3M11yyYJxNQanGbBlqsCiTQeIR09p0ZnKLf
	 HPduM3/BYEcEC6JjEOBp/I+qEMIAeik6+WaqfcAWa/0B2Kb8Ij81j7XuCk0+FOK2VaVgm
	 n3y+/w8ooiwGYgbc6HSTEnc6kp/yUPgIQbBeWB+irhpjFEloFB2NvRcwb0G9JxEasjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
	b=yR3iQZnnzKFlZAaNdQCEFXcPc3c9bOlQuVzApX81Tv+/aDC9f//yvOi3vJn9QW2OTZbg
	 Jko5aCQcCQ44YBaAdnlKX2aEQp6vA40mNNKlqoLOF3Hd981vUjekrhrGTj/J8bVQr5QEZ
	 +KP8hyyCN7JhaWdtxaVU5IA1zfqIr+O3cJnkuSinNvs668wB7bNtjcBvMD/IPdSQxjtB3
	 7HhIH9g4UCBkPJFtpHJ38BvhLwvoltL8al+XvIeMMs6WUDMIVK13b2vR6Zsik4f7DSUOR
	 4PqmjV2UTAPVPIMqvFsEb5rWn4/8qh8iGFvKfVoL5ulCAFeFy8+lZgTAaC+crWKHJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PHJBKYlO;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97031606A32F
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97031606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PHJBKYlO
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961d90b79so1333563385a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248539; x=1796853339; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=PHJBKYlOIoS4beNktheXZF5U6BHZciicLAhIquS4zVio2XQ6b6ZTCU1l38tzgsTahW
         QTEujorsVlLB/TkH5KybOknw2CEYyihIKf5SbiE2k2WiD5L2FJ8INaq2z2vgDaN2E80Q
         AzKWvOZbm3d8OYIs+baD5BAUAK5nGynXYYQ8+/sWZruxlZrn8FBtdEABiZKtelBhz0ut
         3kOoKBu/AU63EpevtAqSCmxhfeY2KENTl5zbseri1qBVDNBdCLSr1EHqwnFknfDJ4QZ6
         RdpP1E+cJs36yTCTbnytGZhfo8y6JSTddO2zxgOaHjQttZ4LdwmWwtFQ6/NJOb+LA/7z
         /lag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248539; x=1796853339;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=H5FxNa9rLXWsXiQoR701K7m2QqF3q8Ub4TRG0qEK8ukd+jJ04I6CQWDCWPW6Bih5ia
         8/X9DgmIEhkoM2uLaGaRiTT8VVe2GtP+BjRxIg6DvoIN8n1Xh6kFRICONb0a5rn+773X
         +7lqQJvCIgADkAmeAkW8JpPQwKCwXZDtYNa7mHP6gQDw4Ix12c7PGlBgjzgLPktfaMQ3
         8L2q/fpalZnu0gaQhLoTXFeIjXIQ9ikNNj4b2T6Bmg9e6stITtZnQ72E5rMwLmoH5AEW
         p1Ii7W8d8LfgVlOM7Mk8uFH428R42wK5SEiLx6HpFIYYtBpSUSYyZ77iqXddCrlPM0sn
         s9Zw==
X-Forwarded-Encrypted: i=1; AL+hErFLdvwFdid6QRWiiQOax8ASr8zctXa6S36SrmfO3+mTlwVmfl8sMHkqywqy+Ic1cS3+jJVm3pQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ujrFu54TZEXM/gyAo1THoKJqExM/DZCuDuzSPgQvDotJY17cK
	/76o/+0CzoWXPjdWu+ZvFQU0t/13LvS3cfgA57UMY06P9nh8KPuHj5akeja4e9YCmyU=
X-Gm-Gg: AZFdTZf9tQlFWIwICjCx3J4J/9OVdiPtAIXch18eYOkVgRbxRODjnQ/8ZzWNZEVGkCG
	yJ+BkmIpzp/MLlrcSS/2fMxd/1KJExBqKZA3Ms0SqLmgBCYjAjQHPhN4CMzEst9e5fBLH2gvJfx
	6vl9HBsMWjV40xKrRk+aikrPHXl/pHj4qCYE4mDfnpf10+EBhZ8Ub/oaymPtRz+Z6hBw74iq1XE
	9MeWF2ETqmAFvvI+LSJ8oxM5CNY91UKo5Drnrt9n2y83L9wBh1mBD6DYUhFW/ccvuIzwuo7aZck
	lpAOGZ33q5ZHPqyNLDHfOnGC/miW9ISvacPm7HMilha6ytbiGy+Bi81jZVg1HcJGbOJjPZi/82v
	6151d9wEjUpJBtHFDrz07nSzRJwnqNBJ5PPyGMxdnszXcMdqn555+la7lYGyQW0XiJI2shWAtjy
	DJZpcNgUKn0Nh82wUaFDnuvbrfQRUoRDS8jVGKfrdCg2VlRGzvPMAHzn6yXzA8JrPmPbFaS0Pp+
	5jHx8+++x+kUAvTCl2A7mZ+tDdfJzWBNNsVAF/B/a5/qDcrWbK4REuXq/L+k8/aiOFwE1FFHXYA
	K34C2oa3CR8ibDO5Ggbfzw90uBjkHWrmfAHbO1WON/aEUz9J7IzQJyaZhKjl6IZR1HgPa0XgpO4
	kmF+YY/I=
X-Received: by 2002:a05:620a:199b:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-949ba9a9672mr7660985485a.45.1796248539406;
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ae74sm3175677985a.8.2026.12.02.13.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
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
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:55:37 -0500
Message-Id: <179624853710.2841792.14507225594659927444.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> KSM can add page table mappings to a KSM folio without holding the folio
> lock, and only makes them visible to rmap walks afterwards, when adding
> the rmap_item to the stable node in stable_tree_append().
> 
> migrate_vma_collect_pmd() finds such a fresh mapping through its page
> table walk, locks the folio and replaces the PTE by a migration entry.
> 
> But when restoring the migration entries, remove_migration_ptes() relies
> on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> 
>     ksmd                            migrate_vma_setup()
>     ====                            ===================
>     try_to_merge_with_ksm_page()
>       replace_page()
>         PTE maps kfolio
>                                     migrate_vma_collect_pmd()
>                                       folio_trylock(kfolio)
>                                       PTE = migration entry
>                                     migrate_device_unmap()
>                                       remove_migration_ptes()
>                                         rmap_walk_ksm() misses it
>                                       folio_unlock(kfolio)
>     folio_lock(kfolio)
>     stable_tree_append()
> 
> Consequently, we can leave a stale migration entry behind. If migration
> succeeded, the migration entry will refer to the freed source folio, and
> waiting on that migration entry will trigger a use-after-free.
> 
> Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> 
> This has medium urgency, as it can result in a use-after-free, but might
> be hard to trigger in practice.
> 
> Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: clarify comment; simplify and clarify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could not reproduce a UAF, but i could trigger the stale migration
entry and this just seems reasonably correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

