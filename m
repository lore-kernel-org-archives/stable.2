Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732772;
	b=cRhy0Gt9Sh5HL7xkN76gHbYc3/teoWHaS2KZg+60ol83wWkj2gjphYJz2W3B3Z1HgBRs
	 0F+Xu9JUZegCtZKPATtqDqYE71p9MFXpXjzeftTxWy8IfGJOw7GYnTynoOzOsAyQ5KzTp
	 B0RUurv6V0ho4xjkGI3MnG3RVAkm8kn57b015+Q/iOABUnNQFINBurofCZZcgieOZNK13
	 5ZKyXwuQZEjmgaFXlS5zqhPk+ymxNY0fyU/Q1NkRCgLNtfXyDp4N43gHmLpf7GMp9KzKi
	 l66LevUDqcu/oARIYfv3cIV7UmfMqywuim6KKcPeQ/ZNkG6CU212/T/Mge1M5GHLqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732772;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=hF3TNq55dpvfNIvR8zQz/u83QDFV1BG5mLir+LQpj3k=;
	b=2cyz9FKGVPp9OKgi/dMXw8WDWKhnkfMvrAftTkLA7VDImL81N0z9hmGyQtMZZLJW7dQV
	 N8Y7zd9V90kOkazGOS96l//hX63tMe5eDqNGbVAnIMFa5200TcKqzwgvs50bdKTHYF1f9
	 cocx6okxv4wOPLVTQ8HffmlMtW0ixL8Wnq5B8UdiLz8+RWZjtCj7bfDh2Q/wbmhO2VW2j
	 7mnj2SHTTynbStikPF+jQeaJDZCVzYZPQuaHsJLdHCDWoO6MrZNGu4m8tjS1RY3U1yySr
	 kBCCvarsnxZ3AFK+Tm0Z8yDncTv0dAih31vHAdfBbNX7OWJAs8cFifR0sV0YYlHdw1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=URAj6QGS;
	arc=none smtp.remote-ip=91.218.175.131
Received: from mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF608606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF608606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=URAj6QGS
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hF3TNq55dpvfNIvR8zQz/u83QDFV1BG5mLir+LQpj3k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796732769; v=1; x=1797337569;
 b=URAj6QGSBtdFesFT67TLFd8Y1HnlG0wrtalhrWo0fDoKlMyafH2TJvhhGPi+pwk7bSxXUS5j
 kQwMsN8ZPaSFYZ9o8OYfJi9wnC5H2TJ4IdVjquFxiwEQNRt6Zu0hRZug7se1CLJppdcx/7CJN08
 yMZF50+Y4E6wCdKpiP0kaOSY=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9b8e1837a1a1e87a;
	Tue, 08 Dec 2026 12:26:09 +0000
X-Mizu-Trace-ID: 9b8e1837a1a1e87a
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
Subject: Re: [PATCH] mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation
 failure
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208113446.10842-1-simplemessager@163.com>
Date: Tue, 8 Dec 2026 20:25:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <01B0CC07-AF57-40D6-87C6-3DD72B8E1A3A@linux.dev>
References: <20261208113446.10842-1-simplemessager@163.com>
To: simplemessager@163.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 19:34, simplemessager@163.com wrote:
>=20
> From: Mingyu Li <limy83@chinatelecom.cn>
>=20
> Commit 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on
> less hugetlb memory") accidentally included a diagnostic hunk in
> hugetlb_mfill_atomic_pte(). The hunk uses hugetlb_walk() to classify =
an
> alloc_hugetlb_folio() failure as -EEXIST when it returns a non-NULL =
PTE
> pointer.

This is really awkward.

>=20
> mfill_atomic_hugetlb() calls huge_pte_alloc() before invoking
> hugetlb_mfill_atomic_pte(), so the destination PMD slot already =
exists.
> On x86 and arm64, huge_pte_offset() returns a pointer for an empty PMD
> slot as well. Consequently, the diagnostic hunk reports -EEXIST for
> folio allocation failures while the destination PTE remains empty,
> instead of returning the allocation failure as -ENOMEM. Userspace
> userfaultfd handlers can then misinterpret an out-of-memory condition
> as an already populated page.
>=20
> Remove the accidentally merged hunk so that allocation failures return
> -ENOMEM again. Keep the uffd-stress hugepage reservation change =
intact;
> it is the actual test-side fix for the racy allocations.
>=20
> Reproduced on arm64 under QEMU with an empty hugepage pool: =
UFFDIO_COPY
> returned -EEXIST with the destination PTE not present before this
> change, and -ENOMEM with the PTE still empty after it.
> uffd-stress hugetlb-private 128 32 passes before and after the change.
>=20
> The analysis, reproducer, patch, and testing in this commit were
> assisted by an AI coding assistant.
>=20
> Fixes: 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on =
less hugetlb memory")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-7c419b15-b76f-4716-a7e2-14621e77e469
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingyu Li <limy83@chinatelecom.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

