Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308937;
	b=UhfyGxz7X6kdNt5uz3/NDo7w7OHKTTGe8+vgsfuTL8rfrx54ABpyf6CmFFfPWT5lOqp9
	 R3DZwamwAYO9iwiJ4DsCP0ytXFOLz+PMp6zGL7ahxfMJyNi8BdukT3xEP2+i9wz3hC4Xm
	 XYRE1cVOW//sqBTSi42f8ishHrXpzfvJ2meq3iegZAIIfIxRqozqrriuc73EB9aDcuPe/
	 TJGcM8dj+nuuGXnM94P3GeySCjF/QWJ+HLVeu/LkXFZ39Skf63uxEBy04nw/AufcnltNn
	 8zS5ZfUIxwVZ8cx0wQySpocTpyRI/BUy7NqNRtpT0iVdYifOByYBIHvy1exxIV4ndTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
	b=2g9A1W6bIE5qE0oWbEztcMxuWg1AhL6bsG3nhdlVWQwMkcdN8TQLlqhHvGuWyLh9N7M+
	 Chuft/1gsmYngdPZX4/jJgljWg4W/cHgnVIliNnPggcekAATsRrIfhJR+fV3LCPC4u3WX
	 q+99mN7ILWgT7CHB/tO43svAQo4h8P6HUFtrTheuF+ttcwaMLkGtaC67QWg0sUY6ckWZA
	 B095agDOlSIpezLhQYCziuBKoC1Cys8uxxL43tTbQ5jqaHXaTrXRWiFDedZknjo9zEzx6
	 aYERPTLZr7SyvYg3ceDWTOJMeY2lwSirAo35aVeuOuPklTgPTCzE5ACNq8hmClI1PmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fNdegfJt;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B3C606A324
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B3C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fNdegfJt
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9248f394562so47137746d6.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798308936; x=1798913736; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=fNdegfJt2Gk4cSUh5wYTRTnC1hsCj+6HgBJGuJTzl6B7KjNjrz2VTwPfPYIQj0qApV
         DbSas5ZzLyseu3v6X5ee7kTbMxoBA/yI17+xmHU+ELg/0rLde4PugjJZ1rmsI/bjDbXT
         yjZzpLv7bK1tCYZM8kQ3ZrjyTbRXjBCWE6nG/Gu9Bq+TOyIbHJzR2hP3wWcs1+SdAENT
         VoalL2Q734NkPvRR06CFw8nYaA6EBHN5vJp1u0je5RFDdt4Wo1AKBilSbefrZMRddXUC
         1/9bu+uGVxA6VgU9LvrcmB7sYBRbPhybadQI6/KEjPCw0mX7kR6YSM8sCjaIpkQ6mVMf
         mXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308936; x=1798913736;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx30eMupBbRR9qK7ZYurWJY2MMk+58USsxy+yI8ab18=;
        b=DQmrjXN24yesL5329IhQEzy2mxf1lJzQMHiOmFWXq45dnh+8d0TZ8Q7366tU9E3O+6
         a1m1JAMzdYqgCRYL43dUMECan3Gtblh9CBVbTQwColMqVxpaEc+vOpY/17WXlf+/CqeZ
         epONdesEsg/i8B7pwaVe0KHAc7cgNUE4VSp0CLWSg53vHHsLcyAc0UKCX1UTE4hLgIfW
         KgwcbdoE8FICLOCQPdvZUSynUqcgWrLMxq+mduXsszj/YFmznThBI9nJpPU0wP+raNYl
         a/J28NO4/6nmrXcBi5arNs/sg3IcK7Jf9Jb9H/8Ftqv9Ze+25qXzwyzwnoSb0saCuLO6
         t+xg==
X-Forwarded-Encrypted: i=1; AL+hErE7upk5/6tuVcsezxqHUa7FGiEriCq/+T1/2mWcMkFTcLMS40myXr5U4iyk2fX6CT6Tt+s0P5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVi9L+JzXmtxzUh5wgdda9PvaK2WYae1S4+olCS6udWwZwyUZI
	lkHANdvxI4wZrBnB40NAOdvraRh++3jwMEZ7szjTV6m3DN5byxGUIQiqoB6vTecSm/k=
X-Gm-Gg: AZFdTZftYw+4KZTDA+9lS163Vh6P/wnDiSvs+Olfu0OIN9iLSCrIT/mdRfyHnVHZ4ED
	w1fKul0uY12nnnszRC4nj33nEZCgkwCxCEMIjEvjOWv1zBUzhDxc/NZ5WBLQT9e16cmm1AO67Hy
	OC68JOJlD2wGDYzfRmoQx3qe5dcZSOQR3ZVE8rcS598ekXAinL0DAEw7pnjswRc7Hz1XHRA9+Qs
	jqSMdMrknrehwOoWyU2puLi6tu5jkcNhDbncpys8QjgO/1J/AijEaO+0SumCaIcHQGC+mBVkC40
	tR1tMeM3wLCIU8sLk0ac1TUy9O4nec3JCBduMSQGAD0zAsjeI1MN6Df9i3FKQKiiIXduxX2YyG1
	1xF5XUAau3c2TIpczQWAYkwGQ35bOI8DAn8L6DnkTtKhTv0GbKpwAkdAE+krdy1PQCV3WtJrZRV
	eM0h9Iya4OrYk5HChkkqh68vI1SRZzylmlO9DnMuirSaHI+ZWN7y8VwuGAS0Nz4v04Z439PHEYR
	H1hf3Z9QdqCgc9+ekI19jF4ObVS2UmLYegB0FyiL7cEL7LyXgFm0q01KWnr12gsy8nlyA7QdVde
	raWgIlPtoZx2KIH19VU567oV1nMddAa7GZj2SwITJ8Y5gfIHbsadZsjixIMjZiUpOXZZ0NHDIcF
	6Qu8tibsoMUalPB5Ypf+QAOLamEI=
X-Received: by 2002:a05:6214:1313:b0:924:2a70:67ee with SMTP id 6a1803df08f44-9249fba24acmr283406506d6.4.1798308935883;
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm182859896d6.9.2026.12.26.10.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:35 -0800 (PST)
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
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Balbir Singh <balbirs@nvidia.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
 <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
 <20261218231526.5459155a94b128dded4e8c41@linux-foundation.org>
Date: Sat, 26 Dec 2026 13:15:34 -0500
Message-Id: <179830893406.3888756.13679870711263894236.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-18 23:15 -0800, Andrew Morton wrote:
> On Fri, 18 Dec 2026 09:15:10 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
> > On 12/18/26 9:02 AM, Andrew Morton wrote:
> > > On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> > > 
> > >>> Performance: no change beyond noise (within about 3%) in 24 of the 25
> > >>> measurements.  GUP-fast over a packet ring, whose folios have no
> > >>> mapping and so hit the check added by [11/28], took about 405 us per
> > >>> 512 pages with the series against 190 or 370 us without (bimodal
> > >>> without it, cause unknown).
> > > 
> > > This slowdown was bogus btw.  CPU frequency changes messed with the test.
> > > 
> > >>
> > >> Andrew,
> > >>
> > >> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> > >> changes and other tests into a permanent fixture, do we need a new security test
> > >> suite for mm or should we get a new updated skill?
> > > 
> > > Sorry, I'm just not understanding what you're proposing here :(
> > 
> > Just trying to see what it would take to reproduce your results and it can be
> > automated via an AI skill? I assume that the test bot wrote new tests to check
> > for security issues?
> 
> Ah.
> 
> There aren't fixed security tests as such.  All the testing is planned
> on the fly on a per-patchset basis according to a broad set of rules
> I've given it.
> 
> For each patch it reads the diff, the code around it and the list
> discussion, then writes its own tests: reproduce the claimed bug on the
> unpatched kernel, adversarial tests on the patched one, find race
> windows in the source and widen them with delays, inject faults into
> every changed error path, and A/B performance runs.  The security
> problems fall out of that.
> 

fwiw re: race conditions

I would explicitly say to use kprobes where reasonable to hold windows
open until you the trigger condition is met.  This makes 99% of race
condition patches I've been testing deterministic.

It's basically as-if a VM were hit by an IPI at an inopportune time
to cause a VM-exit.

This will save you an extraordinary amount of cycles and tokens.

This kind of technique / skill is not particularly useful for
bug-hunting because it requires you to already know where to inject
the race and how to trigger it - but it's great for validations.

-- 
Gregory Price (Meta) <gourry@gourry.net>
