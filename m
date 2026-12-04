Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384340;
	b=yvRy8nNg8/mjRjxp97RUne+6lBMjjomB/sAhOR77QZ4CXXMWQOUY4/GuoYKyQhqfUoVA
	 7zB8spwGAu8cEvvSvkgSIf3Y4zFjsDwg0Y+UXL9BjtwPikTtDoHvf9TWQaCgG1IyieoYJ
	 c2Q4Ms788vg3qONTCgUWEI/4/XAISGvLE16hEW/DHk0UoA5cDbbtd3RKUk35qMCZSqoV9
	 BYbwGqHdhJj/bKRX1EmplJaBDG+3ORRt+6CiZVMfc1mq/SRaEuOy2yF2s0qoNX+Mhw7P2
	 LkG46+kxSE7B/wrgOJaH2KfIACF5DC6XqowgZWEt4MLgm6mF6CXwLE+G4lviOgSC7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
	b=YhyFmIWirD5VBcaTclVsEJ/Td/ZneCv8+NBAZjxYmpJcxRJHvB3e0ZzeBWzHrapPsIjk
	 0PdbePhUqUXtc+R6wFi6IGiQzCyFF0wlUaZbu1Q9899to4Uq4l8nfkHV27QGWBlLpEj44
	 7cS+O5Do0bV4lfVZAkQzxGlDGgy7HnC5JzEXUt04Y/0YnbOoa4hH/MNsexONE3wU5LvEm
	 NXOOnXCIJU3Z1DK+GUSTRIK87PZmvhKF9xG3bj8rorZrbcc4uYcQ3bCPsJU+NAWRJmgJ0
	 laa3qHi87/tUMAW1+bsQqBzTP/Kx/NCvp8x5bxmctS/FTZdd/i+X/03I4RRRWQH78QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykmCZduu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58F1606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykmCZduu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6624595e9.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384338; x=1796989138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=ykmCZduuyk0UOpGjm0ISNGTCtUoGuCO+11Sml2InAasTdt715vlxkwoktLKTjx94vy
         3OYV7flAwr4K4//HV+kjqRdkNg6cQFiEwif96LjKzL7hkR6+AWezpWdaUrAyLtSPi11T
         HNNXPJ9J1KwGhNZ5vg9c4JEd5HM+BVYys5VK0uWyVrB/2UX42/3PlT0TjYZ3/IvQON8s
         opXh/CoTcZOxuk0OisFNNlLMQpkoBHHELXV2jBsebg1KrMmEYGN3nhYqF63x0UR/B0SV
         PwBGbhQmf3973yT8yuUa7VekMYoATCOQQqBht/44TzHMv4wkMaedz22n1uSkM/OfTTTu
         e3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384338; x=1796989138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=SgcXuNzraDr+suGUEVsy3fKKfp5sBWN5cHEiPU57Sk/qdFcm31QWp2HkdzNUj+b+rd
         dXU3sJ/w4YmpCtAf23dgHhJAv+zZkjzDp8bfjXVl+439O3F+XBwvpjQG7WeEtK3S3DtA
         zT5ChHfX3TO8QwgxcLVcr7N/na0KQ4ojOcCx/9Iy0HkE3wO0b4YSE3LYrqJEzues+XGt
         fYbt3g9nrI9gGSq51jwGWIk4iQr8XqECQTub5rxUAX+f6l95l9WD4EOrC3qCTMfl9t76
         rhES1Paupojx3p+cIWdO1jVq0jkhzLRd1DuoWVCEo3X+awDcyxqNKt3TULlMtE3t6ROR
         hUKg==
X-Forwarded-Encrypted: i=1; AL+hErE+lVdSGqFUyJospRQzK2OA2KtK0XbrYnnmBZ2NjHiRJ5V4OIChrexBmE2A5PfQMtbnnttC/CM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kn+vlxTFW4596L5fxn98XWCJOVe3jRHVCLsDisxqod8/Blqtc
	HZAxXrXK+SKt382JTOW1bYx13euQCe6g3qTZRopeMhD6yQz1vIucJC2d
X-Gm-Gg: AZFdTZd3fQztLB5wVQwPEhHD5bHSUvokg74wrJtIgpcCQEzCqwg1R7koKC354tPONJg
	R3+8yuHKYqZ3c3gu/wkxDjkc18LnanX98q5QgXoWHqdVEnufK9gjlLM1jasGa3s5R2ztbqF6ogI
	hL3QuGxbh6dAX6Jads2G2CPfSZegpPXzjo54g3XzISyINeM7ln2jmZ1Z0aHfrhFoXVEdC2GH/r5
	YNGrPKQ8zQkdxWSY0oVwHzeTV9ggl9cQKGim0+b9gaU/2sh0v/rIRIClpJUX9ZvEc08Tf2xL+SC
	69LSgtuZeOnGgAuLHQV7jnugEqw0drvuSVBS0JlD8tAG3HmVrA8gE/0VtxXzBQF7MEPdFtzy5u7
	xVTSfx/JChf/gauN/xTVoNipygmlIoM5Sn9zmYgElppeX+dqQfbdpUzuZv7TCu8jtF2Cp2QGdeT
	hCL/4Kam8P+F10Dk7FB1TYheok//qmIP5L7FcsVyVbfAjLhWwOt3Kzt2N0Hmy9s2Jd+ZYxLx8GQ
	aMOKgYPS+c2og6VHGslCqfpnRl5SDWo+XbGOmpBMWoW73A0pR98LCb3dE1efR6JRWpbg2m+aCIb
	hiBBDWUzZC7LoPId2cu3+xse/ycZXKZclDPVARfiCKow9vIzQyCk+CQ=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr35149925e9.2.1796384337949;
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm161983035e9.14.2026.12.04.03.38.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Message-ID: <1a321e6c-eda2-422e-9396-7360cdfb70f2@gmail.com>
Date: Fri, 4 Dec 2026 12:38:54 +0100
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
Subject: Re: [PATCH v2 28/35] mm/migrate: check hugetlb PMD sharing in
 move_pages()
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
 <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Without MPOL_MF_MOVE_ALL, which requires CAP_SYS_NICE, move_pages(2)
> refuses to migrate folios that might be mapped by other processes.
> 
> However, folio_maybe_mapped_shared() does not check for page table
> sharing. So move_pages(2) with MPOL_MF_MOVE can migrate hugetlb
> folios that other processes map.
> 
> mbind(2) and migrate_pages(2) already handle PMD table sharing since
> commit 73bdf65ea748 ("migrate: hugetlb: check for hugetlb shared PMD in
> node migration"), but we missed move_pages(2).
> 
> Let's fix it by using hugetlb_folio_maybe_mapped_shared() for hugetlb
> folios in move_pages(2). Such folios are now reported with -EACCES in
> the status array.
> 
> Rework the code to have separate checks for hugetlb vs. !hugetlb.
> 
> This has low urgency.
> 
> Fixes: e632a938d914 ("mm: migrate: add hugepage migration code to move_pages()")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
