Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077281;
	b=uJN9fcgvjIcSet061OcI8kXPvJ7dqbHu81Qn1OcFAkUHblqfifgTl59Xm163S7CrXopm
	 IKOdUwmGYMqRlEnF8O5wVNjfBuPxusq+Z/3ED56RxwIbfeLj1A1/1NTC+rwjs8bvtNceR
	 ghEh59JVEnxrCdHYfydBMCXNmrVJK6yKAbR+CBuDB+yFZHGqfbU3wu+RtSBYELRKQlq/M
	 rclMgbmiA0WgCBzI0aoqV9QlVFvZUFApkxVbd40QvODvWcjODpyr9862TK8qYyf5+ZDXA
	 FZQAXOCywZhuXAsYvtc1P57WwkpHXDTXdqG79CuzwWYEkWBcv/HFxj1VzMCfARHxZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
	b=QV4oy54WhAp5bZI5U9/zHtiG74dPPtJYhPYA/Ipn2LMLv9nVMmeVo5MTLJPZGGZoCDxk
	 wRGtMDdYEZFU3JLsf9DB7KqLWddaiBdpanFDk47mWJMu5orTTBCE3zq2ItN0L4N2ad7yu
	 C7IM17kEYrmWT5f8BD8vXYtq5kdcOb0x9Qy7bAZJYSDt1SKYQ33rojqzVDosdJw9NKTfl
	 5P4Sx9Bb0TKHpL8e7co1TRXgqpymHK1Qd9r7JdEdSdcuUZzHOefGiN9hTNU8U2LXKeNJd
	 zbu8iKt1H+SOXR2i1mJ+wjGdlf6pmptspcGne9GJaukILYfF+rBwJqTIfPas9H7HUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il3Vjrf0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869E5606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il3Vjrf0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb61185057so70248565e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077280; x=1796682080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=Il3Vjrf0q59zlYpBQxihRlMwQwCMo1HaUuA9DgdkSMziD/Yh1OuY4xEo+J4ooro8/G
         8HC95bm+KV+sp52bVQBbvBkw/VoVFA8CcQAQboUF72l6lA7HVrRwyO8wy0HQ+14OkUhv
         ss6Tkq5j+8Fsacmyg9X5q0hQnfx7n0o6uB79jVEtI1qlGykkqge9GZg2Hh6j8R6FsiMx
         cM0vPEc+GK4ByAMJoBg7n8eOMgKg3yz0U/KVlvU3PzHVi40DzoohjmEhsXp4kLb4lnoX
         R2RDaMqF0AZ133nzFDE4dDxgFZqbjbi+/Z55JsumOAE7LsJUOQ5jxkHAmCVVm3TfOVwp
         +32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077280; x=1796682080;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=CLClnPkUoDa/uBCna1vuJ/xYJHyYddRJ84Iqn4n9+xOZvRLwYgxquytzE+8RpNvCIj
         /L1H8UhXMgAHxbOuzEdHNOhiY6ARsJUwQmB+AE9ULSXPrRtC9Vj8WwFtq3PohJAnoXWB
         ZQYAjVpcUQFz5ke1mPdsb7JQfp8e0TBeAFyxhY3xukMjLysu4Y/npFdwptB3LcDBINks
         /U7NukZhIdsGYxlr2R8f4Sr3j24KbMKStb9ih2KQZdgjTc2SBPltKSmXm4SWurMWaO7G
         4YonB9PNPEAatARFaIPhoJZOi/frrfqVtcHj33quAgfUjeF6DSI4NcN/psSCSUh0nVbe
         vgKQ==
X-Forwarded-Encrypted: i=1; AL+hErGzYphP+36cO/DBlTrdff2/f/jz2S8opWgGkW+SNibfoy8ISMEjdBBinv6hQ3B2eddHoTTOhJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WDWnrd/kHso47MWmWgdLxcRWtRCFxD+0PwI3mEmyOcfQA4J+z
	ryRg5tkMIorXnUshcTPcMWYM5HHogkOqogcxAWSi6S/3/EVcPmcquPFY
X-Gm-Gg: AZFdTZfEcOI0BwAgMv/HjBpeE6NRaNSNfIv/JRXYJh6srrMNXSSxsdLvAtbbsDUfcCM
	TCVXeBZORj+CGjtRxh2G1z9NqVXKFYRVJZ8RHWX6+u+qkdINx3WIJdQkgZceSmXft1xghlRq9fx
	ZB6SLow8kN7L/b4HkdqkJrIIaJX9jPauw7XSV8FnxsfTJz8UUFIxaNbOVf6kR6DsBvPbpL0+Ukf
	cG70m+db5EDQ8z9RSwqo7VLdSe47ivMsZKLlJ5ovZLLeZfUVgpH1ahtZtzky9lGrlcd+NodTx6k
	DsSKCiVfMPmGN9I7wTqD80+1K6Ujb03dDih89Zm343n83ICdxt5ex898T1eky4mPqKYXAmGeW7y
	octuwGH+ElWnJ6z83+mf1y9XGFf2Ai888+vBy0xxVcsW8UJe5fsqRDHMr+LYWKW4NAsgfcn9U0y
	eSudoSfnd3DoFBPL/1FMQyadUhAAM9HRlcG7wxBSQjh29uvNKC1ngjb1IW71JyyfGEPBoX0P16k
	3m0+dNjQ8m61gJ10lMKUc3ijH6pmhpMg7p563FrorbUQS3/Gwh8YrZAGJ35XlYOStpzxPNS6Fjq
	DsYM4ZN9Yihxfo75r5bhdk9SSOIVMITo+qoi1Xt3Ih7vhGRzaqWtb1fh
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id 5b1f17b1804b1-4bb8880cf84mr706794265e9.16.1796077279654;
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm491468025e9.3.2026.11.30.14.21.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Message-ID: <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
Date: Mon, 30 Nov 2026 23:21:17 +0100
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
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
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
 <20261127091344.113688-2-azpijr@gmail.com> <aw2-nfMdne49Mf0l@gremlin>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <aw2-nfMdne49Mf0l@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 7:33 PM, Lorenzo Stoakes (ARM) wrote:
> Looks reasonable so with changes requested and to commit msg:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 

thanks for the review! I'll address all of it in v3 :)

[snip]

>> +		/*
>> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> 
> It IS locked? Under all circumstances? Presumably so.

yes, finish_fault() and set_huge_pmd() both hold the folio lock there.

-- 
cheers,
jose a. p-a
