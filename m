Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878216;
	b=z/0ht3UBM1Y/xXKwCpo0x+h399Vv0pILOK6WIZkMbnqUWWdvLR1P6r97zsPBEqUjMABV
	 OJvSe8Pwep8id6IkiN/QWgGQd3i9Qypf/GQ+NwsYtkUHRqOeaohMIO2/smyj/Tc1DBV/A
	 UeO5aq4ZB1eA8mvl17H0RP7ihrLzR52UBqK4629C2MIAuYZddRKjATSYY3cXnNaJ6oDy3
	 vvk9EuJyfwcvPcZ7zgZ39DMEGlMc7fnq7LyBzIDfAvyiYVMygMxJWil0vbkILrNT/WJEE
	 qJA0hxJnsd8xMzfOnDj9NA2sbsJSrnIjLryO866RBofn6e8p5kSlKsJjzlIUDEla1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=dchFQVCn1vF5UWPY59QXu5J1z5AH3cn8DJzIc+i7KoLj5bA+NSHyCRnI+OizG/fx1sB/
	 U4i/ynlBW6K5YLH2Ux6rA1sAWdGLQibsDy0w2ivimVyTt3HfWKF/GvEk7372Ym5SrNgQO
	 wRe0799kbhMc4yvhvxHQk2F/i+rGkcLRVtRT4mtraXsb+DuMq/yAEgYjgIH64FhIhFvB2
	 57aRF2Zdb/KFxzbw1YYtHEGHiFX6Htj9eSrAWVKVi8D6+dAHMdU4IflpHPjr1vpRn+B2M
	 LZ5HHnfaSOrn3ba6CAuAZ7WTRHIoH8S5fQ72fuJ0WcjouAl+HbgJLCTlaxzqT5904xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tAccKKQ6;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32100606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32100606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tAccKKQ6
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso16254987b3.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878215; x=1797483015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=tAccKKQ6VfjcsIXpTiflJF9QW1+Ps4vApoFAzWVNmTdz1oJHqKL0kkgcDIrgwjIb0N
         45msLgi0g3ppwkK9eW1EJHieep0hzMMrcDKYkZgUIWMEiPFMg3/iDHTWvUPThzhXFJhm
         YVwfZsEWMLfFCxf4IXO0s2lsvkICK4mkmimNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878215; x=1797483015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=G1NLuQsoBS5UNAz2dFXhBCM5xEA0k1hUAyxtiWJUMhkVQ4QdGCX++8OiQpVgYQT/5K
         zafpA9Pkyuf4q/hMj/j606a8ZGdru7sfhPOGlQv4YYUhTuO13uYAZLoJIwuezNbiSk38
         +N/NxyvKir0hBDXzh8qTGKRjE1m68GvjpfU6VM3HDO4YWAzoFZEHbSYw28fNSs5YzBQG
         MS5KQv09rrn2APBrHNBYw4qXKvAodbUjhDmBRyYlqFvCy0XwbraHGIFOPKkqdXtF0P+3
         KjObA7X1aITZHZlr7h54HFQx2PoS4hMMxmrLNUz6Hp2Wmaxm1NEdQHC1/+Yu8dONK68y
         MPkg==
X-Forwarded-Encrypted: i=1; AL+hErEvC9l7t+VwDL+LiLh3OknRRaC9TakP0C+TQQ/LloPpGw6GPkN9djm24vOKWK8a2darSI5cVHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y5aDce0mxkIHjVYjrqqUOX+mXKMgNGnRED+I/OwguQxULPYKb
	muBaeA/Msfy5n7xzY2d/knyDuxgfCYkmhmF62aNeVl0GkEToodeEh6s1KBqq1ISc9KA=
X-Gm-Gg: AZFdTZfnsvrS05mzN3hZSqVVbbgZdzjNOj7tsXMPKLxDalxAifFbcYnVtyJjqKm8XhM
	6sbK1Cx8PnlncZPc3zOw4y5Srec48fSoWotzKagT90xjGDyop/PeFBmFALGcfzpCOVOCt6HEuFk
	HJQ4Vr/dAUOUyAKjL7pIZT1cGF1Qy66hknvEzcfCBMUm8x99DPFYIzZIy8Dp5+2ZZdyIlW9b47V
	vbjiw+uyYArMGy2C88hkUbi5y+c6KgxHLpJynYOpbcODtimqyVoIgxLM2kpxVT31AxlQqTR3NE2
	7+8zvV6kVxttTD5nCqIm571XFgx4bI6SqRzbUq//7Enl/ll8i7QN9Y2UlJBafLxuQgPHa8cbz2q
	qhV2DCbYdsR31Z0CF/8qs+/mjMvFthRYL/D05u8qRy29+Xq7XUFbHAb0tn6WM2u7IzPuBB0LNPZ
	4e/Wx8IrPO5GKaKt5gDBwY2Auyra1sInGlnqIbt4OOpi5tWIImf3gBWBlHkGRiADpg/lsh1uhgx
	uC1LluZoJy7twW1tytnPmqQNLIK4fMHGfPjUySHpFTIgRWgdqVz40ZZ/PG5UrIfB8Fw8drjDHaK
	ChXnfJhzH5Yp6ARZCizJ9Q3E265suBs840SGOWDW7rR69jHfTAOosKWt3bwtd+55a/7wf5KSuzk
	1f/J8YiR0sUJlESvOpYK1rBUR+wHmuTwd6NZpF0PkCiQNJhuShqMbx5V0NWLp9qJ1mCiuyMF26H
	KqrHOcAb9Ej+9XrWnQ78AF6EcMKL/KGG74/ffezU7TH+3u8WBah8YmvtngALPFc+8GKvGVfhFfU
	f7c2CsyIjPgTGXlgNs=
X-Received: by 2002:a05:690c:c61a:b0:8b5:4cff:d81d with SMTP id 00721157ae682-8b735b5589emr14228807b3.52.1796878215221;
        Wed, 09 Dec 2026 20:50:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm20051047b3.19.2026.12.09.20.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:13 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:10 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 4/8] sched/numa: record VMA scan completion when the
 budget ends with the VMA
In-Reply-To: <20261210022805.3519876-5-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-5-gourry@gourry.net>
Message-ID: <axovgiJNOOrftQxA@chrisdown.name>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
