Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998970;
	b=fPMWpanzRYfDyK8WRiRB0dwecwHYNpIThfgSuuYpLcr3mPsphlKh/pXBeJ1SI5NTZL9q
	 3BWrCAW8Z5q37X6fe0JuLswl8sUr7pfmjbEK7m4nC4mzcsWyYqcupTM/Tf2SbH2fYyXyW
	 a/g6HSPJCXcue6yJlIap5UfJiGLQCUDZO9jRlVbfrHo40uC5nTqbBRmZOdBU3d2S0vsAm
	 p0mAjxzlyzZ4YtEioAW5x8MJS4HUQ+B2b+xfv75zo5li6O5gfqh4KAwG4fBbuMDgNTKda
	 ITFMJjIAhcQRzC4m9vM87nXr4Of21E9a3SQFIm0zb1n5VolPKjFZAJ8kWRW7mzPO/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998970;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=zA5JZIHd0w8XnPpSip7w2cp10Xqw1Jom6paYKZ9qjss=;
	b=ZeGhzbTJMYtLj9GZbHE7MXvfyZ89bBi0t5noBrmD2R5jakEdvH2ISGtsyN8utFAE4hax
	 2/hZe3kNcDvMg4Ps/l928H4pbc/tl/e0dAjelGDOCDoMImrXpCRmO355Wiz5oiCTRm7k7
	 +dE7ExkTjylUpJd6rFixOEUMGwZ8sFdvE/Q7fAzhLsxpojZh5pa3W5LCeSqbeSu5tKvjD
	 cnRNx32HHq9UcTcl3tVQ/QNU8U6zYaUUTTZNI4CPqRGzFEOQmyOzWzwcr5PyFYX3eo8bD
	 W4/VY5ta7hUAaUmXm5O+nrZvKYhNiNtwHvX5LPgMxfq9bV2jYOvgq2e3cX4jMuDO6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wL6fQLnb;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDECC606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDECC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wL6fQLnb
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7pPga/VG1o4Ora8rK6YF5UMYLJGkRW/PUwQsPY00TEI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796998966; v=1; x=1797603766;
 b=wL6fQLnbUos+QEdUkw/cSB/1MqCr9yonDKPbOhgmyqWM+nqBzaLrOOYlaatgEiv6BPGfbQ3B
 vke9qljOQLXryMauSlqY/VnkklG7dVjHvz/uF9TimEQSGK075ezVyB6KiJ03vwuiRmoXVtCTQGN
 2Aj3KNuG7HKi6o2Krhl52MhQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8827179ebfec24bd;
	Fri, 11 Dec 2026 14:22:46 +0000
X-Mizu-Trace-ID: 8827179ebfec24bd
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5] dax/bus: Fix Device DAX range alignment validation
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261024112555.2476001-1-songmuchun@bytedance.com>
Date: Fri, 11 Dec 2026 22:22:26 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Dan Williams <djbw@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Joao Martins <joao.m.martins@oracle.com>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <40CEC9D8-05A0-417F-BBA3-4C05177F1274@linux.dev>
References: <20261024112555.2476001-1-songmuchun@bytedance.com>
To: Muchun Song <songmuchun@bytedance.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Oct 24, 2026, at 19:25, Muchun Song <songmuchun@bytedance.com> wrote:
> 
> Only range sizes are currently validated against dev_dax->align. A
> dynamic device can therefore select a large-page alignment and allocate a
> range whose start is not naturally aligned.
> 
> Sashiko found that memmap_init_zone_device() could then initialize the
> struct pages with a large-page order for a physical range that is not
> naturally aligned. A subsequent write to a userspace mapping then
> triggered a kernel panic in testing.
> 
> The automatic resize path can also split a size-aligned request across
> arbitrary free gaps. When devices with different alignments fragment a
> region, this can extend a range by less than the device alignment. A later
> allocation then fails, leaving the failed resize partially applied.
> 
> Initialize the device alignment before its first allocation. Validate both
> the start and size of allocated and adjusted ranges. Use the same
> aligned-gap iterator for free-space accounting and range allocation so the
> pre-check and allocation path cannot diverge. Skip unusable gaps and
> serialize size validation with alignment updates.
> 
> Static Device DAX already has a pre-populated pgmap whose full range was
> validated against memremap_compat_align(). Its usable data range may begin
> after namespace metadata, so require only dev_dax->align for static
> devices. Dynamic Device DAX builds its pgmap from the allocated ranges and
> must continue to satisfy both alignments.
> 
> Fixes: 6d82120f4156 ("device-dax: add an 'align' attribute")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

Just a ping on this bugfix. Thanks!

