Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362967;
	b=FHLZEGR/6ehLjHdY9+IKWObFK7IVj/CigYj5mGFFKdIHe/T3XxqGbFzn14wWjPGvX6Db
	 Jw9K7duzgN+3HE5WFwnEeseO9YCbEwlOQOvEKEGU5N4Uy6GlxTqng3e2pvKqGZ0BkNYQ1
	 omXoPW9a6UxbXlNSGKC+rhuY3Mexapul5jYTj1vPiljFg1+n52xmZ3yeYIb//kDscDjWI
	 TFyuJ6TccpnJiYXGpy0mYuBSYfZjyoiiXFINXTH+DuMMtdmBadNWzY+khezEaGb5O/ph2
	 aA7ixI2Ve6mJvqk6bfLVpb5LjFcMLB+V0MXdbcZZVlSw68nxb3C3XLvJJ2Fk1vZKoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
	b=kF/2KF550hmNkuEnlAV7uuKM187Ut6CQWI4GmAfzSranyi3L0vz2DMLkmgglXADuvsiW
	 rg2JTs7Tl07KGkO5oNRaMxWGJs6rQyvzXSgspz3KrLzzmdOm65snhsE+cQ/xTITkyAhAD
	 oo0JTj4r+DTx76lMKz13T4SQy7qDe0riyDg+Dl6YGO7ap1FKTTuuAuTVkQV2zLDCZhcfb
	 y+KAG5izxMo85r+kDt6sIhkPMGXgnzPW0DGYsc8X47ra6ESMc/MTVjATuwRjOaDnyN4hT
	 GdBLbCxbNSadLZClH+S7lrGa1FPhYSluKEGoZRLqZj/eFTnZ0Sbmye9/mUylBKUz+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1D4606A334
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso3503785ad.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362966; x=1796967766; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=bBncqc5ieNCjP2+Bj08fRyy/L4WxZZWlq5G+mI6WxdwDkYfmy1O7NazFLtV4tpxLTn
         wirMEsRrBOkmbbqPAK3acYhZlFPYnxMoBfX3Pr+t287kM1etxRi3to1CbYAOD5hS+pbR
         QVcZ611L1RN3HG5VOENjwBnMHJtfjmm040xAuMnEOox9mswtw+xu/1Lw3AZKjrVRt9J9
         jxIgc0oec/jECxyFTRnjTeoSC+hKuHsUF9MpyWwsSa9u+KM2eGk8mmDxMrq38SEYajII
         BN1fZr8izJJg2WrjO4gCvFuzbNI73/Qwli98uAWoa9JNk07WungjsuS3kq7uH5UCW1fW
         IYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362966; x=1796967766;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=tgdrH4/Adga06MKaY+V+LCtJ9M4jNHFbHsKvDzyzkWyuwzNtq0CfdRJyqZssOhbAQI
         zV06jzHnh2oerIQtGkqVerd/waSXKA9wHU5cFusaBdWIVtDsRgpFLD1BQXmT8wBe5WPz
         D0JR0QRfkwUdd4GM/LY8UOpuUkQzgDjwYr/31nH9zq88z0iLJK0WqNV+CLPKdPaQWkZv
         fLltMSDsiBh5dcjyLNgPSOzNdtfBvQ9yrF4YisGCmp6KtM0F4rXBZM8X6uZowosk90tQ
         pL2hEOZKxfyH7C61p18Gc3SVZYAb/dVmCi7CEXBLss678Pi67vJvOnQDkUH75QwOVrx3
         8dGA==
X-Forwarded-Encrypted: i=1; AL+hErHhZn5SOHVGYCU6gJ27vvh3gKML8UqA1QYLjbl3p43NnLvJwU8tLxojZKWtuHl+9yBrtnR31Os=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xSOL4Fl68N7a6vxwtdiQuZmxmpLlNr39gNMd4jobDzCziTP6o
	Zh7hCuo9vYNg0BVMH0lba9ceK4FC2v1SFMb5unHZ85Oayw32HpkwgBFy
X-Gm-Gg: AZFdTZfWX2YqI/auhnV+9fJ/USrFA57cWcBatSZN0TStlNIBkGOBaTLgKFBAQOH7lrn
	hsQfOAlC28a5UEAgG/mQH8WyaeMZsaolJTHS9ugGSLkEWxeClUoBRIBL+kUofriJpMFHh6to6WW
	+n/fOHIRfGdOGfdYzi0OdBKOhRSZTMjj4nSHZpn9+CXiQwQsHUiPMD4BWZPZ5q2K+lC545dGnjo
	62hke13resXhdA80B/+3tvQa0WIs8K1wF98B1wB9K7JGgKapWebjWt1BtN1OZrZZ/8Ec8UpEZB3
	bk5xIv05M8dgGT5wObmReM8Z7mcs5d6fx5WIUYKzuM4QPQaaxs++7X9fTAK/bxPbveRiG+rEEnN
	y4hSU/YQiSTLKl6e0rIVzEg7JyBR68AlqDWk4+/FmgW4GhsAvcps0eKoPYqjVPezdQ02iNiu5vl
	TR7WlB6L2Sf5hcCU8cNP0AjxaWwmeqT4XzuLPFtXOFdqUPWJ4lqhFJAWFaF9gMU5rP4OI8nMEmX
	YTcVN3/H4GcO1/0mFQOGBzmjuLQG2czOvw2oTonvUas6Yi3K+y5ME7D9m7EaFL/QsffKjl0pjeP
	kEeWN5HFmD8JAxgpvyBCzbBT0OU0fLkY/RXpPFE47GDPHBpOGaTtqdMAt97oyDC4IWbo/wKhCvu
	Y87Eb31qIdmpemO/E/XfMAFyvouaIJ8qO9JYyMdz9I6FXTVdioURSM6aMjJrY6F2uQn1uws7Scz
	O2UOk2iw0=
X-Received: by 2002:a17:903:b0d:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f1ba135b13mr7959365ad.16.1796362966210;
        Thu, 03 Dec 2026 21:42:46 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:45 -0800 (PST)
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
Subject: Re: [PATCH 1/3] kunit: fix filter attribute list parsing with a
 trailing comma
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:27:45 +1100
Message-Id: <179636206550.104445.10131957748933240133.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:20 +0800 Miao Tianzhong wrote:

> kunit.filter_attr= takes a comma separated list of attribute filters.

The parameter is kunit.filter=, same in the cover letter.

> Cc: stable@vger.kernel.org

Applying the same filter twice gives the same result, so this probably
doesn't need stable.

> +		else
> +			input = NULL;

kunit_filter_suites() keeps parsing after an error, so kunit.filter=speed,=
now passes NULL to kunit_next_attr_filter() and panics. It returned -EINVAL
before. Maybe stop that loop on the first error?

Thanks,
Aveline Noir
