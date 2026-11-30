Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796001496;
	b=3IzHVEEPxckVxKEgXWDDQkBCFYL505k01vy9xC+S2OVMSftt9DauCkfrB04L7YxBk56g
	 Zti24NlFNf6ahlAb/TEOIaJNoSEGrmnY2VCRovmdYlvH+WxVvAR8KbHeICOEbJ/cz2Q4j
	 GHK6SFRMWvrYoSiIBEEjdmdl7UHcRnJbWq8FUVyJ2WfW6jlUxXceRnBg+CCDEFt3+hVyn
	 5iM82XMeENEwjW/OoQ+CsGTEirI6RY7KnWV/5rRYgVls9C3rfaMU+MDq7YbnsodzFT3at
	 nRIYMJCLG+WtTAF23Q09Jw2IDFEaSlcU+06ckwiaXJcU2uCdmfjooBDufcRl4SXmoAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
	b=YcVQqqFmCqrOOZ2H7jozdSMmOnNm8kDDxZod1+DNXvDc9soPquLecQnGgWfwCFnq1hTd
	 BsXFhLVh8a1GZ7T4UEQaIuejJ9GLMh8Lx6WdrshFEenoT+YMH87bmUBH1Anz+JNM+oEm6
	 grkevBKSufBtQ7izqLAiIrOTQoiO7Ce32DIAlB28Sc98tMwHB1n4d+ifvREzixAeTBWWq
	 40Nwni4dNoFdrO1nKKMJ8A1vjAsoemQk3VqudCB6Ue0bqTquJ2XlxAdWr/zTHdMyeYPJ+
	 XC44KmsHtNSqm4O/8I/nHMIGyA6qtdsxfueTD0+PUmAdp6Fgn+lFhZ0TorNBxzdBjIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FwXYyQ2K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD86606A331
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD86606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FwXYyQ2K
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso11429010d50.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:18:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001495; cv=none;
        d=google.com; s=arc-20260327;
        b=cGId4slHkuofxgSQuq+6mQxoVo3YpMFsWgco4ns2Gwk9Wrw15j0+8HEP6BQ1apAh6d
         xgnyGYgArRDPnoth8kaGVczelLviaadVg2riM90Qj+iBOyf1oXTI0ELItafsNRvzkzPh
         JkN9G8TtYLawF/zw9HgAzaIWQifGGbj0Q6hl6ngBBwg2BmWtEeEsSdKpuhM2njugbSM7
         Z3v+3uazqMMh7vs8JwdynvEN5AqBc/G2S2HQCl7ST9nWIihrexulUuC42h/wMg6m9dGs
         OOUQrtxiCj9RDSr2jYAdYTLIaZKyOGp5J/56ZVpCixl34n8k5jS3vBVho2uzJvpP+w/M
         F1aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        fh=E8ZRqnfkBh+4Foo7f04Dg8J3LxMw4tbqB8xWMMs4yQc=;
        b=XCOXzcGvea2MQRzRirhLsRcd2TBSkCkHOsLxcKFuc/gvnZeYrwP0g4rcffxBDu22pf
         Nsghkryj7oXlpFrztBF07k/IEb8VTljjhE312O1qhtPoQdgHwSn6zxdrhU7OipzfvsLj
         d09X1BD96kBNs25HfCQD/yBNoALaPz2ZdkSAgvfbj8vmk2qcrOIIb2P3JfMc2u4KYBTu
         mOV9j9ONrxFP9s5lUM4xircjtYcz9hrSK8Kqvu2XeOYF0qld+XwwTikHUWXwmvX0rS5f
         HrCI1y6MpOHw8F49zsuz151wq7CdCFnJ+NaPVJe8IUTzO67MC+bN77lcWmlRg9ktHfrI
         mo4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796001495; x=1796606295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        b=FwXYyQ2KNU5Cl9rGpJ8d5rNxQUgXLI2fa2TI6rKelylAQ44tyMRajKwiNbPDAUjuFE
         6bdnFc4FDON5fXEvB5lemhXYohH3xyHLq4mg2IqgSQKZ+YDMH9DfJEmnJuGWmxogGNzj
         YagSrFM/O/bMX6j3mTAkwJG9ZLrNSGH8a8Wuw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001495; x=1796606295;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        b=Ody2NSGYd6krQxxUdou3+PYXPLs7IpH9CRpcJpY7dDGaxQdHAhXky2JexTcIMtrb4J
         VsPhgbkfcpa8Syzrfry74lKjCw9Wnt0yupKyJPV3z+y5AxGyMmZwix9R798nyOpHgFoV
         2o4p/robjk8BNCNosxtSNiY1HaMT6MLL+nJcrjGzR3xjmVWf40bCkMV9jxXya0FPM4oh
         /MsyI1ibk6ZlLMQ/+z9XabIjAtXmU+LHL/n/7QoQirrmryr0YdCwfsHteCHijap18XFO
         gzZUq9+NT4Nd6wPs6OvP0ZZwxXUOdbwTZDt0isvaUeycRUJKeB+IPe4pRHZq6MtqbGp5
         rgJQ==
X-Gm-Message-State: APuU4Z+/BiAAgA1N6khLhbJpBnbsPhI1oVyCe++4lOyJLhsgPDOAKqlj
	Jv2gFTMF1vH8rJaUCrSvXfKh7LjnnIpOuwZo3Mdlbfaw6C1J3D/c+hvzVjtcyuDs75XgpO8X9+L
	y6yQq8trfPEudCTCGnNvquCSiMcP8zlSGmZNPbEiV9NBYyjbRNJrPjBc=
X-Gm-Gg: AZFdTZdmWNCPSjWYkep8D4bkv+AoUarqnLJv2jujJ8axmAGl2bn7KR1rE9qZJeKao/f
	EN6iPLy64h+OFJZWUfpV6/f3OYro1N8t4NVVg2V/UQWAXSfUOh+9iYPgV0M/wi+X2XWjDrcExDA
	yLZRy7N13w6LefNI9h56WR6t9xhWafGnmZ7aH+NP1jWJv+IRUWPBMFTt/syXRVH3tRJPIlMXmgz
	/9UjETJuPsyCqM1zL43EQNCnlSRlCq3AYpcq7rjmJinbBPoeFmDb12rpytJBD5hYCUtApwdgNok
	lF5zysxSP+UoOR4bu9Zg/rX2crky0MrfqXubA6TQhdJgKJ2nN44SwFc0ZFrsYW9c8a6CYsG3QuM
	LjkgcJOfg4Rr/nZGg/B7JwTkDWgFLhzvGIpnpbzTP0pwn1y2F8Syo7tr4bS8mdXUgwwf58tprK5
	9IDt8mVuqZNd60LhOzQEodFklWSoC30OhCtAAyHOMziTGPAi8Hdi0hVnq0ePtWhAIwFEc+Rtfpe
	eHfQwEKqta9NSnzUWfkKBJu7m7nRw5uDMKDmhzCt3fmV/Pvc4BCjNTsVA==
X-Received: by 2002:a05:690e:1407:b0:67d:a95e:27d2 with SMTP id
 956f58d0204a3-67df4443581mr13269568d50.84.1796001495263; Sun, 29 Nov 2026
 17:18:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 19:18:13 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0014@kernel.org>
References: <20261127-blk-612b-v1-1-07924ada0464@certik.com> <2026-11-28-1-daily-reply-0014@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 19:18:13 -0600
X-Gm-Features: Aa3M54r7hjyHUIWvAMCFtA1KUBzmNi49EzB0Yvi9MW3LD_hnHeF28OvKPalbwuM
Message-ID: <CAFaZ9eoouSfM==HaLD9UM_EXc9KMRRfun8h6Q-+JUEHFqWP90g@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] block: Remove queue freezing from several sysfs
 store callbacks
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>, 
	Nilay Shroff <nilay@linux.ibm.com>, Christoph Hellwig <hch@lst.de>, Ming Lei <ming.lei@redhat.com>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 06:59 PM, Sasha Levin wrote:
> Could you rebase onto the current 6.12 stable queue and resend?

Done, v2 is rebased onto the queued sysfs_emit() conversion:
https://lore.kernel.org/r/20261130-blk-612v2-v2-1-135ec32566d4@certik.com

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:41 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > commit 935a20d1bebf6236076785fac3ff81e3931834e9 upstream.
>
> This doesn't apply to the current 6.12 queue: the
> queue_io_timeout_show() hunk conflicts with the queued 0ac65dbc5d50
> ("block: Replace sprintf() with sysfs_emit()").
>
> Could you rebase onto the current 6.12 stable queue and resend?
>
> --
> Thanks,
> Sasha
