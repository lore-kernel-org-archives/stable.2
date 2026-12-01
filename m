Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133187;
	b=mTrqiLbdtTKqB2T3mMUNgcBhHBp5MzTSrUjMI/80zc9aFPxJqXT7TH4PgqeShaPl/xBC
	 /+Q8iA6EkoIqKmCw1Z0mdqmqESdWxgVrfQxCxto0/RslvZvNwMJWeBdui2eAMinP95/fE
	 Evpni4RctrPDbjuhtmebyKwdTQ5ycabreQGxwBuEAVGM+SCVLc8RC3c+tuSS3Fvvo5VRQ
	 SMGuXavLmK/L8HuEdWjcOPnBG4bf91NixkG3B+2MS0lUprlANyPTpDVrxXSuJOa5ytn2e
	 IEPvxOHyH3ZzTGrK87OtVKcBQCkDcPla3sPuYozzVDndWbVCd8DHJ6GukKEobsYvVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=zXMZTmSPi46IHT7B7KC/cGdsWa398+hjhVhmXf4N/1GP8+U+aXUk1aVMjhbLAT9UcMuS
	 pS1ix6WsctBrHU4GCK+BEIz/9NbhVA9Su1RxG3ClHdIHpalh8tpCPy565Yolfq3l/qPHU
	 vJ6dcSgCjnhlu3PTqFWaTBfTmZVrTxiS1sEaijPKA0n6oNxN3x+B/wOHAqNZopg0/L0ko
	 VzA+hz73DueE7S7s1KB2z4ezYTeDMyBQ+NaCYuP+NBP0Me9TwivYvJymkxTG6h92h+8s5
	 BPGoBelE30aA8VgOJVUW5uDhdTS/C0bqJpMCaAyzXs2vDbPSongRULDE6MSQ87PkjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CWHlqtwi;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3E8606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CWHlqtwi
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2d380f6aso125926991cf.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133186; x=1796737986; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=CWHlqtwiWN2q3JXg7K3fiuAKeYqrZUPeeN2LVF/9h6bunn1yUZ5+DOS4BIe7odDOHD
         vnb75tM306DVeaWBcYlGKFDVvQ1lXFZRksZdG9dAr9ogym5no/C8gdQOAzFkeG7j1tEn
         2NTJW5GiNuN0lHvG1Rex2eeiZQat9C5zHxK3T/YxIjSEZQexx2jqbTzuIc9FPchAA3Si
         sG6sfoYZO1apla9hgfEosV0sb8FO+ZN8Ov5JBfr45waLp8a7qGxoHZqC60cRgiItPX/+
         e7iD3vvQZZvwiZi/Ecr/eqrXdsg21RbNxtsUgu1kYMOy3GROxUmVir2HoiIz0MSc1PSq
         CEZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133186; x=1796737986;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=D9zg5UWQaituXrcg7pDYSqhE4DEkk69LFJm8YNC+qH+3lj8ImHwatttYqxN9rP16v5
         dAjbsDLGHNgs87G2rm5j6e//W8ZYWo4dP0hn5AwnZf6djTxojm64DpFH3Ueuhb5ARrbw
         AbR8TfytnO5oswG837jOSgY9g/istsr0syETcgqCFjAVDT8GP4iUXv+2ygKZKI9JNfZa
         UH3rTvswd231biT+/0mOsBFQkdBxmrRCbriYqPBo6gFpD5rm/eBK5RJlvQDnnaFwGsdF
         0HwpU8dFbT3WfqScwC7hFd/rLbBJfgoBD9xemIOVg/+fTDByJRhIzbLU6ipMY2YxrY09
         olJg==
X-Forwarded-Encrypted: i=1; AL+hErGBpBQMGEtHYm8Nkgdx35WWqurmb33dS5FsSsACvcB8Q/jDgJgeT9+GhP7AeMWQ8z3sO7fNLD4=@vger.kernel.org
X-Gm-Message-State: APuU4Z//MxTWjXv8colztc0MaWh+u70Wm9fqNiR21uUD+9WmWthLZifk
	IwKJ0c5aKkEG37D3pSpAgcbihCaRe/LJbmVpRotSGzEECUtcpMANIaCOuTAuTlNgYWM=
X-Gm-Gg: AZFdTZdxbEZqgwgucVgiiE0fBEjrppy6SXMa0SEhVfjJnGLw1tOw+o0xbWbr/JVWl/t
	VNyJIexSg/aHBNQ0g/fjG/a9160vnR/+rAf1Bawfq/5gcsWX29FoT1t3KLzuSTj9gDg8BQoynBx
	/ZFzLttWN2gW78laQcQLoJuUFQR1C8KCvR592dddyNQNzRpjr9gL+wO5avX9XK6jBeCh2EcRN+D
	ql2j/WnL5ugKTXDqkf38hYZ5bnisR6f9RBNHda76Vl6hGFBFee/PWd7wbdTClUjefr+Y+81+oRw
	ocYYbAYMwmuTuxqb3XRY+wsH+fymxcuI2HYVR3sBHpiiXWY4GXoMvtK9vAVc3mxLXviW5QnTCZx
	xKSWdfCuSzfDXKbltNTjFwU3eRWuDHaOSbdYPTilc0fGxmBywddmgMQ+DgyE+TcgGW2GYx2h36X
	mo1sup2rks43ZnJO+2Y1pTunVZGplOnpZYQZmzlv3d1l8BH2JaB3RKMzMFkswFIRX662lly8AHf
	yMFW83lUfAkhFVhv9bsQ3fJVP6FCmtQjAdhQ9slZyVZw0dfO4lJS65pcs3QxSB6XsbIFsX8kvHl
	8LM5fSomT/JEHwIXnnJ/CjBRVwoC4uweW1OiJRUlHXT6u8Q8GGRQ6TovPFc5IWmOo83bbm91QV5
	t0EXJbhbFcAsqHIWGrfQ/xbG3055m
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

