Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246722;
	b=fJIo5pZaSMXtqd6+XhHRIoMISiMCC472J+EAIgqSwU+sztwS3/ZLsvHM2q+Ldeu4VrEU
	 Zx7rxVav+vBxfdK+MjnQ0SABuQ5Kt0WoF0QWbcBU0C6yfqoH3+X2jU4ya2lun2S2c57Y9
	 uJt3JlcUOTMY5G0x2/6r7x/LXnaBDimkfRLh3mOC3nXKrxoShIX8cHaCPCkCh4b6zIXQG
	 D1V7nQONhGV697QIukk0okFXv3hLXV2wHalji6tQyKeHWmRtG1k++JGnZ9a4yS2rWxce+
	 XVQuq8pD7SCZ5vnQWvDaJ70cRPZISudsPjQBN3vqA7xDaULx++jTgvn7TNl9hzkPTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
	b=qQHIfZDGuSIKaWs6MSn/Ul4So+1UwGWriRM1uV8k0K6Am+N9ZfHV/Z03kNDtKNFTZOdM
	 2SfXWEVkTjXfPHvYzrYrOq03a22YeqFbnMUlo1fjCLpvYn6hgqA4I0vdAd65UGnkrIo11
	 3aGOz1mHrhKdqMhJtyVG/erpTkKD2Bh6uMKb/8WMrRPLlxJqPdTGgIDKaHiXs6iZxgrbf
	 Ome84bPECU0sLj4Jto7tU9q2bFvdm8M0feqM3LFxDvxgJNn6Akq7BeJbmkIACtVwt5LOj
	 QjbpNW/+KYaRJ3l7rcV8aD+0uT9grGbIN4LD6LDSLT2Bt0u6m6xscYgGtCIX2faEZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HHeGdVRu;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010EE606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HHeGdVRu
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5363316fa0cso142216531cf.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246721; x=1796851521; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=HHeGdVRu5TUdg7KvVdwCoEZ/aSUTSqPdO9JnKpNbNnSMX/Y/T8KzIJtfgF1Jzins/g
         aAXlA+8ASlf6dT3HX5JntEWxk+RmAvdIdosyagAIUe2qStD+B9AWpLlvro8jV68aJamw
         PD5oyDRLp99BxHvAjYzRI1J5yla2Q9NFfPpcjGQ1VRHLNosnINCz3NTaAPrcwiYCK/8I
         +xttJB0rBx01jK7sS+a9ptZgTB2X6ISqisF1GngEDl9hWQiicTPdDja8nrcRzPuQhejC
         pYDmXViFXoPBrfb9X7SF+7hxXrGuZ59OKUp0HjVmFQ50Xax72G5CIzKb12s5P2pkRiOM
         aP1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246721; x=1796851521;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=z93iCU8Gld7egEo0sGd+kBuPgm/R7Ea6wip9zhrrU6lu6BIl3v7bPoFQaYIe90vCGL
         O5iZpWYXPtn2StzM6J0Cm9DL+aSZ7vXXNTbZKF0KPD7i+f7q7ZghPvm6OVRurO512xhp
         TYWLGVy/XCqnO75Zbg7KdWZMJCSOZ4rAzGaMdiwz/Wm0TUE/413v5S+bJ7ymr+OaRyBn
         dTb//FDeowlZ2ek3p4wcfVi7x5hpkOmYWZuXJnnUuJI0b6AFwiyHKMQ8xQE6neTlYTUg
         eUOSPE5yI8aCngQ+OOZdYFG36vlOpTBbCknDrTnitVqgvYXD8CHlgO3o40bRyv0i+kIQ
         i7sg==
X-Forwarded-Encrypted: i=1; AL+hErF2vajyrMMU6s/Rtxxxs03VAZv9yr3Isek42nF2kGZJ0WTRn0i9c7yFr2pYSQsT8ZmwjMohEdg=@vger.kernel.org
X-Gm-Message-State: APuU4Z80v4d/DNiAh5T/MVyY7mOMySpY+gAC22z1/GGzSiD7lFYwk6SH
	31BtXJ1VzpUYcqtEk35AyoO9RFTeVb/EqW+CKy6CCpBd8GfUAbw/EXRU/FaF+6Mt748=
X-Gm-Gg: AZFdTZfH0l7QS6jmpHP7qT/YwUpUuPjjSKWrh+Uwjzm35xsFdk1MbeUI6AiGDZlL659
	dgst3nTK6PKBbIi2GFWOKqzrzpErL0e5NRZ77ThOgvB/pSP3PDBMloN//MNRtKB+foaPzWcMLbZ
	JcUagHardm5CF9kgj6WopswcZM3mg+mgSw+OwoYJQ86PD7IcOpipAmG2OtBDxmcVkQ7z6jp81hl
	/ublAbyf8J3dbOi5XOjbS7U3+RZDlNaZCEWL+h/TehSy9w8qiATseez9sKvVz/t2mX6qjhJpk2K
	+6yOpqihfwaOEPpHTuQ8yUsNFM+4dqzSCC9XCzBXRaTxHFKtrzdleFzK0a0c8xD7i3taaieTVOd
	1nyTP1v1zyGIqCmugO5lBb+t9pUWINBBcMc0S8NSQZXzb3pt6EivJTKTvQYGWktx0SOePDh7IHl
	UDZ2LYrl4RUQ0kv7FCs9lMZxkKkialLP+9z2YLHc+zgYpef0eICL5eZDoQtt3n2rSlLvnPsH/Nq
	4YuHyfmbJ8mH/IyTNK4KKZvKpYsDt1T5Xa9l36hZ5H1WGGPeWIop9+gjRK+XO/ZWyUIBJ701wOw
	ie/uCCb2XGz+9eBL/pITZcek8uap3Kq/81JBP2F3ze3/qtGhvORtL7+h5t70pgIVwA26a2fOqD4
	NpeaGaq3y4XRCOXN3es6eczCW3xgT
X-Received: by 2002:a05:622a:4d97:b0:532:abc9:8f4f with SMTP id d75a77b69052e-55d76a1fc19mr763773071cf.37.1796246720621;
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921cf1e78ebsm9347406d6.16.2026.12.02.13.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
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
Subject: Re: [PATCH 02/32] mm/shmem: don't skip parts of a split swap entry
 when punching holes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:25:17 -0500
Message-Id: <179624671795.2841792.9232720270890845730.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>     hole punch                        read()
>     ==========                        ======
>     find_get_entries()
>       index 192: swap, order 6
>       index 256: swap, order 6
>                                       shmem_swapin_folio(), index 200
>                                         shmem_split_large_entry()
>     shmem_free_swap(), index 192
>       order 0 by now: frees 1 page
>     shmem_free_swap(), index 256
>       /* 193 to 255 are left behind */
> 
> While truncate scans again until nothing is left, a hole punch only
> makes a single pass and does not revisit these entries.
> 
> Consequently, punching a hole into a shmem/tmpfs file with large swap
> entries can leave old data behind if it races with a read of that range:
> fallocate() succeeds, but later reads return the old data instead of
> zeroes, and the swap space stays in use.
> 
> Let's fix it by letting shmem_free_swap() return the number of pages the
> swap entry covered, and looking up the remaining entries again starting
> at the first index that was not freed.
> 
> As the first loop in shmem_undo_range() already frees all swap entries
> within the range, these additional lookups are rare.
> 
> This has low urgency, as the race is hard to hit.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

race is indeed hard to hit, i could not actually prove that i could
hit it even with the normal tricks.  I did at least validate the
behavior looks otherwise unchanged and the return value is a nice
improvement.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

