Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437269;
	b=Uxhvvr9qkUeg7jFLOEk7HArE1ZnRZ6emy6pc9TxHwiOjMIyUVPk29r2EZrNu+F9GnedH
	 6OgRdvqZreykSW0Xg2W/DVuakT3tWt8cFIbgkYIokQrdWDCvYdQPeFLhpMMUj3V2iZX3e
	 fB6BtgGiufziVzTvOALOCH1iUVj+PyOblMslO0AKUBzQmHmA216u1D48Fa/kMVvOEogvE
	 RpDVMILptMiGuiXXB+j1Adf2NLMFetqxkGCkoLTKhsTl0SCaL605fI2Q9NzdN7Z+w5y7I
	 KxO64SW7KqX6Ni6R9N2PgOlXTcBoi0DUIXnUy2PvAoBuPt3qTxSJZpPaakX5vQ3PHMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
	b=NrmMQnL7LcFJHybJPJ0hgAfTpkopvj8fjwf4nSGWdAST9NiMBn0oQ2vA7RJ28YFnWqXS
	 hznOv75qAFqdgSnqx12E0xxjIPhIKxkEmeAjwP6euiCbWptQbjRGcMN9BgKDoXmfsn7k6
	 njJ3i1pi/DH9P9jhzoB1JCgiw/oVIkDEUPHJcCU2M2E2hq88i6seZFqzBSWK+n1Y2zLmK
	 hVOX0qtmFeK6Z5Tv96zLOIfW2C+NjgcUrh5y4mRxh8RT94TQ8RxgPAn8TaAJ8yqzmHORS
	 +psrniru/Z5IPp9KVq/Gn1GD8oWDo4jHYTQFX6ipiKbeKTmxdKSoPh/8Gy0yRCPi80A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5vEcaKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B982606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B982606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5vEcaKG
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b4095ddaso254066d50.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:07:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437269; cv=none;
        d=google.com; s=arc-20260327;
        b=rkZLc9XE7PMu2z4RUjKEYV8G2OEjeqgZdyvb9c2C7CzNFqg6Xn7yXn6uxf5S31tUwG
         CZzJcovINBQBm9mIgYGs/PS4nHHoZWspUkSRC+AMbXKOmaegZ534mWp62GVrYjp6hR/n
         HJ1qjGo39rqAggHC2Z2SNBO1a9I5GvlI5Kyz9iI5cx2S2uNt7egOgiHE9cnN7To6L7OO
         HR3HCoX5NFDGNqPXeSAiJBAuKtcxoSX9cZ1Frh906DXXMipMzTWfEH0t3AkTmfBsznFq
         mU768cq/v09f4JqWfa3XPhF56QNDQToiKHWHxY0Xbt6/4yHTv9967zttjygsvmf5+Xn1
         nGww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        fh=5LVXitbRL67OUBrDGszE1nM2Yw2PApl6GgCEGi8VVQk=;
        b=P5ccvEl23ksrX/EhsVzEaWucbM1jMQecA5qq0y+N0txEz4i+ISLFesL5mLns1BkYtX
         uw7HZmVNGjKLblnSzv23ioLTFzLj0Myp5uGCD6rI4XShdqnIPRl/6UYuKuELHFU3WwgT
         JbOCa0sf0D3mn+DjUyH7b2RLHdrmiZCJ/8t8L0pafAMZ3z/JtAR7icCdPpVNby3LlVpf
         qTvrNyohVKBcRCeGKMhyFOwVdFjRwD8Vy2FwyzFkoxxqGS9xa3Y3aoTlBtSreGEngIWs
         MqQOfgE6MKmJi/Wk6dZsUZjqE1PmiCSmRD4UZ1jLmYCt1AsEG1mEcr3R4STOGLTtOWFg
         q7zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437268; x=1798042068; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        b=u5vEcaKG/mCGj8FIsg2SP1zhISs6cfeoqNmybxNWhTWo1R1X8ZzNlzlI9FP1IfGZ4b
         VBXICrdFpvyms4W6BDHVfjhbzWkk7YoAuQG4AmA+gLVGUyapGC08cedC+abfulmNbitM
         N2YLrW0y7iSrgEK1M1WcCYQBKHeviQTcTxwLYm7xSZz3eP4QDOjIsyOnW6ySw87eQKGv
         DqLeiiil39Fqy5u5JAVLTUeMBQTzOaYMcXD1QSY+rBV7K/000aW74QQd0c6WBHslygEC
         9vKE5TThJWR4hHOO7MltREKhgaZleu6ciVQhyErhRB9d98cpl4zMNoVPSpzcr9s6FBWc
         47AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437268; x=1798042068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        b=ModkXEPXpZOqTdzUy43ozVtj9IWv4KKZjdRLNTvfj3OGh6TMxM2PE+J8hn8dRDxToA
         tigwSIu3oHddYZj2H4E5QlsFNWLC34P1ccNa3BbBaIvoQFhaQ2avmY7rY9OWehRlOdy1
         sj3bdwrduV+YWR5hY20Dr7/ZEDY0tPhUU8aWIaPehXsyD4PorbbRrsw2LXBnbxAnR0aV
         yxE/pgOREQNuZ2fVn+X/XKllGpluHNnxtAm1YB6SjADq8gsOOFjU1cXcdhRd3SCgoCr+
         xARo2gQU8l9EWJQqtM+Yc6rS6nXCA25RKbAqSy0jbYkcqxDeeumEHw8MJphH9N68rI+1
         q4wQ==
X-Gm-Message-State: AB4q+uEHifBsyhZJ0l9Vdtxx5guU9tgNzUrDMtcZNHD+REphaG+t7VGm
	HTqZpwLQ1mNRwOa1l+Mxy3teDpxifI9K6FCeeKYCZBANCs35NakFDsTjkVEIc+Kb9MT8FofgCOg
	uWnwQiugaBwJ/JInbYThTMnHWEQQHAAU=
X-Gm-Gg: AZFdTZddr6EdAwiueha4C6BIDrLysfG12ZbmW9O4aQVIJAlMaW4XXkIfuH8EXzqQZaz
	eDGwx8Bbgp+bE+xGrpp8qCV8BrqHbXO49xrG/w+u2uQXGQCX01vq5v9Xtq96SLZtMyjp0PAvnpI
	vY4RgFVOhu6MnQOwoIxC+xq3RGRswep12EwvtiytZi5TP774fYZCKA5YHL2DGH4fc+0Jfca4k5z
	3Vbd/jSd2JlLpEtmB6fLQjTdiUOo7jw/DSBIK/8FxBEjw1JeBIsnrcGifT58zfKeXsQT4nuFeuh
	SpfTVJAXziusgtdTIDnJztPHZCF+xGAvWSAJhFP566WexsGJQOthiPu40LEQX5VGG4y9pUwS4Ru
	gbJIcnG5HStTjH4h6zgKldjqyJy8RGUnxjmo9bzC3agyO4jb6uqzLdPZHFMM4vjkZRbfBYjyllw
	wzEH5GdlsbxDur
X-Received: by 2002:a05:690e:4808:b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-680a5ace62amr803657d50.101.1797437268410; Wed, 16 Dec 2026
 08:07:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org> <20261216145410.906987165@linuxfoundation.org>
In-Reply-To: <20261216145410.906987165@linuxfoundation.org>
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 13:07:37 -0300
X-Gm-Features: Aa3M54ri9iDH7XEGDIEJg1OP0KGl_FPPtgfkuXNxgWbmHtDfs9eZ869RQg9A6FE
Message-ID: <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
Subject: Re: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for
 PDC secondary mode
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Thomas Gleixner <tglx@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

I built 7.3.10-rc1 for arm64 and booted it on a Lenovo IdeaPad Slim 3
15Q8X10 (83N3, Snapdragon X X1-26-100).

It boots fine, and the hid-over-i2c interrupt storm that 7.3.6 to
7.3.9 have on X1P42100 is gone with "irqchip/qcom-pdc: Add purwa
compatible for PDC secondary mode". The three interrupt counters
(touchpad, touchscreen and keyboard) only move when the devices are
used, there are no "incomplete report" messages after an hour of
uptime, and the touchpad and keyboard work normally.

Tested-by: Gabriel Almada gabriel.lmd@gmail.com

Thanks
