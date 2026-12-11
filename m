Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006803;
	b=p8NhuJGcohPg3jAIeBbYa9p6CQgLx1F17BCodlJ1Gjx8Z47FQNoJP/2wN+YK+WVdtFIa
	 b0jDKU7kGlEkzajxhufEtI6JQiQT+Kcu+y09lA1y+vOqjbhCsS+IPdVPO8zDUD+T51NYX
	 +uLDXcIrk5CyMO7itEPFUSJuKV1fmsJsMtveAc9DDgRccu9Iq/VexTHTz2EWDepucCUYf
	 Z0fdf9XicAPQT22Jz7+8eE8imwiBCcW1ZT6FEUH7dQhZ86R4X2Z5FAJ8pyRvhZEoFOAbL
	 SlzQ3LyUPccYD1jU98K+yOYmVUUvyHa5fIBc/EvLKAzE+Agxvk2t7qH9WVSvlchZgxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
	b=YElMEvKWOcQn6KDjGdJwwXfqeU9FYxj8okrJxFCAcitlTRa8IzCdIdA3HKuUv3jgoma8
	 2H9LjXqA8OMSwu2YaAgd3gigfWjcMXPV6Lvdpi92RCpf48Lkt0Dqg+O8cDsxBliXTL3Yl
	 +n9nd4BJo0eUKvw2tkP1OskPrz2I1qbIo+cx0XksCJQLHfL5+rreuefWQ5JB1hapMOv3t
	 oWj4J7TmTpgCCGa0y5lJAWza/Hi2i0+CNONpdYoP72JWkN5bzVDzUo0NDitu2CmMXZ5RC
	 x7qwj/or8MFr4IMyFfCrf+KEmv6xPlHugWRMuau7a7Q/E2gVH7ThP68KP2FaQcUriwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAAB606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0481b35c9so6070425ad.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006802; x=1797611602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=O3oMBGKTuzJHURj9JA2nhahlKiFfgDVlLCcqU6dapOSxyDkQMYeUOZtwDgwWEHxpIY
         ALH3PxfKn/p1go3xvxLSS55ZaGpXWpC4zwRZhi6rjgSH7WFy7dIBkRDqweCzwtSCsoDN
         bOpQRIahTWTqKX18MDqOx7/OWnHtYneQXKjmVlPl6/Jk7tuUyUS2b9zRs960jU62+UST
         S2qS1RP3xTvZVCtSVKcCpIIEx81q22/WrTHohK+dqWc4uHnOq7jJJ159jR7Dd6Fd3YaB
         QqVocZTG4CM+enqcS/fPf8wMxVVecJs+c/zwquVS6mLFn+n73Cgeu0PgusslI1ud+kjW
         Jzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006802; x=1797611602;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=RJcBtAEPWzvccl5QdPoiQFvvJ34V21FmNI6c4A9AQXJT/P6JBvwlvHPL7v5MRVn59z
         W4hGN+d4lt1oSnQkhedYF6sT4KW4ac+HjYzdBugGK3qQFUNp82+7hRYRP7KfCoRE3XwW
         d1zSON3N/Tk82rmps/7bL/ngIBBrq/fFX1fiH65Xwhp+0idzGHUr8AQMR2eEUQ/U7xPA
         bi8wCIjZGexzrnLFW7H8IC4srDYWAUdmfShRQn3ve6Pk2dCgfbRfnlfENXBdMFTXInfv
         c6U8c37ohDr7olQYHJH76FYQmPzJvjbBw56U+hKEe4vQxhAID+2/KS2iWEiVUQhuSurg
         9KSQ==
X-Forwarded-Encrypted: i=1; AL+hErFQcS6oNZqpvb7A8ZjoxTX3hDYB5TApOF7lk61gTbyjnllCNhSpNnIq1AIi/Od4LNB+lYidSRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaMt9IroWpN9uRjXXvv1UkxUMgVTO6IwUOglLuY5GRSLXIi1PS
	TTZxmHhEiCnZGzDkh664LON4Qh3NE3vXZMqVloSV/BWjKknw7WqW6Ham6MP0I1yM9iE=
X-Gm-Gg: AZFdTZftnS5Y/SAaAIIbnFE3GYTMGpLuSUdeBmHql/oyBh9MNSNgoqgNJTUJaVMkv25
	kkFfWqUrV+kilZeAplcp2XdMK+PfXrhWVuo2QX3JVE3onXBNGQdC5mo4j1+YzGp3+tFBA+Zmhqc
	tPe+Qhqp1wSZV/4OcklSnMNhuvIg9L4vIZAufoHxKbemNRXAsKlTe2NVRllAkWTVQfKm6PV8aHK
	Q+HulxKDHsjVV2qlZhXgdCHc7c3vRTZcfj3gOth4EdR/rtpGwgYmxvxfbfx3vQlS4ANNWaDQBBf
	wN2cGF2d6hlvQOo92xXyGbpPrhoFiVPTlyApakddwysOZEp0+v2skz6WKHUFQxRe63TaFZua84J
	f5k8TXgKZDAzvJYz1lb52IvLsljFC2D6Q4smmCnjxxdW/O28Y4X0TprChw+VpAPnpUmUWjwjls4
	eXbv+u9M7F4vKnTLlU3SiogEU6P1lsOR0nKvZmtHQI6PZlzrUm0/zJk5+9AkwjIo8OeqDxYuLeH
	oh0JGLhYUzj5d7L/wkZxOHuN4ZEhrz9BGx2Z2RAmc7w3+uo6H8SzpphBdMFcfqfP8Ni8rJExoDA
	30Z7TsoZ9MYu/CV13m9wlGRXn0F1gtmVjuFxfSZEZkt60wGgbqPWXUaFsK83yOWTsybic4uYRB6
	cln4Y69E5X3dJ1IV95wR4bab2PFMOjdHOMEhxdr/6qsxI4LVQGQ==
X-Received: by 2002:a17:902:f642:b0:2ef:e0a1:1015 with SMTP id d9443c01a7336-2f47b8fad23mr29654995ad.27.1797006802006;
        Fri, 11 Dec 2026 08:33:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm21905405ad.54.2026.12.11.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:33:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
Message-Id: <179700680085.189222.14980572971283168980.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:33:20 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 15:46:50 +0100, Christoph Böhmwalder wrote:
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.
> 
> [...]

Applied, thanks!

[1/5] drbd: keep discarded packet size unsigned
      commit: 1346a42179b6a5528a42d34ca2c349d17a62b551
[2/5] drbd: reject an out-of-range offset when decoding a compressed bitmap
      commit: 7bed91d545126720275f931e53f120bafb9a3ac3
[3/5] drbd: shut down remaining device timers on teardown
      commit: 35e2aa7cb7d12a2c9db96c6366d980382eb50d81
[4/5] drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure
      commit: d15d537e88fd5d6e1fda9d5c3acc9174c12480d9
[5/5] drbd: reject out-of-range sizes when draining data
      commit: ac7f407c599c188600caccd98ea2c22233bfd7b0

Best regards,
-- 
Jens Axboe



