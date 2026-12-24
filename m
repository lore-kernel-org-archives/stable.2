Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119987;
	b=UaRTKU1OaheT1IjFQCjPTT/gD/xJNNisvtBwhCNbByucTvu2+pz4qyAOgMUzBF5kKf66
	 77qZX6cmaMsGukmK7ownm3pI2VFSTJ7t0gkzeRpLI+YGzfQS3ZZ4iU0KETECr1YAOUVuU
	 7KPMMiOBGu7D9hX0iX6lgAdq2ge9kwGtUTg4qO3NhCgWFeQV6bCiBZD8zOOeZVmQHt4uc
	 7xCQI7i8ZDuH0cv8HgOKokf/zzqMGr6KjxgIxGX/G6DTsuQJ2vNb+1fL5z2/r7UlUuRE7
	 hkicOoiObAD511pL+WYCVcJ71eWIx3Tizga6u9hrtTfNZpT1pdboV0iQwGYHXOqCp4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
	b=tXEWvqjYSflviu5VaPU9i+PjwDWqITCyUlKi7Okp9ZHOZSRSt7y08lL8RX7rXxJh7E1E
	 fECGtmX1HchSi5t87XfauhPlQ7niAfWuPi+wePZ8TtT74fw3LgqYywzhKB8V/fh47TqwD
	 eFPTqySx/R27Hl3G6LUIGA4pMu9XoKX4EEtZG5QrSrtqdUYQOluyox4zHpC1b4OIOZmga
	 jo7uiy86T9gvoXmNsmve+xq6Mqsn+XE60KRRIlBhVeNLKALMyllqb2UC1E3ISNgN3cl1k
	 DHi/HW4hem5dReEINeaOoy2kA9sA93Pz0Uf1hK4pal/8y7BorARK+YLrxQ4xWxgt5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13C9606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rzkrJU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so22291105e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119985; x=1798724785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=d2rzkrJUDK937oY5/dpTWYgI/yQrPdjDNlK8mmHjwH54gA9Tdn/W75zJW5hLyeU35v
         DKRh8IOVF7l9UhfCLyZaMyAg7R+3awNBkuoHbdApSsH2BXLNq5MFmto4CeBdoFIuXUKb
         uLaoPGH3rh9zz1bXvh2cZMGkG+d/DEqCxifoJTJ9zS48b48isXxh4L2U048EQbhX+uCA
         HUob8l83L2yh/BwDX9/9AaJA8U3nssgzVDDWMtD31GSNBq4P9+o0GpgAdtWX4wOE7oF5
         EC8VThkGtF5TzaimeBB+7S6RQ3rqBvR4dFYW6RMz1ijWtziGv3ZE44B0Q65ykwmMgCQ6
         lYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119985; x=1798724785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hw7QbH1DwGgMbHYN1PPEuXXBLbnguuh3eCtoob3YeOU=;
        b=1VF0Byjvz6/7zseRuFvhdo62Pbav9jfSf7pv6rdMkioP04id0PT0T1dOHRag0ixAgB
         iSrj41Owmmc3dBW201ZKAnWwIk62lYWjiy5Ci5czJSJamwSirnlVWAaN36il75KpcImI
         Wg7omrOMGRy01jvWNme9fY7OR8pJoj0LHFpwdLy71nHL1ucxgsPZFA2QP2HTrl82e2yG
         qeyRRY9UqqozR9a1mJPt6V7QmOdXdnl2g02NJhvESq4f8mMRAbV+rUx2j5H74iHn8fPr
         ZSXp131LzeHixBPG3jZRY11SOFt1wy0epeyOonmp1BCxINtVbjJtiTlecLYLMEj6hjvj
         f6lw==
X-Forwarded-Encrypted: i=1; AL+hErEohXVCgfp9WbBRTF5QnthTUXgQ2jQY4x3uCcWnnrwKatv8tyCG1Zi/EpW75N9ysA+TZrJRbwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1qVhC4kql6BrQBb9DuD6BqH+zaNN4SgyGPRLlb1lBiPZKyDSf
	mAqETKSnn8OWGvIqNWeCvY+hO7YCZri1k8o5/2Oygb30NlLvIdS32kmH
X-Gm-Gg: AZFdTZci6ibYFOGdraRex1w/CoV8rY2pWMAGGG/qm70UPzGg1BopYnH60weHxdI0CqD
	CC6PvPiBo/j358/k+Ltysc5fR6P+STJ5Jdb1s2cyQImV7Al6OnEudL5PzBfA+vrXGmMD0IQIHHQ
	qyxjLNTADx/aZTT28QEChHVaMWOKoDuH6UhpGyg3wm5b2rCmULzJKXvzR4QY7riPrvwLb1/4YRG
	rv7nfJy0EvOzKNpuz17dWS6LViIsaOhbahQ67KsuplEjeZC8HYEQV4XkTFB6L+Z5LK6obMNz7h6
	/3WdvOZc+tK5cVKEmaKMXwuJoQ/z91IugIXuO48UnyIC7Sfdg/OlRZrjRCzz79SdKCTvMpEBHIs
	oN9RUO625CFkpfiDm9ocAr2WQD89YluBdKZFhKvmxIAVHF/TbJP8sclCz2DadNYevw2qJmtMoYg
	w+JkXS4hSXEVH67iknPkXORDoy0Ii7Jmqn6WAvzNSNqQfLIS07ahWnuQsiBDQsRqwWeEyPFftTS
	FKpjAesY9dUrbsA4CAdT3fbAEUOwXoKZNE0q5tEVvf4BEchZugQxnquqCey+ANb4hZem5mkHwbQ
	rLociE6s2b7h8KhTp+SECvmEtLQt8F1L8b6RZ9lcdwNgU6MbgDDstn2gpkMT0VsUgMKcpHwY5bF
	nGzzhh8sDrBrhAzvgzbbOvwSgOf/Y
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr173161805e9.30.1798119985056;
        Thu, 24 Dec 2026 05:46:25 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm325789435e9.1.2026.12.24.05.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:46:24 -0800 (PST)
Message-ID: <3607e74a-f9dd-4d85-a32e-c68d59fc44f4@gmail.com>
Date: Thu, 24 Dec 2026 14:46:24 +0100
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
Subject: Re: [PATCH net 2/2] ipv6: sr: fix entries missing from HMAC dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-3-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> seg6_genl_dumphmac() takes the next entry from the hash table walk before
> it knows that it fits in the skb. When it does not fit, the walk has
> already moved past it, so the next call continues with the entry after
> it. One entry is lost at every skb boundary, and the dump still reports
> success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds 400 HMAC keys over generic netlink in a new network namespace,
> dumps them and compares the key IDs. With a 32 KB receive buffer 399
> keys were dumped, with a 4 KB buffer 390. With this change all 400 are
> dumped in both cases.
> 
> Fixes: 4f4853dc1c9c ("ipv6: sr: implement API to control SR HMAC structure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
