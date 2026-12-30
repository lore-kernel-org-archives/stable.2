Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637863;
	b=Qyytopx4rtep2J4UAqGNrQAa21KMFqgVOkSbbNo9agb6txlukuHxlAD5BT0coZe0EtNm
	 shFsg+NBr6sBWXFgQs/vObBx4m9Q1P1h2sNZdoaTFrLEXIUTMNwe0UJzho26yOTh7CWpb
	 B+fnvwGINZIuAzWIJBzK/Bo8rkYnwwHCLuMaCMfB2w+3GepY9jGvBvEVWijgIZZVXaGRb
	 vQTEb4e5IFi7CPSOrSWKSxq2SVpitzxyb25XoNyxWpEBwBGDonxYke8CMGGDFgY8/N/ji
	 lZuhWbKPHtw0SR1RULLATxh+rn8zhkmNdWXgXEjpLy6cLzyR+mpq99vjkR1VaviHcvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
	b=wTbO5CJSDLH2ekON9kLVyjtgKUlFKw0+X770nvZALZfYWaCcw3554wAbDiA+eHRQwyE+
	 SzHqLov7Jgq9b9WNmxMZdUGBKRePJxZznfh1Z/XbLcX48gzCMp/wP0gsPju1yk2En/JdC
	 ZuTlmjgclVkQ5fB2M68BqcHLLvR4MqTPI9lIxUP56HIXOJvxysrSrvdY5PoacxUHPSBFW
	 AVdzlbKsaotU0efrPLtRuvrTLhxelJJ/qIje2gwyAkebHCQnJ/N4ECppSOPEFZPIjKDZR
	 EzQ3zDfgi3q1XccimtyThBaWJprgW49LDbCm08tBYtJkk6JsFXautDAp82RRoY9tyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90412606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90412606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UG4YrdVN
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc95so4552852c88.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637863; x=1799242663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=UG4YrdVNmU8Grhao40YLYTTWSnbo7znbN6ZIixiTBr7t8T/XVzMH7bOx6zwVvErEu2
         itKUiwmWWJVFIxvYC5FJ5bc16lebnYOM247Ila4zuOlcbRA7fQVaQU4KkjiG5pPZrN6k
         shKZEP1AuINlVXmKeV4qLTkMFaIbJ6WbYmulDdOIwOOi3TBQVMpodlpyT6SUfowUl8D0
         4Ly0I1LIwCl+urwokMaWYoDNziPJFx43I4XTI1NVeio6gEPPEn8gHkua94M3HMLn7Iw/
         SWxSkPndvMtWjmy/hPpd9gNbHEKE62E5Xv0F/rHh6FoOCN+GPULELR5Kabaw/jjUsLYF
         lauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637863; x=1799242663;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x72gdE1Xj+O4H4CE9t/4o3VP3HBGCpU1FAxEMaU9Ado=;
        b=m9E5EhcWjJtxhOBdrUVDNmzj9Txo5oieDGwupteKhsFVxbC3L+SnXrT28RkZsrfJt9
         xmMWgq5nlUDPfmaaJcI8uOwne2kwZPvAQ3IDm+HzvoFXehFyK0eKHH5RjAlgL95w0AXp
         Px1YxTDxnO1p7Aw3d2jCuyGUsAyFtzSpwNizuxrcU7Y9PNvdEduttRB7mEu53ALHEz/2
         QR57MmF5aObtz5vxFIhSTVTLEJIn508tFB6ml4bT0+TRrs7ZnPFaZeT+TXsTPzFSj4Af
         nF64HGKr4yMN+N6UIaTBVTvcpNmnAkGHGDjhTB/OzHuHJyzxGmqPJ5q6omQGOanfYWlT
         FGiA==
X-Forwarded-Encrypted: i=1; AL+hErFh6Bbj38xFA+7Qh8GyOZlyjtYtj2GUR3jouD6wx8d45mw8gdcPX8yM6gYDyQ4DvT30c8b4iaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUcqN1PSVjNXXzuV5ZMZsFp63nxBljHhDy2jBfWOgsG9qlL91A
	dg1sy5HdI2NWVvr7DrV3yb4yXSNWeiFRCC91/zR3/X2ob5ikuzgWAAP+JoAjnNyGJI5tFKxbxDE
	vPyQ+k4g=
X-Gm-Gg: AZFdTZfgKCwqLLolQQDcrkpg38dDgoRRDo6HEy88TZxuPDzgyT76WMBIQw7A8OBt6he
	9jLS0RxsDkVhlczAEIbJLjKD37NGB0noWgWSk8fQUQEST4Zivaod6MGB+7rGp7hW/bDq/8AhAH6
	0XjVM1B2vzVMWr1n5NdPLKs7K1fqUdappHhhnNEVIGZFWeC0Zcktah/nVPyuqg0gEX6uIpMXvKL
	Ua8AueVpMh8dUG2jANGRA2fS0/DNxZBVNYxUZ8C5zq+2CWhoke9SUTaAH4RPpc0FCq7M/2ttq1L
	Am1ncGpAq/kGqZDApGBTTkVOnBWNpuar5W5iflqOnlEEYStZPQoY+mfmvv78tvA5rwouAyOTQcO
	CInXvnVcP/aMQ3TtUqv1HXtIdul8GzH4lDiyMLnf8kl5Bg0td/6HIxtXBkfddgW2oJ7619zWyyX
	7E77nrsFpMrdnGBHwXPApaTmS9tdk4K0ixNSVGLj11qZHd29LFJOsli+XHH4tU7PrEXS/cJFt6p
	aUtekQz2ojJ+Z8Y9CTHxzsgxwe2tmGVsc+ueESKcY88g4VptW0vZPN97g0/jMqY45fqKZMJN8a2
	98okQlOZFM7ez9shX7Fu9V9lzHO739znQIMWYd/t/R3JrkNo4lPQBV3EQhXNJF0+xKEeaDGyi3M
	PnPof10Jz1k20GcRxj7Ha34EVi1DxI5OvwPg93fNX5k011q0EIAT6/u2g6H9IyHm9Sx5lVPMd
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr27609521c88.3.1798637862753;
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm98735641c88.14.2026.12.30.05.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bin Luo <luob87709@gmail.com>
Cc: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
References: <179828246311.375.7896022133591245275.null-blk-lbs-oob-v2@b4>
Subject: Re: [PATCH v2] null_blk: clamp cache flush and discard chunks to
 PAGE_SIZE
Message-Id: <179863786193.30787.3263716314845426966.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:41 -0700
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

On Sat, 26 Dec 2026 18:50:35 +0800, Bin Luo wrote:
> Each page tracked in a memory-backed null_blk device's cache and data
> xarrays is a single order-0 page (PAGE_SIZE). Since commit 47dd67532303
> ("block/bdev: lift block size restrictions to 64k") allows logical block
> sizes up to 64K when CONFIG_TRANSPARENT_HUGEPAGE is enabled, dev->blocksize
> can exceed PAGE_SIZE.
> 
> While copy_to_nullb() and copy_from_nullb() clamp each chunk to PAGE_SIZE
> via null_block_span(), two paths still assume dev->blocksize <= PAGE_SIZE:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: clamp cache flush and discard chunks to PAGE_SIZE
      commit: 29979962f7b2a6cfeb7bcfc13f2b9cadbc8d8b88

Best regards,
-- 
Jens Axboe



