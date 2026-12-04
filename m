Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347890;
	b=sl2u2qLD6QcAmc61LDMGUZ46qLWO6by/3p9eKHyh3qAGN0jwnEOUeEJA0QvBxeXO1baf
	 /Zls19bg3IbNp3oAWs2pBVAwgVAeJJNnVKLgatDX7Q9xofiv783n1so6u9NyZRGpm75BQ
	 KR9ml7c6IXiqz///LsJ4Au9djj9hyWwI4J/GW2xhtwL8AxX76Nf17JWuBOzYG4u3txTin
	 ETJ6sUH66vCg9+17Zi0eCx75bdJb5+vej1CAOvxvBLBYAQRChNlIPMfIIXljB1A5fxO8x
	 8usd2XRlIF5kr3ehAk/JxpPQMYpPNOI5aKeHWoH2s1PZoaLr+3TFP3ofwDImYQTQY4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
	b=3qWX1tXVw3VIKS/ZDXhrHWVVyvXiIGAcf+nF7+P17Q3yHNeK3ZtM70vEhjnboqR2IxMh
	 CC8YBVfWD9DazzE9dByDOzcAKvDOfNMVh7jnkadCiApgQJk2wMplrHFS86dtYszjBR2sV
	 Ibe3RzteV0/JYA7Lf/RX0v73JML7Dv+f7yhRs0iwSwzjdEcLAW7+6R1uKIO0F8D2X2ZWn
	 bgkeGFrGvWjxaAHWk+wHwANF2W8v/Q7UIooQ4tFzzN4d0G9iIb4SEbKCgERvDOtnG3d5q
	 9/omFPUTISxEEuwhONwO29UCYbcxo4u5+5dDYyUjGPfkOOSCHFkfIttAmlXb6uHxJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsPZPc+E;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3804606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3804606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsPZPc+E
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso643649eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 17:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347889; x=1796952689; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=MsPZPc+EdhcDizHHefuyKEpVy5Z4rID7sM/MhUax84mf4tXfVk51kgYLMLPf+GtKBl
         kIP5n4UaTn2XRuUbBnwhcQZOg8GQ07X17xZZV+mXCwLQ2jNu5OfOYOPdnQLk6uNYAkKY
         H6RbJceQGM2see15Jv8Uh0NmETVT6S7IoVfEzYAmDwv7m1ocEZkVUCWqbsn/K0Q5aP/7
         pDWkmk1Mv0/oU30uBCvMQjCRl+WICBBklYPt20Jnhi7ryzLKTQhbfjHsVkWqWQesdrWW
         Fca/ooZ3KjWFhQy/kGHIaMNeviVNQiy7HMLEJWyCc0V0COWpzl0SuaVY/R6OUE9W7JhI
         WlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347889; x=1796952689;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=FAceFZSIpzEVxiL5YTnhIY2TAkwRX/esWPw9tcvjCyNJ3LGaqqTuZP7CdmFhtn8qHq
         wsmYOCs645Lf0JIZqt4nERIMH8Bn/qzxdRhAE1H956yrD/s5d2XL5GBveY1ndLXVMC0i
         U0rogj4ZEi/FA5rlI8r7bUUX+n+9GP+iVeW13QEMavUCLFffsmsFb+Ru5+5q/C2Jp5t6
         Fk6xfRzf6WmxN+Dh2hBxbCtTAHeboKqYTQGyueQa7kiHKKrDvwXCBDpCoaY3wdtoMuSK
         1EqX5DzHVKuGXOG3JndSCVmLR21NGiX6IjKBpap8iCoLzz47RI3Aos3kll+MkMxMK7WE
         0Nzw==
X-Forwarded-Encrypted: i=1; AL+hErH/ItLvgOcwaJ1kKHR7rLsFQO7n6WZh9FxFMtwqz5mSBkrG2cXmokte0MJrg/B/Q1iY5W1q/Fw=@vger.kernel.org
X-Gm-Message-State: APuU4Z98cID7eYkgjnyMHFoLHDJwODoo2ZOItthJPv3kDg8r122Z8ihB
	T0PBqojADjz9kxLGD+huO+oZDIVooxfWkTlQSRqDruXA6RqnaMCdxwzVmKtFKbwuOnnhpnotIHh
	MfA==
X-Received: from dldz1-n1.prod.google.com ([2002:a05:701b:4181:10b0:19b:2ad6:6374])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:171c:b0:144:fdf0:9d91
 with SMTP id a92af1059eb24-1b5d712e2fbmr436764c88.24.1796347888617; Thu, 03
 Dec 2026 17:31:28 -0800 (PST)
Date: Fri,  4 Dec 2026 01:31:26 +0000
In-Reply-To: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204013127.888382-1-elkin@google.com>
Subject: Re: [PATCH] mm/migrate_device: use locked folio in migrate_device_{range,pfns}()
From: Elkin Cruz <elkin@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, stable@vger.kernel.org, Hui Su <sh_def@163.com>, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, David Hildenbrand (Arm) wrote:
> My memory came back, I asked for this exact change and we ended up with:
>
> https://lore.kernel.org/linux-mm/20260924041210.13d04b8be24495fc593665283d2e4453d449502f@163.com/
>
> Can you review that one? it does more refactoring, but I think it covers this
> change as well.

Hi David,

Yes, Hui Su's v4 looks cleaner to me and covers my change, so if you want
it to land, Hui's is nicer :). The only problem is that the patch is now a
bit outdated, it needs to be rebased.

Thanks,
Elkin

PS: I have to get better at keeping up with the email. Sorry for keeping
this in my inbox for two weeks :(
