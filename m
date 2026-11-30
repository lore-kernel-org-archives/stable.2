Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062328;
	b=v9pl5N2uz5b9FqrbMfvC4kHO4omt2cNl2B6VfqtKf0mTXqzjrFKozhiX5yOHzl279/TA
	 yb/ZhAUswCoYHCrAQSH8M9HqmpSs/CebYhBCSwnC25FXH5T6pMpl2MN/4t7OGvgRQXqbu
	 nHlyu33IEZmrq5/nehXwfSOZH6jYoPY8S4f+u8ZAlAa0Zbg6Mmo4mrBkUimlr5vAyBuqf
	 0umgy1GC4lNnExFSHHyoBqIF2hi/XodQz6y6DjVJackV13b4XhjlfSdUSu7q0CDfL0/8X
	 UwjMuTTFCMylck810+bdT4JbkjHmj1nYuIoebLC9tt9LHA2W9A0rFsnUwAdVNWwFpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
	b=w2G+rX33kRU4cJRZpwm/ojqpTxcBR2PIs5gD+1Wsuknopo4ARRzvzLNYFgWQC2hU8YF+
	 /tskXnKKng0PHOimhq7XsFZlgrncxAVlEb89jV3yA16KflhKJedMOqEwZod7V+fsJVEer
	 wSl7Bomk+lTUpe1EN9zKXM1YkXdNK8TC/UFSIrhrSwS/UwLgzdG9mInExLOGgUBPuMWNm
	 Ik0oLmQahqBv9S9sDRUgLuqoxKdJlvzjMrdSVF0Ho8R7mK9hGSZWO9gnEcE0VcH2QMW/y
	 PviiAPq0Q1UcH4TfpAcbNgGMBvWiKoCnVw2okA7nu3T14yFdyLK/e74AbTmA7+sIDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b66pywA5;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B8B606A68C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B8B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b66pywA5
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ec690faf85so3804005e0c.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062327; x=1796667127; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=b66pywA58jJFlyDUrvCn6B4f0Eqj7t9VmrV633zEKhgwzBAtk01Lc4/I+Kp6gtt7jU
         zcNTEQ9/jKmH7Iv1wuybyq8GI58UaGVbpwqlwPOdYCCzsi0nkfh70zLFAOvurlP1NQBc
         J9p8IaJbGWVA/Wx2jpI2lFMh67n6ir7B7z1btykdexT+c5wNXUISYiiQhF8aVwROL3oV
         0nfz8WXpgxD+lSxA9f0EbgCYQzT1OpFrIswZjrIQJcHk1B8eDY1uYaBZGIWA+L7221PM
         uw93GtpXPSel4KLyvgUrcGt+j+RexgvDmN4IlYmFE9GB8QOmeGjAGSOuJbD2Ufp5lyrj
         3WZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062327; x=1796667127;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=2Le4AWodbJiGdeNWNZIvyeTEPe2Hob/SxzhMNuzMFLgBnyM1V444IVgfssU7yPnaJI
         H9JHtf2oA6dqc0/SZGyB0vcWO6iFsRonssUcH0VQH91MdQ0ytSA+6A9lG8DVxHgnNi26
         KTA0za7lWXx0xxx/tYcfDR2O3rUDNouLBlX80h3MfLWXAmZjbGk/1nGUO5Cjob6T8ifj
         jcrLz//SPX0hWd/RBzGuMbyw6c9xpaYOepYGSp6Pv8eEFFirNqcMqKFMFrRtaGtjH6zW
         jUFE9uMvmOX2VAHZL/E4T4IP5CVmerqfGVJLVxj93XxQ5OQDsRmOkAVqhr8AcrahwgeK
         nZ+g==
X-Forwarded-Encrypted: i=1; AL+hErGGyPP5NADpT/ekK9NYZslWoNnPiJ+JcGB4joQPQnXaSiSix4LpniL8hy9FRV9EhGpScsjb8Jo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SxgOIOljHjvkNII21UD/uo8yg8Oj473A9a0ATOBOUfZVYQYbV
	Vz2qgkbEOulaBL+H1HwcggpQfZOmCfaXIsohGiZVucmELvyZzZs2TjNwYaDnBtf07Zw=
X-Gm-Gg: AZFdTZdaTlpqHfJ4IwWsE7Bhhm45DwwzJOJ479YV4kHcESggymI+JudKIrtxUZpqOCD
	ytM4xYaE4Rewg3DeDZIBHQtqu378V3lMa0CGw2M+XjGZnbrKgpGJPbz7i1mUl8kO1UfiAUir1d9
	dR/f8CUlZoWRU9C98yq3Xrl+hpA5ngWJD1OxdGWlkp+teY8UQnyG13wS6Wuo+qtMhVQ26qE6ROu
	bdH5wF0MQKOOQzZqYSSiiJjPmKEdhYaLaQX1FqRPw/t7lFGHrsrzAOR99LkBpHkiUy+rcaZZ29F
	lsTrltVs1a4GKDTyjsaVWRnDYwKF6tNfc3ctt5S4DejVQC5CcTcKfG9cDApB3ufTuuyvIyIQuyB
	rPFYJiO9HBohN2qZBK2GKXVX9AJj29c8aCDwybMH15B7tMop3tMx9A+NF77b0M+j6fOfdoq7cNt
	xRwzuMwkYB1G1xqvY6ULmNJkuL7eND20A35LI9h9W0g5KrEqWAhmOxX1QBDNrGYmhtca9wjlZaf
	c4SMuBIJ3muEzhQrOQjVhvQ9Hz1vcu0LyBhgIApURfxrsxvTtCuIOcfx3464bfWcG9pFW59F6jp
	C1We/mz3Hlje9FiifhS9+xkixgr7jRHJXt8r6SA4FZoDUQocyMOaY9FMATncpQCJvGJDQNQyol/
	d+u5qQBE=
X-Received: by 2002:a05:6122:552:b0:5ce:d56f:efac with SMTP id 71dfb90a1353d-5ee8af6ef4bmr22545321e0c.21.1796062326379;
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm289690801cf.24.2026.11.30.10.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:12:03 -0500
Message-Id: <179606232333.412063.9827468608746549903.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
>

Should we just blanket ignore mempolicy when spinning is not allowed?
If another mempolicy gets added later we have moles to whack.

I think then this just becomes a slub.c-only change where we ignore
mempolicy is spinning isn't allowed and always prefer local.

That also makes the behavior consistent - no-spin = no policy.

-- 
~Gregory

