Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486428;
	b=N0aYjbDjQDAcGJv6e2dNfipl5p3+G1wyS6oIBKAS7vgpAs+n8jL/Rbu2GV8hbe38U2Op
	 mqiL29aeHzlrYcLycevO5VOkcxnlhvn5iqG4OrDirKpVLk5Pw4nozKd0WRSt7Pw5qsK+V
	 h7jvPkQjlzB9RD7DvBGYmPJkb1HQGOK/XQztFMUZmHDVQF6AtHuDNmZ9jjHTkGByPd9rA
	 OkC6+7Ulr3T5kszsnhrLuCP+u0vIRXdoiFrTa6ebjnQXE6Mq/FQyNksHRZ1rDCMwFmp/9
	 hQTgqNm5k3dv/K0KysUwFTAQRbNBG/U2a4ELDQzCYmoVG9LPyHc4mH4TEXK9ZhwPFJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
	b=Y6AdcxGfwMMEiGJOCHr71W7Z2vILCPvhP2O0H1we7bfUENleMvikKnG79kx4lCIgrRXQ
	 KsAwlsVbjNy/k98JVWLjtXI9V3tQbLE4Csx7mtmSpxsbekrU4zJHNTbnaAGmkoJ08qiAx
	 /De0FS6PboIY4z7TA1XVdt/+4pxmXjBZBaikOkoynIjJkZWJMAaJNJhQpLI8aToE/XO+h
	 5syPANn0KsIz66x3jnW012UktrmLVvbhq1jTT4UQMKmPQHmuWF5iEF5KfgOYWGJLsspjc
	 pKDwbaC2DIT6QYqUj38cz3Aj3qksRTNmEDyJIOckZ9hRSqSGVprkN6yOTMuwW79hGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="nE5/bIFP";
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB43606A338
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB43606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nE5/bIFP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949589c1495so36072385a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486427; x=1798091227; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=nE5/bIFPLMUFfrjhcofCwIfN0e3x+ei319Wxc1UGjSby1kNW9IUbwkYh8jt3M9R3V9
         Jr0RNqa+q/QDnD0kZxIkfwjaBrBsJ4lMdsMybmJbWuv4pAwOnAaqp4sH+DpF52jxugom
         bpVKAJlgq5fVoAf/W+JwPmo/zicrXg4jItK1r6euqoPcJorYLuGiTjMjyJCGUnQNmxDC
         y3W55ImSBE4DqJiCKGBbig2opWm65WllQpKqB+jo2NM/w1T9h6DdNWafnW9LKgO6afml
         tk5OMbtbZJRTDpNt0toEB6ZNqEh3Z5xHLRuxUGHIkR9Te9PZXoP7AZ9/dX0cniOyarJh
         j3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486427; x=1798091227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=06aaPQ6migq6wsPxtNspZEhG0g4YaNyqct2v5HnG6xFzJuAtC8ScH9F/uw5ASGGz9M
         7ScoLuOiwHFCHZo3jwlpgMrj8pnEtEFzaeOEwd1+7o+UqiVKToDLyEKyq87/fGJGO7Ma
         3cVeE4FFsPes6C5JewbQROrCp7Hd6dcAi7h15GGmg3stG+SImaWqqPdSrhWjeerfS+Ez
         w2qWBjiuz0AxPckNjc47gSbbXyIGOeXreUmF87J6chmXrjgz8f1dI3jQlrqNKNwP+x2Y
         ipOWU8xviDnhA5+/5ekqaRKe4J91laGAdf6kS+FPo+GTDap2FIVY78vIawM79r0Ac8lc
         JB0Q==
X-Forwarded-Encrypted: i=1; AL+hErGrzV5Vklrl7hf8uzM0AbEap7uaYAElNyJQK8xBDvqIo0LTlKjDniAO27pDZ7YDxOyuLoaoYvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG33q/rb6QXwpOdLGTFG7ruGvB5QjnHzXHChYOSNsA6rXoNGp4
	jLMVKvdVmd1+53BXk4vQIIZq8XrwXi5swHJAX8tRBtHpkuMK3ZMWOxSMGGOAuCyqdrk=
X-Gm-Gg: AZFdTZdI1lQS6NPCPGdWC/ls8kEYdV0IeVNebWqzfBkC2pd/kLXtdbWoHoJ5dB9ZFum
	APS4tD36WZM0oyowJp3U7C2Qm01B/zWI7TnqLwotiQrxdletgQN0y0fgcYBC/EZIKRuOdCZ9MNE
	DMHy8u74/68YQvLhU3Nri5KwkY4EJUdGgxO7KGS4oSJDrUQoAxA8MSau1MDpk/+Zq7CK6NwgfXD
	jjR+k2B2EkYZx5DOwxfFv7kQIlK71iTNi7ZNNX0KiJFw9hOTzPbeMX5RnwfZcP3co0KUAIcna91
	gBuHgGJzUo4PW9etRTkIXxeYEZ3PA+8hFLjZd+HIeqWgvLGOnqpXyFtqTzsSq1zJ+WLYawoBcKJ
	d2ReZy0mqaiJ0vbug8+DZW9GHv7rjMpwCEVWcl4M4jUrBl2BsNRK1fBKRANnEFU44EMy/IDoC67
	pqHYvfkSQ4g/gz1xS5c3PQnWfABDn7YhDyW8aniYVL3eXUk+piatFdTbSMIBF5n47DJSWLCp4I1
	AWDeOM/8jxbcWdAmh7noXtovxl1qVbN7ACrNyprGFWB05yogJb9ElO/q+R8Y7y49otcVycXnHeu
	MHRaciccIa3YsydZ1ahzdfCV4X2Ju1Kw0vH5btHwdsTMknbyT0H9zOafJvYkWN0j13Tfn3zzryu
	8kXTr1DEuMT/GPEiCQfsketchICpgMOww7rywWDFoW57sImca
X-Received: by 2002:a05:620a:4544:b0:949:75de:b22b with SMTP id af79cd13be357-94f0f3280bfmr118339285a.2.1797486427284;
        Wed, 16 Dec 2026 21:47:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm343984685a.10.2026.12.16.21.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:47:06 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
Date: Thu, 17 Dec 2026 00:47:05 -0500
Message-Id: <179748642568.2329398.9929616419284630670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 00:27 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>

after another attempt - reproduced and validated as well

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
