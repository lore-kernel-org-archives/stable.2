Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752870;
	b=g7h8GYbDML6fukkBJjxsuraTQYwGETH5TorSlTfYN1yrnWT/Rr+PqX+CzcldtfV0kA3P
	 nem1aAtBCpMcKIXsLJcJ3O1Z+9BjadfttpXnBKc/eX8TFKqz8O3p1nhbZgHlXHZ42rqHC
	 zxSnRE9Ipt6xusoB5w5+zdtOlOYKQ6O1E1GqhKHXnEK8sbDAKkU9dahzqmeNBFYVfFUPS
	 ZS2gmGXx6dD+M5mmdyOZS627ZxwuMKVR5nQ24nrcGGDiXy9mY/0oggaxgogqIJwlgaI/G
	 8SI24lB2t+QA+uDLWG9ACKEU8wnq89D1lW7ldf8VI42lFBhW6VJ3YOh7ZOowanHngwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752870;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pZeIkOyqNj8+qF/kAwD7WNY+/1y1MsKlGmj07CcQ+Js=;
	b=AApdvfxYp0m7+mThm4zEZKZ0GKYTQZjgOthqNOk2jrnIuW7lnj8e/Va3EH/yFloPlkoj
	 610wyeoHyd1xvDS3nq2oMRotzY2eezrAW4JvP8cZ9VC7LPmHEbderkKrRULx0w38tdBm+
	 X1hOWAFpQZQA+PQNL9uGmhfIi4KZPD5rAlIfelqZTpL0LIhO0UJzJp9yci6lgJx0hRkdn
	 vtXj04hNUJd7gH8PHCLTyafx16HpuyysF3tzDtYG6BywDdQUiXQSOlXBREuShVIbsfc0W
	 jBv43ybYSlcZQ9Fk4ZWaNHCRs+zF4SpqIPz3yDDn2+En9vecUx8Qj4XZoLo5sPsig9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y1Rcvw/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDC9606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1Rcvw/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7E01F0092B;
	Tue,  8 Dec 2026 18:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752870;
	bh=pZeIkOyqNj8+qF/kAwD7WNY+/1y1MsKlGmj07CcQ+Js=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=Y1Rcvw/g6Io3vjOISIKZ3SAXY9B08DZBw5SK64auyeMvNuMYwhLvAFmAWqAmP+9Xb
	 pzA3gOz9hq69UxLqroIaQL6OAJiB4FqlvQlW5jYkkGt6VXhN//7YkWEYECLC3RqTF9
	 h1beJrkId4QUc945XMZmrnZECchhRGaxHD+tJghLiEr5dWWLGxEAUNTE5VAHQm+QMo
	 ztidLVusKCftsUSb5ykoVFCZNp4S9y5pWyPim/K68empGtMSSP064BKie1Z0MBlKOU
	 /39RMF3tOPAl+R8kSS+ClfQpZ33pw9zuOufJDgP8ll9H7MuzcCZqGAblPUgK/B9wGX
	 UBhGNDHl+3Ujw==
Message-ID: <c33e737c-ca18-4399-899f-36dcb545fb4f@kernel.org>
Date: Tue, 8 Dec 2026 19:01:05 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: unmap private CoW copies that race with
 truncation
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Jin Huang <studyjinhuang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, David Carlier <devnexen@gmail.com>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208144146.611017-1-studyjinhuang@gmail.com>
 <c9840d0e-0b21-4dfe-b220-988d68ec938b@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <c9840d0e-0b21-4dfe-b220-988d68ec938b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 15:59, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:41, Jin Huang wrote:
>> When a fault in a MAP_PRIVATE hugetlb mapping finds a folio in the page
>> cache, it maps that folio, and write faults replace it with an anonymous
>> copy: hugetlb_no_page() does that right away, and hugetlb_fault() does
>> it for a folio that a read fault or UFFDIO_CONTINUE mapped earlier.
>>
>> Truncation updates i_size, unmaps the truncated range from all VMAs, and
>> then removes the page cache folios under the fault mutex, unmapping them
>> again if they got mapped in the meantime. If a fault maps and CoWs a
>> page cache folio after truncation unmapped the range, but before
>> truncation removed the folio, nothing unmaps the anonymous copy:
>> truncation only unmaps the page cache folio.
>>
>> Consequently, the copy stays mapped beyond EOF after ftruncate()
>> returned: accessing it does not raise SIGBUS, and the process keeps the
>> folio until it unmaps it.
>>
>> Before commit fa27759af4a6 ("hugetlb: clean up code checking for
>> fault/truncation races"), hugetlb_no_page() and UFFDIO_CONTINUE
>> rechecked EOF under the PTL, so a page cache folio could not get mapped,
>> and consequently not get CoWed, after truncation unmapped the range.
>>
>> Fix it like truncate_pagecache() does: unmap the range again after
>> removing the page cache folios. Mapping and CoWing a page cache folio
>> happens under the fault mutex, which remove_inode_hugepages() holds
>> while unmapping the folio and removing it from the page cache. So once
>> remove_inode_hugepages() returned, any such copy is already mapped and
>> no new ones can be created, so unmapping the range again unmaps them.
>> hugetlb_vmdelete_list() does not skip private VMAs, as it does not have
>> to take their VMA lock.
>>
>> Faults are not affected; only truncation walks the mappings twice.
>>
>> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://sashiko.dev/#/bug/linux-389d5e1c-e977-41c0-81d7-9e67d87447ed
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
>> ---
> I'm reworking the relevant fixes right now and will resent them. So this should
> be left out for now.

I'll include an alternative fix once I repost the two relevant fixes (likely
tomorrow). I'll CC you.

-- 
Cheers,

David
