Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618745;
	b=qSqHPHCJZBz8fAeFvJz9ak0ntGJ7F8GlF0Wd8JWMZtfCLrx4ErqfbnYHaN5mZjz9PZjC
	 slxjk7LVBwlqputQRszYmv7ww4WGLPzXO5wCdrkMXa7PzadMd4GjEFwZPQ3H3Il7gIYig
	 wB6yUP+UHLMnSLRMvoaLP3raIXCY/s1PKpn2ZH+2eQO9+r7IoeZ80184F7xpdkKYM8RkK
	 gxluSmeC1IJKzM8r1MVCHvMHiELZwf4yxFIP4lh4HJLlJC2qYVFxfRn4iewIaysCNaCs8
	 KkqDcROCGTUU8WrBxEP+9fuW6ETUVKq6ju7Ha9RszDPy9Uv7cSmNCj+zgdFQtYUMEVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
	b=0+reQcYc9OGJUG8hUanxNFSOA+vzZVDXgSRI6+mhd0ko1BEY8fCQXiHGpkIG0XnP5eXD
	 S8wr8KUqWIjHtEWIMrmU59oTbhq4s4tK8nlNkgc0nZLpSbqFS3yf9B9ad+7bxXkDfVeJf
	 aomAUhHup9ZsXIdJg7idFEFjGCbNxw8zUKmS6m1ECjCcNVwZLzdyoxkuPrRPZTBm3xUIM
	 h5MmhdeCkQMYaCt0CrOJDjMOwSdo+szob8jhoxBTlQ8TR2LddiH0+zM7MWfFYYyjcJhpC
	 XdW+dPm9fq8fMbm7vTk+uW4HZ3h//s1Mx5Jr54HDWsa8SotLJOeiiY6ZQxrC4Lpy9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XeTQ1o1i;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780C4606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 04:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XeTQ1o1i
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dabd38cdfso2600199d50.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 20:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796618744; x=1797223544; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=XeTQ1o1i3FMLUASNhdQzJzRvXztcQ+89KJ5vzimEGMq/seh8sYFPXPhIz9mWiAtskC
         z8BLTOMqZ0QCuvGOi/bIE8QBaIy9HE53ecXNxjdzSYabmjLXWRYiTReEMAKM0ZUc9+HJ
         BCgAUY0rwKWpQzaULI9O2ERr+IzNU0A5k47pU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618744; x=1797223544;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=CcIyd+LDt55AEjQzQlnza5ciuIDzAbJYbWUsyMcQ4QOZRfAhY/O891z2GJc+BKiwl0
         5fDBq1kMPnMvy3DGFzGAyyEOpHvWfwdQF2t8wweN6kW4aBTb8QU/8rrhuuBuffP8KOXK
         sRSuREQmKtApIZWnyx9OibHmgBs6uAoE5lHRzWhkcLgxOWiv34ExT5eL7zqwDn98XnkU
         /IMs0t08CFvYmVvwujMoLOUZnVcPo8zNQIZQGo4g9YJN01rgnBUcbbDI1GuLKyac7pGi
         0RNLNjcfCLHqSNahIAH0+VhiUPiwFpULsAdbn7hAJ+bbKTPvzjRgMN1pRLztBmONa2U4
         +rNQ==
X-Forwarded-Encrypted: i=1; AL+hErFCvlX1BYLamB3K+JmkjWhFXvbpqtn0WZkj1udyyL63Z4NTx6pageyeN4t4qq85QPEnUS9YM58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPyIZOitePy6PSafLoUJ8OB9yrvdpJE1D8JL1hPKhK3c2KSHOh
	Z+mVqQZx1BYSXaM7Z7X2Fth6dc3zU/0gaXlnMZ32UHTEXC2NsevBGF1aufabYSSMQ6E=
X-Gm-Gg: AZFdTZeyGnv0CPTPZ16s38XXhm1fU8Fmql0KxGjj7Yy3njK9w4FJxMA9sx948mey5I1
	F9sbhUVpijXiflH9pUyt65dcHCD+/R/Kc8NCo9xaABt/j8fR2Ov/KHzMRj1HPrQNL7SLXfeUs0d
	mmuEA0V9Ov9KUYMooSBXKA25Dk1m/8VNEfdDmZdgneoJEzw6lhDmyWOFX9zI7p8UzskR0Blkf/r
	covJNW6shZbimFx2rU06SlhrSvw4sRI3gliA53PEEuncfdfA59hC6QgWXOGaz2nUSVyzkzRdc/K
	E8FKxHKaXGBrevAHgXRd80y6/lClhkg0l3BGhpb3Z2r2zgXIzeQQtzkK5tJdjOoIC9L8V6lNOYx
	MRc951Zz2v5LIkVcuYHaW0ptpRYHr9l1VhkggFYPplndq+/t/06cN2GwM5ghORoc+0ELiOf5mqu
	KOgu4MDYKrHF02DxTrZrdqAIWx/6C027zowy0ZuQe6lM8rsUkMno66iWnno0tujvG93JcWuAksk
	kckGkf4m+zcqb+U11TK4xp5l+skF30LEdWr13D2Rr92TRRIBnkR9gw1/lvU87KK/Dpk/BjtaErp
	Y5GujowWhjGDojjQyk67gouhkdNP0QgW7OtJYcu7vV95bziwgx+RhVikVIRINew3p8QUIaVkrot
	N2Gjf9ZQfr0Uj2TyjnOI3uWK3NixhM3G+CGIveXDQ/tlKlqVikdlaSSH9FvxnZUIRpRR6l3pKQE
	aDoPHvG+32NSM3DMTEH3YMzEEMPxwpqif5zh2grTmhJNjkJvGbqxU5UZnON4a6lEXWsbS3fzPKL
	Lbn1yaV594IPzvlAunJrjw=
X-Received: by 2002:a05:690e:a42:b0:67e:ca9a:1f93 with SMTP id 956f58d0204a3-67f6ec63800mr4286626d50.41.1796618744365;
        Sun, 06 Dec 2026 20:45:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm4288260d50.8.2026.12.06.20.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:45:43 -0800 (PST)
Date: Sun, 06 Dec 2026 20:45:41 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
	when MGLRU is turned off
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Message-ID: <axY59QWm-COPkVam@chrisdown.name>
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

Hi Harry,

Thanks, I see the warning in lru_gen_exit_memcg() and the skewed nr_pages
left behind on the parent and have verified that this fixes both.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
