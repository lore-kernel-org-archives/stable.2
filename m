Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820576;
	b=ZE6ACj8mxnNl65/zLm9SC/36hOsZizCdkq/iBPmZavuXpgTeARcbynIpTiGMnZ5/KVaa
	 Ko0KiOk1DPUvXq9zsF+HCn3oGHPfQIdgVvu4eZGkO1QABxKRXka8BBtfTqHXzJ4UXyg85
	 LBrVrqAQoDgXcR/7mWlqWyLdguZE6HiOwCqs2vQnbMfmfhgNRwGVU9+Cd7FtGmCIEUO4U
	 y6ysbIZ9EJeanOVyI/VIWUPL9xlC3uoZvbGiWJ5OKga5gkvEFXJfnIK0jVKizdPcbZp9H
	 qafJxRKZhMD9VgJkK/XbBFZFkLzMDvHoYAyiCo5p8AJGlUZROuUSgsjqp6SCjeq3/qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
	b=KnT9XmnmE7Gx3B277AQOU20CnhDbHc9MBPvLx0LvnWPtG6gt1a/ZMRgtImoiJQJQklsb
	 ZjOce5OHD+7LQKpqkcRelYOdRcWBDI92uRpG1zrtHFwABjqmrF6Wux28A6ZF6PfVDPuG6
	 RYoLTLn3yLwFyJbLKAlnRFpYcmeZFyClEZ9R16T3x8nB0A+EF0DV0cnMDgv073nQBGXov
	 wLYw3ZdvsoRrHx3kIzRnNwgAFrn3TME87q2MTpizb6QoppYNPvdEqxQqXqw6MIZlMN3wq
	 7gaml4viEpBibTr9JNfaGg0f1eYf/fWLTYs3icosyrkk7453g0YgDcGVHYuV/ujB2Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bp028651;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7295F606A695
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7295F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bp028651
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso582127c88.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:49:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820574; cv=none;
        d=google.com; s=arc-20260327;
        b=YYH2E5qe4dEdmmPY26mAoIaLWOt7z+YWvju4f1Rl5x+lqkPU9OGVOZfY+RsamBZqj3
         sKqtbSP0SrgqoSCB5l/XkO8FsZlTBGuTjNCn+cOIvYM7z6+jApTTrcbFlpjR4I/1sTEu
         sRdN95IPGVMQ4JPCMClSvlSoORQrhHrT3BJeLA8Du5CJ1kqQV3Yvf3Pi+X0JoC45TbTn
         aGdp8lWdhP07ez3D5ZEvwMUyy6YUBYg6dZteiqXERMv0mNPHcgP1El9+4Fy7TJ8HvIKF
         t1L395Tc4T87IzXdvM+WrAv5K97jSlHLNktqEfHPodsd28aFLfe7oJ5Z77mXH/CoiDyl
         d3+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        fh=GAGXwV5MPx6pcd04dCnORqEdisiy2jqSMJmp1mSDC30=;
        b=BNl0vWo3EofOpc/sqC0pyJ2KqsFSC0HPkS5mu0zZlBdH5Znr6GHrbpRPA1Dsoij1hB
         l1GpygVhLyySdItOm2dCEeiJeR/ElP8c49d2iLGy9laW2iQHMA50y6eRMtCyL4zGUz0u
         eT+EsSUiYi7/hbnJxmrU8hwhsQ8EUBK9f0i4saYNveTGeB8rZsXJ1SE9xC0ZadwcQ56w
         YqlfL+rxk3vQKpn/w7LCo7yKtGJ2y7QUXx89uTR3sSQmyU28zJSUdG8bRPfwD9gECzNY
         JGFyRR2xoUORqykyr+F0vV9yNxuLfcgC/70SF6FDhcJBp8f9J1dg/gLWn1/y3OEv/nrX
         IHrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796820574; x=1797425374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=bp028651cIOM6uoXcnXS6t9EmKEudOxwJzkjyBq00QqyxxVoxNG6mTRRY01pgoFmt8
         V8XUZO/bn4tAfeBE9nBS0m47FBsz7PzBIpZFYBk/yk+xYfsg7b6fhpYpsjyVm3A0i5tn
         v5MdAIhgOZD1S3P0cpA48sgtXel6og3pO6naozwGBy06fDeHvDXRy6aY2egZyNnsrEO/
         wW6qoOM4E82HSNWdrNMEE9WE+cLMj1fgLhJqytfcGJz8IQAym6128hIm4TlYQjPcBDEU
         FbX2HThEWXhKd4YSFdqrCSUWkN9pzDXALQcy5ShySAz26TkKhUmKbjaMzUoE40vfabs/
         zdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820574; x=1797425374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhWXMIfRtG8wS0a2nVFmUI/iwtzxdAS/7KCPALbhx9w=;
        b=bp34ZuPDf1WS9OQ556+KW9uifKCPs7AQx5E0UjE1wz2wZyNoGBCnj65FtFqePDmPha
         r0GWAI+MsX3+ZhCM69G6ZJPybK0IBS4xivS6lSBeVl6lDi2bhj8yq/dG8le4y8eCZeZx
         aoHytOqxtucBjiu+Mamk1SLQiex2doGW91n6lKTn4MIleWJa87MTyIYoFRJiDpkd7Z/0
         8QC8hsx4VpsjD39djpxKkgZ7o2rIAnO+h9UEVhY8B6tI4H7/i2QCCZNoptZqjYz3sHZ7
         LKJf2KhodJJIpAuroj0y2or/mpIcfXDCO6erRW8OZJg7HyyEkQi+LR4FvZnOPPHne0dc
         5x+g==
X-Forwarded-Encrypted: i=1; AL+hErHpIYoztn9qAC9rqqmCK0iyMVOHh3jnHcGD6BIOIv9a2oD1f1J8n688FhITTSNbK763kA82uJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z396z4av/X/c4d7K1FH1BVMT0O34HM2L0FZfaE80KrCU00SzP
	YmslreUcQbBCNZNE+1lVL7RqeOkP5qCO5Kmf81ZmYUTNJUYCulJoXOCKFMzPC1zMUKLoPl86wUZ
	NYzh6mhqFlVAJG3Y/qkP6C6/EVpm/t+X8BpgFoDJL
X-Gm-Gg: AZFdTZfuXt6uz/qLCpHwfjSTyXYY5SaEzVi8DtolLy26Jr98mcJdXQjwUvjMI9M75QI
	IwivqagLxH1CDsblc4cDT96GrLmxRhm3jd32ygCJfR7BFqZrnwZlL8IBgYRqw6TXxQofSRokBJc
	KbhoSYQ68ZdlN44WFVhT2nTQfSjsrJRf9ZD5sZNHv3dSM7gfHTvzpAV2scZHz0Xke9C4IlzVz48
	5v2vpYzBlPsl7sZ5osKRlnqd28N8+BYvIRZXYT7d8kFE874Jnja+j6J2WdgD80Y0NToo/+5Bcp6
	E9fONLb+LQ+XiBn7HqLBbuwXHeUBPuEyRmDOOhvWXmTuCl5CfyjQZ1E5ScOdyJEr75Qgh0n3eMG
	F3lv5txbNFNN2FXY8vH+WeMp3oKlyRc7Fmk+GaKuwmkASwN3H/aFULtwGox37VfRsE6Fx8RMhkM
	TnSWD8nW2ZS78K
X-Received: by 2002:a05:701b:250e:b0:1b5:c931:c2e with SMTP id
 a92af1059eb24-1b5fe82cf48mr2116158c88.17.1796820573528; Wed, 09 Dec 2026
 04:49:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-5-hao.ge@linux.dev>
 <axksD0r1AqjKsBUx@milan>
In-Reply-To: <axksD0r1AqjKsBUx@milan>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 13:48:55 +0100
X-Gm-Features: Aa3M54pwo0t6_g6hOTKrSUrEE2WKNsFRNBT_Wpy_9tU-dzdsBEZc3FKwYnbXXgs
Message-ID: <CAG_fn=X4=u-84Gbc7yj-78+qv5KnO4-giKVyx22mZ5bwm6BGtA@mail.gmail.com>
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
To: Uladzislau Rezki <urezki@gmail.com>, Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:23=E2=80=AFAM Uladzislau Rezki <urezki@gmail.com>=
 wrote:
>
> On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> > kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> > error cleanup of kmsan_ioremap_page_range() all call
> > flush_cache_vmap() after the page tables were cleared.
> > Documentation/core-api/cachetlb.rst is explicit about the order.
> >
> >     6) void flush_cache_vmap(unsigned long start, unsigned long end)
> >        void flush_cache_vunmap(unsigned long start, unsigned long end)
> >
> >        The first of these two routines is invoked after vmap_range()
> >        has installed the page table entries.  The second is invoked
> >        before vunmap_range() deletes the page table entries.
> >
> > Switch the teardown paths to flush_cache_vunmap() before clearing
> > the PTEs, and before the metadata pages are freed: a dirty cache line o=
f
> > a freed page may be written back after the page has been handed out to
> > somebody else. The iounmap side does the flush inside
> > kmsan_iounmap_pages(). The successful install path of
> > kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> > after the install.
> >
> > Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page opera=
tions")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Hao Ge <hao.ge@linux.dev>

Hi Uladzislau, Hao,

The code change looks good to me: calling flush_cache_vmap() after
unmapping was a copy-paste mistake.

But since KMSAN currently only supports x86_64 and s390, where both
flush_cache_vmap() and flush_cache_vunmap() are no-ops, we probably do
not need Cc: stable@vger.kernel.org (and you can mention in the patch
description that there's no current bug per se).

With Cc: stable dropped:

Acked-by: Alexander Potapenko <glider@google.com>

Thanks,
Alex
