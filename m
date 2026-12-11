Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006134;
	b=0MaJ0vCuMR+zA3I8jef7pjc5Y9QA6B0do882h8WRn+ctzrrvD4MjfbL1p5Js481vRFBE
	 /3m/KuxZBfisJmS8jim2mSHS8Oh8b2addAl9sH8kUOCzjgyBfuqC9+kCmFRWllL09cWOv
	 EXCrCQR3RhrTC1DahlRppQTsnYQ1yQnM+5YGAblPGtk/H6WwlXfoWyuz4RR5KJEb7vJyT
	 LRqk1Z/RjHYlc77/0l+A8qM/RzL7M3eEbEx8ud5mr+Om0875aHVRlQqosqR/wVryDn/jZ
	 7TQHaia55whNIWX9adGC9WOP1fzG2KyTjfnUGTNs85PvZitqQprQ6KgGS6J3COI0R2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
	b=iiOLX8tC72ZpGu1jJyhj4u5bg//SRqFHUu2hwIoJgMb2C5WH4IdUm7fBFTiomzY8KguV
	 jeGG2sL5OqkaSCocAOorBI9eIezZ0XwNx5Ho2uI/mHzHUQQFMTLbKWhUeQnAGXJYslO+i
	 VK0gl6Cprtx8FWV88M1nYykJL1TWzN7mZzcd/Dswjcf1DVCOB5vYrEjuWcqvjke7yZYsp
	 8Nwm5SNV5voPWcos2rZ+rzjGA/EDgYuYWV3VZepfNLTnCHraTEVf51ZUWaHHYZXbuc337
	 zIWplk8fII7SFtewcV1lVqJzlHqdDU7mjHikuT2/0ND3Lxp2pUKFbVA27kjyd+4W6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D7B606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so540458a91.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006134; x=1797610934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=NCEpK6aMKGdVvK4YcNzOaliGZ5MydmDn9G89jimxMrI1K9TK6x/uT1py5hSVdoUnPs
         Wa7Pu5ODazemoSD37ZvbaMgDOVa74Q0htF2A43Vux1EoKvGtKBaMiDO33VNJq0ysJkaI
         IDQ2y2XWjSyzmXP0LqyIP6LKJcWUGI5uXneP5QKiMQtQioIzvwfxbTu5D8PQ0x17KPeg
         JdxhvaDb8wd2faTfJ581pJi8BPpEOFrSnMVaVDCGaP0/thw3qTAGcUBr24z+IzP47VMZ
         rWBStr8or9i90FqmASEDEBjRa3Z4m9lCcVgU+mTN6kRqZQ7UP0hcpFkYN35hOaSRqdt3
         jSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006134; x=1797610934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=dNgsxPkuafC1mwZKcW3pAipK8r2shVDJGrBuNNjp/srD0gvRi4h666/zOIflDXFcJ0
         7MlbrdqGhMGIHFLQgCug90t15lPmhbrtZJTyJuXe2fZeu9IPplpO1aDc4YPW5DTeOMsg
         12RQNXqfCJP+orqAx5uosCWs0Gps83bPFNUoW0W18cf/ZFgAijNHL+zvApeGUZO/AOqN
         DDgZRhppwm0V7W3/eXy54Yi4su4WSNev9v9Bg6Qb5OPuw8PYqrj4GKCeY5FAmJiNDiBI
         ZnLVGWEdOfXjn0R+GNM3XefvSyvoOYLOfNv/xcVQ1y29+psybWyNDUzXIghoDWR7xuqm
         5hEg==
X-Forwarded-Encrypted: i=1; AL+hErFUZg2UCg1bJ+3sdCwD/2B5mvoUC60VLqZ2n7F8WNe1qTLJMAyqM/jeh4xdNBMaRfMbggQESDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwStq386ansBi4drVJamkxCas+gJn3SMQWPlrxhJLTfPpEQIEJ
	iyiQHH/9g3w5RQG4tQ2qpwjgpcPuAdDgXi7g/++2JuQ7SCbQt++6WVTBMLx16iEBjCA=
X-Gm-Gg: AZFdTZc+S8AG6zlduC4qavz0GNZFF3seVn8E6W23GoiO1U3z7Awlinl8/LNRNMUWBnl
	Jwk/QkUJ7LZB/DsWTx3zL3KEHx7E1Kx5FcDOa7u6ZPbGhvrPn0Vthsf0jllPHBXEFo0MKiBfE0J
	vccGA5jw6W1SwFich/5IbIHEJwQZuvE9UBBLHSWsknPjTyVELbUtlz8BWX1QnRRvtgii4+Jbxbz
	AekslYNtp1YKG1Z48Pql0X3KlPnW081XlWc5OxVQV5nwCeUvVP6GDlK1hTQn5FSlq0/1HM67pA0
	+0iftHwjpNW1fNEwQ8cE8txyMr/3Eb6pIvnZM/QWdvs53CwP+cHIbqHpHuIqKV4mgEoqgaAufXn
	0DODloeM+i0tuDyy+ESfAhfFzSm8SkKERFGrOY0d4hnZFkFnXRcdxcRvlOmUwRKnB/0NsmrEps4
	XDh+3618H1WiXYUsZu7hQ2o9ZpsuuMJ5GLbUrnDm3pprXxmI7jLZzlKysjxVLseoqHd2aV+F89y
	F0422OgJtHR8SpfvIOQfTh+dX2o3z8WP2Griyl/Kcf2GuHR1x6kho4VsNIcz5q6YCmVtcPorPYc
	Y0WipIQP7aNnIMZeijOhsFjIKrbW51Yq3NdOqiLoaYpsBIFwzYJFMQo6T21oNAhmm7+tnlbfDPu
	zyDK/k28pUTd7rgnrffohirzOYP8s5rfQ7WNpbtT9+Yn3ZqX8
X-Received: by 2002:a17:90b:2886:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8ba1c5554mr2792079a91.1.1797006133612;
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4369147a91.7.2026.12.11.08.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Message-ID: <7d4b258d-9d2b-4e78-a8f1-5c74cf2f9a03@kernel.dk>
Date: Fri, 11 Dec 2026 09:22:12 -0700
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
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>,
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>,
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 7:46 AM, Christoph Böhmwalder wrote:
> Hi Jens,
> 
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.

I'll just drop the for-7.5/drbd branch, send me a new one
based on the updated for-7.5/block branch and we can stage
it again for test purposes.

-- 
Jens Axboe

