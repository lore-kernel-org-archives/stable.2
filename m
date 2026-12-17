Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497110;
	b=4Y3hqcKXQq4yU/xyaqv23j1nLIwUZZAwn3Ti03iLScO8LaHgh/gCl3FtHl0l03pexZ4u
	 HbheR40ZQmmzWUrwQzKoVQCt+pf0DZD3h7193zImS+0j354k+A06AlMVhj0GHRUDMYi6m
	 M11SvN7lUxsUWf7eDW1gv2HgOcWK0GLWDVgsBlw1Lv7rZZuy3s9c/WKMQIQHGIWc8JtUv
	 pQN4ijTLmIxNOUTZMQjZCIXV0V0Wun02iow3UXqeCPKCDEg29tA/fnf21ydda5voV8aA4
	 1tSxfn/fBMGONKQKumJWf+UMovnNTst7V/WLE+0Iy+dFc4QYOy3T/YplOyQVd9OMoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
	b=UP1UzQIoG2ppNgzA5mDFLmp9pf6sXeLgt9AspB8mzpjOviwuj8W2qJBd/GfZFIbkwwkm
	 1i3M3CDT3Tp+c2aEH6l1ErKp5B+gQLDaJ0NR0ty4gEmIhk4r7yJV59gA9Pp4AUsKaFui4
	 u0y2wpfvUXwvAb9ZcjQyrmI94Ef2lMAnfx1H5oV7uA8ksO1JM+LFWDj1Zlz8PVWyzh8/i
	 fFAu4+Kn7GK5P1ObV3XDvZ/uji5zttaaJFVAbCuj4THUkQnfXDQ/DjhgZjCHjSmif8lu8
	 d4K5hcWcDiaFZOcJg6jivfg5zf/8fXxhLSYCVLTAG6qkqKRes53rBH1xIX1+ULUIzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAF606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94958650b09so54575085a.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497107; x=1798101907; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=Q5x1ULqZwr9kkLsaPwhEK4VcIznj8fdtSo/nnN6azuJTtDxXut605nLarsHHeHUWxE
         Xvia6nZ9jyKpofEJTEA50rLGRDS9uFS6YZbnMePe2RCRQ/4JlIBLRGpi+OxMA5RMt8BK
         MJEokl5urIEFIfd3D7qb+R9vBasnLjzgLPC2+a9Ax2mv1sJmVuMKDf+YhSh35fP1Bn4x
         zj3CzqdLu1+bFf02hWtL6ehkkce4EwBJT581zQwT8ekB0yfHjKkCrkpTrOr6Hbnen8lz
         AisU4LSEtgyFChpHR/2lxpWnfd4DVn1rdYQhUdQYBLtR5Rua2ueVyp3Keqm1Si9NlnlK
         T+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497107; x=1798101907;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=o5FKvGrk3snh2HmD6JILIU8ErtaVG/frhjTqzo4PobHWmyRYmkdt3SAealjzoDDFxv
         DJtK8erv6LB2kvmuikdqz4ziEnLcKWLc1/agAWCty/O43CymH3PfZsh7r0EwoySdUjQt
         f9e0RfNhXJNPr/QORXNFrMpn2PrtuhCqAS3/aoQsgx7cEtM/f/EoPmA6tJBl58DOUYig
         VwjBFOkg/Mbb89cbVAQ/dFKaCeFS4efVnmK2wMRWbauhjwYvdQRngfwazZeqXTOmt1Z5
         HkwWmKRZOtQwZMGCMc5CcaD5xIj0/MWFM2QOaH2Cx82I1Op8iE35kgdTCmfkFvTdSSAk
         MHZQ==
X-Forwarded-Encrypted: i=1; AL+hErHbFnEjmEtCnDFWKNITGlHj6ha/e0o31PM0uuX+V4Dg8Zoc05JDDELUYTx2RzuBiBzggJVS30g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGc+ke4plQJtq6g9crQH7yTPjAW3ZQxa366CM/LvDqlfdVMWPp
	8TVTeXSW3Kesk6OB8CLGgFuy7TQ0A3b0Ixz2C+1x7dQ1ZbxHmrVx8ONXaAVB7PgT9hU=
X-Gm-Gg: AZFdTZcIez6E9kkfKesYgG3wb8xJbphVmtllKjSy8YH1CFLnGMLeFD0PeY/xOlEMzJC
	BISudXND4fpEzBXw9S+Iib3pzxYQvtdw4794VAaD32CckZ0LKao39ZLBgn9z2jadduCWRVXcQDc
	E8BQNqUIx7987fU1KrzI86COYs4p3Txu2tk9F5biJiuzzhzsxpvFV/CB7VauN48VY8kEYXD1h9g
	ZOCqWEIbzQ4t0dOgjxMbbOyRmx3ZsO5QgJEFMaZmMniGM/V+GPJyBeajfqBOp5t+Nt2p3oG2bfv
	6Kt/0NS3huiZQIZE5+RjBcuLLVcLMo/B1iaEd1Bh+ED08z9y2R7SvdvV01pEO2aXIbCbMUnu2S4
	xv7o2l+zdF/9QYe38e7rbXRMHIQ//7rE9QMZjcggF5sgTXoZ/CNfukhgyioAvQOSCETQmI4Czou
	+91MXZEU5FhjwGOu+MLNOEzACiCyzDdQ9nJyUzoWm3MIGceYSOseg+NoPU/1gjyway9x3K/SH1f
	U5TOtMrg51i4ggCsN5mB0ouxVJJ4Fx31Fahx9TARFucNYdTE0sYKcF/8pqukYqCDBdCU5mc8UU0
	oDDquv6hvnWTOraDPY1YIWhuRPZb7i66Tm35DvLpUVJtXO6gBoMwc9VahGffwiG+LQo8ljOptvS
	qK6HLUzWF/ThbOWVgQgaM8PPyk2VAaLD2Z9QWP2snVPy6JhDd
X-Received: by 2002:a05:620a:2947:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94f12aa89a4mr161271885a.48.1797497106732;
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e14sm376234085a.13.2026.12.17.00.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before
 mapping the PMD in UFFDIO_MOVE
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:45:05 -0500
Message-Id: <179749710507.2329398.4667158629337819311.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
