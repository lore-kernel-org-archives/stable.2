Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217738;
	b=bvS9Vyh8qP9G2Ey/pYMeJI7ZSwsnkhkS2DkLzXk5JB1Y7O3c2+9DXUCCOUpXyHFbpWGI
	 qv/OIXXiXGGki/ukcYxsIxhxlpb0Cphi8cokGP6QvWwtko4wpTCONBGaRbWEXDp5SS55N
	 MvsQI8l8K0E3NqKghJRD3pmdlcnuF6Uaa+xSlEjJSDcKmHrwaLDZNS44w+LOWZaBkGDsZ
	 T25ICr8xLWxGExs8wZXSqyDIofHmpGykuhTmj8y/2pLfHF3UFBTfhDqih+JGraabyX+6T
	 tDxw6JWt2ndQs8EoFf9ufk9rBygV8zBSzxeOLALboLV/UkdUWwsVHkniebyh/LLklDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217738;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lR84eCpUdVWQzJ857/sQ6VzowIyVhu9fFpWWhrNOrqU=;
	b=w7braS9AuBpiX9On4HDqGgYRN9Ti0fvp1JM5SeRnyarmO0mjrrwBQLKaHrJz/dTv7coz
	 OpePa8atqsRa8YOVINK2cJyXPjB71+lq4fJQZVz9ixUljC8HFLa31b7AFFmnA+fiGlh8Z
	 aNF9h4cLNxyaXydFQ56C6cr8Jwu1C0bQ1A9Z94mY1WSH1hVFsDgOMQT1o4+Yl2PoN7yrI
	 M4qrbpdB5yP2lLyB56BjszudHEzPfXSPtGIsCHwfjJKxchimdxv86qjLdfopJFdNBn8sL
	 7fXF12Jj6KIHUWDS6UMuvg2aknZkBtS74M2UmKrXXWUko2swXkKneGgISq6lkELkAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct9HkKY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DFA606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct9HkKY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD931F00930;
	Wed,  2 Dec 2026 13:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217738;
	bh=lR84eCpUdVWQzJ857/sQ6VzowIyVhu9fFpWWhrNOrqU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ct9HkKY8PwxDNG6SRc6XxAcAS8Iy69zlzDlUaNjX1bwEvJKFvlNb4DqEY9iPiWWLQ
	 3d77r/Xm2woaM56vn+tf946eQ9tG4QAyjIIjxWZpKoY8UUbSDV3QjJVo8aELs7xdLm
	 CioKB483G5x/Z7BH/tbOdQYnuEF2gUZLWrmDryTZ6xPEFm+gnBIyizWW1EF+JSbv0X
	 aQaD0yc6PZFdCaO0weXKK1gg5jYc5TrSZQM84a75lidJmQy+mWnRiWzKEbWaeqt0CI
	 b/CVowjDFluEpITYVGFF4Bi7VpdeFFhZ0omG6kWvqwEjrM6eSsc3zoHADqTuxrJ3l1
	 S8Svbzy8zOt5Q==
Message-ID: <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
Date: Wed, 2 Dec 2026 14:22:12 +0100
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
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
Cc: "vbabka@kernel.org" <vbabka@kernel.org>,
 "liam@infradead.org" <liam@infradead.org>, "mhocko@suse.com"
 <mhocko@suse.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>, Greg KH <gregkh@linuxfoundation.org>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
 <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 14:10, Sverdlin, Alexander wrote:
> Hi David,
> 
> On Wed, 2026-12-02 at 13:43 +0100, David Hildenbrand (Arm) wrote:
>> On 12/2/26 13:15, A. Sverdlin wrote:
>>> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>>>
>>> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
>>> mmu_notifier_range_init_owner() are macros which discard all arguments
>>> except range, start and end. A local variable which is only passed to
>>> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
>>> builds.
>>>
>>> Callers must not care whether these are macros. Turn them into static
>>> inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
>>> case, so that all arguments are consumed and type-checked. No change in
>>> generated code.
>>>
>>> Cc: stable@vger.kernel.org # 6.1.x
>>
>> Stable without Fixes? Is this a 6.1.x-only fix?
>>
>> We usually indicate that in the [PATCH] tag and describe it properly in the
>> patch description.
> 
> yes, this is a bit tricky situation and I went a longer way to
> describe it, but you've trimmed it in your reply ;-)

Which is why it should properly be described above the "---" :)

Because that's what would get merged and what will have to be self-describing.

Stable without Fixes usually doesn't make sense, especially when not even
mentioning the problematic commit in the description.

> 
>> On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
>> deadlock when PMD sharing is possible") left such a variable in
>> __unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
>> stable trees are not affected.
>>
>> Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:
>>
>>   mm/hugetlb.c: In function '__unmap_hugepage_range':
>>   mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
>>          struct mm_struct *mm = vma->vm_mm;
>>                            ^~
>>
>> 6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
>> ("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
>> export"), so this will need an adapted backport.
> 
> So with next-20261201 I cannot reproduce any build problems because
> upstream 92daa8652f88 is different from v6.1.x 02e932981359.

Okay, so stable-only problem.

> 
> Now it probably doesn't make sense to address this issue as -stable
> patch only, because these macros would probably cause issues again
> and again until converted, that's why "master" commit. 

If no build in mainline is broken, why should we care and why would it "cause
issues again"?

> And -stable
> maintainers probably want it, unless they do not care about "-Werror"
> regression.
> 
> But I was hesitant on adding Fixes: to "master" commit because:
> - 92daa8652f88 doesn't cause any problems
> - 02e932981359 is not a root cause, but only a trigger and it's not part of
>   "master"
> 
> If there are still better ways to submit the patch, I've no problems
> to re-spin.
Let's ask Greg: Greg, how to fix stable-only compile problems that appear with
"-Werror" ?

-- 
Cheers,

David
