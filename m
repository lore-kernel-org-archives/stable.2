Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670988;
	b=voczJR+5gl62kWx076dx+86S/cLEXZChbgrkgiRfohn7hAVHv3jtshnf4ipmXSHdhRTo
	 1iz0LrNnDS3p3XjXTq4l0KOwu3H4MFALgt/TGh8VlpcRm6JSSvpYzVsyMr3wnH/qnrHqZ
	 p8YYVcjoNBvT074LSnhcm86Dk7406q4MWuclnOqXLt19VDtgW32UKoPm22OdMc00c2hhI
	 Zcr4afJsDujpV1h5tbAo0IAxvkk1VQjtflQRSXmWy9UmaSJLOIxzTDNZJ4l5aDkerDVSg
	 y4hwizynml3IjuPMdp/8AyjbBUioZJgTgLyOuuF5G4UyeWbcNnYIm2rbzIK/atnxibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
	b=L3EeQw+FqBrqRVSJMBvLx7f2pTcOKv5LqLCjfFlmwB3ZdikETFtYQfkN1ut0AnWR91nE
	 HMRRKx88wXsv/bdnGtMrQdEqm9mTzBNV/ern7RJ/DLUtqum8Ubi2Y9W2t9VyMW7gnzDta
	 wNy63a5OZvnJxQjdepuVblZnBAi2mPmsETpufkU3i0EV8j7JxMt7lCdpADk1C3GHG6U6P
	 wFCM+Z5HJw3iv7GYtCZwYm9VEiH379kobckvFQtpvr0DWlA9K54MQp8peRPYVnbzNR0n5
	 YU2gfHVFMWzRgNs2vL5r5a3hJTGvhDvx7n+3vLRyQrp0K5wa2Cp3nf7QcxcQTl/R31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE6A606A68F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE6A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866a9a463b2so3967886a34.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670986; x=1799275786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=hWUERqcFgHqljHJKBMYDt4zzeiMqv6upzy5ZyYjMHwCzAlgsOA+uaahjnyobjKkjLj
         zwAf7u50kQouQ7WTQYOcoj9EDxRQqfpznlO8QSSAQ7VMfU3iq8okkFw5/DAy13ve4x5J
         4AgJXuaXTEkTNv8/O3siTkc1xpSoLdvo549GtBhFyiJbZRYn68lnTQ4wh4YeKcNwkCIG
         egoll2dOmGhBE7swF/xXFnuyV7fcnstw2nNKyGhxldZ1kn7M9arHUsCZ4xAKtxOPbaAS
         55GWGxAR69/LqE3zt37nfAFN68w1S4g5ey/x1UTiMtfvtDw/VEsqCwUVI9bZW/KBy1n7
         VOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670986; x=1799275786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=c9z9mbcS9Q02LnKc/mDTMgWm3KVCaoIW+m8mld/V0fI9z3FvYW+Xz3hmvEU0UPJMAW
         /vbmXqEuyvrrkvpKqueVRHNKvOv8KZvscRafBGLi9LsJkTHLUzdflCfk4i6/2dVR6hmh
         lS1qZ1Lyut9d3RCAR+lakVIjHjuhzMsPEKMC07MWJXhNh/NGSjPPoYGErxDBRlOwZGP1
         U2+svWOjQsngl+orxSPof9gveUVR/Jzb5Jz/zIHfE/9rQczbzeE+HP7UQqqwGZrcxbsh
         sITPDMCUVdd/psNKR90jv+vQ5QWx5XRhdolDiGYFAOSYQKCRKwWYW52/mkQDHLOoSvvT
         ypXw==
X-Forwarded-Encrypted: i=1; AL+hErEH1hZnVQWEKcj1g+uPSAWUPgNGGmW4tqdOiEOngXFOwBX6JAx9pDbzmVYJjMKq5/v1tXt1jpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ+3xN5RI2iJSzaGKE+n9VnvNcobY0HKkls6YYHGB6j4i1351w
	hHCP68CnEsR8pSAjuJKJfVKIaSYqZhbe44ScNKWoi2Ea2IumdjqaOw3v
X-Gm-Gg: AZFdTZcWHgfnyv4gYVkW1ZFdFuoOCJ0o5sp8u1BZnNU7pYHDhBwVuCAOUOJ4csOPDRm
	t9/Fttc+I7IzvHs2XS3pWpv1MPAcShLYobM+6ifwHi7fwfIqWZhuy5EpbqMtfqoXW4z5JlqPhhN
	5u4WTqFzgw03m+mIRpOlSUXWudNGJC1FmvIda/iPo5KD0bKEXs6pJAy9/DDSM2gppemQX/w3xM3
	Nn45XvWpeExRLpnENJdlJnNXKVr1/4h77dWOALscFqo1oj8WeO7x28q7AW4IVQ2CYggiVtNKgfh
	XIDh6vyVH8ZDkifIrK9aLC7e0RlVk+YcuDwWoiFUAUMDdPInVGZeZCut0+TMibUzj0MPDs+HQSW
	VTeY6dSXn1UzE8fNb5b7lfOmQwsM+dBA4aLxwzkIt91RUJUCHnTnxb/CcuO4SksLE6/kZ9Xgslu
	GRkqyOpTeQ5GjwnT6/gdeVgLjW6gcySgLBq39rmGRWoNzndTWIWpH2BYzVc3HNuEbCeviFLCII6
	6jT25edtJyPdZzymNdsiK15OStEoQtjtxcQMRfdJdCbZbR7W1bi+KW2FGj7JA8c/1bAhUCiW+3Z
	GcLcHhSgwJD0EIuDfO1YTu42bh5IxRUCJPIoL9KngisPQS698XCZoz6CCTzFo1oCKEq3o/18sjZ
	RYKg1A6D91je3pKJEE+hWtlGYCFo8DNFYNQS2LX1v2ULsEISvJPmaBfLc1I9SbQlvlQV4hlvDzt
	A3SggbdSx0SVnzgRFWcyUz5ZXLTA==
X-Received: by 2002:a05:6830:3146:b0:868:67a5:36e8 with SMTP id 46e09a7af769-86867a5388amr11477690a34.22.1798670986560;
        Wed, 30 Dec 2026 14:49:46 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-868896c6d8esm1102130a34.20.2026.12.30.14.49.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:49:45 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chinmay Singhania <chinmay.singhania@gmail.com>
Subject: Re: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Wed, 30 Dec 2026 17:49:43 -0500
Message-ID: <20261230224943.24900-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215152210.31489-1-chinmay.singhania@gmail.com>
References: <20261215152210.31489-1-chinmay.singhania@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Oliver, Greg,

Gentle ping on v4 now that the holidays are wrapping up -- this drops
the EVENT_TTY_WAKEUP check in acm_suspend() as requested on v3.

Thanks,
Chinmay
