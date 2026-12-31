Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=EBNrL/d+WY11ZBX8NaEQvSEPQbqdJHKfpU7QFCLA8QkDAKWBMnvZmI9Cn456TbXOwpz/
	 uk30b6LrS3JN+dfXdVJezTe6L4uv23cRL7FLeNUOAEjuS4ioXW7R9BXFFEArrLe+5h6m6
	 8dTpRK/FarEo4a6Tpi7me+59Q+8njZ86z59ogrVUvU8wQycI1GHbunFf4IB4juzT0KWng
	 uZo4wt1ITVL+hH030rgXQnFCXn650eQRi85SEVC2P5DcAmZtqR8ocaVMVEKGl0merjeNC
	 qZjm61fAd8v+69PibcAquxg7kvJZOI7hD79mY+YgB64raO0MVNcbnkXB6/mbf+q1UDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
	b=KTG2n2ZiTmM2OHjl0qnIrKwJAkoX9c0GmRsbZw5WpA/gJzELsE+sWgoKzPhMrC/RgDJ2
	 XbKLXH9nAqT5nIuKrUAUc7WRnUT49MRX56xD7MhxsHE+4CddXKJ7mk7sUbW1GpcEVCVsb
	 u/dmN0yUWlHTMlx2S4RCjE1PLB8HeflOZr4ckHgh70iCODCNXwdGiBY8A7LcKcmAZUaz1
	 RaygQCWuH+C6H6XV04fUeKpNby9a7tTQpEN3UUScIIR8jzgoU/8fzGOBOdM2WyCEGxvv2
	 zaKQQJY2VR+1aepFNkqN7EwkekSfzJVZUGgskqLm2VokqwUxI3MptHzBNpexNDF9ThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A779B60A2614
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A779B60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32826005e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761400; x=1799366200; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=PObl1c0f33l0o/6qF1/HCCvuurPJFE1B1fSYmn+r4j7/5pE0BTdfTPfyVCytJLKnp2
         wBBnz6vkMdYP6VcauGAEKLlGqutZ3x06wuyiVlH94EfOHx6f5TjAnZOGQ0AdzUTkH385
         Iy7VGrNx23N+LwaOsL+pUyUHGFtCvAbYa+flViswnUaUvX/Pd0aTgrJ//PvDL4wmD+3m
         LXqn4vRAmjdvbktVEaPIGgaeu62fLIbHHAb9QOUIlKSvqXkoE3xz18RKPdq2jQRtK98o
         BKsZ2qSpoF3u9w7aohs/84jfpUBZTkOyyPqIB2Ajg5I4a2YjiCFOUUUeP8Kkr4Tm3WYx
         ajIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761400; x=1799366200;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=esUjIvb4Klhk8HFbgEt+rbDN6xNt/rn02UK8jPBcaO5Y+zbYccKS0IX+w0cfWta9e9
         uC/6bMfdGtkVZAHG546O7WPGhIyciaafXYsGBiS0zwWhe+Fh3pM/JIEMuZcPwAetnvbx
         2942awUI9xRuWD8BOTdNYAQiQvOGKyXtHbMYr7oec/PQmyeNG4OSuubcS7PCIh15SwdL
         CaqpKtsUqfY3gg4sSbIgm9Dy58mqwv9jzUOodrhEykRnX7pSRbGKH2f6xxXzkQuc7sS+
         vV9DbqmQL4NEJKYIjAbBbkB0kk4HucDzQXaevNV5Jye1QKLHDu2opOjH2J+/m/5jdW5t
         l8Jg==
X-Forwarded-Encrypted: i=1; AL+hErGCexrlVCmRBfA19g4Ukm13N1UJvdGKo+VYUfInY77orlxDvsEucM7xq7N2mfyNKdlpl7truZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTqucQd67lZys3OPxuL9ku7VOhSTIoG5CppEW/J6qFdiOgrqgC
	OYzcFWawQC+RL7m14bvLS80NkKX/ZuW8EjMs1aEEIVvrg7408Pxfs9E=
X-Gm-Gg: AZFdTZdz8SV+jlAEVV9dnOSaAOF1AgEYSm1dHf1jS+KYBpifo9M6HVt7UjRVAm0Ykn+
	gxafIpk6SV40GUBDuaceuKmUy2rVs1+s5aMuLnkPFzbC97XGey7oC0cyucv36cHYP01yo4rp3Wy
	D5GeDi0nmQVZlm2pZX0S0x1if9Li0CMLQlwBJO8nLe/Fx+SgUBrYSSgD2Z5oK1BE1VroXSAhj6f
	zcaLwB1nkjrZCHBKq2HkrvO9PwkRhVlP6r6Qqqp+up/9RTWyQiwGXNylNWSFq8niG30TlNlNrIT
	lp3iuAXkNFSo68lXEsZefwwLIu3FU288qjmGQ2wbWwSHgO847cGs7nFgpKf5i1eGq+Fe5TMFI/v
	qb4PDcRf6Tmb32T8JW+14u90AyqMWdVThDHg0sXl2VI790L3oCqaMcHYftMWaRaqze7ZHduwUp9
	gIO3nScmfcTajqJLabyNiKnon220tq710nSQfT9AMu7j2pJJcSXr9x2kD6XuC8ypZD4zEPHGe+O
	/ooAeTynUjH0tuAZy1/LkxKI51GT/8UZPQGwI/KRI/tPRMHFrECXCY+kw11wrCytdS50PZWRl+d
	7W4IsoqLaXkRRk5j++3GDlaygtiKKrfG5DLtrQ==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr519149465e9.1.1798761400041;
        Thu, 31 Dec 2026 15:56:40 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm91337145e9.1.2026.12.31.15.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 23:56:39 -0000
Message-ID: <179876139931.1340713.10194169769080809437@gmail.com>
In-Reply-To: <179874689325.3287.4289753144845558360@kernel.org>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <179874689325.3287.4289753144845558360@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Answering the questions above:

- Discovery: found during a source review of the MANA hardware
  channel setup path.

- Not triggered, and I should correct the commit message: on current
  mainline it is not reachable. Both mana_hwc_init_queues() callers pass
  q_depth = HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH (1), so the product
  cannot exceed U32_MAX. Only max_msg_size comes from the device. The
  check is hardening in case q_depth is ever taken from
  hwc_init_q_depth_max.

- Not tested on MANA hardware; compile-tested only.

Given the above, the Fixes: and Cc: stable tags are not justified. I can
respin for net-next without them, or drop the patch if you prefer.

Thanks,
Tristan
