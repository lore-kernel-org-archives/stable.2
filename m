Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382054;
	b=PirjgrSG0sVnkNcVdhBvbEcfJUJWwcW7W7l75OmmYtCNT3bt7lScLV9BY0WvH6MlDHoI
	 EGJD6SYBEvarhufXEG5fpKXfObDxjah0AdCrIHZzs/1ujdOoqRxNrAO3trUHYIOVFITQZ
	 r8XpD2aCSU1sVsNMLUKHle18+K1i5TRDwAmd8K1vAykmzLLW64KU6iPKmbWh/wDj7hbeG
	 BEMBLAJ4JjdIOtSjey0qPg3YaUrmWEjRwzfbaagnZYkl3KnkuLlwgH5xXsabNjYcFcAiY
	 QpFkWyMUyrjqClS2bTDBNfMUaSAJHC3ete594rxskjVVooTXksyzf2YHiEoOpkNZaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
	b=BHfB3FWW1LObrD0cR78PaDYyBE2U+tUGv6Q6k62miuL1OnCV/Wyz7R84tpqN5+J19xs5
	 DU5snyfeNYoLHbaavPwV1vuY5Oqdf7rDWTocPOGqCmTckHOv1sGj6lIrnfXIA2nG8fN73
	 o9T/pd6BSxgpYZYFokD0N1X8GvAaLTqSdYC8aF3FXDEkHXzbaOabTgCS1lk5EROBoXU/h
	 4AqTSzdxt8r4Z8IPGuXafipBGUgxdF1Th4fvVmfyw5Isbe4mR2wh5qDx93FhfdrSgM10h
	 3s6/kQJn5WPUneZtr0d2ogHnyDsyUZSNoUrwl9dHaLFJC6U/wpfgAwahEsL6E84X/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suqexhwa;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E4D606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E4D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Suqexhwa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5157475e9.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382052; x=1796986852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=SuqexhwaJpfRgpt0neHMu1YxTBU+IEuWC/JQX9TfKeuHAULwIVdjvR7nm/frdkkdsJ
         1SEQmFhll/a1duhfeAVBdxIJ5Z3KjHpY/tgTB3Er3gVXsyNVNLZuRjB4Dq3uAUGJF9El
         xZ3lgnt8mnlqQO0DyVk8d88ZVR5hHK6mjT1D7pc1KZmwKybJbptTQCrdYFP1Y9pjv2jP
         MwwbQOLz+pHqEM8bVp6YPKDQWv794cpm/JoL26Q+qX5vCNnsWYOhtYAUMu7AA4Pl/9ao
         Z4H31U/uKZHFzSyGOYWXIQ+4Ft62ciDvspRcFCaAuDsBr891J7WScadFYOJO9bssbpLt
         7LBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382052; x=1796986852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=sN4gotgxb3ECTvR6ii7T/9/ipVafuiSejcY1xKYXiyeZ0rlPhkFtWjmy0JUy9KX0ep
         +RFGdePAvpmmNgzwT7Y9ZJWOIdGrL1LL3OhxRpJZDQOPPImVciUsPMgmbnjsr8qek7sZ
         TmKaT9gglwtEBGhKbZh8i9BLHUr8TwwLz3K+Y9kZfuSxiSSdSb2vqEJeJTYEDgeh/ymM
         V1Wm53s+2dVGzDM5JvT78J4Lxyxj3h3g8zKVN6o7GyTlj7yOM/rEVyzHJo2vWMOpnfDf
         gXnmmKdzd0Hvc75QuYBVDKxt7QL/cza2LCxvoVqPmrxhH+a1Iuhp6KmxQ+P+PE4P6Lua
         IKFA==
X-Forwarded-Encrypted: i=1; AL+hErFBZEGUScAm23gopnftzLLWmO4+y6dUsgwvskgP7Ak4ix/6RshlyrsnqRC5FbeMiJNkWzIV0No=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+OfiYv/v4/p9NTPh1dB3cLmf5CwGq830/eDvYhyoYNIMySdwx
	v2WqZW4VFAsCG4pPjaaGtn0bfFeoo/GXEG213usfH0AbZw+ik7wUqWFF
X-Gm-Gg: AZFdTZdJq9I27Nt5D3royqS3ZGVhDei3Er91s5tw5FuqU/Isiak0veUhz6O14Lkb3Ip
	EPIHcToTuINgDA+b0eNOZDZM+PlO0fVg8yUM0m4W2NJ3UvBeF5kw8Ep3l07fUWErX5JWA+C7hxG
	iQmFnGRIVxcFG5mrOF3wEhUJDas8ULXkX/A7TTfXLC4cI2Y54naSeCWguW5fb5V0hhCIw1yDJS2
	Go8xQeVisru3fNqb1jtEI4rNEduN/C0/TIbZT6W5aiiqPPwm3m6RGf46sMoJK/cBJehZNlJE1S6
	ThMDVtkuNOgVDvtMFMk19WiBBUoLb+0huajyNeiPf75nkX0vQeZdgiz+uUbaeHeb8XXBmuluayY
	AdhZhM81eXuLasb6yz9daoqQ0XYPLOaPEQ7wIHboSRstm2yWYalyBgwkMpMCeGVfrEOWKxh/CD7
	mUazo4+1/U8jFjdKge0rPBynlcMSRhzXNkp+uX1sgBZN59tWwyMpnkxzdxY6VG2vg4aTO8QEGqE
	8hAL4o6BIsjAZUXalflJvZZzDQLlkiR2bdrXoCmxz2tyFkjYnfdQH/nSUtyVZnBQI6PyrCRS/Mc
	O8GNOLYFtzC16zuKRSUTmv8UigMfFM8mdz1diajI1k9xuj1E0zagdSU0ghoVmZE2dp/ZIUd4EzO
	w
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr28070435e9.5.1796382040253;
        Fri, 04 Dec 2026 03:00:40 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm24860445e9.2.2026.12.04.03.00.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:00:39 -0800 (PST)
Message-ID: <ae97edea-48a1-4511-8744-3f50b3a8b397@gmail.com>
Date: Fri, 4 Dec 2026 12:00:36 +0100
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
Subject: Re: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
