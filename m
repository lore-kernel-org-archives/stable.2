Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878209;
	b=tVctd1cC1FQkE9ukHGj7Zcsm3ZIgMk3C3PGX03fD3uRSS4IJNvZRxM7TrM4N9G1mbQ8P
	 AMLqNV4AmBCWt7m94+DEWs467gSxVPHi+9DpHrkL5o2Ed31pMX0M+ZL0i8jJR12M8utcY
	 K3UAw9lhba5iCFpP/EIoSO3AYeW6L+ZRg/H20c+oWiv6USO+kSNZVbT+1tleNr58QHiHg
	 agv3hy8kdprAskwfutWwQqjrKx2c6YykXn2sTFJyjYnWqeNZoXXWJF7jJMEAZNhx0cYK7
	 aP4W9is+YtBSl4+Rbb5zMuvs8Y4zPd3PayJa0ZXdHzleXPOuiu3x7hoGowDYPqBh7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
	b=gFCxXHhX2IXAZCrDmS/tlvgyq9LOvZvT03OVUpfNhmIUOQUNIigulEgRFLmpghJx1INp
	 ENPO0xb1Bxr3y1yoKtu+6ozWDF7Jfy3aKYnf/N8KtTtAYMrzNpP5k96ReCcltx756Kh2f
	 MoXtFqwsxl2UUwQOuJpq6pQnHt4MGcu0sNm8aB6PajFL7Ik11Kb18gjtY8POk8LRywEn1
	 L89WILX0XgRMXacU/UV3etuW1sR67MCMhj9JWeNyX54r93vN2dcH9AnM8neTULfxUMOWW
	 a4UEWY7pFTqahaN3jQ95hdHKst0lG4mJXVSNU8xj2v8UbD1KJol5/NguLEbGlm93GQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kQBl89sn;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67395606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67395606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=kQBl89sn
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4c685c751so2300047b3.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878208; x=1797483008; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=kQBl89sn4xfOLUdUsWRTPwGMBXZHaLECWfE+gEjdLzyFQj7onsHqY5nQ1O4xdSdpBR
         j0m06rq8BAhHhd++GKqpvIgTJitjVZhcQP0HiOSEiEVv+VhbLWQ3aF2EP9rjIpozKU9A
         fS/yxfMd5xbP1/e/DrNtWANiCEq6YucAYGetA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878208; x=1797483008;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KaLC4XiQQRs0N3kR5mkCu+QSIiS2DPpcXcK4DirFx0=;
        b=wT0aublnr+hlAdae9yVTuPB4wMCyk9o59XDHS57K+kQn7Ea8nn2eu9c3KquI++Zkep
         JGVmmt01ASBa9p5ruU9J/ltpTJ1we/zYy5k5/TOuf3viKdfUKGKDo0HmEIWmrcHsJk6N
         xxI7622+Gn2HUjVD23QNZiN5zxfN5hVxQkptsugYLBpjrhKG+pvonKqlzr18L6oKdyET
         4oqmL/9zO3iHInZ9PBNn1Qw8hIalZ9LRAKsLnsiK71BC2TSHe/EEVzHl5XDQCJxFpJD9
         jWkOKljJCXhHgfMQR0L2Srk8SMa0vEcGgfx3iox44oavuv04xsiEK6M6/IouXaTVe/P1
         JTRg==
X-Forwarded-Encrypted: i=1; AL+hErHo8wyLecbFyT6rS82k2jJboVgjJU4/p9jeQABxFdumvYpB0JUdqGNuC9t6kFzXduOryFylHoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lxV6Hh2r1wWT+3aD7xPr10TMm9cfM1y8uzN1Lc4UHzx3wp8N9
	nVTfXyn4B50se2Ge5ta0CbkOF3NMmYb7veE6LixUfmTzlRucYqKNBCH9xueafAl2ReQ=
X-Gm-Gg: AZFdTZeTq18dBbXJ1ju1vOkO9WYqAxnTFn4+oGsyzWNCN2F0rduunXrqHTGwcVT00x9
	4gkpAwxMTegm3Rikx4lmv4ggpXy2XR05zdsl62GeQKBpsbBPZa0/xNoBIP8vxKtycCy3lY8aShC
	ZXFqW/6vTgwSTiLWhRSUK/ThmWU6nQH5+MfxnPRG0p9H6t/MFxWauvqmsb7zIOMJYDCbZUrCXYl
	J19CT32YsHFLc+j02CvF3ge7TXOdNnS8fTLrdqRIBamW3HfI4w+nJhnZ7ck0AAieLitTEj1xW/1
	N6QpqVV+1gbT4mXr53rcaMIxhtnX9vBauYPZe6hFaIgcI1oSVpTdN33quc3gc7EsEUrNsT+pM8l
	TmS3ZudImB8RjzDAZRqSzAJUPLldesNde5zZ6oQlafXpxLGdmj5EsAQkTrcMQObk8Xxcc95KR+b
	cKrL6BzSe7vbyFRV/hvumnkx5Z1Jzqtlw6GhxqzAfd7e+9R+g/rmku/nrYAHJtRlk6oVoFnaUGO
	B71DGOJbeo9uzlQ1eqU5nXmSWXMLzHPZGreeLeDdr1JQwH/dM5JJL1kzyiASBcD1hIN0julWJCI
	tr54iWhFBQKudIEnTsDjZLs3Min8DbgZMVCM5QM+SDaC8aM9ew5KBCLpF8RsYdpc2hpGDknj/qn
	q1dXGZTayGVle2x/cRDoOAckg2cJ/pgiY/IiitKZu5vvYic9dImqrpxK0l/yRXO9Z30J6xV9IAh
	W3Y1X/73pMn0/schr1czC4jIga0Gk5eVys9mu28hzb6E9PY2TzSH4lNULQXd27p3hVnbxsGjDsb
	snQ68aXbPjjE2e7lPLsbLHgfuYjkfVmob9UAB+9xA==
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr20080947b3.32.1796878208098;
        Wed, 09 Dec 2026 20:50:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm19876687b3.16.2026.12.09.20.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:06 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:03 -0500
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
 stable@vger.kernel.org, Bharata B Rao <bharata@amd.com>
Subject: Re: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast
 tier
In-Reply-To: <20261210022805.3519876-3-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-3-gourry@gourry.net>
Message-ID: <axove9lQII8aWve-@chrisdown.name>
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

Thanks, I've verified that private anonymous memory on the slow tier that
is still shared with a forked child now gets promoted nicely.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
