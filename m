Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808902;
	b=d476Ijmq0dwf1Kk/0vjUn8wZZH3/Zew/U2Yuigco3KYC1Yf8fAyInk5PCEq0dTAe0KTQ
	 TGKP0jGrL9Lps8mskEmWZn+XKS14s7IZUOr31T2sphPf8RuuwNtIgqh8kqA7rGnH/+Yn5
	 vyqL+Sh5eOtsvhvnnatIJqrBO+sjbC+VsmEMHyj40R5pydyRSjTlUUGZtzfZEf7HNzMWY
	 CpdBMBHHhuEw3VArmgY3441c6VXqTpwf51odMwrLSP8KRXPxdZh4Uxg+6JkjEVs7dhbAm
	 3MA9lMjnUWip+PCBxubBmWsxIvSvDs5dhiKt0VhIhjdPJBAdw0dJXnQmDdo9GTZK4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808902;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=llRnJZSKinaMLOoaV12cVzRjTitW3gjJED5u07/WRSw=;
	b=h5mjCkCLGV1pKn8V8HkowwJnw9cAVrBy4qArQOAV20KhAxR0Rvo0E88yR3pvPESwqfiS
	 QbN06LOGpxsKDkX6D8edQHosLSAv2rBH6ikp7DD60OeiG3WnYaAK7luzWU9G6WYP1Bv4E
	 Waf9QA33Xcngkhuw72GtbMDv8d55FFKablzKNbRk9JznQD1YETJ6SarpNxebvNRGxFc7e
	 lJDH1DdIdBiWqB8Rk2PvG4C+GhOGMNgHWr+TqW/rH7j16v15aiX9BNrzZVL7AYKa7kNBd
	 7SrZbtykzxJDpDMy0B8MS5uaXln+fZis5+/YxgIaM7IH5RUm//vG5IDuRV+QYKDKl0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="EhMN2Gm/";
	arc=none smtp.remote-ip=91.218.175.203
Received: from mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F46606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F46606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EhMN2Gm/
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NorZTWe/a+D0sywlQVIg/Lo6sDgAHVcVzc/u/UGEeWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808899; v=1; x=1797413699;
 b=EhMN2Gm/Ey7ng1Y6nFnG7THQjchsH5PIY9bxOob+5dFJFXOJrKBbTeOoUoh7vlx/wjuoKNfo
 Rs8F9hRrn4N2LCFxXAL8xh0l4X7Z5FN/mubrSEIWMfBthjwg1u8llGIsnjMJ5ug3iRQsfg2t+hG
 xH3j2MI7HwSDrSXuqgp9o03Y=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a33c9d26806846a;
	Wed, 09 Dec 2026 09:34:59 +0000
X-Mizu-Trace-ID: 5a33c9d26806846a
X-Migadu-Flow: FLOW_OUT
Message-ID: <a387a40c-c453-4ccf-92a3-d00865e5209c@linux.dev>
Date: Wed, 9 Dec 2026 17:34:53 +0800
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
Subject: Re: [PATCH v2 2/3] alloc_tag: do not leak module tag areas when
 removing them fails
To: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org,
 hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com,
 linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-3-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261209020219.509452-3-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/9 10:02, Suren Baghdasaryan wrote:
> release_module_tags() removes the area of a module, and the padding in
> front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
> merge the range with its neighbours and rebalance the tree, which needs
> new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
> If the allocation fails, the area stays in the tree and still points to
> the module that is going away. The maple state is left in the error state,
> so mas_prev_range() returns NULL and the padding is not removed either.
> If the allocation fails when the padding is removed, the padding is
> leaked.
> 
> Use mas_erase() to remove the entries. It retries the allocation with the
> tree lock dropped and cannot fail. Dropping the lock is fine because all
> the changes to mod_area_mt are serialized by codetag_lock. Marking the
> area with unloaded_mod replaces the entry in place using mas_store()
> which does not allocate and therefore can't fail.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
>  mm/alloc_tag.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index b4e55bbf57f6..7c12053445fe 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
>  		used = false;
>  	}
>  release_area:
> -	mas_store(&mas, used ? &unloaded_mod : NULL);
> +	/*
> +	 * Replacing the entry in place does not need new maple tree nodes and
> +	 * cannot fail. Removing it might, and mas_store() allocates them with
> +	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
> +	 * stale module pointer in it. Use mas_erase(), which does not fail.
> +	 */
> +	if (used)
> +		mas_store(&mas, &unloaded_mod);
> +	else
> +		mas_erase(&mas);
> +
>  	val = mas_prev_range(&mas, 0);
>  	if (val == &prepend_mod)
> -		mas_store(&mas, NULL);
> +		mas_erase(&mas);
>  out:
>  	mas_unlock(&mas);
>  }
