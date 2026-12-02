Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246958;
	b=IzVlZA6V6VRajem98BSbtEgicQee7IlW4Hn1RCZslxWQyy5uXHEyNZhF6cXz17g/Wpa8
	 GIGLIbUKzk5aZEWWcuJiwB4jAIHDrADtAtt1cpcYC3QhW2Wd8JFWUvw2AtigRxfoI9oDg
	 UZYnZB0S92HM5gBIq1Dr1X4QSVNAL/I18VtISPEXxhHeJOpgn9RI+DS42fYZkFJchqxx0
	 fM2/6BZZs2HvV0DH9QqZyBAU17Z9gRpPjY1BUXnvzZgHzbMccu42hFJYlX6MhrDeRT0k1
	 Y6oHNqHB234zp4xQ6uj65aFLqCuS4VUvy8zutOIK0TpRBkAndQ/lJNiCX1aruiGgk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
	b=xRBPGVvN/pYhxzjx1sv0YXmgVY3HWPY9Ueql555OEqsfAthBJlFb87cGQIl9nMf6z0wD
	 19SIge31x9xYPOGYw+/KugJ1KparKN1R8C8sPDwdjctFCP3NBIhIdweLdia6VrV99jOea
	 XgO9W0Mse9X1p8mWxOHLQf/VbiVzZlvGDd6+nP8q7wwlT40aCLoxG8Jr5LbRvAW1X/Ez/
	 rVs9hb98eo4CvBSAzry5ehKoOxaptF/xg1ayymH92Y6Tt+mnLuWjL7+ylp+nRs5J64Kvy
	 vaUaaXK7yTmgb8Zx+j+oXN8z5XVx92podEJbh1qDu5XNXeZgdybdfIDGkwGBCQU7iwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kVTT+5xI;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C2B606A330
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kVTT+5xI
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e7fc8265aso87836646d6.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246957; x=1796851757; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=kVTT+5xIqL5mIWkuOcH2UozlEkuWL1BgrsPEyXV/D5eycgKsqdEF2vZc0Lq3GDLpfN
         cqNuzc8Hw+K/OMAA5/sZYFunBQFVvDtD+RvWuJaCkaPfPYJ3yi+KkmjMwOeU6UKrFUP4
         Sv2sKa8keGJREcxo5wc0dwkCfkT7L+zCD1JGKJ1zgsC6nUnFQL5QKhfGQCws+1lm3cWi
         xQB7kJohUTtTWTsq//EjGrdTRyzr9ibK2lTdEwsse3j7vHvGG7+z34WDZEYNX1jX/35q
         zThQjEVNLdF8VGotW01f3W/XwDYUfVqLIGoI/VJTgQquhe9tdH+mfU2yJkgKiWBwHQkC
         lpZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246957; x=1796851757;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=CgvWsxhuu3HamRyrX6gWxQzIqxIZYJQ12zNJNFMHgIzHSxp7QfLBn2ZlE9+kWSbnAB
         9cs9o1vO4jWMP8B3p4XxddQmZq0QQu7uekzsgjfvgjeE6rmQemiNdUYP0X0jP02yfZmq
         ngF893RYzjbZGuJv9EsM5CeYNISl2unnd0VsVwJaHCgPg0aTy7Vx4dK/MqLFgYe7wsDs
         Ykyc1RyZM4yRuK45kuBwGQj3kYiMJyEVC6aY578x5yi37Mkv+9VpeOmSFQgZlbOWM0J7
         7FEABtGnOfHiXM6jPGhYoXqiTEoOPJvTXC8X/GshGb04uxYioPXzJkLxRaAsExBNLnd0
         Y5Lw==
X-Forwarded-Encrypted: i=1; AL+hErELa8w4eJiVqpIstZW7TmrcIt87fg4AIJEYBHslDHtbGOckNNgU85FPDap8C2X6AqwjaFy0GT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sMTsZX1qife52sTi/uMwQkTGjtrlC220P15DLLwFGQpZTiL09
	YBMiBshA2T4RyM5HuCS72GR3Ztk+sNLPFJBpOgwaNUTEy2dNGWVAL9Y1JtJ3iai0f0w=
X-Gm-Gg: AZFdTZeeULKNG1EA9XXbNQcRhTqcB221z+82dxnVSNxUnF2dhNvYi6IOEhvRKDFgL8h
	5wC6Y38hv6tSUVKHwNAZeqiR4oD61TVlfwa4/eK5wfW8X9kH6Buy3eSYtjHZJSNBhdBZaXL55yN
	OBxjxCEGJfR3vKxrmVDJcpnbTfqc4DnTL/5Oa8is/UYmNl3TI2REYBR2iTkmZgf+78pbP0TlCVG
	8JBqEJCZA/jrzP27wv3ROBWkWIMYbILe0xVOac7km+15BDgq+LP2zUDtSE3ZoDoBc3UyRGR4iHp
	1cXnW5WyMbC0bP50b5CNsFt8LB4TlL1p4HHcKiTPUVIt0zL7J4raVXTuYqsUm8be6j3svZUxXvo
	ZzK+24FOhxYy7oPnhD+a0KVJBZOToWKsKzjV94/ecldSxmq2n1sdEYV0BVPmOgSYCPWRfWUb7NW
	hnDAT6L1N7P1MKtQhbz95qg+NI/sNza7vbfdbHhyPGs7mYkyftYWBFXF5WC6drlCGLX+eDSR6Lb
	O6Y3PVeQ4RYj3lVN2o5Pr5mfXtMq3qG2BczQunaVYEvB7TImaOOTNTk4Fz6sxNmNCyaEuG1Upkh
	5gpv5RMbfHBMUUUo71gTj5OipcOgKcMygi3Q2DmP7jw/ycLg2lfpfHUBfwaGjQd9P0yox5bb6Ud
	BkEQmew0=
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr150223306d6.36.1796246957530;
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm365958666d6.29.2026.12.02.13.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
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
Subject: Re: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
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
In-Reply-To: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:29:15 -0500
Message-Id: <179624695522.2841792.15334442200160929358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was able to produce the condition where the inode was grabbed / 
eviction stopping - but i could not produce the actual deadlock.

regardless, the change looks reasonable and avoiding the grab seems
correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

