Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949022;
	b=Q0z5a6m7sBXoEursQCLRypSWrpcFfDbPtVloQDnyhuUROd32Dm/OVETXmAPR5III7VxI
	 LNdcsxlbHQCXbazkVveaiqL9dE6n/j9SEmjLNk/L7VsNbUZuaarxM1L0m5USD/XYhu2To
	 bipMhO3QRR+8TdYhz1oTQDbR32rAcpKZLoDNqWm13F1zGRNEO2tN0XTFAjpQcJnixmMdy
	 UnTYXwtdxurUMgnHviYoI6eI7iXj/FlJ8FBI7zlxky4iEZgQg1LPlKuumYruUe8k71gGJ
	 GCQVNOzDLM4K1A+e91F0MUWGallCWW/TWuVYqu/N3LutGiZmAMXd7gU1uvw5eYG4HSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949022;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5rI8jQccNLpIRLGzRSlRTNbbTre3AM4r9FIG4Mz+KOI=;
	b=vL6YXBIJJJ3acS2y2iFySMSEw2iIhm2wimZj9lNYQ+5CxdTTuonX1uUJD2/Gn+Ob4i0/
	 Ox3iUS5KchKjSBfUc0wCwgfz6fY6arfCtWI6n8zNOe+9vVGuohPYN417WKde8Cd/kRTtL
	 oUekfRv66dPa6EFezuEpjCp7e865rCHKj1frvf/7rqy2wMz9lyyih5GKYz0lD6L66Lu5y
	 EibsNAQ9myuRpph90DoV+4iCNd6Ie5NmZZv/e5o67TrContaKQf1/jIK8zgW0zK5OiTw1
	 FxnRNK0a7lAvgVlUllc9oRrldVtT/jqC4hqItRNujQrq63j8W104HjaEyOmyUI7LlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKIaSK22;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94159606A31A;
	Tue, 22 Dec 2026 14:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94159606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKIaSK22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=5rI8jQccNLpIRLGzRSlRTNbbTre3AM4r9FIG4Mz+KOI=; b=EKIaSK226iIZDOIi0KvaaKBQX+
	u2iLYjSTqWuzmeEVJxCQxIymT/0xtwKajVOVqyvVDbfOQlLTWCos4sT13Eii5NSqLEIF8P+ZGyIoM
	rhGQztUREO0C+kUgYhkKbFX9s2KFW8huXrIlx8TZfF/ZDvRu8YkI5XtX6fZm2wWL21d1fo2wYmWlA
	SvQYb3Dzqt5RhJP1Zje9LYqdj0rWURS34i/Zg6gHTbQNnZr3y8deb9pMWDtD1nJR/fAnPEMZdUGAe
	tWvmJSVO6CnfQrFCPgn89hZ8Aar2cE+e+mayKJGneZKHCIBLic4Ppw5zpHcIesUZmvJuP2laSNr7z
	oAgNaR7w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0fj-0000000AqA2-3ul6;
	Tue, 22 Dec 2026 14:17:00 +0000
Date: Tue, 22 Dec 2026 09:16:52 -0500
From: "Liam R . Howlett" <liam@infradead.org>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
Message-ID: <fv3ethbtzofpzjjj53irztzfs3y5zbtiuuxohkr5fgxl3x5fvz@z7flirmwwmld>
References: <20261220134402.1021531-1-glider@google.com>
 <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
 <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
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
In-Reply-To: <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>

On 26/12/22 09:57AM, Alexander Potapenko wrote:
> > I have the same fix in my branch.
> >
> > This does not affect any user - it is benign, as you stated in your
> > description.  So we shouldn't be sending it to stable.
> >
> > My patch also changes the kernel doc to make it clean what end
> > represents.
> >
> > I've been holding off sending out unnecessary fixes until after the
> > holidays but this is the second one of my fixes that has been sent out
> > recently.
> 
> Cool, thanks for taking care of it!
> 

Thanks for reporting it.  I added you to the patch I sent as a reporter.

Cheers,
Liam
