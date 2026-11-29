Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981628;
	b=GTMy29opVdUEDnWjHYDipzdWBHgL6xLtJAdEP1twha1D2gZUFhibLE6SbD2QwuTSXEQN
	 ti1uKwhcHh/b7FiWnPmetGsbj9t6K1jzc/6h+k0pIv8DbLByZgqlQIwcWg9egOOMakGP5
	 kkNbnMKq9fn0OA83BUE2f4AgFxs6NXaG04+fVokCDPxoMgJemBVoufADtn/FPzQiLNsku
	 2NsSFCzkzeH7qnNIzttPZ8IScVw4eVwlUZlMb9e21S8YeWOzMBlBZ4aPjWpJanJH9d0Wr
	 YY/UMkMfepq5YbXkIr2krVjYjx6rxkEg0Urx/xwYyq4ehITmvLd6G2JUbMdIHkE+wBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
	b=R42cq3PZ8JahwaJiUNpIfjRH9KJ2vgQPqjFivXsiBJtast7Ar+9RdiQzGFcPXhhfH40/
	 gYW3XJuI+yrYIzDhEeyo13qEbUNx2UxX/ldCPS+woRCQcK01iGX+IbIo9MByKVAsJxPyv
	 BTgSJKNUp5bXAkDBHGMxBUbJbfz+Ef/eItKAlkesBE81bVGGmHI7zk4T85R0IZ+B3NZid
	 z1PtdicR6Pf3367wzPKk7j2IZ4nBH+42LDUk9AMZK4CSLKXBR/C67+LeeI8sarwrqp3jk
	 Ia/a2WS3I4R2tTDkrD+Jl4Di2o43M0Uq8tWOvs3vBVVXOmx77WBLy0io9F/X2Uc0PDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC94D606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC94D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so93654235e9.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981626; x=1796586426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=NCEAj1IqzcJEcDnLAzBTXjfuYI149+2o3MnfNcNwYnIlfjp9F63R3F9okw3AKlFKXN
         ukxAxyo9tqESZHKCGok5pU5U0+2PqhkrTuYwLe7wxLmt+BR+8dL0w+63crRVm9gL/TTW
         vt01JW+HrVXgUPACszhdBOgNCIhqBiJua3wpgodSSDZGuuUONlEdZwFZqIWaeQoaWRXY
         50cRjyQSwGymLLdKBNHREkE13toASJii2SgBaJwuCdYHyBEkVRhW9VgK22pSowHbZzpB
         EZ2t6i8ZRwjZ9uMq95LYRzsJnQWt8UKWOvQlgCCzNql3DE6rkRSd/eoW1+D0RZgZU31C
         nuJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981626; x=1796586426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=bdnD+S1q7/PDHvX6XFsDB4TIJorqCKfhZPAawyjB6uII3kPgnkDPjqvBK0DfrGwCi+
         2QHOZYr/nXVav5WM+Nty4dkUY3Nxn9GB/Fhd9SuzEVbBLCrHf8mBqnj6Jkqe5st6yPb9
         F+RrAZ1BsuNR5XC0S8VXuSoPrrbn2Eb9jrJXsp46lWhVTo6MaO1q1GG3DTcBb0sj7Mjl
         9oFnS/dMSTVuleTBArz84mhAGU4mGgjGEt9N3P4MbYNu+p5QFy8PLTiErSIHCTEyQ5Gd
         GRdAcRSDANZkyXmjz0we3LlRm5S8PyW7keJy+gDbESyZTaVDKm3gzON5pEVil7tl+AG9
         eWLg==
X-Forwarded-Encrypted: i=1; AL+hErETsgwEtZxeXiIjzZSSaPFZEmCvEshJ70SU8zFohYPVzgQUm4uSv2WERRob18IYBxfoE9s/+xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jgv7BSad9AOorS/hRPAZZE4JuXdUSo5DmkoKPIG+bSBXQAjfY
	nXsxILjtvMX2mKQ3UpLhtQhcl6rWFvH0mn9U3CtiYTVuSGCzGeHtd0XJ
X-Gm-Gg: AZFdTZdRl+mCi74M+ERmhruIjjjpC9k30mmnCTZBZIJjj50YcHn1vOrAP/k4Zblo+sp
	hs5lAEb5QG7R5xJEJzhChKXOiSPfBnWfPpyOf9bnnzIXv5y8QzOa9x/xLr63PIUK4K5qDjy/DIu
	tNArsBlVmw3wd3JsyJEWKuNjPjIlrt6HY3owlPHnPqVbn2MWPj/hk02rTVo+cowI/DY2WYGwGIW
	mtZPJU4WTPeK2Y3ZOj4rf7URQ/DtCRH+2/Zx2zEq5D9F+3yqkewuxCO1h8r17P6BT+0YgKWpDL4
	IsWajWg5aLPiUIwg5zSbCptgCkHK13FZrCN1nySRwgRZjHfz62HWiFOBncwGo8PnICKMXKN4gwR
	v/ylx3+N/pEiT/sxfJhcgueLqxpzhDaTtq8t/F9XagZFMwHSVwNY139bG2ObzUdmMlsMER2PrKS
	vx+AS6bqwzdciiVbAnN55Z3TZ2adRtnPqx9FDFhcUmHovpr+zyyWuZmlZcwjRU34zTsnpQTn8zR
	0WjQpo88LcZPAK00vsDmLpBrUB0De2bWpobqslwzcBfrsdxQrwjD23qrYiBsSlfKRCv0QygpUS9
	Ike5uygnLmdqQlpVxzWBYWsZ
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr632363045e9.34.1795981626001;
        Sun, 29 Nov 2026 11:47:06 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm938688665e9.12.2026.11.29.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:47:05 -0800 (PST)
Message-ID: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Date: Sun, 29 Nov 2026 20:47:01 +0100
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

the -EAGAIN approach looks good to me.

[snip]

> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)

to me this reads weird. I would drop the pin scan part, since only the
hole punch sets ->waitq.

otherwise LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
