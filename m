Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797174542;
	b=UKeTf7F/p02gSP59cXLc/fIxJAPrpzPkWFm/xLdMjFuluya2FQWDUFkjhvGaHwzxSFK+
	 F9C3ucTLS6DgOw96JdztwmkUTYm5WE6ZkNOz7Z0CBF6BHTDPnEmtOle46JaKqdEaoddyw
	 muXMuMW7rKMd2JWSuqyz04Nw6NZ4e/w32QzXq6Vm6YlimOUE572lk3A49Niu2pACiSJct
	 VtdI2ow3zs0EiF4dUQ+BK4SzSrDhb4FD5Yxcat+PI1BBm33s3+yZsKWZQlbDWbE3n1zDA
	 lonBxyw9lu+aqq7Z0Y2TB4AHIkclYieoJ9GshIIhXwf8ne0mBa8vffLVk4eCoePJOSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
	b=mt+a0GIb3acEM59k2/e8UBSeLrVZyYum50WZBSqvNddDunXl6IimGZOVaqY9rZJqkAp/
	 uFoxJ5G75FYvqNi2kAz70G8/pTDY7DsA/kLKAj+2PCJQ/rdkfQ3sRt111HflbkPMP+X10
	 840QwBFXaL17ojEqayPzFYcVBSQmkGwFudFFJ0b8/eRB3YrG38kwOor+tkjZUyqTdiluL
	 njsWhl8+81dpIGBJCY3de7wlWD2XIAEzTU2KI2j8Ga1PTDovDLu1aw9mD6Du0nEMNipjK
	 b9nYemn7KM4uG6DArQaxEz+65MkGj+DcuxMuxPNbNWZC56ciUq7yxmXd5VofZpzS0bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=KeBmT3n1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D1C606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D1C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=KeBmT3n1
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d07494b0so21651737b3.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797174541; cv=none;
        d=google.com; s=arc-20260327;
        b=LaS3MN685f6+76d/p57lPVuPZ6mbXrqDHdukIIV1etk7OjJPxf+WuI1hk+rtV86AqB
         8gx6nW8QYAsxvH37AFScmPx536JptTYdBTiJ8yPPXkPYvoW7aaFiizq99+yv75Q2lVnH
         txJpCjgf44GvwDli1xeInguTuc6+FbTFonLpOaGhUSHY2fZnbnEdNV04Fa13lbXBLE3Y
         a6eFAp7KEkOPXeZEfBF6hLXWttY/d2WlMO4QHLhKIfCyPnE1xIhzH7f+lEL4ZTBKPBwv
         XTxHh9iPigQsL78SbLC99qr2JKPPxOuBd9EArgya07+5BJyBAzhInp55/c+xgg1UHcW6
         kyCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        fh=vWjIkJVMYmiWjjiy12LqDJO5dzTn0M/R57AI1bRbKM8=;
        b=dPfhm2YcsUFZO3eDXwsDh9VIM3bUkSC2yIro6jDK1Mmhrww1E2jWznDiat+jkFTaB7
         Ky7CiSJucWXf1WnWyHA40dOOxUnY47edRwqgrTlC/vuolqV3faTdC9sEiQNuyIFQSEBb
         gFSSlMwIYSAPbvm5Netb03WQwLQh8ZhaGEnTeX1yTXpRF/5cQHhCWGHyHjayMOEcXDAB
         UpU+K1FDcXtd/0/a8mszCIWj/OwguGs7Ev4rqn9amMTjX9/Z6CsBLaNngnVMh5gYfI0C
         fUE/iwUOJjQEWLjAwYAsTy6FQJzwoAiNVhoGMCXLg6UwDiXLdTZb0c3dvZAYWuwtSsMO
         yfgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797174541; x=1797779341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        b=KeBmT3n1XIkH0C8KM27wzfXOCrct4UbL5zInhpZ0sjTxfPYWYZczgcelDJYRNsPU3e
         HjHarxjPVR8MCXXau6OARu9qmc270dXB2xng/A69A/ZeHGNAw21LHrE1UjSV7W6nH3aC
         VCMN0ffrGGB9ap02+jwHreMOhgk/FGaLrtDBA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174541; x=1797779341;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        b=WEiD7bTcmxTIPKbmzKP41JXBgczHXu1RGv3e5TuVBWwai5g2zwd40HqSx85L/Y+rfX
         eCi5BWYl4BA6Gsra7sThwYgAoGRaj/djihwROeGZtjF29lEGi8rTaALICLUXk7GMYkf/
         5apgDkF66omVlcKVyu0rx+UCEUiBMC866SVMw9oAmHpjhVNqeIZZJveCibH5UKJmYXFu
         pgX6mh2KQFXDpUZ8pstDK4xTtwEux4jphqGhpfBfDdy7aNbh6AG0VqBf2cra2Mas1rTw
         um8JhMPp2ESO9mdlXxO8u4SrSoy4YlGe54ydHU3hG2haB59FH8+iayyYpyMtHfeE32qP
         qp/w==
X-Gm-Message-State: AB4q+uGsbEHEFyWxliYdBCnLRDVdaKLghscEf48d9s2oO2HJxky6AMRT
	eYgmvapqf3702B6RxHBDaAtKb/X14cgbZ322xDDMEj4jdWFuWPdDDjBPoV2V+m4JIhXjfeZGK0y
	JY+kYIreh23laxw2IHrm1J2iA3aWRwVtjIvwdddt34A==
X-Gm-Gg: AZFdTZcjRwxAZB4dv55RuOh6Nwwv2JkijkKJt6w4xDnvUcZBgQtE+HOtjreAiPZNcy5
	uclFnhH/f+d8dyQRIxT+mSMasgGxEiM7DsK6O8s2n5MgIV7hnkj00fyqKe9MRLTWtLYEVYk/F7k
	f5PwS9s7symjhCgd0gTi/HuQlu/RFqkO/10GRfGLMH2TeWdqDg/L4HI1PqpimBcew6eSQP94Jdp
	eOGtFnuqBUpYKMYkV78j6leC/AHJUYBpJza3zfywgVPViIBQ8xToKroFTzdL3K4KXLbywbQAR6L
	Ou9SRmOQGS1gsDStKPkRDDp/mqnZ6jhpjUY5GHvBN6HtxD7wOZivmkYyzudkyhhERfrjS4/9AGg
	Ql+0AF75okrPYVWGR8XzyRxFXDDldSw4JTyO1Yq5hjF80r2zwC0d0HIXCl15K0ja7PNg3pdlteh
	SgPZcQkh75TRs1zawoRMN+dBajj8GPgycvdLJo1OqtE63kDGSnRqat0yspvkyeCcyvY6Q3KUg3U
	797QGx4qWHwGX93ixQ5BUK1BMs4Aa+TSccc
X-Received: by 2002:a05:690c:e3ce:b0:8ac:e48c:4f95 with SMTP id
 00721157ae682-8b76f622693mr20188337b3.1.1797174540848; Sun, 13 Dec 2026
 07:09:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 09:08:59 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 09:08:45 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 13 Dec 2026 15:08:24 +0000
In-Reply-To: <2026-12-12-1-daily-reply-0021@kernel.org>
References: <20261212-blkrqf-612-v1-1-33b91ae6fa4f@certik.com> <2026-12-12-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 13 Dec 2026 09:08:59 -0600
X-Gm-Features: Aa3M54rP_8oHr8kpPIQMmDPQ-F6PpZbR5oxYJgMFuHzGgHzBwL1WIdvZOkGn6Go
Message-ID: <CAFaZ9ersBzWaWPzFGOPYjcj_1mpQEg-3mQA-jybvxDLtQ9ujHA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] blk-mq: set RQF_USE_SCHED when the operation is known
To: sashal@kernel.org
Cc: stable@vger.kernel.org, Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 12, 2026 at 08:02:05PM +0000, Sasha Levin wrote:
> Could you send a v2 that calls blk_mq_rq_time_init() at the end of
> blk_mq_rq_late_init(), after the RQF_USE_SCHED block, on both paths?

You're right, thanks for catching it. With kyber and mq-deadline at
iostats=0, v1 completed every request with start_time_ns 0, while
v6.12.121 and the fixed version stamp all of them.

v2 does exactly that:
https://lore.kernel.org/r/20261213-blkrqf2-612-v2-1-77bef79cb63d@certik.com

Thanks,
Dickson
