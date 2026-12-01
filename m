Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157439;
	b=Sq+fJu9b8CMn+INyT5WFRKmbWHUtrTzM9fXlBBKrKIeexq67tq/Ii4Oh/F/B3W6uEw4k
	 fucqXpVdD2vRodcVjAQ51Omn9LfeoGoWhE4TvMjpJDOeyCy1JBxG4668Fu8v9wCXVCcB4
	 gL3SfIARr5+Mb4ICjZwyi4jmjjEpWR/hAOWHPjTscMiA8FfS/Rwb0kqjebyH382d86J9V
	 QaL6ac6hC6Txu10nvMWYpX8XgLfvqNIw34FACKlJCVBqk+CH+JSLq+MER+6t7GY+B6LtR
	 cQGWZFnzUMrS8Fpx9Xqk07tfd7DA9ECG4xrHqZleGMKrdZtmPL5Zwl8apfX7zAANz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157439;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JiGh/KBJLRdW5QT8YJEIlOqK2DTxiAAia9zaaJAZy0Y=;
	b=4rZuFb38/xhsUKFtqpGdqt4IQZUp/Euf7ch7oststB5dv6C7wFuTrUINNPCRe4nf7t4e
	 ZJuNc7cx3mBKKGeXuToQoGMwOtso2bM4T0L6Nv3+eK1lD5NvEKWOHg1JiNrx2Ro9n42jG
	 46PFZrb1o+5U/OZx7jHXGLv9V4BlnzwOBYFgONkiVl8EEHMm/zrYZ6guqoRQ951mxAsRz
	 5+HX4cUd1PpD1f+56Cpc62UX42I+r9ZCaQSvjSNf5u/Azw9/ijFGN1ydbiWU0XvLlKDo8
	 fAYrJTinT/XVeZZvjX6J8HX5aZ4teBqtetoMrLOrUJDZ7RLwLxQGso6zPW3Imi5+hKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HducbSr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE68606A31A;
	Tue,  1 Dec 2026 20:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HducbSr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623C41F00893;
	Tue,  1 Dec 2026 20:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157438;
	bh=JiGh/KBJLRdW5QT8YJEIlOqK2DTxiAAia9zaaJAZy0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HducbSr/cPVOlGIeiDfusOdDITu61+7MJa+AVX1hkF9mnz33PlPRBdAZNdENRSF1u
	 HIN+a7gEit/qRsUDcdMbFAjc31Om5ROUT4+x9atWaZiYMerkP9JDWXD1F1ZA2hdrw/
	 Ao/ueydYGH2VIKQjYgc3ZdMcKx5m9eS267TnLef+wNMTkCtcojVe59oltGXIKCTEs3
	 bp7sEl6AzjY6pYYoOROINKpRw0Ucq8CUbC6fSNqphn2C1yBtc3cCqQnW2y1/yVJPDa
	 C4Fz/CGaw4W96M0WNEhwCBew7WmQQLmLsMvByOuBEWs+9aUVUynQPmbGW41bKM+ghA
	 TWMrWVYmXSv2w==
Message-ID: <3e4f54eb-02b9-4e2e-8c95-5108ea4164c9@kernel.org>
Date: Tue, 1 Dec 2026 21:37:12 +0100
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
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>,
 muchun.song@linux.dev, osalvador@suse.de, azpijr@gmail.com,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
 <aw6jtnFk2fZi99-H@tiehlicka>
 <3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
 <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 21:28, Andrew Morton wrote:
> On Tue, 1 Dec 2026 11:50:01 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> On 12/1/26 11:38, Michal Hocko wrote:
>>>
>>> OK, so there is an explicit request behind that. So probably good to
>>> have that mentioned in the changelog so that we have that for future
>>> reference.
>>
>> I remember a discussion at LPC about that, where people also raised the demand
>> for PMD allocations from hugetlb areas [2], which apparently in combination
>> makes that easier to hit for some workloads.
>>
>> Yes, we should highlight that in the commit message.
> 
> I did this to the changelog:
> 
> --- a/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> +++ b/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> @@ -12,6 +12,10 @@ through HPG_cma.  Allow them to be pinned even in ZONE_MOVABLE, since
>  memory blocks overlapping boot-time CMA areas cannot be offlined. 
>  Ordinary movable allocations that borrow CMA memory remain unpinnable.
>  
> +One use case is VMs backed by hugetlb_cma whose users want VFIO device
> +passthrough. VFIO needs long-term pins of guest memory; currently those
> +pins can fail or unnecessarily migrate the HugeTLB folios out of CMA.
> +

Ack, thanks!

-- 
Cheers,

David
