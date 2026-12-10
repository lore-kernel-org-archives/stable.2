Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917278;
	b=upuYy9x8h4jljynltDhDYYbpnecboA1qXL8HTBk/E/uc1rzNlUAr1edqL5N222/EOePn
	 Fib3xHF5uRjcuoFiCdjaF8UsrxVyBgWv6FMohM1mLjme+jAIgMyHXq6LjMZwaFNcRWTBO
	 JRqLmIyxshdcwkOaggPeI+iEe79cyHEp+KehVUuEA1qCMJ1bodz7AigIWxa7nd3dKq72q
	 HUgBc/V46aKSpobNtNZt5j82LX81mDbQ40o/Ls4G54tjHCqfnLKKRdiDslPdRVU5USP/L
	 M6YZyPE5fD1TQUxhXBb2L1oLi7aWG3wFKts5V3MrgKCu15zzYIB3Zsn8nmtjJozothA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
	b=cCQKsMOX7NPG6maV35bwjlVeLoIbhKsX7CW5HhAEg7FUAPrg20A/McvNuSXvgpzgbOSV
	 v/TDQVN/oA0IMw7oagFDM0lmIjhr/3PWXnWcWIA8DbJ1MLY90Ehe23FQJUjMlYe+rz1Kw
	 O4xDMH+H1vfvfkYeRqjMFTwNFtvP/YYCsBP+P8MwhHY6L47qIaGrRll5oqeUoSkr2xzFQ
	 yDHSkcq/eP8dfaqSi5Z66GJilgnMIy12KcoHuLEk+GqkfQmWaUhMpch0Ujvxz/bXtBa7x
	 9ck7x0dak9JnI/5X+uCJDt0zMh7m/AXWtCbhmI4ecozdT0M0i7hxibrfnRTKaD5LMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA50F606A687
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA50F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso901955eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917277; x=1797522077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=SeJevRMFJov1s6dvpb5s6e9K++WwzU2WSig4jrmTabBkFQrJUpvkeiQC4RFH8wqKFC
         VQxj2izGLpSSQkf/zrMbh8Y1zz2o0he7c98qCFfoTJ5dnFwH15rd6vgkpkEc1JZIZUny
         fAZxliqfSDxfhRsZ0/jpD5QEw8R4eLNTNM0ADJLX7rL0x8r8d4u3C/cvtVsSFKlNW71U
         G6LbXKR3GoWOPWmaXm9itNOuGmow3uVpinVX9ZIfWsRLKd12zzLFn/8pUjkvg2WTJQuA
         wqJc17Ji/EbT/2iPu6tRGeLBflf43K5ZVMtmR3kokq8+pzPq8QBB0xHFzZbNpgM6OU20
         KcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917277; x=1797522077;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=RU1ufc1zbzOY1TIcUIXvw1R47l9+CTMZ5K8YQLtY13VO/T2YX84g11iV3EPvApucQy
         JK5CJUzV3rzwel+RxNuMMWFrpRRElM8gS5JyltnjVuJwsedxv3rRQZOmgcA/tuSRHE/e
         FhwCh499f/efZJrMlA4ea40rqubk4cTlI1B6dBgK8bYbdccFcpoQOrgUj2WTmO2+vD9b
         r5xx7LJ6+vKwvDiBf/eE4NuqsDrcy7Xv7B7t/G1+rrcnIQUQia4TlHoYn5NONNj40oWu
         tLL/o6wsXN9rOiG0YMrFMxJMy1PlBdkWHhyqqkGLbgPUdLAR9n9oY2/pUnFOcbcX28Zz
         qX8A==
X-Forwarded-Encrypted: i=1; AL+hErGNp/mOkPikSX8VnIlq1pg3R/lRslPY012bhL9qQyfVRjrMPSMdNLY+nuWomo6uAurROJP3F3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLUtz+HS4CRxPCXePVYaI+GfFudPvS8sRGzWPugFSIStGKPh7G
	lCYhbbCisCvv37dkSzGK2WWH/GAvuZJ5IvWGyNPwZhX1ClikjM7qioUr8nk6N2SiXfA=
X-Gm-Gg: AZFdTZe1dQPZymZ/lQyPO1CBecGw5Ph8C3Xkqt8y79LcjkNpt4pzaikpV0bqlJGJCDi
	5Fik8FNxlVfGSXc8Amy4TwRkfP6+eX6pLq6yuCNM0rhN7WHlDSJqnqXY1Jr3R4cCJa4zBZTM3+a
	86DJDaHEXiP/iVvstf21lcO3WMU/FO25mUHGyh03OHm2BHNleb2AHJeIX6uQXcQ1/4OBIpGx71s
	YYxdISug8+pYd3JBMhUjjg6OqWtMQSbMTEj06s1s5vidC5QA+5E6lkQ7gaLGt8L4vlfMGrgbRCJ
	XNwjugTQ2eEs8GvKdl7T7G4z+wrcenCRWcjrKbcG8ppmDuO0PY90QxhkN5G1P78dxVDvXrQbUj/
	F93fm1PjfXdbKMXQAKxB8GMhRekDccQdSMsfDceJEBi+JTTX4FnVEWWRq75ulzOvAOjKKRAmcGr
	uxkm1rT/hdModw5LNAde97NdzKhHMVsoNjy3B/ei4ulGM8mOH7rci/1p0DGK8sp0L5Ibd4qH9MX
	CRhXDyExJ+odS1iIqcXbBy+x9IJrC9NQzzAEbYOL/DMBOnqfXfHqdH4rnaMoAPmIQldgTgKccO7
	fj6curN0tNzkOlpv8YDayK2UGC3b1Xj3oJBSRFTfFU47aj83Aig6RqE4ulpA3QZ2Hk1ndOGpMhj
	luV9bQGbl4fF8W3MqtJjNkN8YGfirydEnIjDI5/I+CHCE8JQ3
X-Received: by 2002:a05:7301:f81:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389bc59e477mr5732513eec.24.1796917276876;
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device
 reset
Message-Id: <179691727596.31811.15291118812720341325.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:15 -0700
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
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 02:32:39 -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> [...]

Applied, thanks!

[1/1] virtio_blk: restore the cache mode after a device reset
      commit: fe225321b902907bc112577b33b0defd255844f2

Best regards,
-- 
Jens Axboe



