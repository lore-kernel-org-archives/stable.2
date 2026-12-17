Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493207;
	b=w/n3zpWN1DJ+p770StEZD6OrN4fMguC5EjANImFXY52qS+Iubz6GVgaIgEc676Yo13oY
	 tUS58kv33AyZy7Nxbl0+NcLTFWUZyNs0XiJq9/pug8/gPgHocAXo6QercIOInIYsVtIVP
	 +IY9bMyAiD//cKJFAinef3ggDV8HPCtZh9edrZK/ZupDkThVdroVJQd10x0L38I+wzBl9
	 pCQXt7zENzBN2Xi2K1rerw/Z+X+Kk7ZaM8CNXCiSTQODcYe4cHmzaEuKzuhOSadINQl5D
	 LCgObvhJCOHVGFWCqyiqIS6Q4lbeRvWd3vVR8zF7okisP4+Ifjn12FWMmh4JISHXnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
	b=tb1UyN5UA7EAEjjCipVuGq1SGCgRuCR0IqQvJLCXH/sf8Upld/rwsE0ZfoLzIPP0bumK
	 pxxPrs+17sKVLyoPm5nztYPJ214BH8Jq6YjTE5GG3ORsLyOOVZL0FlEb5F6EeUwJyI+fu
	 EiSEJK4icdSiT4QTrR6WTQ+L+7gWInM/kOHfaLBYwjEHSM3BDxRtHkr6zLgTug4plZMT0
	 7JhB0pEZhFY/IcZzLaee0eN4+AQYoSPtKsBrM+NE0bjx4GdBJc0/8jsSx8lzCMoGe7bEd
	 g8Op29LH4UYUiOBGGVwP5BTNEFHwR/NuIyErxuoe/+2yvTjDjr3vy9PrAfwLp2XYrgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E71606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E71606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so328989a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493207; x=1798098007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=EPzd4f0MeJNR4TeglRUz0yJGFmJ7zN+wg5w1MiuyKrSV/J1+HIY2ONhCvWLKL1jyvI
         vTzW1NSXj6DXLnnRd40UNrs5bg2LiA6KS/8yIfH6EhtFoa6+RmPK7n/nUr/kVEt3Dg6A
         NVd/t58+ArZ/rTJBL+BeNN8iCBx4ODmxgPNIllunw8RXbGbmEFlVwJjiF4glYh+aRiZx
         GetZl6kU494HRJecaN9TvYDYK9yYb3DkdoOorNEAFFHML7qQa3Aag6c3GEM0NZsIQaiU
         7aA8TyQAiBy5U1yLTcxwtiaNstB1uyeJU6sDQG9SAAcidtZiiHT6wE5gSD8xRSh+ijl+
         J0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493207; x=1798098007;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=C1JJE1SE1Th7QGu+JfmJVS8gcmkKrkkr4xYmqmLwG5pWWEr9R/ScGhRzmcA6ljDKpg
         349PXMu0dhcP29wKQBEHU7tYIWJCcR15hizLMvkHOYUvmAZm4Eai+IUj48NqlptCSIAA
         fmUF4CXwT8IJqDPQPxBtwWRifpjh92b9eQzus52srSYWgDBpkLx1hlSduDY8gc17bbUI
         k+F1Snebj0nV37o65Te+scPHW9LKK8EESEfSCL53KFegTF24w/MoIQW6J/iNX+WEKOrT
         GmvgzDKj6NDsYrBeqgvzIZAH5/hDNniMJ0HY+nVzf+ocSJ8A2wOAZrjnXuz26bzEDQ1c
         wHqQ==
X-Forwarded-Encrypted: i=1; AL+hErEjwjJiufx3g8YD/5ekl9M/ZmkeE528gb6C3/w0RUyLeC3RuyN2zyA51MlybweKIbLuQmMn+cE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlE1Pu5/bq6jeRNhoDPHIDrirmkNkQGbJSgRMZr/nVkcO4JPY2
	nvkeOJfu85r+OjvpI158pSvTYBgqGwHtVNTjnpOBmAdhTqYj87PJ4RLf
X-Gm-Gg: AZFdTZf/a4StYTq3c6wpWXzFcDc38mJz9pAmy59d7wwgNcQo8NZxHK5tK5JnoNpBd3C
	1Czkr8YCzuGtjlC7liPSN9oY9O/ftQx3UvJ16XAxjPfj+p+VOcuubYPm3heERYoIYZmnSPpCsJ8
	930aW/rFNM7FuVV1WQcy0VHCRyxWTfgKHZm7bmOthqhDFlWoo479o1a8wv4KmJ19wi6JT22csT6
	/E0vI7RK5UXWtEuHN89k/YN7LoFjA8vhXMDQ6Ji9FumBQPEK6o8NGooe4v6BxyN4AT0O/oZMZd1
	eNbbf29mo5rKB7ARD58nWTQ3liy0gx7V2Mt3S4jRkr7c1hk3kZkN5S240pcc4aA8I1QGn2W+Os+
	ItDeJnDJdiNBSdoUNLT+wgRaMbdkBK+A5k1n5zq3N8ylu5zzOikF/ge0Y6vjvED6fOiS2xYkjSj
	EgzE7lbGIbQnc54tO+l28qgt1ve+9Uuq/A3BLjhov7HCQygNcAJ7RxukvbKb+yVhyS/tFJSSYr7
	sTSJF+arsLUEgQ+qPaYDWa2TH4RPVXfkhzO+9xI1H2Uc2BWrcRrRChbiuexh2ER86mVzyjAnVQY
	vneWYdLUkYuLgm4tn1mas8Ng4zAT9Hqpc+wrOrOCYgAQi/dry7vMWDPRvzhlSc+SP9QJvtkm0vg
	zVFC5sN/Ixb3lqgW9cK4gn95hPxgJJDxGjB4aU+RGgAHcutz1lQieB7L05wx+BTPSgl1P
X-Received: by 2002:a17:903:2b0d:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f548ed3c01mr12142105ad.31.1797493206442;
        Wed, 16 Dec 2026 23:40:06 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:05 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 15:39:43 +0800
Message-ID: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Track channels that have started so that subsequent writes preserve
their output polarity, including when disabling them. Select polarity
from rounded cycle counts so that an inverted request cannot produce
an offset above the requested value.

The series applies to v7.4-rc5. Each intermediate commit was
build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/pwm/pwm_th1520.o. Source-derived host tests
passed six-channel start, disable and restart cases and 1,333,208
waveform conversion inputs. The final exported patch emails pass
git am --whitespace=error on a clean base.

---
Shengqiang Zeng (2):
      pwm: th1520: preserve polarity after a channel has started
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 62 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

