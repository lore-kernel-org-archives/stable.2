Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500908;
	b=bmqw5jvUhzprPFdmFaK0UeUVWAsWHYP1xlAnRA44cWO0tKVc2HC+wm2fCQFa/GKnMYfl
	 mU1seibI5q29Kpnza9MEjkMr7VXdmiG5FlSaEQiwE/8za1Hp/uWHq/YG7F1oT255MibYn
	 l93p0RFgpEJw5qEjLEtY17GBx5x2b8yRlbGdil4/Sr2tM2aicm9AkTT0N2oEwiXxVNPgs
	 O2Ftj55s0rbBv2B7CVT2oQ+9CsmglYHDfACGWMbUn8stMucigCpwglEc8eWPOK0JlhoAP
	 ETmQQTDou2qe/IAzUOesGKLvLvWNb3wDmGgxWnROo8ivms1b0sVREDswvV9mVqX/Pqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
	b=sv5l2Awb1iLoGc4MoaYnS/L6WtsccchUfqDWhBnoczCwsMBghw8PlvT3T0IkZcvNzAsn
	 0YAYfDD78J9k5ZXOZrsX5zlCiy93UixgIqdWhlDaDpYe2LI1/bg8yNwjoE3ta1JM8pOfL
	 V/qCPxqWCNr3g8otObHiDURTgK8nqdJ+UPcq/rzLOVkJ2h4Om16zbSGgniEoYwtLAQy6C
	 kgzsDHaExK+VR/Q5G5Li6GucdTM6DwehBIwKma5zN/EQLd5dMzoBHDyHziooVs3R/6q2S
	 x6sWKvKITmbUiGIGCAxJ1eLDnjPeweXPcMyeXHjmBty5Y1d0A9wxkpc5/V92qYCvVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869E2606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd999df950so4250795e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500907; x=1798105707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=Bz3lnfTvcLXrfDZnECmRQqZOpTisqIwGmB+B0cLAL7zOkSgJoqxmas3NHtppnSMrBA
         NJH47ln+S89aFrI52Ig1+D1k9SvCZyPXmAdBifogCC2RJ+krgbZqaB16nt73aFNay1F0
         4tjGYF0mtaKTlrmhxv2vZDBXQaIYImORPGaCIke3oqUwXPMlLDeK+aFpq9tKpP5HP01Q
         gIpMGU7KZaFsViVzSQlQ4HQPPINIVP8yC3Cac3lLzIr/kLEd0Vw0RPSNmi92BJVsI4Ax
         SCerd9Ch2nz+8U9kOt/KWzx51+1tDJUamgx2gkoP91vTerdtKCs2APZF3Sj20SRg4PEF
         meYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500907; x=1798105707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=nhIM+N9tkmdL+XMQxj+3PKYyWwxAb5GX5vsO7VUCRJm29J4TgvG5wmRUW1TDbDvZ+F
         PWrueMm8Y/yC14Q7eIwAbKqr7ZJpezcuzCxAEFeRhABXZqALNULphWWRkMq1HQxze0tZ
         vVI89uU3wniIWXpnEFxT/nOmZ0p8FJ9gJFohTlBhLk0fzB/juwprqq1omKfKe3LJDECC
         2Zrs9JMGDfhKX8U1E7lUN1ywZLgXEcHUmdiFi9f8HbNqVoEJzF8KJqi0OA6DS564h6nh
         1Mj87PX4C1GVhOiuXFymd0EBHU966lNtakbf4+aVYl5+VLv/Ed2r9wp2Ca6dZCLpsMxJ
         o5IQ==
X-Forwarded-Encrypted: i=1; AL+hErGJZtiuFzOQfEzrvXPeSG7voKihwD5ONSsOsSzuOs9YkQo1RXeOCM0q1/YoDfoN/aSfYLa2+ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2UsMr7UIUaVyBYUPpv8AXrH953kxzW+m4KverZPtA59DVttlL
	XSAv87CK7Nws9EvBqQru8ei8WKrasuGgzNZX+PmDfw/VXw5SOaefuzNq
X-Gm-Gg: AZFdTZf6D8ig3GNhkKvdfkvWoKVBmJe0uly9vl/wqtdy/9TJAP2qiz1jV1cAsStBReq
	l1+cffXt+IOCfXQzeF8t6NZyYvkWZONTMn0nsej2rpg9B2KSp4E6n50PiNohi5QJD36RygHWafc
	aBewn/DHvnwGt59q0W/NrhhaqTesFllvRLZOxF1fvKXRHm6RavQZMqv28eMh20pIBAh19lHiDE6
	8lTn2eHzu3Q2rrO6z4mFxkoWtL0mSYVEhDZF6fTXEKoMAHX8fGwsoCndSJFXOmFjFU7P9rs2GnM
	lg4rMYXCl0Ua/OTqXSWQQFSGm1e+S4qGRTOv7vPQgk9KmeOpoin/WXjBZY3qLRt9nSeYE1+dWDA
	H815V2XIibTlh/T9Kf8JbeLrP2QwbQcyQDQKBG0hYm7zS5xQUQGcrOJsP4h9VsRetwqMv4eRU34
	zByrRYnM0hQX6E9WptXaYVEO+wQBfwVnLLUQCNtdx8J9LZTHc49DeiZIb2Rar4oEuL0wthZYcEf
	GnWl18UWIWFi5hfsbZhhql4PrYJO5C2cP5M3Sp1hRhzQAtaDStzztiL91D2/mKpg7LuKhfhzQt7
	idB79sgI58J4kFjKWiuWTJKNnqctcEsGRFVCll0P8gWvWpIFYPwFvC4kd0+xXqcSZuRVEn4sdoz
	dSg==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr23836645e9.26.1797500906729;
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm201507605e9.13.2026.12.17.01.48.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Message-ID: <4464e3dd-d204-4e68-82d6-7c0840dfdd75@gmail.com>
Date: Thu, 17 Dec 2026 10:48:21 +0100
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
