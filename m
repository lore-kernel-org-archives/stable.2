Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230366;
	b=BQJTTD/YpAwDR8M0WXI/6Zfgm8hhqstjL+Aw9gmF9761GGZH9deLByPfUxjb7uzb8/Cq
	 +3BOj0vX7RCPJm9DcmULitaZ2If8tJxx++tucP7F2f78otJF/+JHnQXPNu9jk/odFF1ow
	 ZKABj3KXwPuut/st7FnoEPsC9q76SH7tXoktTlcNkxoQ2AJkPOXBAoJxJdNmdFxFqUAdo
	 h7R0a1QsdqcylpbA8JnvC+T6HJemAr8G1chqVtkiliMoo6NRu5b9dKXxql2ssNboIuhg1
	 OUxeRAtL3h3kwhSm+RN5vY7jsgCWBn4tzgD9RlHM136G/WFrPUHw2uAWKPQn88LwEXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
	b=mRYv8xt+yYwwfPPHQQQ1vChkhnZYOgiRBqyfs4jeaQkR6gXz9mzNIY15LZedGXDgb6Ny
	 cRtnS4LSn6VwU1D1EX7qacLW1aQvOpnRSY6Ens5RTV6Zs86VCOuDSJQ/+KWaF3Bp3PH8Y
	 WfE53UCEhxNATWSPi3wE2d8u1WLaLhWzTkBHiEv135zTXqkxDGdhUJMa4QgSBlsLnPwm3
	 UYpj+exNZcUJYLDlpx79xTjpxOFvc0g/3I3haKx+mFvP5lCvVARHaZMWwcbANsf9ZvvRr
	 trZVl/gDhavnDLk0v0znUq7Sb4uY3fVaVGMs4IJyUE4TW7BjkugfuciSwAi9K8+ME9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r0N/86jD";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5FD606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5FD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0N/86jD
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2357875a91.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230365; x=1796835165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=r0N/86jD17AaDYKJzRY8ptOGKOk9UKC3VOTdkScisjboTQ4HRcwTExX8xPQChQS/iZ
         ZdEOQfEkvmGPr48qTPeuWpQGSNer8QUBuij4WqkEO14vf8RkxjVwMgSEqVXKWW+2XalP
         EKDlEU+n63oLvTLM05AIcWLgWD9QPz1XL+uP9vDDPuGkfHjELOH2CkQZV9dR+bk9C4Cq
         2obJA87Hj80BDYDqtXPh/Th7abzQ5QxS4Dn5JEOeOfx67kwR/2Mo2nWFIfJmAsWqtSxx
         VZ3VuZTynRdP++oYr1EjY7ZOEQ93kHMQNX8N77lkmVHMe39PS62gNvtVM45wcmAHPtrJ
         xrAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230365; x=1796835165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkigvwMNmDAxbzOMkw3ca5j0X8AbqU7bGPfwm0dRi0k=;
        b=BN+Wc7VZpdKClsgnEoFwX21mDQ8/w5V9R8WL6S79XZJ5pCwmDYNBolhGnkQIJZpqXg
         vrNQ+CusvSvbXFhJjSeUMtpXNmnpRaUqVes6rfT8/ZZdmsANUvd7wENKqhftHe7lKZM0
         ZKZDyYKxe23PdQs3jA4btkURz5JjjQtKH8eJtYb26ZwPssMCNE/ypAceQiSJ94fadfgW
         L6VzD17R2ssasnaq+KJjJmlSgS+Bg/ixa1Z/EyqfMHIswTBmS0q9++H/YaOnnUwwbNUw
         bA05bgItOFIhhBavYiSMou2LuNUCHWAIdmKlCxlz/VPBZynYVVAR1RBENA7MJ9QXPUdM
         DtFg==
X-Forwarded-Encrypted: i=1; AL+hErGsLh7bgom6mEj55H7tNAKET7U96gcnMuMPYzOorkYYH1kXmnLnxonxamJIxhPvf06WDzHQtZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oPjhaJ+JqQoqIgRIyxVnBf/q0S3aqOV/6CZLWi7C+uQ+KBsLG
	sohTBNDzC64D/kPsPrEWGJcP7MmDW66hhE++gQMs26w2TGfHmNAUdJUJyPE3CQ==
X-Gm-Gg: AZFdTZdH7m6t064bLSsczBY4tBEkCZ1kTBo4cIrl7FuU6+hwd8IIVQ1iI7miz+twJV1
	5wmKj1q0xe6+nifuzJmROP4StT7PZAYfYG4GFZiF606LvWPEAxv2Y4HN5nJ8EeyXjJPL2uIDVHU
	pprhlyeBKHY0zLzO7RwPQmh72YCU7ZuLd+b7bb2V9p6FYf9G9bNrpCVYq2/RCW5MgXASkYB3oKY
	FdkoKiZbedk/UyzrOj01mvPTLA1amqC5Zj1ah59UM4fvgTUSI79RlAfgbjVAobWG7cFsY4u4YS9
	FWg//7+2gdZeUeT0vNfbv0SpHwHu9/vEjQcw2fRfb0NIxN2Fr6YokIxx//Uul/K7OgTJvF/sVao
	XoakbAF/Fvht2NvCbc0EgQCOrsMwu2BDI7zT56jRzhc/NupkapY+jbIC4hfiGheRO0MPlTHp5f+
	kcwDNokcGorqIEa8tKgpyKB2qDplhwJqtd43sYbH9ulrbgScA+W2Rdlr4NhT8Y5MOMMbA4JMUm8
	5Dk8KaUa/Oc3oVrVUIwo5QeOdMPlbUyd4h+W1vu2VGQQNUJ5aer2wl5NmQ36FOnzKKVmMaONLAY
	/kO9hhWq69g2YmRSrmvn5FiBG1HKHiXToZA/XzOM8WvABM5s4KAREo75Y6rpx96HXGiXX6nj5bE
	rHZnLRI72+LKQ2g==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr37607060a91.36.1796230365388;
        Wed, 02 Dec 2026 08:52:45 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm48091051a91.5.2026.12.02.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:52:44 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:52:05 +0900
Message-Id: <20261202165205.749426-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202164342.GI3157946@ragnatech.se>
References: <20261202164342.GI3157946@ragnatech.se>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

On 2026-12-02 17:43:42 +0100, Niklas Söderlund wrote:
> d00h this should have been / 16, not / 8. Maybe add a define for that
> too, RISP_IO_PARAMS_PAIR_SIZE and use that ;-)

Sure, I will add RISP_IO_PARAMS_PAIR_SIZE, and a patch that makes
risp_core_job_prepare() use RISP_IO_PARAMS_MAX_PAIRS.

One thing I would like to double check with you, since you know the
hardware and I only have the code to go by. I may well be misreading
it, but a pair looks like 8 bytes to me: risp_conf_dma_prepare() stores
two u32 per pair, and vsp1_vspx.c transfers "pairs * 2 + 2" 32-bit
words. The check in risp_core_job_prepare() is the only place I found
that counts 16.

Either value fixes the overflow, 16 just gives 1023 pairs instead of
2047, so I am happy to go with whichever you prefer.

Thanks for the quick replies,
Hyeonjun
