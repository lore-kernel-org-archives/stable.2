Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247129;
	b=aBUcm4xghe739scFx5GSef73kT8yl4phoeG7bN6pJ9pXohFNJAcaw1cG+FUj3olWkdIR
	 KaCr29zHHIuWPbOYir1XJvvpQo00IKaeyUU/ntIkvvxiHrhAwaqbB4XhT9/ldpuybIzGs
	 gzUe1ceHcemNLYVS4GY2n+GWFl9ZndTZ+aGr0+Jk/K+iG0UOq0flWGY6kJo7BtifUMZ9V
	 Myc5MtpBUABRhxtqReM8cu+s7Yq60+Wm89HO24BVArxzw0qoaj1f5iKmovyNpKlPjR6DA
	 bN1J83HfGZAypGn/Z3ygt/0psNCqkZtOctJqapA6Tnk7hajw/+gm5lmHzAm4eCJ0JWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
	b=Ra9viOZ7WJTZ/o0fw8eZvCORG2MJANHOxb/OcL9wioommKX1Yr1oOwqs53qpI8ibBpH7
	 xzy+vExVZdHHzVhdvpB7mQgzaDysxDaa3yjfhDle8YdS+u7ZZwFGoENngboWguTNDsqR/
	 5DpOhLQt7kpJpULq71UG4CFTFzSS5CTDYf6sftyDLi7vcg2SsLG8T7xbqv5uu5dUfFUcB
	 45pdCozKiWtyS4JlJbyLnDt6O4fJsB7xrBnyrTBWf2V23G2i/Atg1Xylo+eThnk1tfOvE
	 9yh010zhnDyZ2PnAlSU27yvc1wkjyyF7/+ZrFYNdJQNjNuW16P1TAa7T/PRDdFprL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AhEO3s2p;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284F0606A69F
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284F0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AhEO3s2p
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c5b6584ceso97876401cf.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247128; x=1796851928; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=AhEO3s2pFpAN+HEb4pNVQZyrsoGtNsHlROLhMQ07Sa/vSvcYEsdOSRsQsl9wLyn/zT
         yfmoLlWt/tIx4Up8qi80M2BULVBoN7PFfICgVbaqfbHDHbYvU5RCnkH+qVcv8+EL9aJI
         SMUohELC9RpxlfOR5YHiikjRPzlsASOinXpYx6T5ujs2I1WrgS+cX//rLHO5DRFM7cW8
         Gx7OLuUotXORAeERfCZY0iQNhdNV0k4amtJdq0wQSNvbD5nK1rpRCC4W8e/LtugCDP/I
         uRG/tAX/GQWU9MrOfrRQ3EQwKBFPalBWftAXupTMsw63QNbKDdwt2kVarJ8oqFSyJKNd
         S8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247128; x=1796851928;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=lPnddCT6lRmD9tz01WT4kgBw2VzgRxd9262X3IzHkFxXYupLOeRxdD9k8ljgmv2XQG
         d3O7UTvxFfFNtpavmIJYAlOejvEbU8JAxvejusB65e3gX1x/jp9JDgeadNH2TlD8xz6p
         T9NCLJfYeEQ2t0MnMiulwEXgEGAAbDAPW8Se38JER6yepYMmzzP1nWAE0KWE25ad25ua
         01hJ/c0R1zkfPkfZKvhL2JdTwJ83OwTRBs6cOFcUT+QIjEiesuFilbrY/IpdT3X8SyGb
         ilAc8xZW/NtVe4ourm8oGPU3hPbFZxJDd2vto1CmlP56cwJvxm92a86ej/iu8TmMDfTo
         jRKA==
X-Forwarded-Encrypted: i=1; AL+hErG53YIRe/N2244ztjwbEVXbRceZRQdyfGSVxkf19nRKwRkzeQCAmcwZIAx1wkY87oR6dQf5ozA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l4bkAF2GEwfVFIAJmO9bXRMUeWAQsWBbn1cmtihf6MV73B1kI
	1FSx/5qQ+hNGODhvXT4mKlPlYG1FqQKB2HakeLLhMugqrWQLvM5RfaUQ1xPJAZkYhME=
X-Gm-Gg: AZFdTZdDlKFtwfZRjdJydqhXgyLuYEpdjBij/7cXjnJqsoQDNhycxjNiw3oBBhE+Syp
	SkwYfO1Yb+8zzLMy+eBXqfwtUxReu8Ftd+7YuNOcL5tD847Cvu2vjp3SOvkC/rsG/7eO0P4ZKJ/
	imvpksLKthaiKBPlNWssnfG4o95Ds1xTKFnI/Iu+VjeXahISQoG+GiKPuuQno4m4XnOaASk08SS
	L08NkGFsp0W3MrXC38KdTvmF1TBabU9/mlZ2n8V7kj9XASVIvW0pyraQDK2BnOpHbLv74NFGwQg
	ZORIR/cHv1d44241tt8u8wUcLIjL0c5mgCsheih/WEEd29tnyAsTpK2qCq7BgoxnfOr3GARd52M
	YRVyJVgs+k3Vt675xb9HDi6YVbzDUDgX0WHmLoYGSaa/avm6yh/PQEOXONfnrkR2o6m+FgExNXy
	8vU2aK0MW0GTsjwwamx4CKvtIhPTq5Y0RGbUHuUMlSvd4p8u8Zv8ocCAW7JH+S1jfHZNjU5lgZQ
	g3oSAnRaP5Ce7YVrlb8ndrNkwo4TY5F81D1vzCIStXptAI652vpDO0oygcMWeOiejRjeqIyJRVS
	jaGgnbp2SorOSBW32iJ3se7BmgPSmT9zfMs6paqcyGmWSYXQxT4MzvlXKu0w7XLi8TJoNi7h/55
	/V1ZvFNk=
X-Received: by 2002:a05:622a:178b:b0:532:f0a2:ef4 with SMTP id d75a77b69052e-55d769b8ec2mr873495081cf.26.1796247128102;
        Wed, 02 Dec 2026 13:32:08 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm341828301cf.25.2026.12.02.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:32:07 -0800 (PST)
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:32:05 -0500
Message-Id: <179624712584.2841792.3669492131184045443.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I wasn't actually able to reproduce this deadlock, but i was able to
confirm the dangerous ordering in a contrived test at least.  Were you
able to produce the deadlock yourself?

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

