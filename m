Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061962;
	b=kAqI1x1znA1QCsCrwoZ4gCURtsDr77e6Wv1i+e6R03GSranj3XiPWRA/Lqvs6Y67dQfd
	 /PQszd/vVNlgO4vz/fDJ+k1oD5sOgqyBneB354wYJFNziY0NwUZR7w0BKNrDPPpwsXrEg
	 O2ydcsaxPL2eHklpqTr9E5sWUy+wzwAOgEY4RotUcFfBg3ZCzUxuiz7RLN0u/wlSTGkbZ
	 aQoiklQJPRUJ4Y8SvqouXSOtdXszOpziqmwZUTcFnU+efmSyCz7fsqq4t0qqqtQL4L0FR
	 PgqVJtlLBUh+17S4MGGT3CRQsl65FzpP6bkB/viQuj5bUXyB9G1SA2qxCIm2GmamgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
	b=oBTwsDQ6jlWi/Aro1ePY0+BCcRd6WBH9Ka+wCFXoAHj8qKnhTcSJMIdCVoJB4dpO8noE
	 3FausxXMGdDLa17S5miIOTHR+TIb41PaVLmS7JPjwZt5OtyAlW3Wowlrc+y6+CgiThQO8
	 ywNyFvWTzf7Rvx5wERVWAFwT3rNilXUH4VtCavbKrAH3QsXKnS3KK2ncxEajXtmnm+T5m
	 jxAwP/SGE2lHkpDgEBCJhLRw8yGQ1nE5njYUxiDz8LER3yTYtwBMcL3O6vDhCorcUTLfe
	 xeuEv7oEd4BLhgJvtD0bI1bT1aRuMaL7o1htWRdsHXzrV3SHJMTzWmDZbPhtp3cU3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37068606A32D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37068606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AA7S9uJ0
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d03bfd477so121040621cf.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796061960; x=1796666760; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=AA7S9uJ0QXkv2+Pq2FYNTrMX5gZNTms4mZ7e+eR6drZgV85XCQ14UEg2a3l5//ZfN7
         FfFjKYbiqGwE7TFxH05N7eX7hH7JTzh8b2GwIXz9tTTHpmoEAhM2X0esdDoK8pI7p0qv
         aZewK/NNuKyiaSRxfCf3yYXyjWdrBGhHjcusazT7m535Mhc8jYmHbhDLFnPo/BO5aAjt
         F0dvHcprkIGUwk9SyjjRB/9ifb4SW1C5broCawd6lLhBfCf8XXee895UULhquEFc1veI
         yC9AA1JlnF4OsUJVHzioNV0PGiZasrXWKcwyH8B0MdHjK6DEclUUU63MCOJLSHVLt+34
         6lHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061960; x=1796666760;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=SgIxKRbQHoqRqZRf+HhHKdLp/MChxgmINY19Ylg7ZGgfQ5rO7MnAU0BzETiw9xz/c2
         B8nY1MzNukYw3eDsHELOaNIYd4uoC+SHg+bBrJqvR7VtVzphfeVWDdLPc4VH9/+uVr1Z
         whgIdtTR3Vmdfo19R/MCq+GTveN9rLtAu+oPW5DBIgIakesGXuItwD2ZTrPXlic0Bq3v
         Ysvafy9+9/GIClWmk5YNGfp1V5OuzEkyfLXtIvCikXmw+xg69/ntbJ73oFiBlSFu3xOw
         mYWEP/t7NyFJzrg5yvUelfiekuOfZfudt2Uhf21N0nrl84YCPphwb3QSVL2M/ey1ppnP
         Fxdw==
X-Forwarded-Encrypted: i=1; AL+hErGS2phrB+2DgCFrEODW/9PMbXfs12vhpOQdAfX2rIyOTHGyqemzSfvSC4a8OFQ8a9Q8Vi9mwo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hA7ydkBRINki3SlU+9LQxGD/q8mHN86aecAbodd3cxVinQ6/B
	1pTkTWSVEu+BLH7jvdGVmTeETvO1zqouacpb9BQWxsKNWwlTx5mmHbNPkNMehkzg2tw=
X-Gm-Gg: AZFdTZed3LxPaTOx1cLyWKnTdHN69IS1OVyz7z/HVXXOmPnVzL0L90+go7eSmXkBQpQ
	VfTvKJkuI7eVnm/h9HP3KSAPrCI7ZWGwfNbhYc9YlRZYNHOTcW6/VOs4G0caGqkjpE4VhhG95jo
	GsbBDkhZOoo17htbg1TLUZ4K41ibXgoQC8rW1dUH2rMaTB2tgDVZTzehPnwzK7j4j5bHTDM8itQ
	ZwHjE6iGa99rzxHDLb9F0vBVna8ZFCQ+ljd3Bcq0vvTiKC5g3q9006d+LeuifyvpZbuOEaaLc8E
	9lyU9NQ885YEOTk7mWI/8uPN8ZcdBNr4Zm6FfO608ZHK5i0ubekTjrkVUKsIXSzFzMwPWse/jTc
	3uHoGLuqt+0If/fec6mCH1mYguuXa6GeI+2cPEXVFYPpq4KnywsVqlJQgUwRr8ptGPPPIOwMNo2
	ntrlmci5IXxwhcX3dVCTozyQNYt+kgVcBToA0U2YgxdEGsUJ4LBPmx+j5zSS9yUI9Rk+NteqSPV
	wgz0UJVlIn+XXS3D3ze28GMvOw2uU29xF/MFkWkvBzNhitHRl5FQWCddV5TEyKkYJqgCSbuES1V
	ZRPlH8np81WhKLjSqXY3TcbWw33DhOQ3zfJyvJk03xMKGdnqmB4R36mxiOZNVHPNsJqIzu2ODIV
	EsnimCz0=
X-Received: by 2002:ac8:5f90:0:b0:536:65b5:744b with SMTP id d75a77b69052e-55d76ad1899mr701612961cf.63.1796061959965;
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm135845151cf.8.2026.11.30.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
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
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:05:56 -0500
Message-Id: <179606195672.412063.17561164874502119.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

