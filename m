Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878220;
	b=NE5YQhZ5IuvnULU5JEO8nShjmeUCcJPo4V3w+Zzj0HgJ3Q0FknN0tgfMKwSiSiyajLMr
	 N5N45HEC+ACJwwCxgkzbkHSkM3dN5yhIXWEe8hTjPjQ/gsz65pp2x9Zmo50MqtUumQcUB
	 bXZ7yX0beNgkEQvmt8uQl0hWGh9wbnW6Dxc3o6efuSGDFXuMo/acqUYvfMCREZ4UAyJQh
	 ZC/OomE4Pe+q4faeDkcsFy6uWRQOTqkxODnDlbVMQtASJmt2G+Pdm+tiQ19eNLXFe9XNC
	 ZvRnyNg8gAbh7b6nUUa/OgjBOtq0duym5bxoyW2b3CX/PfqfWCbYKZ1VPov33UAuFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
	b=0LL+7ooLZ+h93yBa+YHMrDrjQULED6g9TUflOMRBOAND8/3ITBgqzqeKZYB/PTbz7zd3
	 NuOxoooF2YDuyJUB07ClwrrpdTXFaduvEpVqYrKBkHv6gm7hApGQC8B6gv1U9a6nHbje2
	 NmKiCju4knPS1GG8jO/1AqkXjMoy03r4+bkmu2w5Mhg4jhQiHx2SnQtJGQ/wSsCpKVssc
	 t9ZbNyTmQRRGR6wfLmGKlz0RBix/xQhpel6/2I/hpkJXZsZgsLvUJPXW6HgwIuLTmLQkK
	 TpgE4CoBtw8NIsUvPh0YiEp1Xefqq57vqgopndOI/m+3yVOMrYHCcD1DGvvnAJbMq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XU6ZteBp;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A73606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XU6ZteBp
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b30cbfa628so11903617b3.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878219; x=1797483019; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=XU6ZteBpXDo/QEPQ7RR6wPqJEC7UQ/8pxatbK3R8BoMDIMhOz7cgVSbBMXRiNSmL4I
         2FB39SkUdiXVQ1XuyHfS1TN7jE50zsqFoxGuYq/9t5gTuvecK3Tik98bqNabOcg3LKlP
         viGYjX9J6FsMPxejZ5US0GBOuMJtgQ1FeiyPc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878219; x=1797483019;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=Im9d5hdjWl+AHSv3P+V/CbLJWTKbj+Agi1JfNYmYHg4Bl27MW4lnygETWz4eiAMk+8
         P9Pj3n/59EZsw5Ma51V2cnj+vkjpFgytOrH6jdovr4Gt6tp4dbBkzKmExy2TYVMN6Ai0
         lOd60/Q1Kp5r6x4v+go7rsTfjShHbmE6ngRBzVK983R6HlZU0Sfj12pCu+oLuifbrCA2
         icc7yRjb7HzOI5yq4KlLz+4vXsm8FpnkrZhf6ESmNSuX9cb/UUY8geskyXaD7SDLS3c6
         CvWu3V1S6zJ5lybNzF2ksQ4ZNJ6S/Vhg7EhzSrmUpZ80Tgit+JQj3aSKdX5aQf3Ndy9K
         GWOw==
X-Forwarded-Encrypted: i=1; AL+hErHDnVttuekCNVe0GOPEE4HwD+hLV5a5BCpTa7UUEj0cc79tA9A5Lh8WAMP96TmicryOtMf6nzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pjN1LgKdVI28znzrAljoDU/5BOTTrWCz+hF6bp9ZB4urXLYyO
	ntEWchM19X5AiVemMZ+K5XW3/f6QFhtsottautZ4ahrrOj8NaN0v6Z1gegGKPiFktc8=
X-Gm-Gg: AZFdTZfuB9mtHBBCgEiuO8jiDIZLiwN9+yazp29w/6q4uSVkAHmwrwRL1oDhG5WuoM9
	zl/kiw/brmBI+DLWWcreF8D/I7CN7qyClgLMbVcchzJf+EuCYsIxli/Mmp0+Hxf8qkYeGTVfCrg
	bAeSBxk/vmmvnh6QzspMUzT7C83NSviIIHX/jPPDgigiy+7nQAU/68v/aJPyCca3ETXhOP+3J5L
	Xf9JHrduWsZ7F9Bz93xUQ3YxMLl5lLWTO/sZ+lab9DR3O028J4wq7Oj2sYrBycerCWxvSOLfv5p
	R7MNWLjnhVOY8QJv+/Tydimja8J73LeWwpe4ZnZaI5OUAHltisXIuYCF+V5o8rXWlAiVwjSf0F6
	7MGFkkj1a7/vLyFQT6E9QWT0Nhejn5uDiOvMkzUgxOos4X1dYTvHnIk08wTq7mT1RdcW0Ga1u16
	yLuwpWtPCC6Np5SRAREqYlPN1BqTyQd4AWJ6E4OQhppeomaPUsTL8303Il0HaeaeEpUT8hyX89I
	Ca41E7UJ621yiImdxi24eQOe+cWPGiWwcrBr1chjCa2bHRVjkEh1vfSXRP/hSFXdGgICrIB2mMW
	ph3NKvB/xi51BVCyNeUnQRMeBhtELWvbD6Z5i/gKlU4CM8u9IH4mWR6KZGx/3WK3jHbvPDKDXzV
	Gq5VXjzZ+G0JkvSJzLgZZv+H7g7xEOxSHiCvZZhGjzBXwVFy8oYOUmpvut9lM2Strmjlg73qDRk
	wP+L+uwXfujJbF5rm2GSqg10h+lTKmHq3wngo0jS0yzYCKKjcRv0w+uxB83rAQnyZLAf5Z2tNWj
	sOyRGzwC7LCax/NpnYg5gBF1TLwh/J0qT3G9t0t
X-Received: by 2002:a05:690c:92:b0:8b2:e86a:8f0a with SMTP id 00721157ae682-8b735b8b542mr23430877b3.59.1796878219003;
        Wed, 09 Dec 2026 20:50:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19904427b3.14.2026.12.09.20.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:17 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:14 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
In-Reply-To: <20261210022805.3519876-7-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
Message-ID: <axovhvtE9jShNrCm@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Gregory,

Gregory Price (Meta) writes:
> 		placement_due = vma_needs_placement_scan(vma);
> 		scan_started = mm->numa_scan_offset > vma->vm_start;
>-		pid_scan_allowed = vma_pids_forced || placement_due;
>+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;

Hmm, I think combined mode still needs the force pass, otherwise for VMAs
that are not placement_due a bunch of work that may be needed is missed
(like placement hinting faults, PID history updates, the starvation
fallback, etc).

I did a little test with 64 threads and a 100-200ms scan period, and in
that case affected VMAs take 16 to 23 seconds to come back in mode 3
against a couple of seconds without this (or in mode 1).
