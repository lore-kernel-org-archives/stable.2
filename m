Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484152;
	b=x4c9mocb5rpuXPrWCSvPgl+RZTiMRrjYt2dGtck/9r2KlmpwEGU3+F8icrtLRkMGrjfW
	 6P7Z8U5tPSFO//sVxCgbiapwFT36qKhTvl8+XmmhJdDYW6FD+Y/7DRl910Z3mg9GPGiyA
	 QVI6vXF4cFjed48LKGygNCW6Nselk1f8Gvtt6oTq79mIVnTXr/DOy3WLzJpTYRY+VNKmb
	 dFKgSBzl5IRGpJJvypsX0CEhdwt6f8bwzZ+TCSAAxBXDx/haqASX5TVGSYaK/FnI9OoYo
	 1pmPW+KpmmXelCbbNBiSZ9p4mXhvIO3YtF3r5yBZOmdAqpk/SG7mkbgLGoehApbvDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
	b=dljqjdenwQLU69wq0Q5xfwFmDjbzUR2g5UK8M+lrfMZ0WkhF0cyHq70mze6FSzc03vi3
	 DW0bj+tkRXiMEdol3XXDSqXXP3UFjjBnJE+RRccDTe7QgeJmcsT4n3fvq+KCQJNtw2o2V
	 nLl1NmloLzyIQDTxL1WNF9gWYkmESShshKz6lR5orFsi+1BxAQdiWsK46SYxPI6VG/kXV
	 5qkqc9FTHRk5Axu1tCFPUcUwgyBNnYaf0wJWxKWh8hvczv7Xvxypo5B4ZakbPXb9G813k
	 /yZexIGbObtFBZOD+AZnU0VdLEdFupev/qgI1y+y4c8c0iXgE+WTsLYXQaPqC9cmnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ACB606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ACB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c71ef500aso26145085a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484150; x=1798088950; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=jvzEiYz6WxuQFOWQ6DQVWKy4gSrCtOfMGQiORN8FZ/6faochwmy2BMh/GqPwjlcISE
         HPIOu+K4PO7CRhxVuRxAtQPFwaXEJVscz6pXWkFuQtJct4EoikT1Rn9FnJFkvz2iIYT8
         jo5IAD11VfZrN1QADhiWftpj09Tl0PzVuXKzxYaK1CCps3yQ2Syre1QIxOxR+PExL5kw
         mD3iguu2skWpfuji1t9SlSU0PvdCk+/3saQIlL6IHffgQ6AoGH/L8vWPnNYWZA+GvBXW
         0QjhcsQCy7n5/0ddURWN1frcKdM+c+GpSve8PNoR/+7osyhvFFRwaTI9xcW5uxK/eA5u
         keUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484150; x=1798088950;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=DLw4Zqski6DPyI9LfiYtLTRWMEc5nd5U1tTjB8EpLF+EBHZil9M13t4UGktPmjd+QI
         ojvDx9ZCSy5420NJwKwduy2z7EE4NUFoq6Kck6jFYVykBZmhnaYNRTz9NLTSLPB7P+he
         HUF3915EeSZmJ68DVrdQs7WzzKYISJH4KY2+j4STFeYAG6WCFAuZ+0B7J0sIGvnizKTt
         u8ClMorxLu3T7vOE4FliXx+O14fbwiBwuui1pNiSUxW87aDk/DbpvOZjDBRJnD7mOlc6
         KB/lPtlX96q5UIi8+I8knxYmF9vwD8FsgHRU1utJ746E8s/YUHpbcDpSCXgQEGuu4Mb3
         qUSA==
X-Forwarded-Encrypted: i=1; AL+hErEL5i4YAS3XT/SbqQuD1p1pOblI7PEnFg7RjFrPFLyDgjAF2MPV32ndTdtQ2nrKm8Gi4fmg4j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ4hTiTX5OuIEWs6Ycqg2IuXx+w1Uc/lh5aAJ2ohashONlJdwd
	is9Vb7k8aFcdFFzpKLNblvcagockuYnzSVHXb7zSu/QtXNgmm0fNCrK8zGsJ5SPtqIM=
X-Gm-Gg: AZFdTZfTF33hzSdkU0nkvbRabkwbga16y7OcyrrsE2dLnwjEhb+hGPMmYizux1cN52t
	GmdAG2guu2IA3ttyvFdF9ESE9e2vW3qCDc9zWdwweREPxPWIuFbqwLNwf9Y7RzhBMYsJuFvraOl
	C0DWcrMO48iJGk2eRGuSDGlgkXE5g51AzfoB7Isr80/zUZHDN/0nvy8IqowO1Askoy5fW5KjE1J
	E8T1ag/3OT1tYhoM2G0ISKy+qkY0/1eDgyqphi1wYqW7SSM4ZUKavQb9fCS+qHshPqXkecmpMKV
	fsR61GiyyJSo9fAGUf4ek0mtJWIC0xaixPtJJO7z4Uql/UETR/6Z5XNe9KR+b816uTpBjYKPuQ8
	ivBisplsy6C1oKCKCvRjRjgn+QeYyvodEeVTq2QnrTg5OfqvB32dYEKNbaAPy46Y5gaxV0SeFPu
	gkNHzEdNBSZjWEVcGZwiA6E6ndpzs1gH5KE5cq3hFYan/0/v0USjJOfHIlXUdy7djtmfy0vHcGI
	n47hVCmNS2+UpADQoDOx4iPeLa52Pblzmu1Dp4QP8gpOYcEzNQXJH+dhv1fGZ7o2GtbVFrQaaUE
	fOSXMknTj8R4a+ANCV4OeyZeUyF/wz1j5ZmBRHRjTZwcDyCcknMxbc6cgBNW7/QGthXFunoQEIz
	Tlf6ya856j5yDmIPodQQxN6dI/R4=
X-Received: by 2002:a05:620a:2308:20b0:949:6193:acc2 with SMTP id af79cd13be357-94f129afadcmr71206685a.69.1797484150264;
        Wed, 16 Dec 2026 21:09:10 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm335844985a.42.2026.12.16.21.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:09:09 -0800 (PST)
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:09:08 -0500
Message-Id: <179748414845.2329398.6883312153432095563.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix, though there are pieces of the zap
code here i'm unfamiliar with so will circle back around with an R-b
later.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
