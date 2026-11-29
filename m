Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982333;
	b=XvsXdKwf2x+S+sy6Mfor8DIXfVtrdbZ2IKh0wZbynMGyhs4FNSxRYFu44R+P9YDrUR0N
	 RobQvsop/aRFBQ6ypDICt6bo+DUrQPD7ZEBkXhzaElcM/kPnsYuMXYhHgyu6TCV2jiG49
	 PRADTe2Jy9R9DtnX1UNB8sZi5E2FdcGHm1SZL0f2XeQNYBwfKrFpBRC5wFBWxjwFQeL6X
	 dfIOSZUUvxOUzEEHOpMb47qboTW6t6YSaYTO2mQIPD+o07YTdD80whACC2+KosQ0iBcIq
	 W9e7flqL435o0gyqYLDXLlwGNGp+87tITHd4empl6gSAlPxHSnrWJ5VyCaz35Y7obbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
	b=KLM/h9yacNrC18HVxxTaT/NjJ75P5tH53hmQnrkR74pG9zEfVjujzlz2SchxQ99/UdrP
	 +BtsLRe8FatEyvjHV8N2OIio4uQZ7WElcU8382VfkU8DcwHdCygvqB99R1kW0ahEry66Y
	 l9Hn9fxB6fsHw17y9kt7JTKNX0AWrkpHY+Wo2uOkRTDRGNBcGJCAB7ggkuDUfum1nXf0N
	 qov0uAUdbM1FipfGrllCl2UHSQUiFCNARbx+WbF5IFy3DpS+ISeelx9T2HW5JAoOlz8wU
	 NuoXobcnRjh5QQaDZz+fExWReENyAl1dcZtjWrUFNg5ZFUSnT4fNn+FB74vUnQF0n9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAs1gYrZ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D06606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D06606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAs1gYrZ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so65177425e9.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 11:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982330; x=1796587130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=rAs1gYrZVBFp3QK1sDsTd22jHvIDxWtnE6bbDUMEWjiDOFomOqM8eW0znIXke7I6wW
         NzCQmwfzugccTCy/rMptdDTsZS6d9OOEQYqVoN82mGMW7cngczpwrxsKwcqkro0+M3EW
         p2pRHQyRz/qvy8mxImIeTpz1cbkjpj616Rak08Gtl2bHldXq2Woy6RWBZomXMcxZh6Q1
         C/pzzJ8aR0k/IliZFXlZc0F+mDLx8BfMjojDy26TpjU3yjwwQTaNQAUaI1zAXipV6C1c
         a/apz/Rp436sP51QbVN83kbrTc9F908ovdt/wRvIGfsgzHkzICpMjOuSvbRWFlxNmOEx
         5Hyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982330; x=1796587130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=pmFsZ9ODlLVI6+Ak9a7D8fDBos8aNYYP+smffpvaYVz5TN+HPaj0/GzdFuDPTBHQQ/
         e3bX1U5yuvLuZAfEsuO4ssQUcIdEuLiRn7IYXngJSO2vqStfxbPQ5B/RKdGhCIvT6DIb
         w1bS7AWyk/S+6MTKIzTlHgAZ2Ezy7QTmwYWp0LSc9tFKCA0PNgV6ExOd/wvNxWElSCNC
         NkGROH4/ANfbvuXrrSBgETRtxzEXtZ4Sq6WMPX2e1lGK9I6QgF7ruddagkRhUbsj3kRh
         PxAl9AFpAroNZqOwP5zGTkPqpi0h4O+rcQuVKkZjyteRGGzlocyQwvNm52BvG/Qio6VE
         4S+Q==
X-Forwarded-Encrypted: i=1; AL+hErGIVjXkGs5fZs3J514TzeL0mqvQbkn2E26O3KRjAYUd5Nmzh1j9TzW73U4hzJHOa8K+JsZ3INw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D/aKmF3hJp1SNgQBiwvxNwZzy/vsKkD9Q55JdYviQ1tMGVCsx
	XAgH5gwa5pLYInRPGoHsMNCpLiwInGYqKYdACse1sko8hrJj97Pl5b1c
X-Gm-Gg: AZFdTZdNfdqm8yArPFSFmU+gI/BEdDgUro+eTjqe1r/afoi1FPtVgN6OKT3tmVeJqaE
	/Dw7oUl0oH+2RLYC9OypZcZBpxYsdYma0imlIIh1N9JFQfsfVKdBr799uLKyoXrhcRiT1fmwqGz
	Wo6HUjHQaFfGqmNIZDBqSpGGaNyXW16kVImEzHiG6abASLDgCthNbIVA4zTjq3QAvSHr77S8dUQ
	n8GkRWj52JjDa+4ngPkRyxwMiyzQVPaP7DfH63ROjF7rH0xq/ZRdKzi9q1qe783jkduv875oBxT
	knDalztnRn6JnB8PMPeQ0pruuaZcjL4jgqJQwROl4UvSj/4cbDCe+V9KGdsfGvxLeCeapurANLL
	b1MZ74HbbnZQUG6vAKTiCia1TuYiymsafhmEB4iEAi4rgnX5ulnb10gr7Cqo68FyvvsjXxWz6/r
	N+QFQ0+RcpoYXLr5s7eRIE6mR9iyK8wSdyMxh7EodTevscAJ0TUKq9MrKntnIdFBcRpWavfG6Ch
	GuEDO923XH4iusU2DvUfkiq1UrWqoEdWbDWSPqQG19BrIm6XjaKFpDi55pn1u816GV6gTtMwXZ6
	oc+01Ez4piiWfWUt3DLsc+smCA==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr632227615e9.17.1795982330255;
        Sun, 29 Nov 2026 11:58:50 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm744855165e9.2.2026.11.29.11.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:58:49 -0800 (PST)
Message-ID: <3e51b81c-7ad2-45f4-aaa8-2f3bc950f370@gmail.com>
Date: Sun, 29 Nov 2026 20:58:45 +0100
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
