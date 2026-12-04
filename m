Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381764;
	b=W+zi6cykKVnPmyArnOsYfCQr53VHi9MXgWP9oBR7k0DpdIkrvfqiHva94FBi8+pICLC5
	 I5vllq5K2hh4LC/QXc82mKz4+QjFs9jDlQM+OLHO2LbUtTQUSZ50NgXlMVJ3Kok4SMijs
	 PBPI4lwQI5tGrhiFj1OqQg1zhZgEWPCjoMs1aFpgx/ZVvbPse5ScX+O0L0HBs3vqz+0kl
	 V6+ELUsZ2xVFtm0x0FHsv//QT196MEpPtOzwjOySfFy0kTzXolkAYarytsbsCxtC+COwy
	 1feugGFnDKjSZ7T7NCd/EQBlSItdYwoTe6omTQswmfKJxLV0LHs8k5ul27/JKGB0vzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
	b=gcL+q5ZaQlRCxXbQdeV9sGSPJRpK51nZ87uTACIkwnvgxSWEzy3BI2NCIlXZPKgG5QFN
	 1bWFJsYFfncKhxKY6eHbuGpFom9v53cO5IQfjb6Bxdi0whRP/ZOaFk+6QHZweOwjgYdyS
	 SQSXVqtFGVXsXt4+LjP+2cJm0QKw20PIzCY1l8L8JR3B7rzlOrOdYsKAvDJ37A5JKN3Sv
	 a7nYx5W5k/VvfTZzwcaSJmqZPGsyatG7r5DBT/e/7RGQy7f0EQUcN+NlD0Z5XTcumsCao
	 8izcH5rLYMRNbjHJEJKri7vVKxtRo3CxmjyByQwZbkEZGk0XZpSkuxg/jmdoRgaqQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92A0606A687
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92A0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so6703185e9.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 02:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381761; x=1796986561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=rFwG1ZKCeheU1CMtyxC7bubg+Z+lgQB6MIkmS+T1/gmZSH0t+xTWIpblvGTc1I4tIP
         D27xua7lPT4bEqIw7d5xFlasBrxjuZ9QA41hersywls1EEGhE6FYWTSLC2iMFBw/PD3S
         rtwxGXpJebZCCzU1nwCEGsRIE4i+SDpIU5phFZcVEe8CoWEyYdnum5NOkwL9VNpi3am2
         MH7x4ebc3jQ3LQ317ZXV2W6nUuo21aH+lNI24RAnKSiuAfeze1IoZLtqOwh2NWPp1peX
         6atZsF6NtmGIvUGRKscExDhoCD3hJD3wm/H957wybkIaK5VkKLaSej3O/tXdWQwQJTtL
         iRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381761; x=1796986561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=ZJXQzMhfKyoDGt05YVeqeIBINJuv/4i/o9xD3a+zldNGTjGpqDO59SYQOidq1Qb2Oc
         bCmri/7k3T0RXksNGBRbtysKp7euyQZhnLLSzV1YVeFclurR8bCcVyrfgOn+EcYsolmc
         lS/K2yRPfE12rHO7Rk/Ds00vcSkefsZiVWgOiAKHy81GzoIGeIlHIPS8vse6V8Ltw7u6
         hXqEngbGfpKEcgh+RNfed8IFR8Y92RgI+g9cSy63Qd9j/0+RZegz4FBBxz4XtvFvYU0H
         xpCvVfNqXnu/4HWYun9zKhb/LKLPKSRK8MctbH2b1DKTq8VMP2pZrj5XEQF+2xSiu/Pe
         mciw==
X-Forwarded-Encrypted: i=1; AL+hErEjXRtOqTEVuVGAyIUO3RvW6slzrr80A3rvTeRsUkjBTFGZOQNOcswCQDQm3f8id1EwjJj4zOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UgG/Fm7K0SzlZ8hdyBZVLBoCZbVMjyi0CU/gJJTefLaD0bM5K
	s5ihQYlXfrxVmfkK7hjmJUCEwUHjTn37iXcKUQ12l1dhFAk/1cp+yBsr
X-Gm-Gg: AZFdTZcOC7cuJHOjehLxs8DUYJ7iR34OiLGdTwNWmEVM3rsWyPi2dfIAjH2OmqTrcsf
	hVVDlyUUmr4H+Vbvp2cqnEUEk5pvE3xITkV8QMQEu2tj539BtTffE0PdWksfewt0sqh5HXccFCE
	jpK33eNejxPClHm732CsrV8ZrAQGt8UG6vIhkVFpAA0ctJB0iKHZXlx/el0XI8utt5flfTw46PG
	kN3ATRdys/1u41L0vmTB8F1SQOlQuTS2Zfad06C7VZtGoJ1Ameg/Rpg9YWjKKt/o0gPiJtE6gSH
	xDNz47PrveKQH2pJlHd2r/NhFtlxw6i3nCuwcZ51Vrez7eoD2fHyJrE/03E/ilB5z0EsJc/U1ns
	cvqDdzWd8w7ZXEwUwWvASOsmfVEH04S0cYxO01ATV4WyHW4mRJpa48X5NAan7hp09rj9o9m76Ai
	HiP5Qig3ZxRSFCaI8DXh4b1fwmhn3UPrrjaBopZy7/epqUkJamMHAJSiDb7oqVkQXaashiQbqtJ
	39AiQ3Vv0LQr/lHrhBQMggN6bUIck2giZmmGEiz47V+fbcXSTtGuptG24mvyJjbh8S3RToLlSE7
	X49imAMfpwG1jH2DRGscoQIxg6fzvbGjZvSEtS2+gKy30KkuDP5Z4kw=
X-Received: by 2002:a05:600c:c16a:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bbeb89cc31mr23838595e9.20.1796381760828;
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm140385865e9.1.2026.12.04.02.55.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Message-ID: <a1ad6b0d-976f-4709-b642-bb6180f9add4@gmail.com>
Date: Fri, 4 Dec 2026 11:55:57 +0100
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
Subject: Re: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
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
 <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
> ("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
> vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
> clear_refs never clears the soft-dirty bits of hugetlb entries.
> 
> However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
> CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
> without VM_WRITE can then loop in __get_user_pages() until the task is
> killed, with the mmap_lock held for reading:
> 
>     __get_user_pages()
>     retry:
>       follow_page_mask()
>         follow_huge_pmd()
>           can_follow_write_pmd()
>             pmd_needs_soft_dirty_wp() is true
>           returns NULL
>       faultin_page()
>         hugetlb_wp()
>           set_huge_ptep_maybe_writable()
>             no VM_WRITE: the entry stays as it is
>         returns 0
>       goto retry
> 
> Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
> treat hugetlb pages as soft-dirty.
> 
> This has low urgency, as the loop can be killed.
> 
> Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
