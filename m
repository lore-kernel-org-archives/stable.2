Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957560;
	b=Ff3Y57UMXgY0orGozSFncgc3Al0B/rQ0SAXhEz75Gw4Tg9ZbQGI9Va8OYAmPkVGQTedu
	 u6W/OOzsaRMhbPxW7756rLGJ4X0tdBneHh4qoaAWAuvQT3RxdirAhBGjtIV0V66uhoh/p
	 CCyIefWQxL0181vTw8qw+1Rr2dDWxOzFePqVTUASn8B1hwzTjFDvaYmEE2X9zip6MvBrE
	 3M0NIrqXoBXcfglze5RJEcJTLoRWDjKEYBmmTtj7lUkaDsCjW4fdtBvHjNC/jeB7aVrdi
	 p23gjk/7BGAccnGSUv4HlgBk6Shax8A2CcdQDQlJ8rF9y99NVngVrnNc1BIRnBEJt/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
	b=pXBH8klMVffkokG9ai7c9N0xrlKXYFuKgoNKruZTiFsKmauBEm+Ub7jwUUEFaAvGPwR4
	 aPQMigscVuP0YklEZ/1/ZVK1Xhvac4vNvlF8ycBeQu0Dg9HIJ0qf3rQDyKQNMQVAYn5Cp
	 w22mPrIVBkGbKquGPPVKBBVOcbyHarOnEWYEgoqe2pKgxbppXmmDZH75twUH4vNki64bE
	 A61mkEWSvGywBx46w+Caw9YZkwc8/zzf2crFZeX08LM2sUEl+BYwRgDAqL6bB34eWttBE
	 u1h2LMASDWQ8H4gD3Py8ruxlP118Jv3LbUxTk9lz3CkW6PgPqi1QVWT8YApfYC0HfQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB52606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB52606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5607b499302so336031cf.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797957559; cv=none;
        d=google.com; s=arc-20260327;
        b=TPr1Vi8Iv93x+Bz97tPfPN3e4nsHqiXGB5JyO3d+OiugexMr8oiiSVj2KScBwmWnvf
         B6vS573DSJxZMsKyVSfD/u2/a5hsvormBPr7XCuozscQPPXrNx5JjbnkBu3r4o+KX46+
         Ns/Lwd0zogmx0HTpDVDC7kMUZor9vB1AmK0dB93rQRUpDHLy3t7cAxe2bbXaF68Lpm+9
         sjQlZyIR/ilu02TKobnxLRQ3yHlfHiHKZyyYzanngxlSNbNVP7hsKjEzc9JFRTcsVZPE
         7/pGFCVeiNFUZVU98RcW8Jkv13nJXmcfnWjaJeiTWv1BfPhNuVEItWYWupJTRvvEpVdF
         04KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        fh=VqrZMiI1TjE/WeTPlF6a1k7H4PuQC+ElCM3nTlEMON4=;
        b=iMDtRcOONbri00gEAvbEKUgxkUdMasVgaDC+jP6a1YmCOPpP0ovfB8Hp8V7Noc7bhf
         Ai56V58EsUkCQ620V2cwEkynzBB42aqAxtiL9zUtIWoI1ZFtxXks8IWRn5FxxR1q75cs
         V/4Teoa/rhJcDIThwXjlkPVeps2SJC2kL+yG4MFg2xSzQvxSTr4Kd+moAb92aAiv8OKl
         u7wrqlkKvOOyuvYe03EZhWv53EXRg9OzXeW7OxzJXtzOO3RzUlzyfD7fzs3casM9FeT+
         +RhegikUmQ42T0PAdq/UHzGXo0pT/GBVI3fD7pF7G7f+3ARr/JioD901WDZSFaVDY/ra
         /boQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797957559; x=1798562359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=fCH2P9fC5OL5NwQ4wcBFT518Kn5OnuneMJjZBfqjS4jvt6+pi+5I+W4+idAC8bDv2l
         lDMIBi5elswtkUdVIXkRGrSiUosLj+wbauzMksOs4BDYE1HXrOQjjOlifz+/pRNKfmQV
         o/USu7QnQoU2BfiDicCIVm7wfrvVl/pRweK8jSwCZiyZrClVlBAJV73ZUSRfyydXh6VV
         hJk79J22cLxYFZgrYIKZtWogJTAU11REQsS7TQhb5Vr9Me7zHhF3vT5e5mibnLdSsOPV
         y1WYjrQrutkHFMfihk+++O4MHTKYNCGNnh6nF42ALoQVGU6P9nxB0/H+7WQ5pAPYqGQ3
         XCVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957559; x=1798562359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=a/JoR4TB/+SGhVg1CE2TvFPRlDUOdGx77SNTibvweofiJ38f7XIpXwRyiS3LLIjs9Q
         z3f8PLP2m8LGHwGdMIV61Ez5kXtGEvE6wwFsvS+G56uUJRgty86Ibrha1Mtfa50L5yHB
         5dY4XfYYc1rjC5s5hZ//YAoqjMNoG5i2yZQstkx2QdQb/00RsKV6LeU1cb5k0qiucqla
         tPzOoS4+VpFcW//4gaYXS/q558YiMWSedeTVhWX4saDEG1Rk4DTuItvB6itSBAyiiZn6
         dJtPOkhZdXJmak3ZYCEBoxnob3YsQEWEMkuRxhP4PZNntU2mrE0rzCqMhBZfYw8KnPPw
         UnjQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ/2KTLchE+Zow+gIhoEyAws9a7p1IuAstDHEJj3i1g9U/cb2TBiL5+lma4xtgcwfLBhXJ4rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMmIZc6l7WFe9SQxYE1iPua1bl7ZtrSOboADKheVYVStabgXk+
	3p0X4bM0NDYjQKAdCcqDeiSIHImnq+Wv139Ayuqy3ryXx9/06xtdzvlCtpYvrgJdvdpqryNyvKc
	XFgQrzZwDNT4OgIlCnJ6hdpG430OCTK4LtttiHFxg
X-Gm-Gg: AZFdTZd4P9HyKFVWoxcOUV8Uw1J9slyF56iLXLi7i/m19IUsceGWNlSvLay9R1gm7Lv
	7i5ysrrvlCSoyjhYg/o28ZG6kUwCf1WUqIMIPan7IM9D+Os5/JB1j2LiMledr1bGRQD8Tb7AWjN
	UgXizmihgQvXkNZ+UZkkeorM7wTTJNjLsf3ITzk4ZQk9gp1eE6RfxXNdwigk4CL/YxR/lYg/ZM6
	zveUlngHLDCJZe6tyi8dTF45OazIJIBeP3HOQNxnoznlKncHvZnFq0CxdKsjwrbAKLjpeW0fpSi
	nIWf3NFeg9zcNFH0Kh49OJHyMG/IpeG+ArewRSRZSIqeOq/AXmc/bjUzlpmZYQK6YtNe6CT94ud
	FKD++k8Q7IKObT7Bynk17aWgxngD77X53L7Vg4SSUt2r8u5/+18Qc9FjMg2p4Zdi8WJsl58eV6q
	5uJaffQ6HgNRq8Xkn2jkS98snQG0Nfffy8hX4FK2fxi9I+N97G
X-Received: by 2002:a05:622a:4d92:b0:560:776f:d7d0 with SMTP id
 d75a77b69052e-5608e4a4b8fmr9279171cf.15.1797957558342; Tue, 22 Dec 2026
 08:39:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org> <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
In-Reply-To: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 08:39:07 -0800
X-Gm-Features: Aa3M54rItTDv9k3JIBCtcTnokOzOc7nEk9SQtyM3nRI-8lFTpNKwin1EeV4MaoI
Message-ID: <CAJuCfpHMPg7Uga5tmJQTfHkGVVCH7-K0GhcE3g6NFh-7WY8i6A@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:11=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > When mapping a THP through a PMD, we must deposit the page table before
> > setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> > handler relies on that, as it will use the deposited page table once it
> > walks the PMD. Note that ppc64 has proper memory barriers in place to
> > make this work correctly.
> >
> > However, move_pages_huge_pmd() sets the destination PMD before
> > depositing the page table. Consequently, a concurrent hash fault can
> > dereference a NULL page table. An unprivileged user can trigger this
> > through UFFDIO_MOVE.
>
> It would be nice to include the oops message here, if available.
> Perhaps Gregory has one? Either way, it's not essential.
>
> >
> > Let's fix it by depositing the page table before setting the destinatio=
n
> > PMD, like move_huge_pmd() does.
> >
> > This has medium urgency: it can crash the kernel, but only on ppc64 wit=
h
> > the hash MMU and 64K pages.
> >
> > Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
>
> Thanks for the fix!
>
> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for the fix, David!

Reviewed-by: Suren Baghdasaryan <surenb@google.com>
