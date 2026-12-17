Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502003;
	b=ZhP+v6Z+4eNATluig5njIWt4olusuBzfm919c8ikLCWp4pIidVO2GflsM139DjvSCxNn
	 Q0QfVTeV1mZjT5tsdlLDV7ORgz1EufYv1K6I+dK0nH9pkGbh4N4onlauVxKq8brW9gqsV
	 T2ZW1YUsh8QCuO6gNdrV+UeHWlOq+LS9KXMT0bI/VCfvNADUekCh5fDiIYJ+4PNRw2aIj
	 j76shr3peA2WfjbTTEbzvWBMe/w/VwA/FgpmyhGmVW8IpSOEZwuF8yD04DHSENpmbGNXr
	 s54GWxwM1Y34oRCRsqoBOD5ZfQeawutCQ72zbjDw6i6HgAdfTxHXqA2M8ixkkRVkqOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
	b=XlKzNz6A5f18F586iIH1WsOKjvht32CVAR5404vrZ7tjnR0AX5/G7K5V4oNkQdWJxVXX
	 hv42I2D3hqFjnCCOwuhWIficlELoJxQ4CwC6Z2TFsxpbQROF/atbMpQYMnfC1acWdkDni
	 7Drv8A2pPNlLvbEKz0/lfvWrBOV1Q6XsBUiMVWyrhfF3bmDAM7Mm3i/ZpyLW5U26N+i3s
	 oChduBi7QLIjM3ItCQ983lRiMBg+ypiCdH1ANPe48XIiXqJroBeo17PiiY26U7zQxUBJI
	 M3rgPRdEZ5OECnDeDhJpYi6vYD3n04qgtinRwCXCTgr6/U9N7gmjb/LeZFJISAeUPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHJdpp4j;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA1606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHJdpp4j
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4580635e9.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502002; x=1798106802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
        b=cHJdpp4jRGExQRvrpvHBT+vwHuTm9yGTK0W77C8Tsb2qbrjknXyoCPnBsf7LHqqQBT
         ToidCGFAudRvRNMhmL+bTo8y51FTBVTSk/hA7V8Buey6DX7+uZXUQN/e9rPncaHxNAnp
         gcdmw19OQ8aJFqO16Wx1xO7z+UUE03xIb13CbJbOEPvC9F3AEIt40mCQgTWs7BEUrIrw
         bHkATL0zYD97BGmnFAt3N6rSAVBI4KHtxhw+D7ISfLWmweW7Y7BY7M4I1abmuPsAYg6r
         p7l5oYAd5a2zHJreTdHYLlEhSzPY3224NfMvGwYuoiif1N4760MQbhDp6OWlSB2fATPu
         /FDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502002; x=1798106802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
        b=lEISBefmeq9z3IcopdxIj8zawvfjL/90SBg3FXImIl/+UNbRtz+sosSGaBXyYkE2LT
         RyH/oyKRyQO13vVHckkCIxoixXVyRN1prD5ALw0revHzg7e78299EQH+XyN49MYTZiCH
         zwMEh7uWoSmroqNhNLALoUA4Ovsvg6A6uBmVSgpg6U5k9Crjwt7TFr8TONIZzYcmklte
         jFu1UCf0aCLZtxjKR/nYuLYk8ngMeSBkOPXVhJIeL235OoxGkM2XE5AGv+lw0qQoOa2d
         ZiWqIODSrOvkIdi3GU1BPVNGM2k/4jFi9+cpizs1+yj2JpnAH8pupjkTtoeD6RdIzN4T
         nHpw==
X-Forwarded-Encrypted: i=1; AL+hErFNV/SEk7ELR1jRXvpRDPrAcYnOS96xveDBJlV4Q5f+ANi7UJ+gpc1Ou+Q8o4G+ii0AG6v4TmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2jGo6kKGCHWVQqnFSApn56Q9U1vIuWOE9hfsNgjGwIQ2t23rs
	zO1CwILJEqpl7VHjcR5IgiOjq9qfUn7P06gWiFQqVhMGjO0NOaPHU8gm
X-Gm-Gg: AZFdTZc9871XOjCkgK9A7qC75kBmFRiEJDMwze2t+S0iRUXxiv/rtZST1UlGHXo31VP
	slL4OwhBO1h6xpAy9HjOBt53AIukS9/uvVaPNGOUDxJTSWngZtsrJ7tsVYWKB8IdvpIezfJJaP/
	F17QTcVhmzr22tF59dQmwZicV0CBKOwNgYuxDgkTXgCfPWd62mEh+MEs8PE7xsDJ08FokHJSTq9
	075UYbpNyZDg57USysqhLSiIWaS7gqBbKLHAYCFMlT5IcVpNBnqov21c4RKbcjeXBCOZPg/IPZQ
	VaznuzFg/UVltlca9KEYjzoL9c9SkzudlWkM26joLN3f3p9aGfTcC4f3N4tthw+SUsBb2hKImT1
	NbRKLjD7sSDElCNw2aiHsUYsYFei2ncD3kUOnUcKG8pbWom/nqc2e/scD3EAwNAtXTY4C2KFFyI
	MYtQLmF0Pp6B/MUhKlqCTOKjMi7I6XA22qnsfAjerBM3J7RyqCnCv//3Ac3vBreIQ6AC8W9ZuD1
	BP2nKTZzsngh+AJXxQYZpZlZNQtF4mR4WtXNc2xudZAC9H6qHwAUXkCwgslo56wh/NltBFcKM7a
	RgO0edXxi2RLrmmpG0/yer8W3tJ2aqO6kGM3SPDsVQsapSM2x4p6vmgzcMJw/IjIJ5wMezmqKrj
	9YQ==
X-Received: by 2002:a05:600c:4f89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bd9e0dc31bmr24484615e9.24.1797502001852;
        Thu, 17 Dec 2026 02:06:41 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm3730646f8f.5.2026.12.17.02.06.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:41 -0800 (PST)
Message-ID: <c61769d9-72ff-4726-8b90-f25e0815328c@gmail.com>
Date: Thu, 17 Dec 2026 11:06:40 +0100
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
Subject: Re: [PATCH] mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork
To: Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, muchun.song@linux.dev, osalvador@suse.de,
 david@kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261214124938.10926-1-wujianyue000@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214124938.10926-1-wujianyue000@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 1:49 PM, Jianyue Wu wrote:
> When a reservation owner fails to allocate a HugeTLB CoW folio, it
> unmaps that folio from other private VMAs and sets HPAGE_RESV_UNMAPPED
> on them so later faults fail with SIGBUS.
> 
> A concurrent fork() in a non-owner process can cause silent data loss
> in userspace: the child VMA is left without HPAGE_RESV_UNMAPPED, so
> instead of receiving SIGBUS on a page unmapped after an earlier write,
> the child silently faults in a zeroed or page-cache folio and continues
> running with lost data.
> 
> Fork copies HPAGE_RESV_UNMAPPED when it duplicates the VMA, before it
> links the child VMA into the file rmap tree and copies the PTEs. If the
> owner unmaps the folio in that interval, it cannot mark the child VMA
> while it is absent from the rmap tree or its PTE is still empty. Fork
> then skips the cleared source PTE and leaves the child VMA without the
> flag.
> 
> Propagate HPAGE_RESV_UNMAPPED under the file rmap write lock after
> copying the page tables and releasing the PTE locks. Because
> unmap_ref_private() takes the same lock, an unmap either sets the
> source flag before the check or observes the child mapping afterward.
> 
> Tests with widened race windows reproduced the bug in both fork
> windows: without the patch the child read zeroed data instead of
> receiving SIGBUS, and with the patch the fault delivered SIGBUS.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-8d49b487-32a2-4224-a715-3a64aecb3fdb
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

makes sense to me. with sashiko's issue fixed:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
