Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693991;
	b=mQXOJ9YZJBIv2AcChWJOZm7DZp7T/BfFJmPutAjK4GBgIfeJsD6JfDMNVMhdulScgyrl
	 M5ke+CZ6hjau3/iwtK229mgU63JW2neYB5IIY5DCo9qm+zXKqG071+l28/qPaz6vGhwj/
	 VU/OXuXLT36FeMhPmqj6ivfR+LvllnRzTtwekbXs8+OQiVfQnAHiesg60wJieoHpuZ1Hl
	 9lt8GwHJP1qET5ydbES3fwXvNsZw5/gnQd5GT/3GScTdT8wuL8esr5C2OCudn8NuLd24g
	 jQUwDRV+6O0R2hOeKdOfBmjSrMVz8ry83v40ieoVypSGucaNXhcH8Nqx1tB02YTQw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
	b=HdvpfSZ0sA0eLoZbrDfQ52MBbQ6agnHOVknFltAGYECVMdKsYbOEGvgz4fn3AmNlVyrF
	 5bqZxFCxgcIFzNK3d+xsD5HjUKVt9R4SdgrsRvX/ygDpogjGvg8GDI/apYP5DLCFjCdGj
	 cNdv8QfqZCu8wb8MkkyI7z/ls7o97m6mV+u6k3cNY3IT6kX0yaRqZH2z5b5bM7tvGyILm
	 7lMfZu5aY8KN07cli6niESPnDc7z978K4YBY6bjdHb7Sh1hKnCwcTxuE9pV17zg0LWh1h
	 jMv2LuW2hy2h1kyAtrrQfGDpKZYSzL8CZWVJ8DiOK+qTqOoIhI61GviZDYliNtvQxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A13606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so31322715ad.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 17:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693990; x=1797298790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=uEYD1eO97D3fnleo1aC2/I/I0P/akKpL1M3OHfFrZB+wi5lNYaauOx37IDwx7OXKpf
         tN7QzgHV4B6pWr1z3CL/VNfbCzu24uOEXbyX/N32G+5MvmXCSftPOtJ+JVLekF6XOnCt
         Ni94zJO/IpoyhP82eSayn1ncBOGaFsxW2Nmu2ABvy9C0Rl1/0OCXi1BHQGn77dZaQAJ7
         ShWM25SVmWtxpL/JEApAPraI1ERvJp2bHSHmCv/EZpt+OS8FpksFY2k4KA/HfPltXzqt
         jncG3ogjlBOXiyaoy+TlzFdIRNO9Nl6GOWsNgI2ERN2meL2iPmcRxflwT0wF14IWh8TZ
         P6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693990; x=1797298790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=rrUNAps3XUo0JQHMDzsMBgPWgMPmTvNWH3T/QuTb2mIfjUHSq7yLd6q1f48TJ5s7fW
         zeKEbzw8P6eBTw8/lRejCGw77B5ABdtntP+PgVD1HfDfYxGihzSMYjGBroNsU/5UmG8m
         EySO+eWunBIfwHob5oRZBFm8szNTgYIifzQsR7UNGbtZj7aPJ0i+kKosrMXe8AUK/xbH
         /TCtUKxKf7vpf3z0gVYSl2g8iVMiYhcVDRgIBRNE8oo7HuJyjRA7J3CtuRlZLx3xJBE6
         ca/r/tHJiW6AC0JqdWkK83K6VpSpyhFQtP3IsIrb6o0md0ztO29ZpYR7n5dfpeUckyjK
         JcdQ==
X-Forwarded-Encrypted: i=1; AL+hErEUSo1ksCjv95gL+X2NTp40Oh80hSb6RRJ/GMZfXvV4aSuNXqTp6m5DgzUfpZvmchr/qqA6zLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKZpq8mFTD7xqEHxeTy1BYLyB49gknK+DUnjyLGdrjhsohbfYu
	f7rv4ii4CaHgPN3qwefFqwwhLml+8IQlL2Eq1dmTI2gAfGNVsjn7xagL
X-Gm-Gg: AZFdTZdWRXTtMCGB+3rXscX2IY5NeFV2eZrHj+MtGJep+frrsa8UxAU9pWLeSjy3s74
	yOevs/eToWL8gRuhUuB6xDq8nLg8JbeNvAHPS9Umj7XZFO9AL9BTprU5v7RgjI9P8TiCcRmu6iF
	pnhBA1ntdHPxednlxu3ArjNlobLWBjfa/YX2PfxUoKvijj5UHtodY97YqJ/l6Gl6oTsiKkiIt7P
	TkjlqkJd6dN08lYrcTLni2sLlweywkzO5C2tJ6g+tTnnCm2VQClNwe94i2AjYVfLZyBIE5XhqAp
	io+X/BAKepwZPGkNmxvjtqEiRxL4VK7P2dWaUMKfsG/1uCD1IVvTFPKH7PrtVcVB07BYFIZJA65
	ZzUnStyRjvgIK+c2oTmoGXVokSEmBEzZlZuW8tSKreSJ2/ZWqvO4osZjYAamMgNuiuA71kpXsUh
	BbDWgFMuutmGcf6W5bfCQ2lH8AOuFxhRlEaqNALDdG9+DU3+E+dA5ADjjirEmugC7PjfYtcgjHL
	0kF89eDde37XRHb4RgFOnv9AJ6ViUm1oEA40ZESwy28bsevszJb0N/jTYbk4clWEBRiQe+20sf2
	nZGD04soPiHp4YVtaLfpWaXQuaaJfOQyIz69CnNaR3zpzYNpu4VY1SumGGnc
X-Received: by 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr10569322a91.26.1796693989994;
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c9a0sm1489528a91.3.2026.12.07.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Tao Yi <escape@deepseek.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page leaves the folio
Date: Tue,  8 Dec 2026 10:39:33 +0900
Message-ID: <20261208013933.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
References: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com> <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 07:03:13PM +0100, David Hildenbrand (Arm) wrote:
> Daejun,can you take care of this as well?

Sure, I sent a fix:

https://lore.kernel.org/all/20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com/

It sets bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages, so page_cgroup_ino()
and page_owner find no memcg there. It applies on top of this series.

Best regards,
Daejun
