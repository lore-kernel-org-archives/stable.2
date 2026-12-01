Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135244;
	b=jHhVcTlxtXj932D4b7cuNQx/vpNmPdfHUOHw5MFu/lZ4ju9Dtp8d2ZBn6r0l3GlHstvt
	 Z4bXmKvL8InnoyczjHUKjrNQ0xncsfPCViv0H/9dIAWMvk3uN/56wYFkfzMsGUBPpViym
	 S9OZg7EHBrPceV8MSOE+9KNEGtB/fRS145HMQXHlz+Id0Ni3BCM+Lho3s0EW1VjdjSzqu
	 b5euaP3G4t4uOWCecrK7RDaO3xMmWW9D3sS9jjAU648kSeyENv/x3nECLlfN4zm+g0vJI
	 keAgkHG3NkOUGA15wZHH4QWjakiIapONRAnUVTLhWbbnCV5V2dGS6kFl2LNlm+Cgqqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
	b=XTslnCrA6DoNgmPmEs5DJzzM4+t43PuSrfVZwcfhx7vLiqEXhekHOnVoNJvx3cw6Ux35
	 LHpyXxYQJGaAVcBKMmIXIviayA8nOJu4YdvuGhkdhftDE+5R6/ntPpLF4l/hgNfUv3dDM
	 O3d4QZAMszzH9pZ9SeANhNXNEsz9cgNhfHQQaxkldsRzgWREc7p60yhUF6wJS1SsMMfoE
	 3l+tLUL6eRaTs69vc7I7tOQOK6OQVJ724Qiz140ci0QUNEjgNzQFXGoys5f6P7ZZaa0xW
	 8aI6jiuNfz4Z3DvATVSaI707d3FMm3h/VNyn5hgoeFO8oqRLJ1N/72EU7S3L38nEqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EE2606A695
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EE2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAOh1ADF
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a26so1019479e87.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 06:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796135242; x=1796740042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=hAOh1ADFo3gSnycvt91m4FkxCQl79t3DT1BibgG+eRV4LqCpRWN9kk9i3DO6cRG5+E
         dXuHkO1ie4zmlCM+/4fr8aVEaJVwqlTxjZUGJa/lFVcI/qbM1phRxsZK+FNrsbhiJ1hh
         W0e8ZtqDiKQopO1bqvQMA0FoIVuoshvMyP+mB7c0WGodIL+rT98HMwaNE/p+5mDirLMH
         I/bEnxLelEHxYZk2beyVitZ7tGMljfok56NpZhj2rskPJfA3H+PIFfxZNvVG8+rOhS9Q
         iVf0GR1IRuthNGx1iSush0zh+z/moAd6iZuTmYxO/mgYlopHHPRGYnVU/nmI3LtVDqrt
         T/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135242; x=1796740042;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=De9bjO4vyCO0Y1kCqiqaePMj7Hqo5xbjQosSio22zuI=;
        b=FMi523BGTHkfZUFv4TrsX1fc7+koe6joMhOITBcZ4b6KqPN0ApqO5e2S/zr8ox+/+W
         pHSWheQcy7V8wz+n217Rjc2GEErtBkvd8iVQUNHRt8PPgBLaiYVa5EYKTi506W3AzR3W
         6KRGouTfvGHR29OAxTmsKYfO16EvHEprjvyaM0vWy3vQIUtwLGPOQOGH0i9lMyJR8sMd
         3xNF1my7kWpBzjYfPzB0xrkY3a1XLNXvF21g5vaWA5BibPpLhXJQrXKENwXhsXpzFyuW
         UFpjGx2AXevOhIQkq01VGlievNMka7rfmSu9FGLwmF0rl1DLgw4pEK3nWc/bIoV9ELa9
         sYfw==
X-Forwarded-Encrypted: i=1; AL+hErG+lF4ZdU6lK81jdGRj2BtMyUYMHDq+/5P32I7PRFRRo5iYMQ2CQBWagMET4Z32p50zLXFaos4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hYkgYpAbNkdzfPOnXOqCoMNkIMVeqtOB5wX4C6wF1WC6wcsYo
	qOZcoXQjTKdTdd/UchoUG6eaHQJtP/3ZhpH+eb9CjlmMm2DKbPtR8QXbO0QtkjaVH1Q=
X-Gm-Gg: AZFdTZdnVNO2c6eSFUy5newCHqxfuf1Ao6q+cSBb2FtkdOXcX4lWCog2xpGAxLav5fY
	DdZ/YfoaP4Mo3xhKtGsUR0T2zVju8GtmXyGi+IZ2Fsfp9wCM9vStSVxhO/pIUG50wnprc6GgZx4
	zF6hb7gA2U+Y2T3Zy6uF5aTdgNgFtKt+dzPBaE9D+awF0QCeHCEaXVA1ZbAV82iicQgI14/QqZb
	9+pnHwDa+g0XZfwzAyGUj781mPssTSlO2UMVtrPrim90uBwQLRW2Ui9N149LNOadyYmamseUPak
	CHAOOgTnbgWobTAoFCtak0QtnAhx4+O9tb8Rz1c1F/WfmB8wNvEeZCJVnk5YxQyos/q6RkZQcWQ
	hccVLc1C4Noe2QOcv+syd6R0tTpL1eH7OUH6JchFmlT1NbsnNP2rMijYxDXs+vg/qdUAfvAuDEx
	yJzNi2G/yuQGEVzq/l7QMWR7Zh74MA4VIZJc1Bw932Buzp46TIEUJTx4SJnEf7car/i1l6Bwbt6
	4yDNLRQBqTMZKJ69ldqbtA7Eq0I/DkRK0pBfCPP/QCQeblb0+/oNErgPer+j9TQAuEjTIL3i4HS
	Mxp4tdiTdxV+I79DvUq1P1cv1LANvAoGKYESScCh+DShZIEKRHLWPRkv8SYOK95G645UIecvX6u
	rVeJEuA==
X-Received: by 2002:a05:6512:6719:b0:5bf:ba43:fa67 with SMTP id 2adb3069b0e04-5c1bc935c91mr11036684e87.6.1796135242151;
        Tue, 01 Dec 2026 06:27:22 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd018b3asm9010037e87.32.2026.12.01.06.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:27:21 -0800 (PST)
Message-ID: <02cca4bd-b57c-4a3a-aaee-8f50e85cdd57@linaro.org>
Date: Tue, 1 Dec 2026 16:27:20 +0200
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
Subject: Re: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for
 PLL sourced RCGs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rajendra Nayak <quic_rjendra@quicinc.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 11:24, Wenmeng Liu wrote:
> The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
> parented to their PLL after being disabled. Once that PLL is off and the
> clock controller has runtime suspended, they are not restored on the
> next use.
> 
> Use clk_rcg2_shared_ops for them, so they are parked on XO while
> disabled, matching the other PLL sourced RCGs in this driver and the
> same clocks in the X1P42100 camcc driver.
> 
> Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
