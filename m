Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077530;
	b=kPyAhTrSqtwV2t0PSBUeZ0cJEHsnAMYw+1jmyLmkRzzxVkMxiVwrweUWlWlsPy7ZegYZ
	 YyYdL+Q1SbUbZqtrXLvbJcS9Oj0JdLKtJVqh2s1YNuE+H7F3QcNiCaMob7Yt/GqG46dy+
	 1GNE1jMnwp1oZMk6fnnCywum0uqhWnGFvZeo3FhIuOhR7mGKta6wRDFRnzgtGYU7vYW7N
	 If56++LfbC3tIWCOslQBewh23FfONDwNre53DGxP508fiGZXquXOXoB7O/VYLsyXDcgT0
	 woZcm/66lFdQcvlHtn7mO5of0xLtJw45wpvHe99hVlpSZx/J7G3NiFKf7tVwd5hWtvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
	b=B7eZXggwmn3REq3NOPTtaM056gbtExvdXkQKLT1gIdIyRWGM6+MKRTA9/s1XXLi8SPnj
	 5H+JgJjkG7rG6QznCXSz10avOvfWi3gSX7xQUGY/swSECJoeVIO+agFqlynPVU1OGafiH
	 27TUOrNEuXt3/vY8Xv6L6G9nTSUTnfObflbBqqN/xC12MRuzBSx7e6/eE9Hznh3FZTJ/E
	 de7obkm43onvjnJfuCqL35OcppXcb4R7g6DdxMSsKGz0TQocGY3A3C8oV/iHHQ7ssY5xz
	 P6lEnhVbDU4M5zOd2JfNr+FbGuxG+/AIPntb8YudaIWox7nQs2G29m/6R3duFK+rWcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epjk8Kvw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28D8606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epjk8Kvw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7582707f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077528; x=1796682328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
        b=epjk8KvwhzyPckT3BvJFEerG+sd+4en3zbXUP0qIEE+ptFC1iJD6uFDsX14T6I0/EB
         b0SiGC2aVNzB3l1gF2+bH3V9D2inCYPyvh33eINreyOPIiOuqb4Smd0s1zn8QBY7Yeql
         kkky6z6byT0liegXPq6Iu6wZ3sIZ86NoC51waLUh3p7Dr7wLF0wv7VH2wggFJ1ol1ZCo
         12NO2OUqhPozC6uclhY0Vzj5dB2fXqvmSzVc10ITWjtOYaLnMFmtTKHn56HfeDY0uOo/
         3eFEequImfZndMLwb7HEsfmOMDNvxHYSsiEThQg0HF6GYfDl8ONPYwxC1l2T6kOuAb7X
         KXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077528; x=1796682328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
        b=XzbEoYKbgZ8lhqAfpNXLneCl3e7HN37zI3yyrTqgV0rROHO86wDCt+8vve3jwFNWuV
         M2nX7LI+8nbOXThBBnT1GCrbK9aEdWgWz7wV6be5ta/f1T1Dc2nHKQKNJIxtcDj+P1ET
         0ORdMllqYLBmC7zUKKUexetGB9FaIWic0kW7gMtcKLxnuWr0WzfZvmlqHDkHole/IRGD
         onR1PumyLOtuB3AcI7r1gQOgFT6JF0V0/UCPfOX3ufHHrSZ5QUJyHevTL2GRWsh3RKrD
         Z6YdzekeIkEgAnmoiBM19tEo7bhfEYj9IWvC6DKyz1ArzZyQuRrnq1Z+bincBTtrN0sa
         ceJA==
X-Forwarded-Encrypted: i=1; AL+hErGEYNgEgHioNbOO648n3+0Ie040NVsPDFkpHuQ3uokWooX0KWfypnUI7A3zE08C6XrJ8Nh2NoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JICBo1UMfVfjZdTRPKHHWIPZh8uCf1cFl5cafUfp/iZ32bgEA
	2qmk5p+UpiSXUn193RD8yKl8c1qu+a+d1+5pG6elqeJC/7mT4SYH5ubX
X-Gm-Gg: AZFdTZeOF6/X0pkgzpxuyuZyuBfEiZvADCoF4DhvxgHb85MB5C3vEYjtGDnR3cL68C9
	Xzl8N9xRLN/EQlWCucd88pAfNMgzGtchG6mAXqfjElZlBiOPg3XHk43bsRNaXoP1ADOQEhdXNgs
	KwEl6IgydN+BgrDs+FTQccxlRFxV8hBBf1VqKLESWGqVvqg+6rFeVclkS9mOocmyTlsl6Z1KReB
	YdLzzLFCYMdl2rdZQxY+7oI/iHYnZ6Uy1GtizxRhdXBKhHnHbutaq7u7/Ck260OISPTcYIBLBTB
	iOMGkGzjCa4+nS+yIIubbV1WxNBtpYdOYW48qT5d/jXzkjSZYRMtVgNsV5+7lFm5/8QZmXuW8ji
	ReG6OUi1KBDwpJsnFQ/i03n1Fcl9ERFHk65xCfVt9MTfzf0bGoKZZHIenzNVILExdQzNwbv4+GH
	XFR+fLw2zV9J+btqxtpmKMrEDcmIZnKOv+f9eJgPIiaV9/EKUNExS4nSh+s++QBrvYCjSiNPMV4
	5AbTmLaY7RaBDE8uSz7zWyh5Ep+rIgz2Ywy7mZYAP6rknUlAimW2ibidYa9a5luA4H4eddC173r
	31TH8Ihqmo8FcFn69R1wEhVZZnlIvdHQ15MtRr7zkyK0XcIHogz464Yu
X-Received: by 2002:a05:6000:2211:b0:493:72f7:1d5b with SMTP id ffacd0b85a97d-4aa5b235116mr74870747f8f.29.1796077528115;
        Mon, 30 Nov 2026 14:25:28 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm69314642f8f.8.2026.11.30.14.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:25:27 -0800 (PST)
Message-ID: <f3b4d402-be12-4a75-8f9d-196356736cd7@gmail.com>
Date: Mon, 30 Nov 2026 23:25:26 +0100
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
Subject: Re: [PATCH v2 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Kiryl Shutsemau <kas@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-4-azpijr@gmail.com> <aw3Cg8PSkVACPejT@gremlin>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <aw3Cg8PSkVACPejT@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 7:52 PM, Lorenzo Stoakes (ARM) wrote:
>> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
>> as we already do when pte_offset_map_lock() fails. The retried fault
>> preallocates the page table before locking the folio.
> 
> Is that safe from this race, or does it just mean you could go on a
> VM_FAULT_NOPAGE loop again? Maybe worth mentioning?

yes, the retry preallocates, so it only loops if the table gets
retracted again every time... I'll mention it in v3.

> It feels like the pre-faulting mechanism is now a sort of best-effort thing
> since it can't now correctly detect if it's necessary or not. Maybe worth a
> comment at the point of pre-allocation saying that?

sure, will add one in v3.

-- 
cheers,
jose a. p-a
