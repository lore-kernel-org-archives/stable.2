Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272688;
	b=I/fjyWA8SqJ2p176D6ffyTxuglCDJEg8BURIjURRs9/Z3zke4CzOc6HQi+m5vsiZhrHI
	 i9fJO1/c3kWgvS9jwjegtwnXY7HktoHXPmxJ2mpWXj2EX0p6hv4kCpBQaFtWbshHZrbze
	 ajMfMRrTmsHSTGhP/VrCdEpnTagFRUvZnjBAxwYyFmwrVxCUctgY+HyvQOExN+HKtG95D
	 fdqVN7E1zmnTTebI/9AE1QQKOIb14AfrnPScHrvXW/cJpWitI5Te6Uekb0VvGMWoTFD0E
	 9DymDkHgG7onWclG0BmytgGcAkXc7qIiIisCnuko9XLW+fTQBy+z6NtFnJfUTINg0lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
	b=DAk5a8/5FZoTGFWngaTkHzW/I6Q6GlYaAA5MFXKMgFCg3DjYcpVZ8d7nmOW5ulp9+FdX
	 ID0pD9G9YWZceVIzDx3FLDifI0mAFFUUKUvznOaboBt/hVKSwSkyjLfeZCVHGVY0/OG3w
	 hrrr/efkDpLxOn1U1m6VgeOr0amj4+8B3MZDpnaox5ejdImghtfzxVRv4IkXp9cOOJS2A
	 8sVR++EvvmuT2E8Xc/2w3OArM2sNI0LXHlK12DFxa8NWJ+rmsMR3ho4DZVZMOgyxNORx9
	 MRD071/2u+l8GndTFaLdHIJoTMiaai2nz/i2hPqRKOMxu2PuwGBcVb+yr7qH8a7tenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoaSUDN+;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC91A606A322
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC91A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoaSUDN+
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so14905485ad.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272687; x=1797877487; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=UoaSUDN+mXDNO6qRp+Liq9OAvjkiWDA0FGi/2Y3qw09QPcZYPpBHNq+apL2tfNmBH7
         lWHl+kzG/IoWY3bSpqpj+gkSTWIj5aBPrM7qfIXA06JIirb/4pxb8BKqKcf6+mEz+zy0
         Ra2nxycQbn+x/4RE4iR79RPfVQXHk57F8c0eUrsvgIs6uYkKoyNLzgoFl1YSmKcXE2p7
         QELR9kHCsAJpzfWcfqZyN7psiw7nN6FXasctIPZV3Gi6fSj8uHqP2J0+1KYKjECV8nhF
         tLWKLVm4I3Y1V76tsWDbM0uifohoiqNoTfAeZz1iddRl6RCAs3Bm5OtdKtyHVr/NCWDR
         lYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272687; x=1797877487;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=15n/DR66CJiRUx+4OrZvVct4bvfO0kfFVUAIjjLuKWvRNAd1+7GvwVAXaU51k7ICoT
         6wMUcWpVYMDk7NYn7LIVFXBr150R4GntGvmEsAvP3dw8MBK0M/A9i1yZr20Uz510dW/U
         yTVp+RUAn664gBChDuZFeooR7jAkeUiGZmiSC0xVXIVfsJeqR416ZnA2Hna/wjBKaylt
         Ml2dO0/iFNhMo5waNPZTpsa5BZcNQSt9cEqHOIAQ8EFXZHWrQdYIOo6KMbU4GKzqYwEb
         qkJ+c3AGakTCgSH+tvKOQ6KYWvCNpjf5AM+41MNMg/KmLQN6hyx+L66HSb4xcfzK3gzA
         62fA==
X-Forwarded-Encrypted: i=1; AL+hErHmFKSM+2Geg0vhqzaOaBLtKRWklOceMIPkLtWVpLEgmgqyOXVto3RveG4BhYxiE3GnsQ+kvGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+peGrjfm1JBXpV7cA/ZsJJCGQsvM/KXZRtFrtxuEoRbeB3GgEA
	ojU1NrRTtLMuNHSKtN3lN8CPxMuj5q3xiPNpszJYTtefb1OnG+xXYpzt
X-Gm-Gg: AZFdTZdjAZ8sa9EiwNVk+C0kbzgJWjI0UsgtnscwqJLe0A0wS6JUM7kSvwO2ouGxLah
	FbwlN9hy2SDnlyoFiAau28A2GglqEnStCtLtV3wRHyj8uNT4DB49bGhX9TSIfpTVTq7HB23tH4z
	0vMNkqtCl5HRs59M4n2ccVOGwe8B77XL8wwDyQJPKJzb+mPiOWEQQNtmOzlrvYs+4Npq8Lo1uOL
	zPgQ5/gt/FZBlSIlYISidxE6VZH3CcvJUH4Kmx/IZq1I3UaX8t8cGPVVYrJAWvxChhs1MlNoYkS
	jJPb3/f/lAR7SvVuOtCBBW9Cj2DO4jMEGF3ci1Lf/MORMDsRNBzC0sL8+ZJfkSxxk6BhpuiABJs
	CqZwLMHhLfV3YjO1TEY9iRd+r6tsV8olRxwisTgvgtiOsZdRVTf7ZiQi8gZbUtnHbNd8D+n/9Rz
	ZgmMyaeanmhgpS+nFiMOVkPbWk+vIuEpv6GVzPU54OEWGMyLwGOfjUI1PRb6Ycm7suF/M6kR3RW
	cqM4t9JZDKtLiQNtth3sQVMGcLs7XAzZtrAM887YD9Fy4mXOE7FP4vbRHZ1qyb/DTxGzT1KcGU0
	6fbiUoHX+HH6Q3zkKAe2nr0kqxAsOIYqrklikmDD7WZGX27tNjBSsgSyoexHuKVEykWGJUX4S2n
	uapPSVe+N/PPtj/LbSHqYwxG8gWG7jWptAPZCO8poh4QPqR6CG3dlpebmq70feg==
X-Received: by 2002:a05:6a20:748d:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-422f467581amr6246450637.34.1797272687147;
        Mon, 14 Dec 2026 10:24:47 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:46 -0800 (PST)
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
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156615.57.16967254910521103137.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li wrote:

> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
