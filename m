Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319305;
	b=rR7IV+fItJYt/RJ1pr4O+Sfmh58UvwYKC+QcodkTStmw0jVoiTN2Z7QRMVr9H2+UwUOT
	 uH+aeVIThnvaOgJGhQGXDU0yvWPVPTL7Q2LuG2Cw5J/UDg/2ia31WgwDYBdqIsbtbTu1H
	 KaDPfkkjfcyBTcXBaUSSwwgUHMpfyzgWSf8+Z5Sk2jqO+PvvZ+sCZvAXJuLnSjMDhVoob
	 AaH5bj47bCpD4wFSXgaH0aV0Aw62ENmDh30QxuQWwKmOg8ndiTj+7Bw92SVubOeMqg/uZ
	 bU/EIRpGEt2Y6WdEmBFcVQgsbJUpMAHFQGAaTU48fdI96gOzhL4/+EtPUm5cWmZYz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319305;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2dlE9FFKXt0w1jFd4NXNVHWprpLb08tLDhRaZofVBEg=;
	b=bu4KZOjMqhsbHe+99IzbjGX1rq+yP1YdWTMI7ipHcPjcvily+nzVNq8mKL7dCL1+J44Y
	 CLT440pGskmv1d2CK2T3RHdxS8FSLZ8IxCPUY9wvqxSUxIaGyQru5orNHfP4P0kRatdYN
	 XeZ5TiGsxXuTiRLY4J/+V5iPg6Nd9j2pXZuEjHFdCWlTKVN3IUX+Z8Qt2Cjd79iqnI66H
	 es7BUDK1S/WlbdM2DtJELDDaqmTqnmWhm9jdrFaTdX2u9ygL7D4rkoHLyrG7T24snPHGk
	 Ss+xqEBRjV+2jlrhiQX5YutBfmAJKsB850Ev7jAkVSgwK012ZYN0gH64Z0rRq3rmj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VOTZUI7i;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC1DC606A33D;
	Tue, 15 Dec 2026 07:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1DC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VOTZUI7i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 871841477;
	Mon, 14 Dec 2026 23:21:41 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 414DD3F632;
	Mon, 14 Dec 2026 23:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797319304; bh=RLqIW/9u12z+Zt86TGclg2dekurDEOQ+eALnQNyxHas=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VOTZUI7ia4oVpnEOaGKEQYerWcjEJfallkC/Lc2QNczCr/G4MmY0zhnmPvQOs5ZwG
	 Oq1EIfOnu/vA1+UoDldk3k+D7uAQ9dLwtzt5H6Mm8/ZA97s1ECq9aLQN05yVviAJst
	 0oLIUgKf7RO/Az1pwhnP7t3OpTG+RxXH1LOVjSMk=
Message-ID: <83114410-3f27-4752-8474-b805a5bb659f@arm.com>
Date: Tue, 15 Dec 2026 12:51:36 +0530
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
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 14/12/26 10:20 pm, David Hildenbrand (Arm) wrote:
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

Assuming we don't expect UFFD users to be actively faulting in, this race
describes a case in which the UFFD VMA was mapping pages, and the kernel
took them out transparently. Surely then this is a kernel bug?


> first place.
> 
> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> 
> So I don't think we have to worry about this in the context of this series.
> 

