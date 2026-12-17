Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483060;
	b=kHNjM7pHXfu8Gq2DRGBewzqA+WsQzfTQnSCZT8I6d3uwOw3PZrTISd166JIoH2dl7C+v
	 Hrm8EYpHvqp4rD1t1fOaaIIEmy9o51UjTTlJWbJjv22HZa0xWSLHWMSvuUTv//DbJts4d
	 qcNrTlNBAfGzlPFD5y2XSPTN+W/u1yWHcPzDJay/n/Ugi0iq59wCvp0exaP+5xNUnrhA/
	 m35BFFPHjeaNeQRNXhZuz8EfFPXfomUleAosc0I539Pi54/a3LNrg4ltsj/0UiAnNXTuy
	 nR1O4+CTcMf3wAX0O33e14cbH2v0IO4LBDsntZ7wof8PIUCTg3mmxIQUxMl36X5eXBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
	b=TCLKtOWuiTBmeyY0NgYAiJplyWyQkpiZdhWzEylB3SppFuYO2HGX7Usba3naDTilhx/z
	 zqaimLN/VxkRjbWGCIiRKmGSpZWvcZnL7YX2eKF6e91RvqYyooRuAF9b4NcHdrbkgvb+C
	 ttvnxu39PqQ8UwnlUEEtgN5HNCN/qjIMkgpNmky5ZLX795u5el/fjq8cxVB9TISHaIg+Q
	 uOrkPq86McMvmDc88VFbemYaGazc+1Cmedjydp+1IxaKWVDCrdwyUUu5Ykz7wGu6/JtJa
	 uxYRCLyEdSLSbFaf6RVbYT42QKhH6epIH83v4UkqyqZ9SrjJv5AL4z+xWcIOeYYiApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1FE606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921df7e7f36so3594446d6.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483058; x=1798087858; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=VBlD7VUUpPAY7qC6wTMm/JoDD3JCxIanlQSl9lf/LBaXU3GnSQKpXoKgrWn0mxO6Po
         8eTEmRmRMonlWSiHPOGZaJAetS3WAKY13nHScTzGvQTNycCXAvudDW6N2npOm3g/E5va
         DuXnSCOAEOG0NgfoxaluiB+GDmIsp0ryPf12OvlJlNN9FadNPbbP4SQy6Tcg6EfwOnqi
         zFHxD/GhyT6MunfgPRALZGu9K7QCbCVzCH1dEWVuxdsIyw6D9B78HNym5iGVaSsYows2
         6Yci+Lqs0BB12MtcAQHYpy7qWDPFze0R0QRG3bsPpbxa8ZcbBkSkpmI1vIQUbKeOvjem
         YoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483058; x=1798087858;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=H8P34aU2RDnTOlLyI2ytnVOjGUgmO/pSp72ECxu0kM5HVmAfS7vG6slSq4tqNCG1Pe
         oo3mpFs+ZpOcoAYE0FHu60HEcEsIIrscoehMmw1uHKnbybKo0obeON2bHKQbZgmKIhf+
         nVFWKBRasSJariHCjL8DHP66VtOCXgY7SaFnnqbMW2nDMRtvNw+12Htu5u8ftZxQOABt
         CmdVoSkS6UpJ+9xr12Dk5l01g49bo9MgZVukl8boHpg0vFtWH+hXrxrwtOquu22MWyz0
         nmTijHJNbmCni+xQIA9L0ptWO+ee53KIUwiiXCK2gCtMyZlSEFtkH8QJcL7bychgMaGr
         cyhA==
X-Forwarded-Encrypted: i=1; AL+hErHvsynMQqyclRiElnfO9BlpphmcjQ1WLaOdpZWT21kGAOtoGI66aPfR4fd3yx88abMYyHCFbKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY9yuMigYqdhggt9f1/aQSQAesSF6ajNrBlWIL+3ENbjmVX9g/
	qIi/FnyXgo7qUIpTVROBq1EOCxwcZnOAnRU5FE7FLdBlP9BSWJQwnewVSVWcYHH65V4=
X-Gm-Gg: AZFdTZdD1t1iNY545kVIF43FVYUvXVKqbxhbBhIIeC2tSGOEDfAsqX3h07EFsxQd6iv
	GQKL16A/J75pnReQ6qPWxUNKM3iOJziXBrYZbLavJzsbQTs2oBOW/8xdVXicnk/8y6S45bYmrbm
	aoZUq5o5ngt5CoSnTO1no5Xdq4mKfIITYamRDO3qWKP2RS2yVBFstawdQOWlTkon4Wr6aH6kA25
	RIh5i5ny9gnWMDqwN37AGthL7IkdDv0afoKtJy08Fn0+9t6HYy/86jCuOM4jM8xBn686j1qOu0e
	A9PbvewQmvvEJvGWJNNugtKGab1gxSB6pC6dbVcSWsd3IKdRJBHECQHrfmNorqHZ416gz409ld2
	Dj5J7DBLcxJT3o83+AVlZ+M5/5eDogSH4lr53167nmlcsNia2O1YZaX9UYBzo8Gn67woz79FrdU
	nlgm8fJWVH1Q6Mxvqwc/WKKBoqiU9+wfTTtbFopCyaN51SjlNmuZ7+C8uPlC7Sx96PwumUWMqQZ
	AYrZVMqidPeCJEUGz7kc9nvRfpuanFe524nQ8j1IDAH8DMgbE2osIHMSWb2ekMbSHsxLjod8Y9B
	13ZkhaL4k0J314c1qcWZqg2G2tfxMOAw+T/T/MwpqHDmiADB8BAu2iAzvzjVALbqzkunXeuoRHb
	WCv7y8j6zM+DX3ft/5BUQ4lsO0gE=
X-Received: by 2002:a05:6214:3017:b0:924:421b:f806 with SMTP id 6a1803df08f44-924533a8bffmr11938156d6.23.1797483058508;
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm35026316d6.38.2026.12.16.20.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks
 when splitting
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
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:50:56 -0500
Message-Id: <179748305674.2329398.12665948015953312670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
> 
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
> 
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
> 
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
...
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

lgtm, did not both reproducing, but from prior tests with
test_hmm this seems very straight forward.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
