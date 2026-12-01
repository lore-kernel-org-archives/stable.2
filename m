Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133614;
	b=WmYAwSevZznQlpDdaFMTdzalpNa2dDho/QKVn5xJW6XtWNIey/98JN/6Vmy9ZUMI/lnR
	 YIgcYjRQzoJ8j1MGu79OI0a6jpd++Vh2vBd9DJfNA8sHtpYWsoKVj0QuQY3sxbkWMCU1n
	 sqFKMI6X6TxqFwsYbLu8GSwm7+QfSgi+bOBFfCdbXYndw8i8tmCedfipWaeT/754FBB9W
	 o7GwfGTGV1w7uuhfcduA/694ry4QfDOtEZkVMVC0InGUF3BdT4or+MVqKd0pnsbQ389j7
	 xZSnurAvT5Rbp9a05wVMIzT4DILSav9/zRnQusUjcReWoMFsygnjN4nMQtVym+D1HoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
	b=3jJbFS9FCzUlSV3w+ajf8RZsjs8U2c3B9r0qyImunC2TDywuFWcfA7sHRSFxuhRLhOuH
	 LJzKE/Vb5Br0mTJt1ahLTedBGjGZQZ3kUKpALz6HyVA5gLyO5D2+u3RkFnBPsHQoPjIdF
	 Wh/1mmGO04cArojvGB0Aah+krWKbK2uVg5WjciVSeB/TuEIjwreJku+C48GNxp+68H+0X
	 IjqwqtRynjuX08KzXM1n1KHAGoEy3k+vgLK8g4PvCiv9aEPizOYRzS1LhoQa0OMoE7GsG
	 IR8p1nuMu7/T5xbF8wVXCJB9h1yaynCfAhEXjNqhB9e9lcyPBrbPUnFpQHY/yWcg5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SjCUDvkT;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9E0606A330
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9E0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SjCUDvkT
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9496317b730so1330858485a.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 06:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133613; x=1796738413; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=SjCUDvkTj4PxlXLf35l44UNLZp5PTC5TUNKrvT+cfIjlgczRNuuMGrmbvJPu9fd1dt
         Aqg5ScQomyAJsozJg2yQr6gGojKxQiwv0FMor0yD5TSVUautqEYvaFCEHQsQfslUo7Bz
         4DCTzA7mOZh7lXKOgxannVjTaqnPvwXLHj48hXWY8rFUo6t6+kXLZImkC2HX7pWYeKLq
         hufP4q1p+N1t2AydautH6Y01Iu/z1C6EQH4wu6MVC9DrL3WYjQuTc9x+wmGp8C4l/ekd
         dmU3iPsv/wnfYABujAeLmif7KrNpO0oEWV/+cRctYgXxUmcvLpoLsq18TPRxPro6knVl
         iIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133613; x=1796738413;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=VSXV3RxXKg6wdC/gQivhWR+/HSEyareBV+5AGXkTUictTeMzTr6ntXNBkqOpLz3Z2a
         KClnJo8bGj9vHy+hTDPvtzeeYSeOJvvfRh3Tatvs0oMDkvD3WNImId9sNCk84y0mO/C6
         on+eTCEQakTVWLxQajOrzkeh8+/L0m7iAy1b+S+YYxONJDLr+IXywop2qvzjxB3QUd7N
         rqF3smsBCgWGoUqQVWknw7TV3Qjoac0be/MpuDgtYaGPK7VZkjA9824XXCBzLzjxwroF
         bXfXKO+SjjKYCQ/nxiAZC08k+catHl8SeyM/x1vWdSMmbQzD6Nw10hP0jZKxVEn06jl2
         z56A==
X-Forwarded-Encrypted: i=1; AL+hErGOR95YC4J5tM+K92DqS5WXwzAlLw8K8JPoyApDnkfjq23iMIl4/zvN9Yh17P0wH/gs3BVyABg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ok/icVuX5S21DjXrugvK1oEV6HYAUSE9y+A5r/3oE3VNTBJyX
	nEU6uxA7maTPj8UbGXDuVYOslbDsKgI0AZqemLkEHGh7MuU7KKpoymixyH/Bbup6BpI=
X-Gm-Gg: AZFdTZc8/JvTC2l0OBhMa2xOkpAZjCOsuwHwzSEmcQuEaI4lk0X0/JR8sE/85aE4PAw
	hHylvfjuRnrSwSGzsvJYWJP7mmyQ4kjBMLGQ85sqwJxt6v6qx2AWQMPyY5rOuHt0k5UgKnSROas
	22VnhCZZRzSfBSGzGgyrNOxePHO71GTEPTTLat1id6kbOePMliMyZ87sOjXDYRUsgHX50d1172d
	SiwSc8nvsK1JKyUGAdqnjfD076MxF1pcbEpL/FmmMc3NDPrwtrQ0nhz4/mr/TDpnDdhcGRkWr6V
	B3Vpy3/zZgnPDRFbYNeAx+8GhQhcxcClb04jSS2LvBITkXOTB9yEQLD8E7fg2owwtEKpIeoZP+2
	/6GWpNNFQVOZnm8IpdaBXAqUdpgIIYVebqSZpRLv8ji5FoKX+Ab8XI3W7EFLenHNK+0MWT2UisB
	hgzIbOJAOE+RaVsnKgviaAJi36ZL6eyVG6vJulj8VF76H+7wEcZaBHxlqdpi7cjj9tEItYmACyP
	p4nnyL8pS3x3HexPelUiVpysAULZvT1Ankyq9an3t8U54CCtV5U/WTkAebLuRKYFPJZpnthQE22
	VuzegyIIlftZiCkiji5Zfr9CVt+Z6DYk/Wfxb4pzpAKIfEICMATdkLdsXWR2kP4WpM5zT1j74Xt
	RnfSvGyU=
X-Received: by 2002:a05:620a:4492:b0:944:14f9:8ef5 with SMTP id af79cd13be357-949bab1290fmr6686616985a.59.1796133611048;
        Tue, 01 Dec 2026 06:00:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a536b891asm231625485a.9.2026.12.01.06.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:10 -0800 (PST)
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
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, 
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>, 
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
In-Reply-To: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 01 Dec 2026 09:00:08 -0500
Message-Id: <179613360848.412063.4518613320510841501.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> >>>
> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
> >>> If another mempolicy gets added later we have moles to whack.
> >>
> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>>
> >>> I think then this just becomes a slub.c-only change where we ignore
> >>> mempolicy is spinning isn't allowed and always prefer local.
> >>>
> >>> That also makes the behavior consistent - no-spin = no policy.
> >>
> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> >> this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies. Preferring local makes more sense for them anyway? And
> > if they get remote allocations, the bpf programs will just be a bit slower?
> 
> Cool, could one of you take care of handling this in slab code then? Would be
> appreciated :)
> 

still recombobulating from the holiday, but yeah I can.  Vlastimil let
me know if you've already poked at it.

-- 
~Gregory

