Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247674;
	b=aCstB9fYqPiWgr1sjE/ayNRiv10D5eWZc3RhwzF+ABXIHMFPbWSh4VuLthe3ikWKWHJl
	 EcuzvVz4F7JwoZu88rmXZmmua46318CTXoWVpIza3U4YjNCdR7uHpt+oBflROW1QCvDhl
	 dB8oh8mS/ouGlev+Sp0hFywkTmqJMiZ1w0KV6YDnUtSRn4N4ZuptmCKcLnhAUX/RA6iYx
	 NcOtRY2/zWN4OXxkzkZOc5uMzF6yULaCB59ltvfUu5DY2sYbST7Ys9j/YNjHJFaqa3Kad
	 H5BExB5G+S8tCo+hPqxWdnz5eB7J0iZKmEG6MHEY3rxlAsBa0LgxHYrnPcvtywkTdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
	b=uIH6WnMBu71ED2ZgZpdTKW5pItybRBJQSARqBnpyhLsU2u+wGSjQWh6C7rkrC9trGuIg
	 VbWirSJo3vhhHVOHM22G5ZMZGLzaV3vvwJ2YqiSHbDZLiSwzAKCyOtcfH3TOWpeDPH5mB
	 PXTLsKV5s3/T57CmcXcrAZj3Q9HvhrDpcgo0Edpdqj7xIKFDorLPNRdGrWQss62d3bm41
	 l5EnNqcnA7g86fLNzYYX431wtQSeB7Nw78K2WOrdVF6K2lfLScxNCzecMXtllpLQ7hnWi
	 PnfMxzAlqp4LWmCSBULAn0h2iIdJYasc9Xu0OQC3TXf2J/tFDL3N+XoAj65jynPPm8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9C5606A33A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9C5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495d543b91so827071085a.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247673; x=1796852473; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=TAIi23Ca2YD4F1Rs72Z/KciWxyCU18n5MWIoFEAfqPRF7oyPFLtGTVJmcl2jmAZAvH
         3blBwan21c1YliAOazkOWgTH5SCFFWbV9jVSv0OeY0q8NDQRQuZdJiwcP4S6kCzcjNUT
         rdIxGKbOEqI3JI/4aCKIkbN0yoGaYDDECpvDkMaX0koWbir35DniSutEsIn7XM/Jt4yl
         qXaNYVIPwA/D11kkcJl2seW04EIXw2OwUmHaygqoIYoldvPsKA+sRF8hkR0GITxOwZZ4
         FUVKv9qVwc9No/4Ki2MOl4kLqAhXTihQHr0x2gexli20YFohrFx1ifO7IQO8HwNWpt+y
         XS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247673; x=1796852473;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=j/o8kov+SG90M2cVennRQ7HfQgZhE5TxdAJTIHZuqddi9O7aLU6XvEHweLFae+Rbyg
         1Ie/vUx2KG9x6RtlCy3V/OwE54BY5EtCTqx4l20kpcwCmXYDmIXUnk/mYVA6knEi/nJm
         QfNhpKNfwUKMLAqAbOGnk8rwkeGuDaw5waKavslaa/dCR67n1Xw2uBN+BOTl6n4BanFF
         6MBygH4bDizHnLrsYJQ5gEy976PnsNMHWP7Uiuw6LDoe06kJX6wiHBwEUqR69Bul34l1
         6yJ+nPwDVQSyI6c4iYGV5llF/UhaGmCjmD5ejIxOYlrYguNLf3kWgBFyzhBUjMMP9T8F
         oPyg==
X-Forwarded-Encrypted: i=1; AL+hErENdpWXtY/Vo3xnbSe0LI0HU+9exa6hAtLKMbAbhoHygOFAost4iXxJGOMg2dV0GotyFw9wfA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gjEaq60s6oOhxrClFv2Ec2ez/fpVSq3J3scu9Mi8fElGZzFk8
	jyuXEP9riLO9Ka0tlD2cDoCfnYn36CjriaRxclttnUjlVKvzUQFz/19E7fY188ez1HQ=
X-Gm-Gg: AZFdTZecrxTIUUqRNvmbFME3tx9SfkTNWCSTCMvyDxtxCx03o1nF+7OvkNnw6y7Xnoo
	Tco7302Wa30huyrOj5X4YaX/iZry5fq/u+C1OWXGAZurWmyu+zql6GM3z6C/ZN7k98z19OJmME0
	tetMo7VFNV5A3qW4s6jl6Zfb7UFDqoqkuuU2N2B5aO4otuExnalXjM2adztvXbNfA8JM659RTBf
	9Ex8wRVkDKmPZEHvKBUGZHDdjGvCO+JAfwmq8ai7nT3GEERD/w8b2+HOfXrk6yhQseyqfb8ygmD
	H5RvyKOIx6znXEc34Bqnkhzl2WRRbGq5Tm/UGWPf7veJywOHzDAtkkti8iMR/3aG6sZc+Thz+la
	9sfwLsaG1Lso1dWsJNZyPiFaeuCec27XQdY5N9z5FzV3NWsIdtbz44wRNrh/btMv0lbjiCUHq4z
	H0CaRe9VOrJPSQINj3VfaCMjnc0itKgIwQhe4TjVGRuo13HUdQEaonZTC1bwhZ5FVlJLTDURHSL
	xR4hPMAeL1F8ILijObHOmqSWrEbjc6LU2xjVvUa8PJuWHh2ygnkuEp4FehCOnB0l1wyq0R39pec
	Vzu/etA+CGLnY0yW6rIb/okGm1wuuaMU7LBLfjRBAg6AOzfGFcIGHJYyBodXxoYDziacGgaLbsc
	PGvzjGE91
X-Received: by 2002:a05:620a:2b9a:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-949ba8246e2mr7380654085a.12.1796247673001;
        Wed, 02 Dec 2026 13:41:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm3193207585a.23.2026.12.02.13.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:41:12 -0800 (PST)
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
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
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
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:41:10 -0500
Message-Id: <179624767073.2841792.12585377635940907983.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the warn, stopped short of the SIGBUS but looks straight
forward either way

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

