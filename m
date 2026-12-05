Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434222;
	b=o4Kl3FOdgfmzU1rBDPOwQf4zc6JaQlbfUZnnh0VETNa13HsSuDYMfs13RBP5XAJJVtU4
	 98lvZj4N3OborQ7JN5BDRlPt0YtgQYjze3KIrdqXW9GHOPnWeM18AgwRx+0uoeoE+krV0
	 H81lsSF2SqvC19jFvw+cWsXzxP8GI7oEAjQeMaUH9NAZjFsQ0nfiFpYgLiRCfSfmn4M3+
	 8F+J42BB2QJRvH25Es9qTI8cVsgjBATLjZlzQ8b5NjEYmDctL0EzD5Qa9aTkO2z2a3n3w
	 lSfGdzFDQb/7tcp2EmQ/dHMDHmqJYpwqGhfC3Z8T/f5m52a3pteoT4e7LGLzxOvm2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
	b=2O/G8uXsQs+8xlavs2/UMEcRzetTH55oqZZIApDn4gDHEDQNNBk1vi4SifFhGkaiKKoa
	 1v3WF7bKydRx5XCDzMrJlHAOPzE5CmOKRByr6FGFB5FXG8eiWb9ILXrNNOQLI6C7z15vj
	 d2u+PQc7q/Y/FXIsIwkkWcJfbhSWAqwbyVGWNktjCQHm4OfBe4VKTJJmlSP0ldswdEk9j
	 2oj/blFD7TleyMYEmLAd664Cmc6aiCjOiaATYtzDmeE4OT/Fi+O/S3f7rjjjlWzuNysyY
	 kC1DmC/ymETfxlVXdqPdiu8bHPkWg8lkaecWjjkRkUUeed0KY81JFZZRtF+0H1Q3UkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4FC606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so13955615e9.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796434220; x=1797039020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=wi6wnbot8Bycw5YGKwpD5Amou7qfO3VY0ZZSdgkIfXrn6Q1zVo30A/d5Gs8890tBYp
         vxt6PRrabhiG5cFBu3BEiGX+1N74FVr+R7ig1+eJbqwbgkVcWhhwZO6C8xXygWS9LqLa
         zwNIl9IYZkMTCQvc6HtUVp8lBQii3GhghOk6ClAjQer0zTlwShk23Rw//TT8rCx1rFPu
         R1l22N7fUoPiDGV6DPLaRP+VM5xF+SMfCL55jsgHa9vRPo+drAQZYBuOiGyjConUMr5H
         EqTQx+nzdppWnnkHNovHSEd3U1QFVcW+N3mB11II8RqKSL5dVg+KoQnrmqM0EACTTwhV
         bXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434220; x=1797039020;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=vso7wAPIJVQXbT7IGqJfeW857WErZaSxAWAG1ATTQ2QvUadcpf2AypKK+PfydNug9e
         yudTQiG5xmGroLyHBUB/X+slroV5LoNEdDjC0SDJlqLgzNFop7BnqlFzhNst2ts+sPzq
         vbV0kpLOcWVTad1/k5eiO8JJTkxPmbBluqo/lEC/iFDZUdnXvXmCbWNsYBpnIeeMLYRy
         X6BxOx2VafGQ+kQTP1JncwkxFlenOWUtEeuvPRHjjsHjBQz84UDyVqXvSRWZCQ+g5OeR
         wGNKQaHr0DzlP+w2ikSET4vtxt16aRGxZaPY6SRUyLSmKLXs/BqMRoAcm5+KxJv05icG
         vMxw==
X-Forwarded-Encrypted: i=1; AL+hErE9N3iiYMyPdEjfQYTbFFGRa956rJUteSGqbvGHdJTWjQWZRNsFpvF+GJorHYjqU3TlgbxSgz8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+22okoJD/duKSXBOqfDqRMbDV4hTz5sFHvDwKIN7GgnlO7iFHn
	P46kVl0o/ghKpLZEA1rmQETK/rOYYoXhe7661yM3FSQ6q9pJ2pR0PwI/2UK7Sl0DTgA=
X-Gm-Gg: AZFdTZdnzhXn7mKI4xhCA4JxCpkt1dc4RckEuBnckmbnnwCYalS1QfpL6BWd74toYAH
	6wuXdL169+w83OtsQSJh3qWt0jKeg+2ZV0t7bpk8cUBiEU3JLx2MEDyWJU2P3712ZvX7AFg4+jq
	xpYVyXyLILzozinE+g4zfpOoPcpb/X09Edk/JI29LR96ZYUc2HkV9VaVzWBwhKMg4E8EySeng4L
	RKXJqmhhC1WHPYMXpOnx3XEaDUpZzJpwNitnhB78Rolbg5UIb/AST7bFcj3B5T50BxQEw0lGlgP
	IXFtRGcRqByuJ4BCjbQ1iX/77kzbamh4M0NyyTF5qoQ0kEjiIDVE0DmMK9d3Wr8Hqizw3LnPEt+
	QgOrmTnKDTuWv5rXyM7HG8dNoM8xVLXXu6eJICV9qnfEfVulOHyRz97LHHKuqbDfY7BU/3WfH0j
	hgSKkMlcRGdGNBlDWg3LJLj0IOtn5tstz5qpIaR7SKIfCKDW7TaStPlIl/0QFSZUQWDxb+I1z+R
	JTicN6gxtdjj46Z78M5aF0apBaHWyxSZTG9c3ErPtfEP9HBp7/mnHLA52N+y/jGXNp2/2FFAO9s
	ufv6sdneZOdzJKcKjuH3PvP3qfxyr2fuUDSIXU5/7w==
X-Received: by 2002:a05:600c:4692:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bbeb8d0d50mr64142825e9.33.1796434220244;
        Fri, 04 Dec 2026 17:30:20 -0800 (PST)
Received: from [192.168.0.167] ([51.37.159.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm96579745e9.12.2026.12.04.17.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:30:19 -0800 (PST)
Message-ID: <0686e307-54c8-479a-b31c-452c08ce91ec@linaro.org>
Date: Sat, 5 Dec 2026 01:30:18 +0000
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
Subject: Re: [PATCH] media: venus: venc: avoid modulo by zero when computing
 B-frames
To: Shirong Zhao <shxzhaosr@163.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <7yK4V_5w_GpbM68N3qSQIxr5uIGt0iGRwvrEeUhsQeCvlpB1I2KIcTgCumLlmmJwavDsk-AhtEqCkPEJckTYzw==@protonmail.internalid>
 <20261205012440.140-1-shxzhaosr@163.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261205012440.140-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 01:24, Shirong Zhao wrote:
> venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
> b = p = half and runs
> 
> 	for (; b <= gop_size - 1; b++, p--) {
> 		if (b % p)
> 			...
> 
> p decreases by one per iteration while b increases.  For small GOP sizes
> p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
> kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
> with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
> V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
> V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
> trigger it through the V4L2 control API.
> 
> Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
> the existing !found path then rejects the configuration.
> 
> Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>   drivers/media/platform/qcom/venus/venc_ctrls.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
> index 4d36c44..49f3d62 100644
> --- a/drivers/media/platform/qcom/venus/venc_ctrls.c
> +++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
> @@ -40,7 +40,13 @@ static int venc_calc_bpframes(u32 gop_size, u32 conseq_b, u32 *bf, u32 *pf)
> 
>   	b = p = half;
> 
> -	for (; b <= gop_size - 1; b++, p--) {
> +	/*
> +	 * p starts at half and decreases by one each iteration.  For small GOP
> +	 * sizes it reaches 0 while b <= gop_size - 1, and the modulo below would
> +	 * then be b % 0.  Stop the loop before that; a layout that needs p == 0
> +	 * cannot be satisfied anyway and is rejected below.
> +	 */

The commit log is enough.

> +	for (; b <= gop_size - 1 && p; b++, p--) {
>   		if (b % p)
>   			continue;
> 
> --
> 2.53.0

Once fixed.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

