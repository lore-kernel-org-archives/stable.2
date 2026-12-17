Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496224;
	b=SrjuBUcNj/mo+T5XEFxLmV9XilzHAbv7K8hjyHQMLcQJC+g0AlEHdEpRnLzMO5JF6EVp
	 0vZ2GPzAtk1DCFXF6M5wgwFUciyJvHhA8cOv3FQJCKBg/wMaz6R8snfbB1SfVZg3KF244
	 4/f5p8c4yBczJFmtF1G86F1gOhZQRSnp9eBszAYpIVUQKS2BmyMsEY29AVjpFMoNv9mKb
	 H3ie1hF7XWK9KYJeJ3Hlm0Y+eccKrGiCfuWV1IpYH43edDfgS79gNvTLShcRcqMjg7AbE
	 vhQWZ0XUzbljlwSjNrkjXbAOTqQuAfGXY87oT0P3dF3PIF5Q0yJfaRszej5rZflEGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
	b=AOzxqxRBi5IMuUKg0HLbb7NMOTknVdd0shUeAcOInDhK1EbNDP3RrTYrk2hxql1FI1dp
	 ++HD/6sx4Qx9PpJwkUDlIQvkc3bVqNw1//2ABl2k++bZlmuUzlouvnZMlOOQOOC2YP2pB
	 TNeWbVRx3Z8umIdX7rH/IQoI6uFVC6nbNiu4oGHgZLrFne2Gom2F2J9JfZulKtpXlM3pC
	 GV5C+QMRzEDRM9ZT1co/X/DK2BTtzP8bPGuBI3DPay+d5MXNQzd1Pcqn5wAbeKfmdiZs+
	 s/pm7+w/JrluEZhCBYC7JPi1AAQ+PhyytuDo/WTcRt1WmfrIqnV/vofLKbetCrCj4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2740606A334
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2740606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560211b9935so5832771cf.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797496222; x=1798101022; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=h0szk4tbAeEGDOobAIBHf/Gw97ZSWevAWGDbgGrk3GqhwHQjyQak+UTYYiyOgdOTNc
         z2lKTBIqdgrin/7y9mv8g98FPx5gSuAm2f+lG6f4VqfaN7gFBRqHryWV4SwhuKaOMTh2
         1ZotOm6zec9ToUWiIlucMvccqqO3JxW+Mg6bC1tkjtZ5xwp0hNVn9CCc40xEdDRUfpmv
         SkVDlEuOiKpid7/MagvExRBqzq0IeKmc3dEjGE6goE7Zqh1IqQDG4U8KzIOawAK5giCb
         w4IONg6/8XGNaj5LyLChVZrseJrjr9htIl4/WStsmJ0hWcVXfznj4/0+Ai4uG3fryvQC
         s+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496222; x=1798101022;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=1s7OyjYN1k6AGRj8/48UWuo7I8K1x6PDmfvCYWo2PYDV9KrsJRPzp4Yc8cvZBRtnXx
         hWO7N/GVV63pDbaVh6XlSGWL1WRLPoanoWI5DOsttX6UGbUZtvPtsR4poRqP9jBF5uh1
         mgsyb4VpMKlQ9FjxKJJ9l6kg0CmqP0B2UuvSewFH8U0Yz+bEac5/LxeAbAgeqSk4Y3Bx
         XhEcQwwvamFyPMT900bWccB80XlL++Py3vD3KsjPVT5jlgxWMTWxMaX0Y8IYulM+zOdG
         ikfJ5wWTM00XbdH1LAa5Y1QiW1UbaO2uUu/W2NhVOcBqx1DRmkFa3eJ/yEtqF8eAH40B
         Dmhg==
X-Forwarded-Encrypted: i=1; AL+hErH4aNeRG0tjN1sFS7w9p0GjuHeHqF3HiUe4e7af4VoVIf7ut3BiVzaVWp5/jdx3R7HnJUmfVCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uED+s7rF8FJNdmuKEwS+fSzrubx2+Ql3AHa5+RacSjgHm0hihZx
	tT7jVcaujMhjjk0SVOfNdNS/7jSbJ4Z7zCZGqZrKjTIwVpC96FM1fFemJulP6BrXAEQ=
X-Gm-Gg: AZFdTZcyk8/D/YvMd1sXMbzfsMI4dV1A8uh4ZPfJFpkCQHcJPur35YSSxHiP6hw9EMT
	cLHHFbh+2DmpiyqjPKUcP76sTXhZznkOURMuURK4zPIov/EdLjNoBSZk+cKtQ7dfjqJYiyHCk4f
	lZvU+xyMSdJ+8u9HsqxZPSf5zYAOvOQwp1pS74YRDRrE58ICVOY55Av00/5jSKKgzf2xkbx2r8G
	4yIBvSdzQc3j6mCCqe1PsG5g5JMcRcK2BzS9fZwEsusDzJE1zEqEaoYoViYiVJSTnIgO+IZ7zbH
	VLWbVeOwBhpJrKm7GKu5B7+jJthUTwWayJHxGZ987iLjvprr/0rrOboXameMqQjhAXtpci9OjCp
	3SiE1sxzcIK0s+hSFrSbhevuuQ/WjnXJtt7yvKOgg4esuaIEIVTY7tMaixkxNQJeqwWe3sKmOLg
	yucR1BWC7xT4/n796qlRWe+Z+h/bs+Qs+zk6AFMpSjhHD+eByGusxOWQKAaqdAfZMz6kAJX1Zq/
	t7zcNpnL4Elo5chpWQ8//7UWjUZVP94pxtbgHE8/9lY5GK64Rxlw464eiCDXk/KQ5c8ueIbLD3k
	f7wMSeLMBsPSsDM1W1YtvltraANQUfsw3p9XydKH9vNCJ1ndHjlG9lC1xDkO0VVe3G3NLo9HBuy
	itbsqRHn/Myq5dxItIUHOoCA7R/s=
X-Received: by 2002:a05:622a:313:b0:560:3e17:2d50 with SMTP id d75a77b69052e-560508e93edmr13182151cf.2.1797496221608;
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm38513086d6.38.2026.12.17.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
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
Subject: Re: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios
 overlap
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:30:20 -0500
Message-Id: <179749622008.2329398.9076644073235406422.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() returns contiguous folios: each folio starts where
> the previous one ended. Existing callers (udmabuf and iommufd) require
> that we neither return holes nor overlaps.
> 
> However, a racing truncation (e.g., hole punching) can remove folios we
> already pinned from the page cache, and a large folio can fill these
> holes. If we then also pin that large folio, we return overlapping
> folios.
> 

this hurt to read

> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Otherwise, i was able to reproduce this with some targeted kprobe
nonsense that shows it's possible - though not easy.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
