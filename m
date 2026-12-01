Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121529;
	b=h5soMHM5nZp4bye6bLmcVkrViLg46ZbTi8ddOVvhGPk+37bGqJlVNfClTCXTuoc6fKFY
	 hyufWZqttxRVySRyQ6DHDr4ai/ODT+ybIFiIRVc4dkHLuHJdX+iwwvX28NTbJyjEAVpgL
	 MomwLjH/7j2bfZfn4BvtpQuqM3UVz5UfLz7PzpxpBuquB6isPURZwkzy5OwyzSkwy0PWq
	 SSdiCe4ghhYgZb9EvlxzIRONzNqpDiOZolD2WygMfF/3X+Q9PsC/IsTlsmy5APJ+G6dzO
	 cJq91xeG8utUrsTzMTnZ6mZGJd3cZG4CjkTXCvjI9bORK1nuoNwcu/qbo81uOLTGJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
	b=j6QnuC+HQWub+PHyjmFm9x/wxGdarC5mz386K4Klr3D3m0JAvZwFQcn+FOqi9ZrCm22k
	 rGI9iM8i2/TAbXkBzOghOQPj4Wsb2Jk/xpYv0FdViUPj/dNl+w9xbcJ2r6JCRCqEIx9ma
	 +JwHRBSSWg1kgBsxqDbmPIMJzIcnhHxCLenS/zfm/eqNcIvc3YrsIv6l0M2lGZwQvN+1y
	 WEJaXqR8vEP8O8g/abA8yOO1YqI/JUbdBcrpG6J90Ec4RWSfs/AMvi/N//heRBUch9eVS
	 TuhsprTcglro88FjyyO2LVSCKzrtsA1CkYVV0ojUkY3FzmUFU12KzmwKAfujKwUbl3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="SgB/zLHk";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C89606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SgB/zLHk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so70265525e9.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796121527; x=1796726327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=SgB/zLHkCkZaj2ARkLcfryT228xue2mMoyfoomKe4s0stLTMVt/xiKTdcfh1tiaftl
         mrLTrz4nTn77X0QLZ2hGukjINvFDMmAS1FiVF6qbcEiQpvsP7EUoiz2kgQ6QAYGAR+Fj
         ulzMx2yPbF+F2BuPDDUPYRLNB29pItX+APw4cXen9PibFisyq+RsFiuWL1W3cxa8/90E
         5Oywtr4e2MNUdtSgQo6IxMJduzosADKKsv4AIjSdWQg2Qsdn8DxWax/H9T6Aqr6wDWld
         FWW21VJeJ6tB4h0rBKm/Rpq8S8X/DsHsI0wrlusbYIXcmAHvH7phyiJnRLE0KvCBwdX3
         lEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121527; x=1796726327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5E9yACFQVN2ttGakmThqBEqwTi30xpuc9ejMUAYEoJk=;
        b=eNeK9wqo/LDg6Cl1vHZ3X8NdYOjzA1n+0dm3H2hU76WxTgdgbRH1r/8CjxEbrzpGrB
         +L8YE5UE8cUhMQ6H7LzhFFgYw21xSnef6NN+DyrES9Tz8YfVZE2mY+PAnwoDDVKxljJ0
         yzaRYIcWfsGz+94U8RGnLzySKnzx+0GnYFRklQCcGYBtyUybVPcsWoSJrrtCP+pllUCY
         c4hOUTaNN7pm7xKbT0jojw0mt0HQqqTY5SMNL9OVBp+ecdqEnA2Fn1CG+9WLKb2PGoml
         wHX6/RlmHW1Bj1ukVdgbg5v8LCVLvJsUPUj6hi8uJp5bjZHQCmY4Vk6PRqwbqbKuWzcL
         hqig==
X-Forwarded-Encrypted: i=1; AL+hErHnzQDMD36r1wQ9Ch0M/wYhTPg69dPZbK74uOBiFPiCjyPz6pheCkS7KNU6DgrlRo4laY96ds8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IfFomtdKrTgqjM8BkVSPXNTD1p9O+ZqlR+k7SSzb/+iFTJ8wd
	Xq6i2GPSRF1yOQJztRJnrhaGhrhRGyxonwumHLE6im+yt+XbfMyBB0K+IpcBF8VrwrY=
X-Gm-Gg: AZFdTZeukilrF6I0q2bPZZzwaiEpfS0s4Zcl43dZm/eQTasqA7mz3icvfnmveB8xt3S
	COVCB5GjrJySC6e+baxRc0lAdWk6asA54A9h2m2ojK/9JzrhMr71+ZT6jOuOabdw6h516uBkrk0
	OkWBfIwUu9denTebMUgjvQtNbZghM8rQ2HyEr/+ys3H4UTvQ2jEfKb6gsjA17eBKSm46fjbgm8v
	14BPamb4Wd1WjsEoUEWl7EKCNLU5aRMVAqM00kZkWTbgm5Tbn26DMNop/Zw/wWdPW0McMspwBk8
	qQAgR+Fdp1DumiZdluuq86WFEHn8xpHzxjRZHM7xvVzaL5tykvNMFb8cKRJp0Ua2Sn3eJpYjF3+
	i7cgJsp1GEHfEMrNYq7AmxmJOOSYhCgOU4ikVvaiUvSwQeOTTdM3l/hvJdXYMm6MsTV3yS9KoMR
	yAUoTsaJwA2jA5U8r6Zgo0Pr45qk871aOlgJBz96HfV+fAn6LjjMlRU5m6qD7JxZWesx96QV0fY
	O9rjw5Rq1dUOWgWzeDfXo3tn4gT/xTRfztBv2sShjZV4L4xc0VN4a833abLiV62EFj7KPUBSS/y
	fabTADBWAk4XO2P9n6eVCsVaERWb6OPfANm2kd8=
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr727320425e9.1.1796121527363;
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm817193485e9.9.2026.12.01.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:38:47 -0800 (PST)
Date: Tue, 1 Dec 2026 11:38:46 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>, muchun.song@linux.dev, osalvador@suse.de,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6jtnFk2fZi99-H@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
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
In-Reply-To: <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>

On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
> On 12/1/26 10:12, Michal Hocko wrote:
> > On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> >> From: Qi Zheng <zhengqi.arch@bytedance.com>
> >>
> >> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> >> unpinnable, causing unnecessary migration or pinning failures.
> >>
> >> These folios already own their CMA bitmap ranges, and memory blocks
> >> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> >> HPG_cma to be pinned directly, including in ZONE_MOVABLE.
> > 
> > Sorry to chime in this late but I just learned about this change
> > recently. I have to say I am quite surprised that long term pins
> > failed on their own cmas. Is there any actual usecase to require those
> > to work out there?
> > 
> > I have no objections to the patch but I want to learn about why nobody
> > cared until just now.
> 
> I previously had reports from people using hugetlb_cma for backing VMs and just
> wanting to use vfio for device-passthrough.

OK, so there is an explicit request behind that. So probably good to
have that mentioned in the changelog so that we have that for future
reference.

Thanks!
-- 
Michal Hocko
SUSE Labs
