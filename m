Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532326;
	b=o93xnZRCFmRsQZsvzOa4oVBr7hlOayQxEVwAg7YV9PsJ5oU6FxRdkZ6ycU9hPAfkCMwz
	 qVMYdPPLCMTRnB47Xr3blgyE9VcPFGrqsxYmUkdFT52eHKDzoeVXoPoIcOvN9tL78lv64
	 8u9XBQ2vVUloxenNmKcOGwzENzZJL7HaDsSEXwqKp09RtFL9wfsL9m3Prm1G6ezReRe4P
	 Rg7E1c7BlwdM5/3yx7YKG0ge5k3Za6mHCCz6su49n3CY2h87U9yg4qQcpbGOsu8QWftzT
	 tcNfizqGdqY5iLr3lpPlgCE1suQToriqCUHlaumrV5iPf4DTEiY9q6vC/TKGavy+q4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
	b=HBZBXXAhjUaNSmETh8zP2ZaHFJjsysohRoUh34+mcBeU0WbpUKSSGv9YfH4sXoOr4pT8
	 BUAIGKagPmE4VojQMJSdkTkEHa2ZstsZG0k5wXg5YXVKtGzEu7jWKeveIgvy/DzFYYEbE
	 1P4ZFNOoqrRLfyNGkoue691Q00PDQqAu+BsgjzVTc3CdQ3rl5jN6wZEfnK2FBALQVzaUr
	 QsZxD/A+XbgP16k48qgOGVOTfpRns4iKw7+bTPjkvK/umOnG0KzFrlPZgog5LaPe6E+ep
	 D7HokxzVX1ZjoDSu9GQtTCsscDti6ix5Ato7chHqhrYejGJlj9iPe41+q68Jw2KysLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qwBewpnh;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADAB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qwBewpnh
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so340739137.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797532325; x=1798137125; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
        b=qwBewpnhqstPPQW+tSrv1HUNbqVV0mtpsHvWMuo8qmE8zn23aPbTtPj5M8AKJodgUb
         hnDQM8F5w8nyg9wx/RumKXgAok92hdstahLLsAnuo/D6oC+SxBkXz3zRrMwexPtbmhjS
         rf8wS6UBcNHHTbLa69IbMme290F2Sxs6/L5Z9PEzGnL/AKz42S8lTdbut1m5ssk84AGj
         8d5i0arzi5itNLZg91E8j1goSAjzen67l1BdzL42A8JAOH3mNJFyccRZGMXfPykXT7iY
         GSw7yE2fdRU1sd4GYvEZI3ZHUlbiytV/wUj68cN8zAh8yfbv62x/q0V4EAKX6hxbZl29
         3B5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532325; x=1798137125;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
        b=FD46/nXCNwGkFfQ5W7APA5jseaxNFbhNBKlM5lvExhWvtAh1bB6nl39Ygj4KvA2nW8
         kwTpRJRkpxyYTyC56dc7ScFdYXgmyzQ+98PeJ66XF5z5Z6wS8xj/bcOHagHHzNJhRXBr
         eiKG6/Nx9iRyWjFNU65S4zOA7eWzg+yn3bclIroul1tYqXpnSnppFrYXYFIVD7G+MEpx
         Evvr85dvBKcnG0vJh8l+EEzr8N/fkG8Qy3aZeXwxY1ZHmsXNeJknrpzTU3Tps5QWYfIa
         LTrNVWc5u5LzUZGaelfO7GaQ6DVNyIzCU5iQm4rNQEUSJ80OZyDZCcprIF8omItiuhp/
         8K0g==
X-Forwarded-Encrypted: i=1; AL+hErHetiQsGD/Is9cMKY1mj+3Kv947z0MOxzXoGJbspZHC8/oY5rYfpNWzRCgb1NH7eSn5ZALwilk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmenPQJcoEpx7CNBH2UGH/ZE3L0FQ2l6rGPPsWjtWLyEqzeO/v
	ENFAftbH8Lpe5DYrcN8wSF+0VLWr1ZXx1RRIlaa/f6wKLMgwHMxIsRBXf/WVQcZEN0s=
X-Gm-Gg: AZFdTZeiZYxEXRE6ZHEylYsUjEiE5KZAUgaxxHmYWVGsGPjjMLxcn5g0GYlCMrdqIC8
	AgYzBBUiArenZzWRJkX9w7ickv0KCb6rMBAksF32rPsIYrrF1B/oiEhYza2TRIoz0yVf6V07ILh
	JHCzh4Kav75G9fHK6IL9sz05IoYAFMTCBrGoHV/5dFmnf7Lxi4BPz3YQ6566R+hVxGhm0X1/Yq+
	O0Ephyma11Cf5bDIR6mWgNffBzVMSfuIDeLGSDayVForJjIN8HKIsGl5BF0Y2SGPLqBrA4l94ng
	m9xzGwutvBpxwJstrEgIJkZpu9Iom7oQY+8ilr1OvkThkzp7fUQ8FUzi4FrZ3VzwHD7pwFp6eMc
	DdK7xHwX4d03NS96FuwKh+ZYlLl/r09eGn99+N1ciZ3j8SvYEmYcSBN37nmvlzxqpLpBzJQ/cUd
	gEIBeITPN3K9wvmUWBlktFi+COt+xkzZGSZ3Ucrv+P6vob0UMxFuVybOul680mwFGFxEQbBcuXY
	hUcxuhlPYLVmrMELlZra6ofD1YZhYExbl6H5uO6YHAJzbVFBVDsSFP+ErDnnmG9VwPl6hqRwPSC
	2/mLGy721iZrBovI1jRnFZ4QsFGy2xvmaUCCy4vZbfsUWE8NZsEdEHM83ZtXu6B0mkH9ohS682T
	0CfjaSLhtRANL6U4q6hje+bNXIzo=
X-Received: by 2002:a05:6102:3f11:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7dd6c1e946emr1639293137.23.1797532324817;
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm475807185a.8.2026.12.17.10.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
 Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <179753173962.2329398.5797303452277620708.b4-reply@b4>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <179753173962.2329398.5797303452277620708.b4-reply@b4>
Date: Thu, 17 Dec 2026 13:32:03 -0500
Message-Id: <179753232350.2329398.943467758724804856.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 13:22 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > child, leaving it unfaulted, but retains the parent's page offsets.
> > 
> > If the parent VMA was faulted in and then mremap()'d, this violates the
> > invariant that an unfaulted anonymous VMA has page offset equal to
> > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > should the child VMA subsequently be split.
> > 
> > Reset the page offsets when clearing the anon rmap.
> > 
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/mmap.c | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a5..0471c8d41b71 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> 
> tl;dr: sashiko just wants this instead
> 
>                         vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
>                         if (vma_is_anonymous(tmp) && !tmp->vm_file)
> 			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> 
> if that looks reasonable, feel free to add
> 
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

(to be clear: i've already tested the above change, reproduced the vDSO
issue, and it solves the SIGBUS)

-- 
Gregory Price (Meta) <gourry@gourry.net>
