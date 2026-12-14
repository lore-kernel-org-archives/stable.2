Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269160;
	b=HCSrSkSUdZ/tkX/aq6WxpFBhs5YB/tAq8U0hkjP4FWoawsSQf5hodyTSFTQ9Eitc7YPs
	 Tt/2yZZqNH2xQif4lqwmQcUsJiDgnTmCeYQoFs1PhukWAcZtnLleQeEyBSr4kqxzP3LOQ
	 Cy5q4R5308gWSvVKDaZMgnEdlAIm6GWVjdedt/pcN6ZJuKQIW5BkBvo5xBSZWD8YGZHHQ
	 fQlCCEDTinyD+1W80MGlFid7wzdrBuL5GC5u32v/QoFzOVWABuvasLVlAZR6jj13mu/2D
	 y9SDiZQKhXUl4VZPYiAv0zxeGx+vIoETkxmDao5NDyfKMkHgi6W7QZD17QZl23Fh9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269160;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MqE8T4nsdwEXLbWsfrfhTFARNxk9SH96B6LKSIrixdM=;
	b=UhDQSU1THFLAOXklwgvEhPKOELCK7bIuLWEY6JCV+rElKgg+yEicFE7z6Nr6suZ+MJYW
	 ERwlUxmTypmVdf1dzY1bJZBUZjtgrk9EWiZOCs+dxoY6J7otBvREQFFWccEyangyz0QrM
	 CjTk5Fy1GiEgta+SleTAKR0CNCqNWXkUB2A/1qEA4A/1ybdw/WshnItn1mcqWL3mkBIVu
	 J/qXouFFrpdvp6G3nusagXSuP5q9qD65hfF4VH18Bw21M/uOQZ06dtYn8/BNVGfkb71Au
	 t4EXdWx5g0EpZYNLcbKdZlOP2pTm49koEItFD8ISMbhv+Js1RTR2iHT8fF+vu3K7O3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mlc0+5Lp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B73C606A327;
	Mon, 14 Dec 2026 17:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B73C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mlc0+5Lp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6DD0143D;
	Mon, 14 Dec 2026 09:25:56 -0800 (PST)
Received: from [10.57.95.174] (unknown [10.57.95.174])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0BF613F632;
	Mon, 14 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797269159; bh=B4IpheO2Sq1IHMzgrXHTa/Nh9iC2pUJKDElag6f+B8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mlc0+5LpIlyGlhoHnockJFHSOKj0xIUvq2O5MhpR4unazzePKAW4V06au0Ya7OXZF
	 Dr684vUsgUV07KMGyYP3uougfRKQDX6dRV4MPhrc4IR0f1vavLNilLqXAI3Tb3+wQF
	 w+pAZggVWZLuSyCVISClA+/m6jCZwd0LNl9fIyeo=
Message-ID: <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
Date: Mon, 14 Dec 2026 17:25:54 +0000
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
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>> zero page. Neither operation needs the old shmem folio's lock, so either
>> can complete before reclaim flushes the old translation.
>>
>> On x86 and arm64, a thread can therefore read the old shmem data even
>> after the ioctl has returned and another thread sees the new contents.
>> On arm64, installing the replacement PTE before the old translation has
>> been invalidated can also violate break-before-make requirements.
>>
>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>> =======================  =======================  ======================
>>                                                   Cache VA -> A (RO).
>> Clear the PTE for A.
>> Batch the TLB flush.
>> Drop the PTL.
>>                          UFFDIO_COPY takes PTL.
>>                          Find the PTE empty.
>>                          Install VA -> B.
>>                          Drop PTL and return.
>>                                                   Load VA through the
>>                                                   cached mapping to A.
> 
> I think I argued somewhere already why we don't really care about it, and why i
> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> that's not how UFFD is used. UFFD users either zap or never fault in in the
> first place.
> 
> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> 
> So I don't think we have to worry about this in the context of this series.

Hmm, I think you're saying that if user space does dumb stuff with the API, and
end up losing coherence, when we don't care? Dev has a reproducer that shows the
user definitely can do this.

I guess on x86 the user is only hurting themself, but on arm64, this also
violates BBM requirement, so left unfixed, a rogue user could theoretically
force amalgamation in the TLB, which would be a security escape.

I can look into fixing it only for arm64 if that's preferred?

