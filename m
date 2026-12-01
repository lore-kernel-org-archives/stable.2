Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132983;
	b=YeLXDeUDrqe31hCQQ3fIRtJeUO4yz2qd0RJtVbgnLCbKZ1PLxcILaiQ9J86ejRmSCL27
	 Cb0MNrt2EDjGx5BZJCygbOP1zsQzbn7zxhmcGMD1IMT34HOckbLPQTfwRKHG21gJ15h4u
	 74MA5xmvAj4CDXVCt1O3qRfUKv1XHYMRLBDPpVWIx1cjWYBHoWBnGeLZBluOFiX84m43U
	 ctuKpCUoXRwCrNszvH4TI8N+2Z2Osid3mPkbYCfJeirFQlZQXpi4hAJ+ZUafMQDFW0D3Q
	 d5//JJ+DJzpxt/ER+grapY7mo6REjgFSnOk8naMpzeczQCSmrdnkbqp6QZhpyr6O4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
	b=auXKtKVcKa5kYeyUMv6IOlRrlZUzTo0U1C5/kgGgQcQZN+En40fMh1PVPiv+Hw1sykpq
	 J65PDCSc1GPhCuK9+zmKz7bsT4Cid+5FVJtralNDQrIKYmPBD36+FZguJ7G2wq0HWFJ23
	 YlC835iURGHRf9lwxkUDiirhbrwvRcDmJHu6lvaVY2cPklPpeAzWRK6/y6V8mx6ZXEyo4
	 ounbxIOb6iI3H2SYxYcxMlBRW1dBsUHgKNqa3LXL8driBDwozZQmwyetXuOHaog8OTAUl
	 l6WOU0R/jP76T7ihgNWdNqEYk/+VZHGL/HfoX7HOcuwFQmsF4Jx89Q+5aGtlcCw96lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=LDYkOBf7;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C35606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C35606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=LDYkOBf7
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d2f5f1e26so127511841cf.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132982; x=1796737782; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=LDYkOBf7HcRN/Qb9PczCaksd43T1XsMfXE/cmb2iabHCrFeATddTwWrJVISHHNJXGy
         rVNt+GbHe8XnXECfoOHT5uxirjuHmtlgA1cAYEAVfnZxf5GeJkj/21CIwSuCMwdy8Ojs
         yjyGULBHNiXTm58UMr0EId/Rha+I5ST0YGkPNbnnlYMYAO9fCqcCr8v4QpHYFrFCyheZ
         6BKVNM884CcGxkjpEwQB4J6iH8+dEsxje12aSrUFQrWkSFIAbHQH+yVskMxaWHfg5LKJ
         T+EWmq4tuETMN0D2HX3TPJ9G8HMMfDDKUdEX80uyqUHC/rUWuoiRV/9QakyR7E6qVv2I
         54ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132982; x=1796737782;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=Vuq6ko6KA4xj+XV3V8cCXfaMliMnEbXQKfcey/zc+t4B/ktd4n2Ld1lln2IHtojWrQ
         ZpklHa7AQ2SlcwnNASJn3JkgsItur8Szjt0pXjGdfTNw1p3FOt8zpYdSS+9/gc/owOlg
         pIHJIMMw0UH3VyI+zlk8ahhqXSfA9NtVs/35DyBo2y+LyE+HpBSe1iIZLxcwVAeHRuKo
         maK+3mwNeSWOW6UNWg4E1k2pq5NNI+1cPgtkmbBLPRoL98noR6fHDhsRe4vUocMPtPNC
         1xaISP+YXBqE5vlt6Ly/6RvJA2vdRPh9OqIP0X+pnIYH0Bjegcn/XsWZc8MR8ruhPTLC
         oxaQ==
X-Forwarded-Encrypted: i=1; AL+hErEYKVgygHv25HuBPdrS++tMEH4fND86eL+a+/pSoCdcSGZeZZ1E+v9qYMifmmCRjBEeVS/XU5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wnqo7aeUa/sbC/VhFbi7h7aLoNuIqkNjH/CNB+zIkSufq63PJ
	Fj5Oc+SodGvB0DLf4sozb8coh/uXUrvpMUP2/IFmHIYkdR/IV9NnsKjJttqCcoPsKLg=
X-Gm-Gg: AZFdTZeESGQgzZoKzwPfYDi1rqT3TYLJJogcxPLBOH/9ukZKHkaYzwXjS7w5zXhKQ3G
	sTlFi4F3CnW/zGGEfDyJJYThDh+qo8aiDWSeW60u6zrZ0Ev7H//waKh8BtwlKMZ5ZK8w8Qsf6PW
	F850Asr6evv6AxFwrCA3c1IC94PzWVyrRUJZoAsqUq0Pke6effSgH0agPJv40CQQtfo/o7M8feT
	uqllAKoV07Zhcl5RE4phyoSdFn/mnZxO27sR2oApDcvDOYWbyyFxyiPsSSjGmfIeKszPTHy6pJf
	rHLNXf0LKu42ie4yPRKyE3QTT49v9GnqAHNffPQoHh3WX+3821OGp1GYPPlo6F3xPkYsnBsHNSo
	97bAgWLFffWgjZQnyvf+wobSc+68uAcyrFoGEOtI+Zt+I9LJ0Qf8v0dyS1XBddrFCWr10nnsunn
	nsdjPooS0mLI1CfX/lt+ufUvF+El0iWCUkNPqAJdmvfZmxe0bJSZl89CjM7Jnua30WpgCEVG6ya
	x0Q+mZXk4FBoK/jX3O1Z1Gte+zjWXyP8b7lOfLywy9HwC0/32FZfsWGOdlhe5BeXuto1hTb/beq
	ZBlYq32lvPm4gsgVon7eTtyTbsl//xUlbmNzHPqqCzjvcIp41kYjeiT6NOAhFRGm078a51i5TgH
	gSs61POk=
X-Received: by 2002:a05:622a:4894:b0:532:9ef1:729e with SMTP id d75a77b69052e-55d7693d3e4mr699960511cf.10.1796132981903;
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm309556111cf.14.2026.12.01.05.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:49:39 -0500
Message-Id: <179613297931.412063.11723247459504916236.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 
> Returning -EAGAIN simplifies the implementation. These ioctls already
> return -EAGAIN, including before making any progress: for example,
> UFFDIO_CONTINUE can encounter this when khugepaged removes a shmem page
> table concurrently.
> 
> QEMU, for example, prevents concurrent RAM discards and page placement
> during incoming postcopy entirely. Applications that allow concurrent
> hole punching and do not handle -EAGAIN could be affected, although
> existing races would already require proper -EAGAIN handling.
> 
> The existing uffd code already handles partial progress and wakes
> resolved faults properly.
> 
> Share the range check with shmem_falloc_wait() and preserve -EAGAIN from
> the filesystem in the UFFDIO_CONTINUE path.
> 
> This has medium urgency, as unprivileged users can make a hole punch,
> and writers of the file, stall for minutes.
> 
> Fixes: 4c27fe4c4c84 ("userfaultfd: shmem: add shmem_mcopy_atomic_pte for userfaultfd support")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

