Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679222;
	b=UuAMs1VBtF9PRBbi0H4Hy0v+S+/fGlEk3lXesZ4SxR9/FiNuJy2BbVHHR0Z30UouQul7
	 r9dD2CF6vg0645vkMruNhHgfCWwE6VBcxFDQBxTn5+oJqogHESEUiKUa+QfJ5wSatjs2K
	 pFgJvEjnVScvOdbTWK6cTRxXkD5Vxx8+V75MaQz1F3vn/SzFGsmK0vQI+hafSAklBdUwA
	 4qG2mgHadTQBGwxHfKJOvxBL6YBrbla+tYtXP2lBj8R7YCxrjM0AJmvdQaaTGCgZ4B0lx
	 s8UcfhOHe54BN2Tu4lq9NGQpecDszYQcaPbIU4mB5bbFuw7UHRSij1NYjenRUU6xRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679222;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vhrII5l3VuJP6S4ZLE3kc5tiyu9TTvnwkol+P6qJVLg=;
	b=Gve1EzCKiC/dtbj3EDLuhpAaTiqEQXQd3JcqCP4c7o3ozmUJLlw0JLTSe0MUgUPKDt61
	 tRSZz3YNUNMUELWB8x/ENQMWXwjyp+0XnFJhfFxpzNu1Y0bNPq72jTJKm5cRnLStXj+iz
	 2rTDa4r8UnuHxBOVa/X0K4kJg5Jd0O5mkyNxK3iQ24kpL5amh1w3J50oQCx8gVyS847Vg
	 ZSrvggmHwAli1QDTi1h3D5ns3g9fwwWrKzsrziYOyLKwC3xHQkm6iDRI8qBX7B7Q0lYUf
	 ptYdEx/AvWg3+sTJW427sIrHmiztza1qtdje0sH+f23ApnY0X0hrDQ+V5iwiKZM2Gpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaWN8gks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96DC606A334
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaWN8gks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2B51F00936;
	Mon,  7 Dec 2026 21:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679222;
	bh=vhrII5l3VuJP6S4ZLE3kc5tiyu9TTvnwkol+P6qJVLg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZaWN8gksuCzOQAFmybIOLhs+oU3b+/Jn0JeMZGbzuKe5MjIff17FiOP3z89UWssmv
	 s3xpOLWck9jmY7wQ7QabnXOkh6JPkRZ8Wt+8Ail4DsqxDjsVCBZMp1jsFA9ch0uxp0
	 HIfC6i/12IsW8g+J3iM43t/0JOzMrmrAH+Fpz6dsEnrlBAPHfrrdXbNIbA+c/HD0p9
	 zR5RMcfoBhJjRREVBnnQpTMlOASVXztGEcmlR4z+lmoW8qNNWKJxfPUt19W5MSttgE
	 f42/rKd3n1WTAdE1+4kduipT4nPuyKzGPR3QBCYsLmVaFahBjIGWsWxynJZ5Gor8nW
	 Hux2LHptm499g==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 570AB198003A;
	Mon,  7 Dec 2026 16:33:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 16:33:37 -0500
X-ME-Sender: <xms:IyYXaxhYuYrLItce_p02gai0cINyb7F1m1tZItFkryEqYvO_zfTB4w>
    <xme:IyYXa3DSzLVKzdwDpb_8pJLT0SICTOEAgVeWgf-CdhIn2ylVlCbLy9EvMjOpz4HK0
    v8f8_Kx995T750NmQqpeu683UDq1jA641p7Qu8QtXlqmgvKVI8Adsa5>
X-ME-Received: <xmr:IyYXa6sMz7bLf73brbSNBSfHxPhWgbBpMBSLLgakLbYCo8eekAgpY-0XfwQ>
X-ME-Proxy-Cause: dmFkZTEWFAlMsUEb4w/JSCg7klctYhM2CSQGIeN4g0gOQWojWDQqrJOMkyRumy6uxXLAfu
    ymZBn60zZOstJJT4iMCPKUFYgQR6in7L+uD7UIU+imtQVT1Kpu+l1bU/vjeji7Y1QCqSVA
    8O6HHfels+7FgnWVX5kgxUIpr7gIDKzvx7AOPeFMv6Enyhyt8e7Tk8jfuZ3OzWGHXVKnWP
    SByqst3cPy2Q924fkXqUKbjjf3VuURTrxZEVK88eBaZYox783vEWj5A5p2RG6SU/wQXRb+
    dNQMRfc2zz9g9uzRWRLS6K4XKb3FmoxxnetEHrfS6PbLpa9QBoIwp6kcr6P7vNObrBQvVW
    r51sYlWrr7pb0NY21lqSiKnwDWTlSmJGRDbOPWkg7SGXG1AJYNN8c1L9sb7D5fOz2znVCz
    8uprAWE5IPXFoFrVR82E0k82qlQL9uV9A8IUVq5CNxeiRKsHRZnBzhS3nEhvj4cHuik5XU
    Ssa5OnSl4Qihg25WlfmhbwV+lrDsz+EPwzvC312sZvMz8h1hLZdMWrpDZHXoq0aqcrux9G
    K7pI6Q3WJRqkQsf7fvQ6uyddO6xfXGUBiqGRT22rXmu1rAoBviPcd9EBH3mLDXQ6skYp74
    HDwq6NP4lIEnl+7zuATCy+S0LhH3T+RVO29XCC7iRJpmT46Todi4m4x3cmTg
X-ME-Proxy: <xmx:IyYXa4Dnc0-OpU6-04eNQxNNvW9YEnZtQvgLSjvt8AYcOWQYcQx1Jw>
    <xmx:IyYXa02hFSttUzF5FbjMHP1OweABsoRO1jfSTZCUmX3Wv9gfQkYBiw>
    <xmx:IyYXayfYlsv9CQ6yB21wKna9h2rvoS6IhBz_V2cdIY1MFVdee13IMA>
    <xmx:IyYXa2BoY6-u2TiqDz9fcu8FwBt-kmjW_Q-k5yTVn4-416sAHyCYSw>
    <xmx:IyYXayTSamvSSViBfVT4VE1HRfUxKV_F9KX0xtQJ83YhtCyPUj9s6ILp>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:33:20 -0500 (EST)
Date: Mon, 7 Dec 2026 13:33:19 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 04/31] mm/shmem: fix commit limit bypass with very
 large shmem sizes
Message-ID: <axclpzoxqe8FUmH-@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-4-9aad65727632@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-4-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:55PM +0100, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Oh, my bad. This is a very subtle breakage. The other PAGE_CACHE_ALIGN() ->
PAGE_ALIGN() conversions seem to be fine.

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
