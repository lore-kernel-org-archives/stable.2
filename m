Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531742;
	b=mMl3yi9846iH1y13FvjniOAlgq5v2ilWJDmBXlXB5RuhYpjPRbIy5tXIsTs6cbOzd6aN
	 4D9sjkadHYZ5WDD+UuPnfdhkQRiqGVV0dhakUcU/TYIPuIy3Twd00W7zRYY8dGj493z/D
	 EDSzrd29db8v5YG/VlbhbeYX8EjTbIFHcDYXBRKlUMrRkURmDJ5cyoF31J5GdtnEX/Cmv
	 kIPGKzYPGex9iM7PEPZxhI89qEHK1iKp6rGVvhrMav3F52NuXNKV+cI9mxySVYQulUP2s
	 LNQhdDIomMaScOKmtf4S2ISAvFuYaeU9AV13YQCAEON3Kck8zCoAfOv6YB8uxr1Vcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
	b=fvDdudQalIOvFtwWVeiIMsk94npIsPMKrXlbfFqdUUFbUUCwaCmcikOSf6AVgr6pVI5v
	 Hk3SEV/aEYPu1QjnQNS1MIXkMbvON+s8qPBhkcDKp76BcXpchs9Hy62i84w08QTOwQ+vU
	 mMjBfugO5v+jaLP18Lo9D3deqevg1QOfeYpIYLmS0Z/tQBJX52l/tVzTmmNAQrPTVwbGd
	 9ps6ckjwpNzzNfJTd9Rmi9BNvSSLbMl5IxYds5xfI+I+frhmLsop9Ij17Yj2eUM64Hsem
	 WBFKsSl0WBNlaLmTtXCjEgQwJUmLb4D9GK9D3nv9FmYSildQ1kYGvScoEV2LFjke4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DGh2X3O3;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BDB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DGh2X3O3
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a7badcc59so107741985a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797531741; x=1798136541; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
        b=DGh2X3O3uzKyDl0Y++o1SmzrgBX36oobG38H3GfV26x+6SzFvgMCWqCicB7XEGRfiD
         s71SIVlUiIt3gNJEqhUvw8BGFC0AomC0JNhzvGyh3zCBg4d2kVrbenircnvPb4jXt+Zv
         eTmPH24qLscqzraucMUKu8biNW+URnvTaCVT8DjTNBVr0dh9TnNYgytXC2tPdidBamMA
         04HcxrkMljoJw8dtHblCyGBAtPobmk9VSzTnkWRItCzNrFfiSIR5vJie+zAuljXDiAba
         CENYL/z7/r0glvdsA77Cxf5NFh/BTwZtsdSQKYML1h3vJ/6dJ3ECiif0jJjBIQ95Qum4
         9Xiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531741; x=1798136541;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoHMYUqWr6wE0s8kmxViiIJ5g4Lze2Bch4E9Z7fbBnM=;
        b=egNPTcNRaLY1ofIK87GVvC/NhSdPPcjS1qW1FsQhJd8QVXWPtMrTIzdiQFUkbjSQlp
         EQOcFbojAFjOeDjt8DtrL3d8D6/0/IhzLnNxbC8JEazBTwEbp6JvYvxMXwDEZK33vMxh
         UzXwdbRcW4Vc+gbad3Q/NLaEJnMQF1rjy+T9rlJkU/uIqqvD+y5YubzOtTUgfLnOuc55
         78wHiTSov4a/s+h8T9xe7Z2lvDYRtpn9JBkuJtLVTDjUik4WtY8LaFFsjRgIPC7imBNw
         NskSGRa4jUKUTUiJxk/gesJUy7kVwrviVjUw74g90b+tAsZCJfFLBBhJrdfljWDD6Luy
         xfTw==
X-Forwarded-Encrypted: i=1; AL+hErHrlQGvY/24B1c8iAlrE/H2OPVzHlqH9KZ53wW+OFNJXtyQzEPvik2LBupKeSDGaW+DDxm0ZY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2KTstGr7jCyWT7UDZQPSGOLHnubfr6xWW0t2indci6HeIXe8Q
	JdaZUOmwEgsF0TeJc99fiwBbOjTOTX+ie7kA8yVwQ9bctfmhFHZt9UJW0GZzQD6zJmw=
X-Gm-Gg: AZFdTZdT+yUxUNdwVS3++FE9M7AcWojG2YE+iNuSKj+EIN7lfU4cRc+NZ/Si42y5q5Q
	S81i8N934YVnl6jGo73DJ294p1Jq7BJIbI/gBPxzxu8QkNUNuWoTSsCaNEC2cXNXJVe3c8+oWGB
	Ll1x0bHewmApE3H/h3y9YFb1igZAfluEg24/HyQoUEbOXvkJSh3J9wKXFn2y/PFUNmglUW7uaoN
	CJ3r8eamWa02onGe+lCWDUq+E/UTG6eWglpul4HtmxdowrUoPaLBUKwZxzwEsbArAqan/mFfXno
	iKYpnMLZ8iFp6Ce1etDjZjagaSHvocoFWhhSBAcQ+kp0XZ7Z/hxNHHmeRJt3eV92xRp2tupId+i
	6YubYWYVq96KHYzc/k2tWBNimxRMKgIHbsUkdcbInGJXY3eD8hJyy60cJboSyAJFQbsIP1/QT6I
	B4S8FZIEAEYjLAj4HdAA8Kwysm0UhmudwYLeht4h3EGku+ckeCa3RXwOvYFFip7K8f/wvM6Nrm5
	7GfhOIaoRo/mc8uVFeu4grmvM2byiQPjD/qxTt4c1cVlJja72YcdJOP4VSlXUi1CQ9/LuOd4DPo
	td6//tR7quakZBxRBd7r9ahJeMS9gsPIDXEzmlKZUh2kv8KbW4EhbB3TpWnQ+SXe1ZVkQ1kNKVL
	K9Y4NLtAYL1b3XqB9vRkiYhFaZWa3cE47QZnlmi08E3VFACK1
X-Received: by 2002:a05:620a:a181:20b0:94a:7c60:961a with SMTP id af79cd13be357-94f11d04eb0mr338291085a.17.1797531740685;
        Thu, 17 Dec 2026 10:22:20 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm314349585a.6.2026.12.17.10.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:22:20 -0800 (PST)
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
Date: Thu, 17 Dec 2026 13:22:19 -0500
Message-Id: <179753173962.2329398.5797303452277620708.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> Reset the page offsets when clearing the anon rmap.
> 
> Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/mmap.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a5..0471c8d41b71 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
>  			 * don't copy pages for the current vma.
>  			 */
>  			tmp->anon_vma = NULL;
> +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);

tl;dr: sashiko just wants this instead

                        vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
                        if (vma_is_anonymous(tmp) && !tmp->vm_file)
			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);

if that looks reasonable, feel free to add

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
