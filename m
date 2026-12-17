Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483307;
	b=1eU3CcQLbsVqXtlQzJDFH/8w53HotBvxSBP3s6+j/OErs2YiYcZLp0TJ7Ppm2zIV0pn5
	 HTh/Z+84zWxPqJfgjy9O8x0cEuTXMK9OL+ofFYpQM2uPETZjTBQhVEqff/6aEU0N0Vtn4
	 +xaYhVZAbEZPE0ZBNXoF4NWG6yolVlDX48NPcceKSVPVidKp8KIBG6b43p+5pwo5REW+r
	 ZHd065nxrdcUTFFu4Y/3VftNK5IJ2h7s4kTxw5b5Uwv2XdXTlEHfKAYR5hzYZ6NLozLUP
	 p0nTFkxDHl7w0oJ+IU8zelBBLoA8wp9+7+5cdBXtfCt7W62dClab/Mt2torBkMuSxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
	b=dKWCcx2oCzKoiGZNyAKd3tg/XQA7bkw6IaUTTIzBtGgR/L/i/yaW68ffNxyS2iyAyt8O
	 ekS16jq3SIEK9HORrMN1toK7ZbY3q7VvLurJiYbEdA3GPpkKgKqCYvhjJxRdOrtBOQ2L9
	 RcgBZnjU+6xRpyU82RTAzgxUrsE3/siVZCrPvLmhFwsAXl4lcf2KCFMT1T0pIv0iVXICw
	 Vgg/8HW1JJyXBEFBG2fmupT2hqo9qOUgCgq4Xq1CjyRCBo+oB4iWRC386yAJIRfhO0dzz
	 ZnOWzGPtUjTgBKOIX6ht6CA5Ko9GGA4eV9bv4DSRvQ6jI789D+KF0XKF6PnFrSkBmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFBE606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f3c616c84so33207085a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483305; x=1798088105; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=XOTQewkh31LQKZoOoj3ywq5INqPKHeXinTnAwKy60+Sa6g6CqmfaFGXO6h8p5HYChf
         47n2plW4qhpN/45NUyVk9N85gGV9f433Pbu0RHOPSfLdAFJuL8Yyi0Cc4FFg8EDVyK+N
         0Ikzr/WMHTI9t8kmOWtU0mOZImpE0l7sqzJrWqZXbMFCps6Q8ucdkpquCHkWcX65lkkU
         IMmq75XRVKVNnHqc8EYtaoeX6lQ8zvvEifTw3mXrq3aiwIe5X0t0+A7n6rwHrCsUIXQ8
         HVNQURv9ZygPquaKGyC/VTRXc1/ETwv6Szrqb3phspNKuaIqEclReEYY2bv/fgZib2h0
         cmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483305; x=1798088105;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=dTdJollLLO99qKuAaKO5xuHxnylkj34euz+NYEvlJ/EDGZUyVxS/NBP/+a//jQT+it
         BVFkaKLHVp6JS9cU6eI7g2gs1a7+wc0VGnK0khHKwEMBeg2y4r3pxH7tT42f0eM5KxcZ
         fceQyN3KpB8ucyq9ZgYzbV+UIxZMhJKYgnkv8QLYTPdsA2JNBMFlInhuIQ+83HsqXnWV
         E/h874+ZL0/1xTib3u/XWhm4R850MJHT0yoa0zT1bUbPxcm7S0usa0NtfLD4Mz7I/4Pj
         zZjS4Pc4uY10OqrlRwU3zRej8W283Bh7IUDnEUsvnfZJXXGQZneJyb24QWN85rRK8HLv
         9X9Q==
X-Forwarded-Encrypted: i=1; AL+hErEd4l0vKUiChLJ+VrDrErUEMobQ7Ov5yJNtqS40MBEnAu4L65L+8AiF8GcpVzg86hbWrhMU2Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUEHRvxbPeeOn/zNnO3Gbjtfa6f5f6Vuca7rjamIH+Gnx0es8v
	3ah+odRffl0enqsQp8GOvD5YvuSnAlilM+5Fkjxdx9gt3k5YfVRiR2X6wwHc/GE9Ix0=
X-Gm-Gg: AZFdTZfrBFBHuKD/JVM0KUGgDrxwWHlDRhoEiCB81q1rlMTOmoUThd1Qn/BpfgQxTIp
	Bn2SzPvEpA2MgF4ojfQaz2kfQe+QEKrCiaNDaisesN5N6ITuYajuOFvXUXRVbAfS5TyxJTDCfGP
	nlL/x6t3gET8JSWvzbrXiZfG9ilp8tjifo339lAjQw9is1el0rW672NT7SSgL19P0lK3MV8j7FV
	lKUuiWvI8OPldn6PRHpm8sUCPwGpnrD8PuAoCCt8f838UpZp7KNMAbqvnurYtRAW2ruZMTgCYad
	ZGybrqm9Y2Pbf6t+wVJ+YO15lsIOaVtWfepB5I3/Lgvhlp7uGzg/pCgsxR7BEu0Q/xLzjN1u0gO
	/I8WjsrfdHt5+NIzqz0RyMh6iBq8mOZoCKeqN5Ka/FS9Dfgf/ekJX5pOPds3T6XzufUiO/L2Rtj
	5HS8RYmcSfrgWGctXGxbhdRyIZ5/LrsFzQHOZTppFvZcb3t1xnrs7895z0NceNHsulJ0580lxtN
	+elS572jRwNTL+/TAWm2TkwaFVACrt8tZY+mT4HCilpnJVB81QZq/ex3+rIQLN0nXw7/O5TNMux
	PtDqeE8osnjRolkhScdsRIe5Gl+pDMQ2mJyxal7hrK5aakvC1A/AXe7hQddlpy88kQY/3cPBCPL
	gxDbmsg7pTV4ybeYjwj58RxUEn9HKM85BZds2KlnWuRuJ89Tg
X-Received: by 2002:a05:620a:288d:b0:94c:9063:a9ed with SMTP id af79cd13be357-94f0b74d5acmr111958985a.0.1797483305294;
        Wed, 16 Dec 2026 20:55:05 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10399336d6.37.2026.12.16.20.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:55:04 -0800 (PST)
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
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries
 of all processes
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
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:55:03 -0500
Message-Id: <179748330376.2329398.4656512806978071581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and fix validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
