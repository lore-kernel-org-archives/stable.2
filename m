Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565134;
	b=hHkUJbBGNSQ9E6PwlvqOZ7f5dwLGfkZpgbXOD0+bvEakPZ5SUFfGCth00WxJJUikHfiE
	 gAVp/GMEQTkbbhvNcfWxpXbj2a8f/0fzI2UII0zPo1D1dzJTkyHzLH2gnYs/vNksOYH15
	 3hO0XDrtNOAQjPYChJVuoldaBv+ZFqDR/9qs+7wOEAt88dsGbp2Ebv0CFYfwbyGPKrhZJ
	 iYiryLaEjIt92r3UH3bR7jfMdPsUuC7Aw0CA1gQmdHsCKnbXvkgQu8OMPm4DqYUIY/32i
	 TQwnP4GPAZhcJ+g/pBiMz40qr8L4hm5B3qsFl3uzS4cSN5RSHEM7O5UWk0uhUUgNNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
	b=NOekMTAQnKf7Fs/r6LBJ4e7csNGtfQ7oiJBWVqullZnc341sqXYDxCxJu9fXEL+7PFJE
	 VUcS9tUcKT5GNp1dBGilm8UQA271lE04YewgnA4LPSl/9g8gcC3hPcyz0h4QLQ2DPbPGX
	 ye26HF10SBX5eO7FdLsctKuLpjSQxrFL23h8KCvbPFeMlsmfoFLBjQ3YoXaNQeaOfR3QJ
	 OkrTeuqimqEn/sXlIYSvyzRDDM7R1d7fmOp35F/aWUdd0CZAI9iw5KgFfyKkAH2GGo7p9
	 buvvJr6JRlJpGXxwTRmbnek2D/uPgRcO84ISUjx4rYSv2BvabG3oKXox5GkdH81iQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862AE606A324
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 13:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862AE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so392981966b.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 05:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796565133; x=1797169933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=Bju68uDJlkrLCQ5X6sc2oN/aEKZxBPaBliiJijuqn2svjGfm/yQpBdi2Bo0/9UV1EG
         SMA+IRMqiK+aMH94ZEx2Wz/k/ymY0kUSJAERT19x9pNu1BfvCzeqF16wsUs8fs/icq0p
         muaUVgql9+FJBeXHsunvp5JsHKx1qhadXsU7ROSaCeu6hW+78ITl1jGfCRqr9h/B4u5q
         3B20mPL3R3jRvuQPrw/AxhdoJn8z0S7NOYNklVgaE6CUfsSNJh1ULm5GKzQkaA9ofnRG
         r91A7YJsQlRzZrncE3fVbNdhMObIq9DDxpwHJDFp5EIh4ja9vEC1FEkyjUzD3YcDj6D7
         aWxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565133; x=1797169933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=iOe9Dj5OTP0g1EetKsFi5z6jhugljtXYgVI+PgkMgZ50F5I1mMs2TjsSzbr6LsAVvy
         c6lujItWA81/mZuW0n8wVljLuxJFb/QH16Ec53AX0a8U3AYrXARoDIQZnEmqlR06FmXb
         lw2DTaHAOvjhdjhx+kZ1ZfKG9o0UcGbC9q3VBxuEIqBCPIL6YvNHAZrJ5n5NW5NBpFAb
         4OzsR++++orLLl+Xo4UCUr/iiEMCSf5/ZijHG5p/bBIWlFFwkvZN6r6QWf2MoKUgnKqg
         sWa5Nn/i7NDYBfYSyC/oGw17HPaNHzRGONlO7qPVsoA2KosyJ98XtHQVdccV9UbDLPr8
         vlJw==
X-Forwarded-Encrypted: i=1; AL+hErHuf4olmN5WaJ5LKvkBsVu6JXjw3bl0pqVpslNSZod+jU8YDVAJS+Gl4YlQlgpC0t2Y6YnDIII=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UgYm8Un6XSsO99tMfJjUY3alSKytg2JDoB5kOTLYfAbiyJJto
	CR1fga8YFsmxk3hQTWa8mMfaLkGc8AE7bbUrAx8jB7gCyRLhqoOHIKGxkzstzryX/w==
X-Gm-Gg: AZFdTZfG5H47EcQ0sIed7kFhjUe3RL0/uyt7bhuXlNJHwS34k0OCN7BmXFQd0nXaVSl
	EQzKM+nGIbPgrxPO+4ibWblYzSn9byDcy8UW2mmwVezB3h+alw8FcK2oucYiHodk5iBe8KkNp0z
	sZrQ5FKiiCsxs6oN1SarQfVO3mnA7Nk3G8CSSeN91NGd3sdx3mt5/heWZTRYZtsyuL2vLvYZYDA
	JrsQ9KPde5X5IAYpb3nA+gFG9zgyklhDylK1fJk2xpejQwG1NRbjf2UzrhqgPOTqcz1+VPPF3iD
	Tr29hNKyL1kwuHodGpv7U+wJ5n9hjA4MspztHSrG0apWNHUWY9atOuz4wMjIJySEOJtAYYDdfwk
	QWnrH4Q07Sij6Sn/eX9i85Vzv0dXoI2Y6b5vGi9cW5PXrlvKDBsPl+ZOv1L75rg6cvOVoNoJjTq
	Af/NDdE8zEuWnOeyImswKaNyVuZK2s9sAILSEM65YdZiPvSHh/HLOBB2PM9ahwmIZMi9dnyOk1v
	msR3n+3qCiiXRRelPH1F0Z+kEYi+QSQV1stx1Ett6iusDmru0A90rS4TaNaURVO8q07t1L2WgFo
	oCtssqHP8QVz9lAGYbgb9TAgQqckHOkD0+jYpUk2FejxcVF7LiBLYIt4eg6AZSFHXhGubeV4voh
	MQoPE+mTuUYLdur5FFxuqTwu9WQze/bSqmxqF/CM4w7WexB7F5YNUONvdxDq4BVx7Yf+uhSi4t1
	m+Gh00npDEkd6n5yk0JInd4bjc2tyZgNQBVyhzVtbMM17ZdBjCRl/rffW6n1tsoxroAwijWmEvc
	hRt83ubhiAgcMnmfAc2ktDj5P2ZQkudUTIOfw978SYbw9lPdi100tAVhX6UJ/djR94gJV5Kr0DL
	IVLRwy8/ZthDHvSC3nlI5+nn3IFYA4/8qygmhwR1l2V3XpgZu11Zg2IwBpd6LPyw
X-Received: by 2002:a17:907:3ea0:b0:c50:aa10:d888 with SMTP id a640c23a62f3a-c52624bf93fmr405566266b.40.1796565132916;
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff98b.dip0.t-ipconnect.de. [84.175.249.139])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm338142166b.43.2026.12.06.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: lee@kernel.org
Cc: amitk@kernel.org,
	thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	priyansh.jain@oss.qualcomm.com,
	lina.iyer@linaro.org,
	edubezval@gmail.com,
	quic_rjendra@quicinc.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/10] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Sun,  6 Dec 2026 14:52:10 +0100
Message-ID: <20261206135210.3803328-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195529.3063246-10-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-10-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 03, 2026, Lee Jones wrote:
> Drop __init from ops init callbacks

On an IPQ8074 board (Xiaomi AX3600), unbinding qcom-tsens and binding it
again through sysfs oopses at init_common+0x0 on 7.3.7. With this patch
backported to 7.3 (the eight callbacks that exist there; 04/10 and 05/10
are not needed on that tree), five unbind and bind cycles complete and
all thermal zones read sane temperatures after each bind, with nothing
in dmesg.

Tested-by: Julius Bairaktaris <julius@bairaktaris.de> # IPQ8074, backported to 7.3
