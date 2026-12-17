Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500929;
	b=Ku7Pmy6B+fvyBv4fwpTTOFBUGTuJc1PrhaqEsxNk6tbTYfg2tf15+jJ5O9FUE1rRGqKF
	 YMqmLbhzXLpyZY2BAFhhj+MPTSnAl/U3a+xbS7dhCYcTeewGRla5r40FFxx7RlfPKZYbm
	 0IQrMe2vOC9bG6E8Hw+8u9VqrYh33jgpYRRB1xlGJVUn8TuWLQ4aKzdEOIDSJLoDjhtxl
	 HeGeY3WioMCf/ckWWhOrSnpN07y/ZjaA7q9QwMzn5p4vF7EoQtJd2OVz0JIqB1dtV2l9i
	 DTkwRcEj+3FfbsA4C/ta7ExQhM7+g/ZeyzHLnHVrQktmp4XVzpQJAq5aiz8PBeZF/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
	b=DcrAklQ42vTtKdy9eAmNfRZMBamTq9ju0nx39ILC1+ePa4ZLDApPmSXBOjLG/YL5AalV
	 t7qjsXlk7ThOgfadhjMmkPL5IDADCf2ouUBefZ66RfWWb3TZPnSxcCQP4EWnaSF93HY1G
	 OAyS8cD4V8VmrXwR7xm8SITrwcVagx97GiMvmrRZcPnmOxqrF+qm6QoMy/gi8KmXOnbUp
	 5WJaSf6ACT7WkhyyCkTlmBZOq8EYBueZEfEX/7IGc6Yf7cxh/3fkS4aiDgKDlsyD6OWPY
	 1AezekWMj4bF1a6NvryT9EHde0wQ/a7zH74N/i2W2fwUycr7upVIssLHIwArXYJkcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qd/SqtcG";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D9D606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D9D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd/SqtcG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so370490f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500927; x=1798105727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=qd/SqtcGqLZ1MPsSDYz27VUStgbgTjY9Mny1pZW/X+bxxYZBbvsMYW9MjvxZ4X4ow6
         NrHDoyjF6oBchZ+7GfHfwW/7qALDGK0el/EJUWKxnD/psUsWDI+TBkYQILgOGeNECjuz
         xHkLbFZle2rrXpuA3Dy98pcKeKrKI1qzfhGagnfBb+B23M493lw9mKUAsMGq6nZjC+V7
         2w4GpR9ye2qQPb7qf0zfGqb1CfuINeP25/XdQlkQEOd153d9va2Iqun7VMlgLVzrfHav
         VCVFLdbTyS65b2s80MIyHtRxR7ScXng4U4Jwq8PtU4NFvdeANWq6Pi0PJ8E0REFBmpp2
         3+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500927; x=1798105727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=CgUBKZvkgqVJJDAQ9SRKkBfdN95ruLP0/1BRFHga1z98o73RKuptS7776dROwmgF2q
         rjnbnim95smzxb9d9FzC7mIl5RIPQV3dDNCaPPnMpJIbPvMGm/p58M+zzs26Uju7gnvH
         YJEnM4LT6Q7C2pxCvbvUWNhwLxDA1967XXAaZPhr8Te4rqq6IzowMT/NYC9gpHAt8dds
         +yHoCV7FIV59R6PQpDMbW25AKFe4iXy3/RczLUJ7QqbHHrkbQLdI4QYYdmwl2WWwbm98
         AWSmol47ypNtvlare8D3m0fJ1iW85AqFvqo60t5lmBEAkudz8fQHHtzLWDLKYBHb4D8E
         JhIw==
X-Forwarded-Encrypted: i=1; AL+hErETNex7RepltiEtHwDh1Fx/Ouief69yIIfcqDIVV4vRDuBScyFcTlp8FNdPHS55N3xrK87/8TQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiY80uIHFPIMoZgzcf4++hZ3joKFdkWzQs1K9eoqgub1WQhj/s
	5fXTMoUSBN26w/L6VAbNuLak2+6+b5G2+XFSh+Jk9lBlJ0+QIkXjklz+
X-Gm-Gg: AZFdTZcRfd/A6LC7kyIASQfxvlkcPFlJk38i1YRvGDrFIeMwx0zNTZ7SR2fzIoetDbp
	Dg+QhsTmrtSbGXEINuFG2MDKiKDFM7d9D4PLoSqniAkZA2r0RF2hxHg7Yyf2HAAwXI1M8extVoX
	OLTEpmj5M/k3tmppdEvfsDyBBUfIbdXfwSVbHLkdgfXqUmAgpJQc0GvS49fmomLZtOYVIgu1SgV
	vN9Vqzl2K9lsCMLJCU5JkiTp7orf6whAswltJjsiN1fDlZymgNxF0v+XnBIUKUdKkb8GTjWjqM6
	7ktxxHISu+nkZQEsDoQq8ForvxZQq7vXMLDQya4CkCEvxBfAKFm9wTMbTHDUftzU42pY6h8rrCk
	nctFNrcMS+bQ5wQltUa/sHs7nA2EfT+oWk0PvZ9QjygiDBs5Rw/qzs9aCotdA/ExQhhcSUoEr7S
	hFZC9UludkAYBC5f2o45V4EPizfnLDt1p+lxsm0A6lZvK74zPEouDJUXfQmGYSfjRl87wayQvKh
	qT0Oiul3srKMjZoYkWwLsZ7TofrCOFzVzxcLCGn087aJlq5C86j5C3Wl+lZ59ort1cmSZHOo3dd
	F4JKKohEK4nN6u6uZRhmq0pje00kfWC2YZz1l24Q7SPSByBHtLmtcNwDcF1d1o/42ttBRnKWTWF
	9Mg==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr39715f8f.23.1797500927451;
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Message-ID: <e1bcb601-112e-4fe1-aaab-1bf6dc346035@gmail.com>
Date: Thu, 17 Dec 2026 10:48:44 +0100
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
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
> and we only afterwards check through pud_trans_unstable() whether the PUD
> entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
> fix a huge pud insertion race during faulting") added the check, but only
> after computing vmf.pmd.
> 
> However, as page faults and some other operations (e.g., MADV_DONTNEED)
> only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
> device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
> table, for example, through a racing page fault, before we call
> pud_trans_unstable(). Consequently, we would treat memory mapped by the
> PUD leaf as a PMD table.
> 
> Let's fix it by computing vmf.pmd only after pud_trans_unstable()
> observed a PMD table, which cannot go away while we hold the VMA or mmap
> lock.
> 
> This has low urgency, as it is very hard to trigger and requires PUD
> leaves. Still CC stable, as the fix is simple.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify code and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
