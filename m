Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189358;
	b=TKm7dmxeCL4+kpynDc3xnGn7O8lNVdVTqoXsnRK67q5FUrz8sadQ1pAnJVMdKG4pGHf3
	 2xp6Aed7h4ilzJvvYkKgUCNiRekGsqrkREyWaleMXBqaDrX7lefsTtHwqRad15Zo8tRCi
	 dOVOWx6PNb6afm/GHBe15rcdScqaeQrWXwmWQGwtVgbalPtARRgARr62NqvFfgSoxJOCb
	 odmhUCPoVwTuY0i5VVZmfwE2v5Sct8GVL7TF68oyA49bk4nSIe5vhpxS/JGcWgPltyAlv
	 EWegMUS07eKI6Guu0y2YJv6VKqt8+CffQ6TS1xDmMgNDMcTdpZauqgiw93ONrjmljQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
	b=uBxDfxKjQd1S1aHtd1DHDvKGJ6dRVf5pe72MdBkMp85/4WdKieuA6pY3IlLuQC+V+CDp
	 /oh8xeccipKgNvj8Ui2INphuAdWfZlqB+Ob5bQH/2VRiaI4xCkTY2v3BDU1kkyOP+m4Ou
	 HN+GkV0RPyVNWBGwDQTRMAtTUWHu5gGIv13ZLSp3Ija+1tWDkeDUKL41Z1oSysbP0CK7Q
	 Rljiq1SwE+1vLmyurIAITuALAVxvWj4KDCpULh1rDXH0cXlbw+i4bpIBdbfNmndlbRjtY
	 CJaOIVqmCziTIkDtU9wyXhtiq/PWVUaSuwsn37LM7n8q52A6lo2P/aPqLDCmXyRQKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551D7606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91e7af9a67fso77008576d6.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 21:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189356; x=1796794156; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=cE7XQO4E/6t1FkaTzc+WF7YXYXabY+OK/+QsenDElID0g8NsqbdA3qeR0ud790MRIw
         5DEIlTK75EuMPsvNPqECvtfmfPF3ySour2ltBqnFVv+b+I9TBnRMkCsJsjLxM0MoWaPH
         2MpEa7TmC63zOZMWYxHGKKad6/wVseMxf1euDgrJyvBDIk6APvmUPJYpbpJW5BFIQC5p
         asQmUFpby28DBJYui0A3aJ10DbHqyvAyzV0C1wao5jPseuQOQbhbAc8iLetNMH3ILzXt
         G8T6VILpIpoE+3KH8E8MgMeiT+2P1di2jy3b88rj+8PUrvIfsA2kMWCieMtb9a4+iEHx
         PUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189356; x=1796794156;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=ntaTSRqQR+evSM8uZffk55IPPnH+d4dpZgZCxlxIGhfDEe7sc6WRny6Vb1DuoIMMTw
         WUEgLo9zVVa1gIU3lWaLAN29KcTF1mQUA3Meg6AOecHvUQEWhPZtT3Df9BxYEDxirG3b
         oBg0bWGUITJXOKf7Jx5KvE3mArY0QdZYlaMhofgZeXiZBzjmQf+nYoH6e6W6rgvzErY9
         qKSFrK/oBTy4mdEvtLXVR+4i3JRkjEYhqSU3j3sZrHcMekLqftbVnu2kqTBqDftAf6op
         HOMvS2oULLYeVhBaue4OVWjHV0QAyKZFFtjfq8WxBQTvq8vnTgYG67qC2Eq4y+zutZFt
         hLpg==
X-Forwarded-Encrypted: i=1; AL+hErELdPRkQq5DKXR8q5cigrXoT4LVJ1Ey9ZT+89IjoYvO6pWtR6UwoetKvA3ZpSH222s1RVXSTgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XWOGlMgQb0TRGvICLITE/Vqw4S6RCN+rOX6/ploDW9Xyy3Z26
	fwMO4MvlWlTrvHQ5AVD+z09Ey6F4AwXtZwgXpRFtkZVDiyB/jFM9tohNWKxyv9vw0oc=
X-Gm-Gg: AZFdTZfchdCzYDoKhKjD34Ulths6/GI4DxEBIf7d6bkAjglR7lP+ahO5CQb/rUF5gGG
	2EhnfKmkeNbrYd1gfsGdgRo/Ie9Qf5xWF7rz5vC5STCxQUqcHlekDLG7ASihhj9VbhodzXEISn2
	KMNohaDdgm6aS8xgB/YF7hDodWOl0Mc6i4yHzK1goXeR2aDRBI7q0fNeJWO9G/k8DhSq6/xmfBv
	qyKOQog4hPZeI/1kFm+HwrA7yWfcdohN/iJsciSSgFAJGWIPUO5puJcbevw9Pc0mLzkCygbpgz/
	jdKwhZlzH7yzOP2cqcrtbDB9T8/6cbM2qibf1XDY995D+RKPWRBPAP24RjI/6EKrWCb1UKj+JoA
	ksWI2EWXgnwgBql/zVE3uW5spQ/zAlp35LYvHWUxsOPIUZxs4r4QgXfdK8iOmBKmnaW4HEM62LA
	ZKJSbdJKaEGPU5n2G8JSBv6zZsux9J8WpNJ1UtcwSkeDPS4DaUHOU0qlbad/8M9Hwi3Bj4hl55x
	2aTJY5QoMpEA5qz0u1J35Weu/lxwQnc1+L82Tppym7TpHSDLtGDkR/vCGoNa+Zip6oLen8h4MEq
	zbCzuZ6hGmdDpFt6nkU8Fn98FPo/edvkjTkC0GtSLpiR/DgGoGouhggyVPyz2ZcMUK3U8EVLZYY
	+8BHZTnOIc8MYQT4XyzT2Z86pG0dD
X-Received: by 2002:a05:6214:301a:b0:921:7f88:9ae9 with SMTP id 6a1803df08f44-9217f889d14mr429145356d6.3.1796189356059;
        Tue, 01 Dec 2026 21:29:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241010036d6.24.2026.12.01.21.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:29:15 -0800 (PST)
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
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
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:29:13 -0500
Message-Id: <179618935317.1767256.9826095834122728683.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

