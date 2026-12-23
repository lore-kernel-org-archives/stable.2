Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998910;
	b=DexE4mquD9BnimqaIZaUPNQ6Xam/AGLkIjITZkZd53a08wvBPinBaSN4OU6yOD+j9Y9G
	 8p0mpqjQhk+aY5wkvxBL8WIPNisjWaGX6572Nw1Pu2PqcCfpVl9whcSbUFLGNnS6N1SzI
	 ReX5U40LHdRKzajah9Xmy20PzDJTchjLgbz+kTVdSeIOsL80XjqqwPdGx/KKDSHxdypgZ
	 zHxk+DP4NZDHIIQqYADoP0J2ixf0MnxRPCf9HDFYs8qzJoNTyOR68ETNLADcQR8zbVSho
	 ckh7zUBMB4FO+rdhzl3PI81IXdH61ahJs/e7p9W2xQrlAeCo5fMTbGdcrcn3FKSWUbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
	b=hG2R9hqYbZ75ncYgWXTVeRGIBsu7fp1Dg6xyvTLFTmE+QjBN/l90uKdFnU4ah7K2ONdA
	 Ijn2v5ofNVrOzy/S/m7oulErNeZQnC4F6N48wp8e4yxnKSA7BkglWiHJMMfjCSPytMOhq
	 6YG4a0OPywUJ9CNLxLVe5WU/hf3Z3GjU9SO6sV5GYSwf3c1ShRqmdUV2Ybz+nuHUpj7/v
	 Hf2/w5KWznR4r9G6gXFITc+Vz6WyKhvgdnogphW+dftL1sbnzs2KjwObIflrx5uuu2WX6
	 tmWnF+xa9YjpIwC0NiA8WLyJfZs1p8FyXFL1wqQVsC57TfhGNwXfrTQ51jUfCbsKnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D260606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 04:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D260606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso2726382eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998909; x=1798603709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=g12viicek645aeEZ9AmcTCuRqAnUCLFzqNa3dbGRJPKk9K8ILdB3qmDzv0id55MTjB
         2dhq/XNrQl0rgHvUmBid9kpWhp+x62aAQPggjcMeZLB3/vUJQsEDCqIysT/o5jNx0j/j
         zfWgJgq7fc+Y2BYZwZ9ViEq6qeGnhi0sJczMSN1ZfxU2rk14MIdCanEdsYTC+xhRRKla
         0l68a8vMCKlGsAIbgGtAvMIXGookoUAA9clt/hWOh9R29aH/lyRXWs40ogdRlC8ZbQnS
         bJkG+dlTSjQzM7PkrilGnSCfd97yvrjuirLLuIG01mO/zWQHcawkKgGB6/y84AL06/tp
         4nYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998909; x=1798603709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=xmIrEA7fNiB9e5kgRww3uYL8VfCy0I/QH7km31Edkb9n84jHh9OAsU65Er6RKJL+74
         a+1VkaFsT4pU7gvysnZPlVx2ZnbHa7SrK37DrZUXOk/80M5+bLMLXu3/OCWv4cse0oUL
         dNLcjAYvfbIWWcV2XvT2/9yxZvNo5DkHlOas/BqXTDGNvYu6JH5EbzwRoFHgLqTpg+aH
         Gvfvs24KsZc4XIE+N9JXHDpz3WhJDdSGPvo7VPJ790m3poAEwVaoDmWn7eohpBMxCGeL
         ji3F/RGdBezBSFbUVzhVN83HywithtiuGke7/veDTZNO/g7Xi5/txk8wBN1obYdwuOmL
         OUfw==
X-Forwarded-Encrypted: i=1; AL+hErEaH+WBm9ThVl8B8175EjAljxvfiR31hhoWT5ckUgTd096dDDRZUWHChNXjER2EsABalQKTnG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRcJxpptsUR/ogRayvYJYfms9YQpnrP/xIGn2NRAb9Qo/32tX0
	kCEiZrgiC5QR0bQwHXdW6RxxPLCchGJpSCUDAXWsKDIFhE1h4YBk3XpCmIlYv7zTFoY=
X-Gm-Gg: AZFdTZfu7Fsauq1+NVWH7gLp1eIpWfLaUM1Py2jIxN6xI6Ild6OonUwpHX4z335khUp
	PZy6v2WViygc0eqSzUIQVgkmdKlA3L59QwXbjsDQkGVPzvtcdBjtTKtktgImz9vxeN6KKc31LsV
	S4SDqdHtOt507SNsjZCPvEffR8zJYnuKS8h8FGfH/5d8JWt6dmr07iz/5ZDI7qdMCi6QV2YfJEp
	rqFPYgHU4QPiwP8qkTOeNk1idJ6EzEN3uxXqabC+sOiKmbpyNFx2m8+4wIUhldmvtkGnpwah4yW
	NKxpWfGgnQDgf49CBG+PXWVxtXdwVHOWpjNek7tVogzscImcMwuGLkUeDLqy0eB3zB0NeeRSHSC
	fY8j0pt07VImnqyZOiNN6/5iPCV4RPimAHWcF4bSyCbQ5u9D7yXVwoRjV4xGh5HHzVP0bzZOk4j
	kJVknVHQUNfJ9cRGhlw5AOV006pcfrvOf5JM/dkJnuf8obAg66/S3phI/FZhI5EQ3MQ1aHt64M8
	7D/yLfnkVdCNeeMY9pQ1Tq2j9PLSrTETMuianwZ7Kw4pl+JTIbZjbFKummAgwyaJNAm9BVhUvom
	s9liMau/2jY7gM6Ag038cve3IxurF9OD1uydASVjEGTqsKpaq2jtT2CQm5uW8rXWrJuTFpwR/H9
	LLhTmcnTHn/9zW4DvIN7w8bp1LpxILTWM4mQStbcbQP+JF4kmvoBSm9g8NR0LGzN2HA8UYVbQ
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr3527347c88.29.1797998908658;
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36563742c88.12.2026.12.22.20.08.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Message-ID: <78ce2480-ec66-44eb-8aa7-2d7a994a74f8@kernel.dk>
Date: Tue, 22 Dec 2026 21:08:27 -0700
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
Subject: Re: [PATCH] block, bfq: fix null pointer dereference in
 bfq_end_wr_async()
To: zzallirog@gmail.com, Yu Kuai <yukuai@fygo.io>
Cc: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>,
 Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:59 PM, zzallirog via B4 Relay wrote:
> Found with the help of an AI coding assistant (Claude).

No need to put that in there, if you want to put it in there put it
after the '---' at least. Not relevant for a commit message.

> Fixes: 5e9220389920 ("blk-cgroup: skip dying blkg in blkcg_activate_policy()")
> Cc: stable@vger.kernel.org
> Signed-off-by: zzallirog <zzallirog@gmail.com>

Haven't looked at the patch yet, but with this kind of SOB it can't be
applied anyway. Needs to be a real identify.

-- 
Jens Axboe
