Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133362;
	b=JYnz2CbzQmf8+pEQdPx5LNOKfoiv1OM6mpZxhFprp0vn2XgT3kkCScVRsigh13Ni/KMK
	 mg8ez8/9ATuo3uVCSwM0+qC57BTWhbBbafyotbJjYLsp9aEGrMHn74foREl0w4fwnFnqA
	 7IXXRyAIpNXX3DNiMVnEIgnoezgkicudS965hSacYKalFZKM8He7/gC5imhlhjrC04+wJ
	 +WBNFpW4LfKkkcG87l5hgxYy7XNdu551e4e5P7rIXu0S9SU9Y+bCZeKbYXttykBQiIARG
	 rLDTyX0G0PHpJB984MzKosy340HN4nlnNRHSvI6V24OADcnz18nOfeuRgBVPRj2m9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
	b=lP+7c2NdNuKhpUCzKS2ti8cStq6q98FBibD3vz5muC34MT9EVBVKEnQXBV2KdbXIRJVR
	 Pv66dOrNP8JQaFro1kvPxQo/NGO+ZNQIanJz3dsODir0uM+v/ea+5l00zbCxQThXoOt2z
	 USXMlFamVxzuBQmLxbvCgGTyGz1ecmk686S0sX0wqOZeo74k/34Cqz8VaFMua/LcscP/D
	 WVli/4HBimv6/0ebsRPHl/BdMSEsug4x0L6+4yJuOCLxEZhr4UQb2ZxUVgFdXXdNzw/WR
	 UOk6ezvDAS9IRtysnTH8gTxyuYialFfWqzEdgQkfnsBNph1yd0Q838v06LpOgcqn0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rBSIJFmu;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA893606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA893606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rBSIJFmu
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92130d3ee15so104837126d6.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133361; x=1796738161; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=rBSIJFmunSd5SuWoPX0MhiKxndYMCbHADvkwMqeWsXGeiaivBUDKDez75WqHPhE2C/
         PmruRkn2NC+8Qngqm/WcqwvjXtvZgDw4KnK47epduLooVauIs64devqQCSUBTjMgfDcK
         LvpyXKMJU8P8+M7yMGcgjQKLONC1E+NbTTXaYV5VfO6OAcND3nfZccDnMAhGtTofK5FU
         VFn/vghw5e2vH+WQPMkSVegWJtSPRO9hcfZXqLSaZmt84eUzD0GLPb2ghxz2fwK48lu6
         vYf4nNI9YoXhKkAIK+qRiHyb8szVuBfxIb/bOaHTDJL5pUlV2QBfr2yIbeXDoCupEwuA
         6d5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133361; x=1796738161;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=UU1dvNEA2mIDfFec/4S74Kw9IV/hZWtXz+LO8+4+cu+dNiaWJoeqrq4dGs4ZtfOa3H
         6Ee2jylG7XMahy1xuC6IpPRBXZGdYkPApies9bAJpwoF1LD+RNr30bk7x0zk4CpepC72
         5mQNZ6oJAl+8yY6juH0rk6eZkcXJSGJPrBTtoCjRCz4XYiL+AFUWwmPsruiubLnqAFAW
         C+JEnJbcKH6ZKVBpSNQlaRkmx4nz2/c1mO6QIGOTY8K3tl+FLO6857j7KsZCFWq0744W
         WHi7XkOXcUxX+DeDJxbAsyXETd3uUBZpQWR5t2uYH7/znPWChnume9GCFFiT70ur93KR
         TWcg==
X-Forwarded-Encrypted: i=1; AL+hErGEzGkt69u5ujlcAfHw7S5AwMVTttbCaIRkyVEE1Utd9asmjxCFuAGw2oyPlAXUHVvxBTZHFzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HzorT+/aa7k5BrumOngSqChxkO2kRc6z8j4dqIxAx0TA+2mfc
	YDeYY7hRPUZwvsPy3Gf3fmzdlrfa7qYWWkmFEK2luMf8idlSWhjvyALXWzsS92MS6dM=
X-Gm-Gg: AZFdTZfwijo5+ArfkO/pwA15ZPbfTsipaKjj7RqrunrMyie1ADRhygLHObahNaTS0Zb
	p+LY+KGAShp7ucbnKp89f3Od994wK5jYsTPuCiF27Qulgh+5qVVAyQp/67533saGqBkY8xuOmit
	wcyw3j/2KxO3Qtb6R2hrODPyZ6HhxeNGtPJ4UGKQYY2RUazCUaEtg+C6GrGlyBZWZv6kj9uS08Y
	iYnjHRXBrmcZ9eKxI3phcOQFRRM8JZLacQBjUMu/Rx/ODd8yCOohICn8NDg/oukuPW7at6Gyfsd
	VRJAEItQeIXs6I/fClQB0WlG2jhzhYai2SeFo3GdCASuidqpGV16FT+vAK8+L+4aiJYEKj/L4qX
	kOwetP+Kg8+Un/Lay8WuWugtbIM6nwOlKjGpkDTdKFqBaJ9A9C/hgLeTtv2Pnx1SXxXE+m5Syqm
	1ZU0SEzQxI6jgEMT/tNi9aOCofyTy7kzKlHojA4k75i0beruDgWWNMGAc+nBFP7ahLD3ttObkul
	RbItYMwulBPE79Vo0d6lahNhH/baIjGoJTmYD+RGC6ahONqsA0kiJz0BCXkZ+r+UULLQCWRJIk3
	ABzxArgmroc4Ootd6YPC9AtGkk2rpcjiU3+VPbApYneCnRHq9LjV7T8eMmaMwLJcEfGXcyG1rd6
	QifsMtns=
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr711625106d6.50.1796133360461;
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm321574406d6.34.2026.12.01.05.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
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
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:55:53 -0500
Message-Id: <179613335337.412063.6101109255640231969.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

