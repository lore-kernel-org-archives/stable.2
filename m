Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958752;
	b=guBkzxEN6ilPg6CJ/+bjqUb4RtY9QhE64Bx0FPPqSShzNp2quLGA+hAJYkNGfPps4Y7E
	 mFlu3qcYZ5gOtdAfgdJQc9HfMkmrPlgbPn3tGvgnAH4h735CiUOgLDauS87NtGHK5qe1w
	 ANLOI2TNhYdCHQUlNhzIRaFxbMTvBru+Bd8r1eu1bxxtw82ETBO9ubSmYonSi6d29x7gB
	 MRsY7ZcZYKL1S3PTFNEHTqMc/asULF1/TM1qgvn+v82YHml12PMpNAD1IbD1P88co1Zj5
	 awnLZ/ZBB+4sos1Bqhx+ry5Uzn1It3mDx+cbW1QFCix4MRvyTE7kozEKgAOcSY264YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
	b=IRyXAu5adEk2Bs5ASniqoPu3iB1YcoJbOfw8zHrjOkuq96Qw9dREP/nYB5loTsQQN5CN
	 pnFlX1GdJW82i4LPFGM7XJCM7ABcsssCYfniK8OLFUzYHqc+PWbU175aRR/u7bfjqY0u8
	 klcXk52IYyq5rXEjzCmyrpnAE2w/6ezuav06DvplSnDBKc552mr+EcjUNX4woSs/4B5Jq
	 d4yj+w4/pZ6Jz7DnmgAYJYXQaTcAFNB4v0PMiL9lZIDc0M72fgIdwo/l3UkOSkzAR58Nt
	 w65Qhuhszq4GSCb/gf/4nYrd4+oexgGFJUzmjsadObt39FpQYgkdHC1fUw83rdlHx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CDE606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9901555e9.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797958749; x=1798563549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=eHoEJBIBBqUocEStW5ZZ/AuwUS9fZF0A+B2/0pEZX3XFKWtkqbFz54ZKNFHIKgHIxh
         x15m0wQ8MuAsfuurDxqpnvFecw0FX9gKfQdl2QSyUQK78+uM+PWCJGxI2gonN4i5QnrW
         K8PXkyN5P5X80ck4FT1H03qiSnjj9FDyRtHuwLjexDKJh5VaOnpsgLQegGktWpOZ2jGJ
         +A3uOzlfySgFGfpnhQhkxEBc6MV87wioYdD0lLTqmC13HvViVk4ce/lkLJFXUcBLWxL1
         l8HuJx6Ms64uETW5Jhvfp9sRqmEQyw/mXAfU3O00j12zReqwAbZr8ylcp1BQmnj9xqzq
         pLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958749; x=1798563549;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=Cdea19uEA4jBj6S5Qr12Rqg+lLxQwuZz4WBFeSkOrOJDwBvElXKkJP1JbPZSPtxb3g
         97nkeNE5AnR+IKvUZJz75LSA8gCTRB65JMayOfprP7cQcCftcWWjlF0p2CRtBxpz23S5
         AMfCLv4x3fP+4SYT96ENAE2fqPZz4L1JyVi8Qb2sXSVlmLtufhKtxgVrnUQM12fMCIJ4
         u8V6rvAOA7uQy2UtjnnA+nonHUnklAfaZIVNohwPVMe+ghm6di2+81r85xi4ukyObF6l
         Kvjn6sCBa17X2Kgz8W08dUOTh+NPdcXRRfEtF4IHk4w+/cIgI1wGeCr2vioyM3ch0vFv
         uzzw==
X-Forwarded-Encrypted: i=1; AL+hErGpI1i/mKiGmvziO8JUgwu6EAUGE3Ihq8AkGrOwP+up7sfJNKiGh8eo42DZcGJtYFa7M3QcYak=@vger.kernel.org
X-Gm-Message-State: AB4q+uG01AUdroVpZ+jtGDpEuS8fyz7d4LR3MRpcX1r5DA/4BhQB78Xy
	W7LNgc9o4oPoE8wSdpcG+jISC8zjupuSO4Ch32+HB9j9o/3luUYiQeTszRsnaVkJox0=
X-Gm-Gg: AZFdTZew8MUShVygkoS4nj9IAFnvv1BG3YAHNPedYVXG7A1J03I0cWJYpwUWnoPI2wI
	Evw7D6q3Q1ot31dmvOoiY4vMe/PU5hm/+dfIdCYLprCd02XTFcKQl1d/wO7gqesUQ7NzwNIszz0
	AcUWUznc2GbEmFUiISwjMvR93SQr5CPs0G5ljrY4NMKX7jhQdJsfWguaOCRnfP7le9RYtDtFfTl
	hurnwh/q20QQvUNHGTmlFN1NuVzz7lHwnKF5k6OCbLOwEv5jm0VPJNJtrZS46tkHMklwPEduqVN
	7TvVrBeIm/6n4j+WYWndAE3o3grakabBsWrvkZKmmelymusrcgkDlTmS5GWTSJvfyWQZEFMgjPn
	0hq1zCkPSZiEyvTpK3r4UfSQsD7iJYC6nrijkztzQZQDfNxf4YW4Lw1JXOy+icH0QCPjWv563Pv
	hSq5ijyz2jk9JR87jN1HlA0iT+FXddbSjh6bTef0gXfvGl7wq2+3jK5VmL47JTJpMa+cpoN7lEb
	0LSrejcps7jMHFQaRLt0r4wtgrBEChIaq4TeTHx7YER2rLef6PpUJC/OL3RjBmvAxEFGSwXuoC6
	CuYgJwlE/BnTph7ZinfYW5ph8k9ao2yuT71PnFKxSg6kvzSMi1QROWf/GpJZ4w==
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr51601755e9.6.1797958749336;
        Tue, 22 Dec 2026 08:59:09 -0800 (PST)
Received: from [192.168.0.163] ([51.37.215.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm229193085e9.3.2026.12.22.08.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:59:08 -0800 (PST)
Message-ID: <8fc847e2-d48c-463d-abdb-9815774e8952@linaro.org>
Date: Tue, 22 Dec 2026 16:59:07 +0000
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
Subject: Re: [PATCH v2 1/2] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
 <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 13:41, Loic Poulain wrote:
> __video_try_fmt() unconditionally clamps the requested frame height to
> CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
> lines.
> 
> A line-based node can therefore accept a height of up to 8191 lines
> with buffers only sized for 4096 lines. As pix_mp->height is later used
> to program the VFE write master, the hardware can DMA past the end of
> the buffer and corrupt memory.
> 
> Compute the maximum height once, based on the node type, and use it for
> both the height and the sizeimage clamping.
> 
> Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> Cc: stable@vger.kernel.org
> Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
