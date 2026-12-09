Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799301;
	b=A8CjQohYPHdk2ADoSHaW41meVD8htek8zVAUNrNzJZhVvSlR7aVVitl0ionFJOP9ogez
	 andvqO8tu4hTffgIV8qbMlKeVsXk5D5BPoQwU4+ZHBkWALn/HJkqQkDOKFLPOAD3Tpqbh
	 XIWEbQVYFSar8C2l6kTD8hL+rTnOFdhn2LN8ksxMbFwIrJkODzOiN/ddPtBvVnYCaEJ0i
	 UqB42UCAC4NtVelIrXy8dfmwMPrmi3zrQz77bwc41eMZPfFWVU5ZNhg+ViFLzVXnSM+7w
	 er41HKr8QEeSYFSETzvh6BjqjbOwtG67ETwlmyP+VPcyS3eVXr1ttzk79j0kGoAVHuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
	b=XBfhkYvGXx3fCcGfQ7MS6+Viz0J9kYpXCGGbXve4gvIzANdAbHefK7SCeG9fE49AoD3z
	 WvzXpTg0hXMOg4qvHwsFLMyUQZ29UF1Dq1zMjJkwAAGnihv1ars5Hk5IqF9CyvZLoAFIR
	 S/fUaKDirxu1ZDCPCgu/SxRC+Y2x8C72WKvqH+e3+97zfh0dbXu79FdRU3+3noKsMRzqW
	 jF4X+jTOl1pFmwY9xRqWkTsjQScqclty0BeucNH/RBKrgsrE8bUQLhXOrqR2A0GO/B7wR
	 X91DsqAZo0ZzLZweBbVNMrU5TmxbuVOVuQ+MttWXcDac6QBcBo6jzvgpw7qZ6F4PkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B5F606A33E
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B5F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAeNxEl
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so412899a91.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 22:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799301; x=1797404101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=NvAeNxElqV8z7+WkHfpGxvcC4QVSlFORtTS9ls6gL0HDBl0JmQDnq6A+EB9LT6WJ2x
         OJ/4R61XXpJ9ChwnP17pwu6BxksJG+MPnuDYTuK45VBafbXarSYp8VSaMRrpGc+siyvE
         hTgp+Hi83CRbetAnWCZm3jiE0xQSAhL7ECkf5lEC+WtAi8atSGolR5bZoUiZkK12kt6P
         u0k1z9XXjKeu0U/oo4iooD1qkVeJk7rUq0KfRDoa1EGmD75aLZz+9KnCqdQVd69hj9sk
         hefQkspB717yye0Frx4s6ob5R0/rO6rPc1NoZiccQ/i25a6kYXWsLCnlQ45qvRMMnjr/
         fQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799301; x=1797404101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6DmzZD7VJrSmfKm5dNi5/gwPGMhYfYTeBsOfho2394=;
        b=VBH1xPcxPBiglNO4WUdJgSKl8sklMTVXl0UsqSj2CoiYquryGS/OypUSeNOjnzoWdC
         GE4g0fnRMolTWnrYZm8cknGrrtrdaN5XAYyx635KVDoCsgogAJpE4+J/a8mPRgZfGzUD
         1G5EN0NAfo2YSRF3q/wrfVpg1ApzOUcs5/nNd6pYIXa9F/PoPdLf/UXAhOG7X+o2dyEx
         WBs3iVnUZSGR/QF0vjiDidbDXqg41uXJ+IYUtzlotRwApSWExDGS0Jqp5uV0YVfQSudm
         l89tDt7/DbW6cNVLFXt3/s2vbjZaFydR9P9t53hDBgB0Tz8LHNaoUF/KFgcZFmwcJSab
         6e7A==
X-Forwarded-Encrypted: i=1; AL+hErHgG7Y+oW3BOEicDx6nLhXT3rW6N7e4H4K3gxee5QvQaCI34czTjGSXwOwErTzokRvWUdMdTNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrniXMOz4yCPO4d6zWaLWOVltWd62UWs4qMZb1tAhEbTuq7ZHM
	2vmvEiukZIsWPdVz93iZQzQP6FdqDRwPuYkw6G5lIQOqqoZeD7ToDPq7yPziX5eM
X-Gm-Gg: AZFdTZe14TMKeuv7JeXr6JRF31PLx+SunhoxzQMn56bT5ldiyPSqFbmMrwqmvgVTKye
	RQAC/uEycVhO8KIpkYs/M0AbmY8xrfBq9QxDqy+Req00NlZPkR4LlA82BqZO1VNcUuZU6YUfJy4
	/YBxBu44d7lyrHEt6XQU3qdW4E6gP0/HISbHcJKyRqfzhsdgrj/C25drS8fQZMQvAnMDEXBw1yO
	oHgLKuHYec9J4WRxyr6ZaLV+sFZTjlCbAPKYK555hMVcwhVvsIUattmvJft9RDHIGHv8cAYVc+a
	uulKHanWSSedMmDeChquNa3ey3eQ8qH1e+75TmNEh6XkNT4VvCymKRa3xrBleXuW9EvNrBRJFyL
	4CSN86GLV0tMs6eaEgsuT5X52IrOyoEsH8xB0f0KCAa4nwhFNMufUG6kK09DQRT/PK5VdLfpchN
	jo8jBUQI/t4AwjolIjAL5CRWHvBk7gvSDN82dGeR8dQ5zVvOweLca6xZeIz6Vfxq7/UPIu9gyjn
	lN+tNTl4VxCYjetvtEXV40AIp7D1+2lz3JDlsFr6z5NQAvVvsm11k+WDGWNRx22+Aa020brtK5x
	hNb4VLc/gLOnBDZQrWMYnJXtzyekzcwP8uH5Jg769Q==
X-Received: by 2002:a17:90a:c2c8:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b86f3613f5mr2269784a91.18.1796799300855;
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Received: from rigel ([202.142.44.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm816726a91.4.2026.12.08.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 14:54:53 +0800
From: Kent Gibson <warthog618@gmail.com>
To: l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Message-ID: <20261209065453.GA62898@rigel>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com>
 <20261126124751.3184158-1-l1za0.sec@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>

On Thu, Nov 26, 2026 at 08:47:51PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 

Resend this patch as its own thread, rather than in-reply-to the patch
you are fixing.

Cheers,
Kent.
