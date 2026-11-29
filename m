Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984059;
	b=kiLIermfF/RKNGQ9d7b8uogHm+s+WiNEOVlgHGSQOR31+Hb39XuXG/ziudoUE6uP1er8
	 RFs1LdEwesIsR/d5HpcnCRNx3S/GDJLdU0QWvrD+XVeN/wCqY3Rb+H1XVAdiP2P9AgbIp
	 PyuR+YIAyUOBuLVpkzxat9Jk0XH/RSySqAsRwW10shy7CZ/IvWxyk2CqU9CjBswXcFJKI
	 jVakBhByUfS5XP9bkyYz8XXzVulgtucRw1nBmhb1KzN6ZfxKB8LN5ERWcvZuHqqjPcBi+
	 liyen/Gx2NVlQze4NfSdZQQIYe2kcfDnNOZYtmMw+HjtCfNhkKHd4iYaCX/MTU7vs7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
	b=Y6Nl8+yAZmmIqv5pYXv5x7tCJMtIri/I0ulwRJS0UfL+bKLKfxWJ8f23tpt2hUCpGugI
	 XlscVyq+Pw7DphwD0WjprHHwizKr2Cv4lrBJRj6WDuOUv4CipDaYyyHYcMo1Ckl0md1a5
	 VSUsal6qr3Dfpciqrq94J1drFFOzxkoQ3b2NrJuEkcXEZ+P07ELL7By68kNLLnq+WQPSW
	 vjHvx0ND8OulyDRgsLI67ickva4qh0Tl1O0F2QC781wRfQ+8R16vQc4/KMN0p4QKGVimx
	 1dJYn00pV/ePgK6oQpxVioz8RZ+mshPeH9pLrljTqf0hmeyby0heQMG/g5gBEPDoYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpI2H9U;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EF2606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EF2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpI2H9U
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so6447689f8f.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984057; x=1796588857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=GRpI2H9Ub4FZq2/KqnX1pwRyL2E7YzL+W8FlF4MV8o9R1EE2QQjD1xSwa8U+Ey0yfb
         SOwEvHthHCSnVtKFXq/3MoM2Mx7G+6UAuwuLCrhXc24DU1x0bruAJxDpY5gyg0ziHmwR
         51iezigPyvqTgQV2C1Zp330boGGjkQ7IdV571iDAG+scZlxd0v8vOUBW+7mrg7qKxhvv
         Pn7ThACnZ/eHH29oPUBQSiuoRre0svhxWgfsvp7GjocyvWqMYk2CjWQiU6l396reOt7P
         Air/bGAg1BFfOgr6g2q1/9ScKx7kB4BKkeCYGHPY1zOkTiVc0L/jfHiVpassw6w6UofC
         SUqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984057; x=1796588857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=WsaRVwC8Y3Xl8fTie9O8FLK6Z1lAF26lq9a1/tilUx22rj9MKmVlbo2+nWQfyHAVMJ
         Vr8iMMmf/i7dRtXvAhPu8CTC3JzV5gdyy9a691v2/cRscYw69Ocz4ZFKmCXFJWF+9jCu
         pQ1dkGl1F/D4vyRiOEGhe3VioXrdY1Vwh2PYPQ/L09EggEgd3g0rhtVR71axUp2U+8DP
         NxTkfBbZqTsz0xs/hVKPmZxKeoW51RabZMaL9UU8cdaS0fbKJMFoygpu0U+NJl8QsAl3
         Ofprw9NS2IZPvuZ2uKFmCpH5llxgT4mF1u4QIuLu+fGdazv4YvJUKiAmMuRq3nCEqh0j
         S7WA==
X-Forwarded-Encrypted: i=1; AL+hErGQn5btv1K4bN4w6dtKmKz/ato8ktjP+umlffB1/3l/lqp0RQiuJca+Qibk2h1JCo03n/+RdL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B5PyIKUYxvwM5mWZ3OAlGmI4rWWwj49GE6PfHUzm4h2EIkak8
	5HirA+0eA2cg6NMrTvd8Ra2fkU1i+4Iq0uW/LiPtc5tlPfJ4tKLCUpLt
X-Gm-Gg: AZFdTZcd1tJCuO9tgU8HIi6usWEyE5aOT0OPsNb5CtEcUfUPYy5L5wiyV6WI2y/vGRo
	eajGXQmU17mlCTYZnZg8Iq/++7FLO6zp1O97NhliABEMLezJ/LlHbOifv91cpyKziWFKHpQ4kyk
	Ej+qcJbuoxePcY/xOrP2F4nnUsD9LJEN93RgvKkCNpt2uHjtHDUTJ09j97Jhdgwsz2DDk81IThV
	St1BJAkWNtw1HDBy3M5mdMroFT3TkjOaDd51RsJsv47uifs9ZGKvkKUjL3OqFb1pgH2RVvOUitZ
	btvIu+VwBNVTXXIz31b0dJQJiCXdh4nlKHOKgww4hOMF34MMd8Y/SwGdEEpRGzUTHdaeVF/Kpwv
	BvDxPBVk5FSaJ6QXnqruFUi1klkiMXe/+3jyEhh69MdxKmdN3mihcbpLjJkl8NOnpp5Fl0a/71K
	lUUqRwGy7t2ai1nIZ1n1lRF6elCxwAjMYWTtkg+z3B2isp3sJxGmTfa1CyV3slXpXCCQz6j8h9r
	qduaPamlg6cg7xthBCbkGGhzClOeUXN8BZ5KRKjEj9TVn9H+catOVVjq1s1bcZmUVQoDjVMq0ib
	7zXegEBmO+OTzSnPoaK0SJSxZtIWLI/HERJou6bnD6FFkA==
X-Received: by 2002:a05:6000:4211:b0:4bf:35cf:ba89 with SMTP id ffacd0b85a97d-4bf35cfbaf0mr15953567f8f.19.1795984056930;
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69136700f8f.24.2026.11.29.12.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Message-ID: <a3e3424b-194c-40a1-8106-735f3fde16de@gmail.com>
Date: Sun, 29 Nov 2026 21:27:32 +0100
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
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
