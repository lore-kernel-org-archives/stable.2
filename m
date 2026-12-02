Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190742;
	b=UqDmQLgegGS4HnKgGZkeFNo+exbd1FMbq1anr8EfsKSDUMspEItAu8vq9Bhtc4CYYuRe
	 AL0ZGWCnTU5W1u1Cu/Zfsm5+wwJ/SdpRAoGAcxlPWkJA/YYiH9KxmO64BRZgtv/stZuw0
	 FD1CAIVB6WAdfvyqXvHaKOVbybHXIHxmY/Z/GEG7/z+2XOPlEcCagt4DCLQfymBiJCJKl
	 jX7m87xGSB3W57q3bzKqtimp+iidPtCmFRiAaQ//Sw7RifT+4m8Txq8lc6CvDgbG4A2f6
	 7vl6AvIjwEuoaC5Xao/wwcbV7wwAwMi1wRl4QiiTjMFjr05Q81fT/e+P5MlsyYbQEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
	b=AKGJolxCxy7pVyVC4Ts+Pp+XbafZL4h8rw4Z99AKhcQDjxuQLojwBKALXFyoH+dJ6mr9
	 1KL2EjUYeNiXp8L1+9FszXv1bVMwqnYLN9MRUdpYCJqW0KSVKoZphZTzoTMBUm/z+eFbc
	 byS2TyR5dMccPack1iOVUFnDFDFdSW1gJ+KApOKVkDFnxoFFdAdhDjuwQkf81z31lOCkC
	 9Wy3yv6GmIBBIb6ZS7vauZSQZm+IdbQQjJkLf9IydLKbd/ftb7FKRD4L1PPsUbphpb0sq
	 MDEakZko+H6awCLEOhXV0uK++kD4oIxO/txCyUWCEX7hCplj4ljQdHcDTgo5iXR31Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA21606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 05:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53664b4860bso135759311cf.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 21:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190740; x=1796795540; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=QIxwpamEG+bNwwVloOK76WgjrCqkpEDrej+q8tzEqexr9aYt/VzDhlsU4lx8FeGPma
         rVoZGRBpW7ocB63x0atoGGAuLhz8//pc+HhtXJAjXiklueKh6mMq9KtM4Tvac0J/vwOj
         VjFtB2fc2HqVw36B2yLR+/0ostw9/j8+aWjTLOTEFkQOHzVSM0H0+G6wfsF75KSyb/aH
         EUm5vGTJjMPRXTsJyocpDE68OhXINZUQkg5Sd7d/HRSh5jjxR+h3S9lrPfLdtBdjGQG/
         5T2CVxqn9RA/HjB+k+9v2INquFwrU0IsEJNFfRUnPVweqj79VaAkaFAAX3gqm6/rrvFq
         gsMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190740; x=1796795540;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=N1+6bomiCSbQDt4rc6vS05yahsO/7trOlUJ0OtZv6thQTssgkij6nksRkY3DrYWpsl
         JSScgjfewX3U+aZETLgg2dzbkgB8G8wdCFC7SAUnWtqZ6jE9igZ12asXfEIAbucX/2T9
         OQrebjEjCwuiubnfybl2dZWl/9RE0EljzkLdXLRbpXkV57NPwkY3HtlYVJLnRyfH00lH
         i1Y+lp8qQ1YbIHnqJ8Ai2D1ChRMu+c3aNomnThUnrRMUdB7TyqAL7OxF1YWyWK/xa2vN
         1kRYn3z4Sgk7HUWJmTy6RY5q9qekRE9D546zwK+/htGizlnEF/Mewn1tXYfEe2NUO/Np
         x2aA==
X-Forwarded-Encrypted: i=1; AL+hErHT5bI9UzN5eOJjU2RlgBZw01k0KyxzYAJSL0b59rnO/L/H/34uzWurFqMHmE1+FbjNMVmUNts=@vger.kernel.org
X-Gm-Message-State: APuU4Z+is6bshmNhM/aK80FjZKNxtcC5Ue9YtMkmFNOjqvlnfYJnJYD0
	UsF00U2XeU3ZTneJ8rhgB7tZIfCrUNtcjvQ7E+12jWqw9/RIsI0Pe1iAgMvK3s12d/U=
X-Gm-Gg: AZFdTZdBmYj6yRnLcXnMSMLnEJuNLD9qKa94Oiyc31lpp3NDrYNy1d3VQHsuAecUXiL
	dlfCIPqvvIFgF4srOgMWLJiohv0pukzbXvrQJvTnnFKXBZJZVbhMXDb6n7jRt2uoYgzNhF9c42z
	9O6RCCsG+m3j0bqTDp1WuEEDtYelTa3bPiFsLTvd027KMDn+ay0FX9kWndGEq3gWGYgV/TKqf8N
	YQUrnvDiJ+QGTRmqxJP3Br3drm9isD2lPYf5hxpdlYUlfJLNwWiq/LDfbCmt7xp/PmLEV2YHHmk
	VTPeUxTRuTLsLlKYwY5bLf9qPX1CTaswNoAmqLSeOmPShrAPKMWsukpcgT81xKD7xpE8uUOwIps
	7IU8tCobwhtBem3gyuT9XQbI/GfK9m4Ow9pMpUhTe6AkczRlLEMmujMx6fCpkdxtgMJf2W0vI9d
	9i2Po6zpRClpgkp6m7TiEPmu9aDtAqMt7Egdl2BqMAfnb/qtIla90D7xly9DpTjCpRJVgT/7/4F
	OhrQ1aezl4A8rGiPyFM3PuxvOKBbk4DHP8jbJ47ZEh/ixiBlXupowrnOPh0rhkBQwhw/q6RMKIQ
	UmAYEmo6IUiMWEUcwlbOvoI1rl/BwK7j0kFMa1P6PoGpNbQn57TXeXi3tlVmSbhVveVotmgsOeO
	6Q2+ENCo=
X-Received: by 2002:a05:622a:22a9:b0:55d:2b01:4047 with SMTP id d75a77b69052e-55d76aa9838mr760721041cf.59.1796190740296;
        Tue, 01 Dec 2026 21:52:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm327952981cf.26.2026.12.01.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:52:19 -0800 (PST)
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
Subject: Re: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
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
In-Reply-To: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:52:17 -0500
Message-Id: <179619073763.1767256.8999634988260104802.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
> that are not longterm pinnable, which can take an unbounded time.
> 
> Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
> example, cannot be killed while it holds the inode lock of the memfd,
> blocking a fallocate() of the file.
> 
> Let's fix it by checking for fatal signals before each attempt, like
> __get_user_pages() does for __gup_longterm_locked().
> 
> This has medium urgency, as permanently failing isolation, as recently
> seen with hugetlb, makes the task hang forever.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

