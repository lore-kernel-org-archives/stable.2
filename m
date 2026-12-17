Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495945;
	b=B4Dpe4CH/yQe/zNR1N50/x5B2yJpsTrxkhudnvE+H0nA1dCd4S+oic6KxRrSjdauf0Lz
	 Ptl2LDBA3BO0LpY6sCTaqp5FbHoMEIbpSXfWmo7ujioAN717k9Mo/agM7t5d+pNVQpFAZ
	 xSPm1ArKvXHy1HiFTIC0OQTbHVignCx+wax5+lzTtPDxpypLxH/QTHKho9ji93hskQjpD
	 TApRyCB+A8aruKSgUyP5/yAZyYNWayiIyOXdlCEk3146G4oolL/GOHlXt4nY/SnIpC1Kh
	 4GSDR5PsTjvhmUFTRDz+CqJoBbQjWJLMxzifsomMeXixTbv32kwjoKMXpbavxzszk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
	b=MMozs/BMfrVB+pjT+g0VQlhm8A9WzTTa6vDcMJlTLiUu9EfgxYTKmJ2oYaWSgg2K5Ijh
	 9Gd7ajl8D1+9jTpGt1v2BJ0zrqpKbCotJpXZHsgtlqgDA/A5rdHNcjEYvGC6Z9GcWnyun
	 EYG90nzMjdUCM3b0OOvCHPf5SmZfyrIMAxGJFyqsFi90DqZDtxjh9NNU76168D1R9D07B
	 JRi0Km1fyrXUIukbh1DBIXHGBxp0L3qE1roPj0uc9ce0dSiqfz6pSrvE+DHZ9G7QKTtOt
	 ohmahAz/qfL1lpiR2YZ6I8WVNsnEc9s9p5Xe1R2qolJxfC+wraXIBQyLeFPFgPbCttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C66606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Jr4Pta7k
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f5dd35dd8so5828251cf.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495944; x=1798100744; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=Jr4Pta7kOq3q+Qi6OMDbux9+5qUCOwXRfjC1OojNu5eF2iQyuAGDNbAzsgAJsNKrh7
         qbYqyU2K5VcBtGNinyAyLD2xA/Cu++DAQ9KUrj0ElNXfJx93+xtdv3EIMELokciz7T9N
         H9igV+Z972Z2px/C/UvYAlYKCHuHQLHstErgVy67KuofETpAv8s+vxewMvNk2Fi/cZeh
         1m+K38WQAC9bfPxcj2fXOasJtozzTQk0G81Kjw6zZaSX9jA76BppoPcJVsXoWu6Qt4Dy
         8Eyr4C5MYeqWH2yjYxNbltRXdORCWamubYMmYmDCZZYh9dbhBSymeivJdo5m/ucD59MM
         Sozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495944; x=1798100744;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=xuLWncQ32O58on+MZTA5QoOLrA6K7Y5V1Q1xjsScfA7GqiPL3Uqs7WDOc0k67n0dDh
         9sQ+18yTVRb79T6gbCqfMaDbF94/7Cmd6r4DcZkp3ookKgFWHSfSYlu9mn9TSDmtiQuk
         GUhGvZIbW0l36e9FymaQYRX+HuMdMaHaCT42hzV+6X/qZfymsT5cse5QAtcAJeyXeS5W
         4280PI8mtI3J9EM9DZgdqvVfvI4ielLA+HVAj5VWRqGa2xKP5IQbmCs6S6KgQJ4zglp/
         D9pPlmVhci2ODNeb9QKVCyS8rHDKfLXZcoxSj+A7jp5yvY8bQtfewZ2UjqPvdHXt4CVs
         gH/A==
X-Forwarded-Encrypted: i=1; AL+hErHiKQzXBcLCAvk3lfiDWktkRtZJ/WXUPep7SBJ3ovHsXSdffYCIsdMQyZ6aRioaOytO15gxSz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkGPBsqZk7LE14X7GDN6QHJfrg2NOP/8syYYU7NRWN+myKbtot
	xCW9GkylffnhtOHG2Dt9eV5jd6qqXZqjsUFgKCQNbkSO2bHuhsvfDmtGRnsVH+0mLJM=
X-Gm-Gg: AZFdTZfX9GgKpT1884SqbASBQf/CeAcSO64UXDZBUqUz4V8u+GN9RMIkDWynOL3tK0m
	lRavPLTdo7WA1+rwsGqXfuKhwTinksE8Twsx5LbYctFYGsrBIlZ3GaFrBwjCqfdL83XS2Ncfn4i
	9MfZLLVK1lB7N4q843mKpIcd0ZiMwuGF3K9HbVmDk+TvMQbdzEcyoSFievLnhY7iRRWEE21yvmy
	yIb/Mx8hQi5ovkIqmzZzEVYYBjYVx8LXIkKyy6lC2cueI+YGEM5tTHkhwdW8ptFlNAv/qQ3/lWF
	d3vlb6k5BPP8wpNV6zpbGR843o1/oXz46MOWNCHUnLeu1ZxrElU/2yX0/hxV60N1LY5lE0ceDlZ
	5x6kUhsGp8FZ2lrx4ONsf3ROkZy5UlI7PdazkLNTr59xxJYRaAHeAnLvUW3ruzB6h5ba4nHvTjo
	mnQuNs0qrs4B8ZbGDCbOr+F2ETCM6AQ/UDTimvYqrbHDyZwSTv9jvUiFwgKzmXIVN/fPaZOqdbs
	ow7DV1iLF3liaA55BrNJUIpCjLjBWtuh3e59HkS/krzhcMQem39+NSKoRa5kqbrTdzhcEEU7y3q
	ZbPNvAbuRqOJHJtqk7frai18rVDOqhnEdwSD9m+RYUPA4KMlTa7cDdi0dGHwAp3dPhHjeafS1BQ
	9oVvlvJCUZmMWrzEhuGTFfwpDkXQ=
X-Received: by 2002:a05:620a:2a10:b0:949:bbc8:4965 with SMTP id af79cd13be357-94f12b9f026mr167972185a.60.1797495943765;
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e04070bb8sm250936185a.19.2026.12.17.00.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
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
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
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
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:25:42 -0500
Message-Id: <179749594212.2329398.15834224923485483660.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated, otherwise seems reasonable even if it's
kind of a wart.  Makes me wonder if there are similar issues with
secretmem elsewhere making this assumption.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
