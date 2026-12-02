Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248667;
	b=HURiaPP4VygWYbZZ1/arY2VZEniVnsNVud93qOYhL9BntPElTAgIieObTrARlGznYee5
	 rxErcteKbEXKyy+czZpHQhLgVZjvfXJnx7InhEduxIaipLN8gZi0Nw2jf0KHySLah/Ow/
	 aHRhC4bqWqobFxCjUSJ6fYIwrVveybHlPVGuyTTchjk0uReOGFGH3gA3WKmpGgkPTne07
	 SzNqSu6fOw7uPNx+rx0eg5TTQeAuVzAhpfa2/TlHbOrJTvhd9tgHDdO4YOdmb1nnvog08
	 7zKwU9MfJ3HLjyeEWIn66Dl2RH0Q6LWq0opnSJxMQSJ1aS/DbEotEBqPK7WD7qSsAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=5M3Qx4WjOhkLc39rog5Pv5OS2ZKMwEi7vjgpL0vn2BLNwLyMfchjFDA80uKHZRCFfELZ
	 XD/Ds0KhuDHGE5pMlc3cPk6BddrNhfbcm0+Ub4YVHdKO8QtWh4nBH/DGTqW9O/vVhF5i3
	 JTO5WBEDXoryEE8oIFbKtkMg0GSdj/1PDXeoe6qLX+VBXd3IeZPMxU1pXFb13hr0+cKsN
	 KDdfhauy+HwDmHWqRITTZXH7uceDZZLKBdchZirkRjqYsXOp2bq260uLXgsbnDjAj5PeY
	 6jsnv/5np7VTV0E2k2ke2wOLDdj6FwGfNF5PCSFFtTzt4zwWtq361QMs52MOxm2CQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="IQTuT2x/";
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296E5606A32F
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IQTuT2x/
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55b8cd4e2abso137317981cf.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=IQTuT2x/BXDDO5qJYgBQj9u/8CEJvkXPYzoUQx/3e56HkvDa3bbJpxrdWp+1kO8rMk
         CmJA7Ett001nzfYu+ZJSKAfEx+3ddMUwitCasIME6UEBj54a36JJiDYS8DK/NnacXOGd
         gpLawfmDU5a5vLw1bnDm4EYm92xdOrBOfUiGPZJyrOKazCz4pREKuuyXHYhnaF4TLflH
         vIGcNbaXOKLCvec7SphjiFJU4/knPYsFg/s+VZTKXQeY71hyf8nVDjQ08+6rHt5wq4s+
         reMcJ+Hu0OrfE+ZhdYvG74O27N/8h4mLVuyPZnm04NiNy2405g1Dv6JcrrcWzaEt9sA8
         ZYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=nGEKL1puOb4iOX9P14QsoANt4yJH7/XJWfX6ToeK/eVATM00+8Tq/Ye0lSq+iPUTAx
         JJb650Oa10nR++BqZLMytwpXZh9Ea9dDvsX30M5LI/41EqUdTiNfa13GOkD2CUI/vjRs
         HD/nLDEud0Z8rsPIADO04UkHnDS6qwk51hoEH6+Z5uMUQ+h1vqGLL15U6Qo1/JKVya5v
         mIMMOxo5gHcKBT8+xE62NQAOyuQweJIpw2MXGR1dqgD8XFV0kzdJAlqb8WWZcxLwXHdv
         vo6wHEWsCs7hKxSW/Z2J1BEChU5FTBagwosbFV0BtB0xABb6SxT16DHC22JFEO4Hyt5p
         i9LQ==
X-Forwarded-Encrypted: i=1; AL+hErFirIclPfApyp7FHy6nSmGTfzsxVq50nC1tDqDU4nnZFmleoCkVdVgcwVB08c1hppDFLVwFa3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dTTSDt29Z7mjtyl3BXG/hr7CpOqXcY5UaUYfILlwlLBgtwUgS
	6E0tJQk/ZRoMkaqfq1XNRFH11V2GWA/kDjLl57tWhlhV1Ox+1urhl/O9YRWtEICn/ZY=
X-Gm-Gg: AZFdTZe/OjRyKuIdU20f+/PPPo2TSZlEWK9LQ5JBjXNkCD74rwes+KFzSsm7XtUNgXA
	YCkzz92QxtIBWpUOzGcan/TfYFOpNU8O0YNZs67v32swrZM7sx+58b7wQ/lYQwwdm501i62+Ace
	LErdRJwaGWu/jD6tmT5iqIQJenORr8b2+pmiq2ZJ23Ty8+/6KEqAGYmxL7l0UVBNX1FtSDM/iv/
	+EveLGwP84pYfLtJSHZ80vpbhcu6JvPRkgYd1h4zDacZvW5cBTDRfEibp7wu1GImHxPA10xDO82
	9TlUt9autifs8PUT86RcB4kyPefu5TZzLS7dEDylIlb2N6MS3d0LrmTc+dxIF/J1olqGNSXJNJW
	t70JIMUrV2y8lFK19xumezsveTSakX4+XgsELkpzF4IObetp1oAXk1ft7rdCMGi0gzsw122WYC2
	b3aTl2Qk1szD8AiFfZX4elsvjk4WYqg1myJmjPgHZU1Txju5jp0HZH3QMLMhP4FQfTxfAzws6a7
	toc76R3Sc2nyA6N57NBheQ1XMK9HJ8sWUpI5dKEeXgxU0X28NzRhGjLzSEY8Rbi8v/0NGqvUr1Z
	H+FPHcWZaOV4naQ7Q3F7gwilQHssRj3a/3RpJiTh/9SGe6ZXgBrSImIjnLboygCWiYDVbRHHgbP
	BGyy/RQk=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

