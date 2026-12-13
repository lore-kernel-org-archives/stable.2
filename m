Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166227;
	b=s0WfloiMM2Jsmxy0/cSNF8ckV6/wYbnuCCX0icEDKUvzXQ1ZU0aZXRJCtkNi9ejSOI8I
	 PSRS4FdMWEqUhqPTu+naOoxcRPsqh2MMUNFrZbZG35iAOTAfozJBrGBHBxp1cFWldnCqK
	 Y0Yv6U0+9bh3c+XzZHC350hQjXml3Iv+hOBu0WBpn/9CPrB0jzAS3oliBlxOR3EhsPThH
	 jZRuJ6WBDawX6GpXd+D14BzIxCHCJmVEvgp4AEoS3DolQeEXxM/oDsxLEzedyqYaY2EYV
	 tcCM4xSC8XgrYBRoLdVTqflJzq0gc1vec2Pbo/Vh5VrWSy2AqNvg+knbeRPbhR7ySMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
	b=owW3xk4f4wRDXCSV2tNKBreNGcCKhO8TFWM9cEWx9xDddePqzxXbS8FuNdhvHwHpuVB0
	 zpUv4pLxBIdhE4C2nreGsXr5mBo6b1UqeFOdC/Mtepl7OcaHHmGKAVtyK50VmrpTEIxyr
	 cTrC7CzsZC4QpHKeIofKDIx5pJzhiydSjkGwUQBfuWRw9KccsGbN+4/ZYjZWLPrk2dSBq
	 TCXdUD0LFfxo7C1O0TLEPZKxPEsu2rK5xur4jgZ//0gVUU/N5K6rupK0jyGfp2GE7IDEc
	 kGpeC60tuL8tFCNLJ/HF9dY+kG7HPZIbukPHeyyVCwzJpK8nsDlz8NH4KjVfQ8/83sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEA8606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso1953214eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797166225; x=1797771025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=rRaYlQ6Lsg/UUyJKuaznvJYPorCJ24h0wkPKfei6L3vE6nN6ff+SA3vhb4doDkahAr
         sDjj3+GXfoP8t2A5pZAnsMRxrMfCs5ICkBm0z6n+4ikWAG8+hsEbFBqVf+ZqLWP0fYbM
         t8COSWHtiRYxvgmvZuHugxs+ErugFMKYdl7ZB8S8JNYEY0o45n0tL7ZY8w3i/EvaKAQz
         uBxxkH29TEWMtBjmMuHybtsd3xnwrTCdd2qQiNupt+ZTViDx9vY/jkMZnZEzSBLqWIB6
         yiUG5dRfVnVeHnd7YHTHVJlMX2mOlYRNoXCiT9Fr4PaQwrTnEThhtVW6YrPFSGz1B/Al
         CJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166225; x=1797771025;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=eEBYOy/6Ivw6plFvTbwlkej1HUgREl/TBm4S/WrNJSyWwQm6Y4YJGAhprwCdgGMJGW
         5XAJRY3kjyHY/09LhN7WZ4iag0H8RUlWdri5lXpAIRIkYU6DGVDezAgUryu2liJmpUvg
         K6QHDJ9VP6Ly6L1HVT2EtFbnZf3kp5Cj4LZC5qIIOHItGdLoaZCnCqYnWNymYkC6aRjb
         nHKOb3LFu5SEWUBk40mm6QMWtmqMUEiy7kb7UghHQuWgMVWsoGjzlJmBee2T9qsarYKZ
         cs3nDf7Gj+YrX0wednAzae1SBiWMsAj1iWMZbq5N0JmnmG6fpVLnVQnmy7tfraPGppb9
         lKMg==
X-Forwarded-Encrypted: i=1; AL+hErG/vfI5BfOvspkP1+6psRR+M6JofWt/ZDqHKgUu9Jd+WvA9xM1VinnvZ77U83xMBZHv/epbBfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXhE0nzDkntK37saGlrem1poINFN9szOEpu5rO/2JmCEAnLPWQ
	DU6iVh0Et/LbblIOvuUOcmcAwAAQ2wpEgyQ+IdL4DfihATxtwJtG8OxZNd2D7V9serE4/3JDxWb
	CZR5MsNY=
X-Gm-Gg: AZFdTZdpFJDhhqhTzKi/buU+jmboqH5Z3M+Fnn+prMGThW2uRKiN32ShU5vLPUcohh/
	JBvs/wi+i0f0lwkc47G6nnjwIkaKaC+WO4z99GIA4ud51XgacG1qf4jeC/qeFiiog0CsMWL05Oz
	1/TxpH+zh7WkRaqTRs5Qkvd6kREvulU5qscpm3THBO/cQBel5w6lsiR+i4AvbtzppjT1L6kG4Gd
	yqx/q3jmKDi/262qTFJRW0DQh/138Cc4YLFefddCaImCL/avOrPkBLWLw8WTAQ13kZz3FgymS3P
	jg/Y/MCYOmUnxuTACAF07OQXvs6+Jv1Xq7Zfaaay+36be28MHDrJ+YhxdnvWqsmNQ3tvnmTssGG
	xU91E96jARtNluU0Dogu1Nh7JhqSPIjZTmM0jMRtx/UxJTXSKRb7tPQdBp5hyfvDDzoHfM7mV2X
	ooD4Ol+dr1zruEU0HFJ1kuaCEWG850uDvDUSbHdwKvOLPhVJvDIFJJtPcL+L4p4PkB8tMahDDut
	GSXagly5yfT+PXSI7zAP54x/W5DNeHkBJViEC5oCZJioG1p1NE3GSoEWhsJojBE25/tvgjwHx3l
	ht61f1bCiScbTSBpcDCQ9zEraoyML0vOXQ+YaqliO5yyC0J0LJL9llPd+uFnNmlvyCUMPyn30DQ
	8t1GUS0nxNGLzBi46SzOBgYFJxrUHCBi1sxQMNZCAjOx8XxMV
X-Received: by 2002:a05:7300:b507:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389f4c7d6f2mr5899575eec.11.1797166224902;
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm19708155eec.3.2026.12.13.04.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
References: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
Subject: Re: [PATCH] io_uring: avoid 32-bit overflow of min_wait_usec in
 io_get_ext_arg()
Message-Id: <179716622377.225594.17008682763273897189.b4-ty@b4>
Date: Sun, 13 Dec 2026 05:50:23 -0700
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


On Sun, 13 Dec 2026 12:08:14 +0800, Jingyi Sun wrote:
> In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
> space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
> 32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
> 32-bit arithmetic before widening to ktime_t (s64).
> 
> For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
> wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
> ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
> and causes io_uring_enter() to return -ETIME after ~1 ms instead of
> waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).
> 
> [...]

Applied, thanks!

[1/1] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
      commit: 6b1e08b9a4be08fcdf014844193469a12eabbac9

Best regards,
-- 
Jens Axboe



