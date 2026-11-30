Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078519;
	b=1jsykiV8RtfML/YKb5YgdZCFsc6NIp4+iXlQmAG+gGCol5Y+G3CzdubJSLHD1WpT8dCj
	 1khf/R+JGu/TkG+BSO9MK8tL/IcB0qLZLguzQzzjRQluySdo0KNbRRk3LKGEVSyU2rgHN
	 sjQraS5OJiSAVFy/ZTkCAqF5LbRM9cY+o0DkyvvDBv0+NhG++fAavl3QLDfGnO1RpMLVo
	 r61ZrXgmrhnCnWlCq3tL59QiecpMuR7jJghrKy9N5MPQfKHnX41CUtmyR6DxeLlBiocPB
	 2SDh16D9JQVVeMuOl4yLHz/AH6istxezpd5ev40xvoK9PsmaDGmgIOVse8k5wO2yoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
	b=F0jJAQxGI0rJhpEJBcMDx7+FuPu9z2vk5/2r5M56+w9zD61TtgL9NIdenkppfvFaJQre
	 9v1isdgSKswIziEfR7MIZ2QE6/eSGKOTjlh2ucw6vfAJhn46efZUZ8ieAXbysP5NiCRFH
	 NiSNbnkk+3E4S1jvoCzS4loBfwQ/pJiTJK50se2I90RhI6sBIK+V3yy2s02YNeiRTDKeK
	 ZnFy90frGL9NeO4j9FPesKgMPVz/yvoNae/bbTG1Jge/Gr7+6RXYfS4YJi2T26Ixml1z1
	 NnAQmci3zQWm77AyRtRu/UaTiiOL7kjrmCXcYTajspuNysOtO+0M8TZlUR4NqmPiAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W84Yp4vy;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD4A606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W84Yp4vy
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94960131b30so1002683885a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078518; x=1796683318; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=W84Yp4vye86SFhU6H/Vf4is25k9K+x5C1srqJFn4NnfJtVtLC3PP5qL8ibM9H2x5hp
         uCzJBgYQe70GN+dDVBOSoBNyFLDQ3hNX653Tszy2WwZG8erP+E0INMQBM1tGqY/+Fjnl
         IYzI9xl+vk/zZD2uKNLn4CYgbVBXYrm2PltieXevE29lPS74MlmZ9HacYdC7m1Y0ba5C
         6Fg2S3iU2k0YqhvE4/5CC3J96i9nJAy/za378EVIckAN0XLRLq7LT8sCUMaGnDH+UUII
         wD4/mxsZyvTHgH7NV4AVzSi8zqpbM/9rtWPy5A/i//T3QsoDSHLhY2yAA+j/Njs/jyiO
         HgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078518; x=1796683318;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=dCj16HvFnAPaP+2qk/cE4rnIvj1e5YWvkhnEVurFHng0gBR/p2FLzI1MGqB/y7sqo6
         jTs2aBMoJv2SvhOKRIAmGEr5DUv6lkwxRNx6KzaJq5wzyrtP5ZDnA+QQSj2ENtaddoSt
         LE+4xK8674D0+O9QratGFTB5sbX3NdEM2rsjtroJd7QM93q3nQ3JJR4veDhCxtMa+lyI
         eAX3wjAzCbU2DcWz9JtTWkU0dORILs1IYWRADIDvB1dizVAXo10mqolvwbDWKDT30B1h
         Xvs0rlEmnZe1OXuhFEU6e4boHxvzqM8t46SiiC89gebmU/6o9pE149lpEqBSN7QwpZYP
         HyOA==
X-Forwarded-Encrypted: i=1; AL+hErHV8pR6uBl4ubio+7XkmxLyOFqDanK3qxbsitI/xz7jyXu+jON7mi3WiE4VeUSXOV4jRZB8kY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9isJgWpqr8wFA39TDDdiBW2CFB14O4tWm2Rr2dqOVjDe7Gli3C
	9nUKtCYLEou3n22Cr/AmcUEB9MktvnEHZYQv5BlGkMIbvRTsXKxKA/n2yPH679A9JEc=
X-Gm-Gg: AZFdTZd2JOEBJ+c6usiRLZH2iA4fmyxdGbZwBEX4CI21d8OGdvFo/SxsjY3KMW4+nHP
	9VzicosfdLgdOuRppOR138IXJhNdWH1RmFf87SVdZoIcQsNzFX3Q5zzEqDuCyagpCu5REUv8nur
	U7fC8QyfiVFnO5m7o4rgOknVd/PInQUciLF/Oh9wjHPH6+wSFwNaDi1Qnp3DxWxtJkx+QvvtbpJ
	FncaKXlLwpFCQUp/bT1BCr/DBC8TirFXSEjbRDdEZYkqMXKFo1mZDrBHN9XjbNBfLqXA0aS2WbS
	ArRxUwevCrtn/nAyQl5NhwTvIvKzoWH/8wvwxlvIA6n1XcokaHQ65jGYz1gfMapK1V8Q9uiMbDD
	Ds1plBLCU7F2J2p9j0V/R38R8Pjy01AF1e5RfykO1NTgC3gbWM2DouO9/FkVwnMXjFxOgTBh02U
	KiJKD+fVvXkVHVAHHrvMbh7cPSp2+Eftg7dnmPEhrQYHaNnqu07jYgF2XNvrinMv402/wKiGd/7
	V/UiSGCwunzPBhMgUlnM686bcFcLQNjhiX7Z5vHAwyRMGm7aD1+hRkgqrpTpnd+yZGTHP9bhYMG
	czW67Lku90C9t0mqy+WOLuQEZLhEedi0n+gaFgSuWMiYKCDKSrrcBt99a35+8DbQQUtPQYjJzao
	ioYDJ+K37IvBE/7xsHok2FJ3VCv4J
X-Received: by 2002:a05:620a:27ce:b0:949:9388:41db with SMTP id af79cd13be357-949ba9f1bcbmr6728232885a.58.1796078517821;
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2422051385a.20.2026.11.30.14.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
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
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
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
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:41:55 -0500
Message-Id: <179607851565.412063.2683253406086915180.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the wrong seal reporting and that previously successful
operations now fail with EPERM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

