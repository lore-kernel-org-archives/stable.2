Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887202;
	b=C26TGi2jItipxxLK8EGWZCijL6drmzO0mQKKQ1pKfc9lgjfPWxAFWqucmzt71qN/fqst
	 9vIsncfSn3lN0TERs9pGTSON8V+q1RiRW9pn08NdtADmZg7o1vSmjhERyZDQDqzgAYAPn
	 xJURbDbzffHESI5Fg1WA9w3qrjKzvMX+0rEVNVxaZYGwEULsHmdDIClMpT2T5AVqabdwl
	 3GoJQSsS+O8vGm3TbgyeVFPdyoySm5HTAw4nk3NwFRFUhAaC3BeirPd+YLJII91kVn0x/
	 u1gIZ7pdFrau6l9kGfIUo4a2KIGk6wYb1ZgexJ/xAg5gCEGzpapgkWebQyacC62YVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
	b=wG2KqDybWZEUdjKhqHMzMO0pHCj7VBnJYEcSw+ZIl6RPpbuL6Uvyshz/VBdk7vQXBuHw
	 kA17HKGOEeYipHwfL4QfdnRKaCSq6Ga2x+PuVzbXV/YHzDeuQVAEM1CX9l2Z/2M80Vd6c
	 e9Ga066CkgnH8LdU+UsIKGbc1d+40GMrntKpqqNMJmqo5fjvrmJlrYX33uMAhlV7MNj4s
	 R0QkoIkmtIg2kGnELDUd01SZSCUdLEZLvOe0EmkKOE6c0WTNUtp/Rq5aKxJiBSG3CMavt
	 nrJApqUoJbn2egZu8D9MR+ebfpkgqb0NwnulnmyiU5BL+9obqhDGtYDZyiUWDgSEq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBMxbIZN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DE2606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBMxbIZN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so15083155e9.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 23:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796887200; x=1797492000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
        b=NBMxbIZNAmhFnGyryZ8LwGteOq58D3lhYI6ucxxmv+Xa6gU0bWYZqZcDZxy8QHYOAE
         g967TAilGVQOimcAHwQru5qMsnfwbc8F+X/NTVn6iGSLF5qomRnSfM49qAiRTBdedqPz
         0+hQ1058zpkFEkYhYDNxLFsvdJDi24WIkGoa+LnjaAuoGmzony+Fzrz4F3OP+b14pCw7
         YKwUKg3qbRNI69qbh5VqncS42Oa1ajSsXSxc9SGT4m6DYREpDrtfHbIEBRbPfVH6HSUv
         ZzrgdzVT2Rjz7w3Acc6RZO8gcW4/DapaAE22Wt0DKH3Apu9Emtw6pkfRWvabB72LvNAe
         7zJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887200; x=1797492000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
        b=gIk4SO+I3VDtjIaF2OoJPBsBZVYxmQCPfewnDFmpx2O2MPx5z5usrlDR6/MYKQ05oi
         GDXDsbdFWTxQAfSoDtrIhcvUfY4XG3NIIU9fG9szw1aeBkoruu0slAu9W7aHEwj1URk0
         8P/KQXMyrt1TFb+5Z4PagY/m6UDzYVg3S32T0ClZ+G6W8uwnvqWJ+eaLU6Tz9MBNVSZC
         th0f9A5ffbGwrmQ3o/+pfGR8NiovWXJTHqEuhKOuZ1L4nSksDh4lITDQ8DL2zY21UVMG
         7iZLyVw9rSOFCqdCj+9CJkf43Unxow6m4BI1hHGnBg06t9gE/IrCpXDQRm/UZQKC5L7a
         pJjw==
X-Forwarded-Encrypted: i=1; AL+hErGZW676fs2cRwx/Y9BlkIADdU3EbeGV2MgFf0WZORbw+3af50Rrx4nf5FxuNPo/QXe7tqKhGOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BSNRRkLL1JaRixsWGp/DpKYHTfNqvr8DWwKc/jiOH6rkx8UUF
	na84O6RtggSFTzJQue+t3d1Srn/WBeikXawyBtcB/P+4Tr3gnoqblRr0
X-Gm-Gg: AZFdTZc1Nfc6jD0ZLWdvJNacId4iPwuIlNRtmS1YKALikV3sHPCOrUuLtgx8MgH3OnF
	5nt7TGNCRpY7ieq1a/IJ585P5Ke+0OX2s/ETM2qBMROAEEgwwcraxKXgD9gAtcOBowmbXmbDSNr
	HSE9MynwnLUie2BpoG1FIw1M9y6uSeYrHsC+ewI/FSktkFpiSce93i1EWxOoESjw5+V5qobVJRy
	IiHxox0qPEdz4hBvzbbwNLdcDW7NbhsZr+ZrP3fiz8n7L7jFUYqbccaF2r2jk42XP3fAdR07WcQ
	v0YJXc4SbaJdUXNawIARmZdVNJHhgzvqnCRFrr+g2HRKXdT4FHfTTWMpoI22Bs9wMZ+eKIZ57Zc
	m1xNZeCFiIH063dFYkK0JC93S5zBpmIznhtFC0QdhyU1+1uGrw8it4EHFN90lG3NEDFdwkVcrg1
	BMJJq0+jBDD23wFsBUDq8kjeQn4wjM+qlEDJPq7HhVOdIwZMXsR4gk2kr398xTPv5p9D1FSc+mc
	MZWFLNYqBRRufcsoXzO5btPqrf+bT77azQ9OGTAxP07Z5qv1udNDPhR6nB3ZGAgwIk//lcfGY6n
	CU/7YroFGWBySs+qobCmr8PGBXQdIJrYpJsCrKSVz/JAuNc2NY3uqkIJ+45nuKRtoaOYygXAlh+
	kmgEG2yaNANSgwKz/96xxqjO0E/0WMXbGrSt1XcoVgQFwD+H9km1FV9pe0inUzKUDBfwvS6C2iU
	ZYQ70bn9XqRnpWALVNZSnCE2zbuqkjAbRehXG1lyWv8GjBIOqlVLbBLx5yQYAEOHsWVgoaaZPD/
	+pNgmHhtblUbeQJOY4=
X-Received: by 2002:a05:600c:3553:b0:4bb:e92c:f0eb with SMTP id 5b1f17b1804b1-4bc0ed1916cmr97029925e9.17.1796887200050;
        Wed, 09 Dec 2026 23:20:00 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a036d0asm46110635e9.15.2026.12.09.23.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:19:59 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Ken Tobias <l1a-kernel@proton.me>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: tas2783-sdw: restore speaker volume and amp gain on resume
Date: Thu, 10 Dec 2026 07:19:50 +0000
Message-ID: <20261210071950.259669-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
References: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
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

On Thu, 10 Dec 2026 at 03:17, Ken Tobias wrote:
> Replaying the entire regcache via regcache_sync() after reset is not
> suitable here because tas_update_status() and tas2783_fw_ready()
> intentionally drop the cache across TAS2783_SW_RESET and firmware/init
> writes. Instead, mirror the pattern already needed for cluster state:

Hi Ken,

Thanks for picking this up. There is earlier discussion you may not
have seen, so I've added Pierre-Louis and Matthew to Cc.

Matthew posted a fix in October that also keeps the two volume
settings in the driver and writes them back after init [1].
Pierre-Louis objected to that design [2]: the firmware download writes
AMP_LEVEL and DVC with sdw_nwrite_no_pm(), behind regmap, so the
cache, the firmware's per-platform tuning and the user's setting can
disagree, and keeping a copy of the two registers in the driver works
around that rather than fixing it. He suggested making the registers
the firmware writes volatile, routing those writes through regmap, or
limiting the raw writes to DSP memory, and asked TI for their view.
That question is still open, and it applies to this patch too.

I'm on a PX13 as well and can test whichever approach is agreed.

[1] https://lore.kernel.org/r/20261018200009.1493438-2-matthew.schwartz@linux.dev
[2] https://lore.kernel.org/r/c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev

Thanks,
Lee
