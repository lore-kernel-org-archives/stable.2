Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243973;
	b=TII0oLIljYUgoAxDm3b/gQgXW46LjU+Oi24XJCLevBXQtXsgk6ElHcp/TE2eVpbQDICN
	 8gZlDJX04aOM9b5k0YCXLh06dn4QZEGoy0X53h7uCnzJhAUADR33VvTYVEEbXQnyE8Q86
	 JE8/Cq77/ipOTDaKI4cyAesHsr29Q274Lez2yn7p5xKXk9Qmq/DB8OI7/dF2/gejJPdr3
	 ofQBrTpmjmTwNaBwJX2xVui9YSLWWDTL2JMgrqRMm0lGrMHyZTfxQ8dYExGR782G+m56o
	 sYNebsmgqd1MHhMj4amnlbG4ixGPOuJc7au8L2lQ4uxknvL1Z8jCtBmmNpDhMkyqBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
	b=p71WegMPrDU2vVf+Cjy4qQATZSbyuiljMpadPt1bu3AaFE8KMyEnx4ZT4ym+aeJcg/ZM
	 /zDfUVsAzx4OhRiduTG0UMAvm/jzsKedELtueB1NQH4xOFZ1Qf/zj9I2HETFXHDuDx07Q
	 ZpIKWgUSrwyax6jWvvxs+w+y7cKBiTF6YgdA0eEPbAKrmAygM4GvVYcFVWWAStOLYpapJ
	 /oshVO6HYNf12B4MfPCqfQlQJrnqPAdnxslSxHGXSIlu0lfXD5paOXp0isgD3PM+AiEmr
	 w7ng0xn4ajMYoRUp+yd+inLQI9ns1lZT4vyePfuQz5bAXqUbqABX87ijqz04mXZ7gXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A37F606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A37F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so32258915e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797243972; x=1797848772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=dakUkIUFhl7zXukmZxVs8yiqQozBcNSImTtvfxBEtLLMZMVx3kZOb7+yhmoNUTHohK
         uPqf5j1h29hjxsaHoCcVB2IaCN3DXdpqRqpe4AyU7NWiHb95QjrqadOttfLD1hiAGuwF
         y80LekdyGbWwwMBUWrqHByTvo3wM/1Iogay1y0qJAg4kMtk0JAdrmSLpIQrAhzZ/hQMa
         awahF/Vpl7zStL1luQC1TMPvcnMkFI2powQwuXYYIoZI8H6liEnrND0faYqTMZ/sk0xH
         BTYpPytjyGOC2eRXfYhZ1JmmdAp7f6c4c4BAfKQdt3ULeqGnjSWXaORMdShkSSj+gxcL
         xPyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243972; x=1797848772;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=PqwQ83ybjVN3jCwrivS6LLOiJq3HxXjTQyH8uP4z/kDgvXc4MXbdnDJRA4gF9ONF7q
         L2JuMHsgyZTL5jdfaWApq3sfWySom8s0E0OuVVMvvDgGv3KiL92N7da9K7P/lv7jigmJ
         aCzFcR0PPU4m2RWrNfjb8oS36tusSnAqFrV8pTMEaYQ2Zkg+9dythQxuCC1HFeNrAcAW
         qLWp/XTCK1SCtxxTPXOYAkP3FYDLmLLlG9OfjIr0UmZTShZzC5auPBd9xqaFqehnh4fk
         63BevfkUBr0/ybMLS/AYyC5H4PXylCiFtlw8mrYPcQdsX6QSOugtlA+PKdjYyH6NAh0b
         jRCQ==
X-Forwarded-Encrypted: i=1; AL+hErH2ARVPTCH43HzN21WiBVRpRNybWF2BGuhS5kb3rwBepT3Qnacov1EzYJDbOzkU5Vr1KxtQpGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z97t8FLHEzoYhEwVz8uNDySfxXD4X4AuGdGZqmq5cdbFdK6WIE4
	tj4Njv1qrnbgaUF8/yMYAXHvmNwOTRaUQCmZgMD+omn4LhV95D+Sv0N2I9DhJZPPIDk=
X-Gm-Gg: AZFdTZdw68LIr77n/YUGgNtIcESWJv4mNc3sV6YF7ObpkXkB8tck+TTLRfjukaKW/8s
	pHKg3jL1+LnqTMl2iPMiVPUI4qg3XAf/57T9PYIuLVPRusHRmlxGinL/pcLVkrengDHQMLao7BH
	bVG9bZsZ2BoS/z/6vhKuFlqt/YqSzm6YhAvPN9Nab7o51k+PeWry6Xw2sVsoImYqLCQ0Bzj1XDy
	c6jmbUohVICIPMv/rc7x/wlM/lFpfCH/3hs5xtaB2wQIg9nfiJ+wr6PnZCFJoK57X95Z/y1B3iZ
	a4VVEX557U4y4u0rTrQ1ya5JoKFSkDKtJxWHgJLZ2FA/bUmuV0PPkoHLZ6/zUAbD9qNRsrNoQYa
	SynFrhkho8egYR1+q3MObtperShBwnPicrQUBZCvOGN45RWLC9Wci6LeXJ3u+29Bqq0jqC5SrKA
	lUa49ogNKNYDIGf1d3fB0pu1rWqkw85j/Hwt3U2P5lvepANkPOsyrYTe6IUBpd+g2oqykdKVqhF
	9Cn1oEsr1cWNHNWVJaAVL7VwxSOmwAq0Ur7tjN2qLmMDM01xgkRtuWlMXB5Xy3dLY/L27isLWq8
	zU9AdYxJVSOyWQyPcZh3h4/gBl36V1sRMgR5RauhC4EuoODX75qF9Gyvngq8hY4=
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr101969255e9.22.1797243971845;
        Mon, 14 Dec 2026 02:26:11 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm161805695e9.4.2026.12.14.02.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:26:10 -0800 (PST)
Message-ID: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
Date: Mon, 14 Dec 2026 10:26:06 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
> 
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
> 
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

Just in terms of a patch this is a classic LLMism - too many things 
happening in one patch which should be separated into at least two, if 
not three.

You're trying to fix two regressions here - so each requires an 
individual patch and appropriate Fixes: Cc: stable etc.

---
bod
