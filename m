Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599290;
	b=tb1TFWn+k274dW+41U5W6P45xpN0sXGFcGNqMN/U5cv+auYpCdkRsDBz7/Mie1sKwn9U
	 UnJ7e2l2IvRZTScMXmz1Q27W7Z/1V/fXIvnt2fqWbBExDYO3cmVr8MtbKQ/YIuwgDRAVQ
	 ujUPd6SOjMRrRsYnn3rn510OMXYXSvNq5Zh2DFXrmNisxhNWnULQyb6pLO0PjmIC4dkSg
	 +PPjErk89oowCskRUnpq4PcFLWP4JYrTaVEySq6HWsAthTkrx2ku5CdglHe/dK5iV4Lsv
	 IIAhxHk/TfAaRRfA3LviFoCsiEDEj5xwLKMfQObHfJgn2oUfniP56G7/sd0mC4AbByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599290;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WZZm5M5O7W57t6+ryN5bfrxLC18/WrztifaZ5Livx3s=;
	b=0MJk5VAeksDKUS4p0wbPIZCH5BvrfB4fUV/nBL5wNHTYnFfB+vo2Z7LWK4LtU8T/jYqT
	 LtmCVwV2T2DMZDlsp29b2MfG4/8RNMYEiyrngx6VXrkXtZyDfeozkVUHU2OMIRfkjsKDK
	 HwieINp2BFhrepeQWKbOsCe0d1r++oKUjx3l5qkOgBLFnd0xAdF5lAewSmM+n2qHhqnGv
	 vKJdfthZoKXoEesDsk+ZDAFVxUlBkMR0qc114JRCvxOoFRuTa+l+aM/rBV0T5embmxKqZ
	 ITYrfkHbcaH2Ocb88fJBiRW9fLnTamYwDPJXTQT2EHtJS2yUxwhpR8ntmN4cmC2rwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsfXxPQN;
	arc=none smtp.remote-ip=91.218.175.33
Received: from out-33.mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246A4606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsfXxPQN
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WZZm5M5O7W57t6+ryN5bfrxLC18/WrztifaZ5Livx3s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599288; v=1; x=1799204088;
 b=fsfXxPQNPwPlGYQo1HXKnpZ8/QMsas6ku8uEHQwKDxtc5IZUz/eVsWX1PUbIIZo/4Is/7U9r
 /mEk/zVMaq64iA7zq1pRaFLp7ormGVW0s9L6u/4vkfwRE+TGo1pdPmUdpfJvBcWPCpuzZjZsJtj
 XeFjE6Tkx2zYllkj2Ezo5i6w=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5f26113412a6b853;
	Wed, 30 Dec 2026 02:54:48 +0000
X-Mizu-Trace-ID: 5f26113412a6b853
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 10:54:37 +0800
Message-Id: <20261230025437.1530882-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev> <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org> <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

[...]

> I'm presently trying to find an adequate solution which avoids adding a
> field to the vma to track corner-case readahead mmap access patterns
> and which avoids newly introducing page-table-peeking into readahead.

I had held v3 back over Christmas, as I expected many people to be on
holiday. I have now sent it:

https://lore.kernel.org/r/20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev

It does neither of the two. It also replaces the version I described in my
previous mail: it takes a fault as part of a backward walk only when it
hits the last page of an aligned block, and the extra random reads from
the table in that mail are gone. The numbers are in the cover letter.

Happy holidays,
Qiliang
