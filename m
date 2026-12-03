Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293606;
	b=2TAyZHi1FGJNELaoLzAcNYigScqNzqMbL+bLsixC/Dzpa/8JeD9BeYIuVieQq+X/cm+1
	 DsPzY9UAWzgrvfz8etUV4f38jvUyIafKfT8ndhhItKTg+S+Xwude32JwlqLRR71JPSVG6
	 z6ZVo/irnZp1EwFQXuy9x+UtYqMGOJCvCoAup60uSWo9shJMKxdprwNL3g9sSygFmfCva
	 FPoYQz4uAg5Q7MO7Lh8BIK5yswDHx8R+veB8snb8R3nKLcCqPnvELyPP/sbojNZfZH24z
	 LG1cEJUU12PjMcBP0J5F/uPAQxFV/+2bGegqFZoXF4ua7eeFoAW1oVPiqaoxG9sQFsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
	b=l3/n+ay78r9niEqpZBX5mS5myKOHPIb26ht1clstsYvBq0E+8lIrcsrpyv9dXFSSXaBq
	 nOTKcOMYINfvmtNpoCPsb/xLIEQhOy751L2Yghn4oQz13HWSfUAWf6DnYiwglsgDPx7US
	 mUTzoHPxROhRrmhPvkTzH5bqXlTndVEdFENxq1jUryGgniRUTqcS2dfrfPn42XB1I/03Y
	 BHtjRryXeS6vH/0uo+HqyRQZLFo5HfUnCSahIy3LbnS9VOf6yEr3KsmSXRD3eLYm1sis/
	 5MNzPTTfzMfEXm5atSUcHPfAnjXCcPrxFYOJUIwL5QWLpRscp/gJvH7y9OEUur8/smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ChoNOuwB;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7842A606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7842A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ChoNOuwB
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso20397127a12.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796293604; x=1796898404; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
        b=ChoNOuwBR114ihaymPMDEmuA5RuDOB52OrFF/C/KgeCePkNCAr/AI9In/pw99dQNAh
         tYV2rlcm56hudQ0y1yy3EVQai4dIDAFR672MjY9QMvcTf0QpSIRNTcnblAsunBA6v3o2
         of6VlUtcXhlGR0iQxlsQijMKfnXsR6nwMyogGqigSH96LzEomwEiEh5pMVyAVpiJfHzv
         9yjx2yndNgigCj/rNJg+pl/w/I7adQsDAkCslkl4Lil4ltm0lz99g4d01bwL6xIqxiue
         EcLDmjgYpjNxRGj7GeN9bygnAOGSFFth/HJax9hE1KdxM64Z2P3XSwoNtWbgVAnu0hI7
         /0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293604; x=1796898404;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k0uiYjRzUVkhVQqpSZ+18wjAmOCWyU13vS/R94ZG3g8=;
        b=baOv1+pmasQYv9YUCyFiPacljFGvjUpGzZvYuZ7rjDYF71vi5D4WG3pMlp6JmEXWbV
         Xcqc5hyz08IA6IOlrrhz25Semiu7UbkNhxbD28y6LICoPq3uo3NFTv2FF3DhtkZnf9O2
         prbyuuLvPbrdbbEdL19z7LQ/154V0puJn5F0Lv6snOdZ6O49n9rjIFJoOPLz+3A7rUcO
         dACC7YJw/mW5FuWPxs4cWklnhSt5VHY3mej7u7ITwlVXoXxtaTvm+n8PZ2LOj/OjQLXG
         cJpdUqEsRCVEvOwnGAHqbO4CS60BPbicyRZ2xSxQplQ2WiGsBkd2GaMHswlFL51Ay57h
         JeSA==
X-Forwarded-Encrypted: i=1; AL+hErFP9+LliV0BljOGXU5XPS9Km0yfv/CW+9EDdXqK1JkvFpGCN8nJSWr88eWKLxtEVTdtNhKydp0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EYWXgLYlPrRuGMnuTlTdhn5UrHNWjYuEIfTE5pn+VyK/fx/xz
	mWjD4XMcTYHEp30d7I53jgVj8sT+RxlviTGNMnRf1TBbFMTjd99bsbmw1jrCA7BJlYU=
X-Gm-Gg: AZFdTZdpsyWaH38lCOmrkhQowl8QR/iBS3RJ6uUAaJJ89GA4DvnCj8niBzj8rO+C5Ai
	BCWOOhHqRCcDhR3T1AB5TUuVh4erSZRuXTJJJWej8e4ZeI1aPMbsPSdosJIIkeJRADReiUmWSWw
	qpnMYi2e5y2N0InMi189UkISl9a4AeXSBWefcLCforOelBQGu040A2bng1O+pOIg4nJYBiD/AeA
	0y7hQa8p+2tIrx++0Y5joqJJynP0n4de3Dc3HgtgvYoP7XmCGI9Y57TwmV9PKWbD4Tm144APA/u
	HmF7NL6jxXAEvHZnrOix95AfKJQwrQY2u0DxhtksZPgDVltcrx6hjE+KDFeQ0RBggAyzw9ATtUw
	3SwscfTEDq8mZ3pxVcnK+YbyHDOQ11VMUqJoUoUj48gEoh53smFp+qxOTONsOCL3cMcx3zfZic1
	+lqSk4wGeE8yZOOZzEL9n2wmqkrPylhJ1JK/XRe3pOYLcqZFVXIqMOLzYttKgCa+k/YC9+gC7l7
	pIQzr8gb1kBEF/xvlCGMqYobPmclxmYrI8e5+lwefIug5xemYebdRlK/c8PfEotDzdC2rUzLRCd
	JQyyXiO7U2fihDQCAV1xT6FEgWY/+aQBr7DQS1hpeDXg8CBk
X-Received: by 2002:a05:6402:5486:b0:6bb:33c1:ccee with SMTP id 4fb4d7f45d1cf-6bb33c1cfbemr19252938a12.14.1796293603895;
        Thu, 03 Dec 2026 02:26:43 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba6f8fa5b9sm16008302a12.37.2026.12.03.02.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:26:43 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again
 after unregistering it
From: Jerome Brunet <jbrunet@baylibre.com>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261124231751.83938-2-joshuacov@gmail.com>
References: <20261124231751.83938-1-joshuacov@gmail.com>
 <20261124231751.83938-2-joshuacov@gmail.com>
Date: Thu, 03 Dec 2026 11:26:39 +0100
Message-Id: <179629359981.3767986.8254684000680163977.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ivvwoIBh3BHqQYwq/WZbw4vhNp0RIIWrAJY1XG7Ul9M=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCzo8M42ZVZLZFOD6cGOlsulSWe+/+Hbye2y6VfHMyE
 fLjeWbaUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImcXcvI0Py/WbxZaOHljZO3
 WB/r/Jawecrfx/+UUi6KzJJ6Ij3zmwnDP8t7ivOes8r1Wor5TPRjm64eKB+QN/lq6YtTLGfCi9+
 X8wMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> __clk_register() sets hw->init to NULL, and clk_unregister() leaves
> hw->core and hw->clk pointing to the clk_core and clk it is about to
> release. A driver with statically allocated clk_hw structures can
> therefore not register them again, e.g. when its device is unbound and
> bound again. The second registration has no init data and oopses. A
> clk_parent_data.hw reference to such a clk_hw also resolves to the
> freed clk_core of the previous registration.
> 
> Keep the init pointer in the clk_core, and put it back into the clk_hw
> when the registration fails and when the clock is unregistered. Init
> data on the stack of the registering function is gone by the time the
> clock is unregistered, so leave hw->init NULL in that case. This has to
> be checked at registration, as object_is_on_stack() only looks at the
> stack of the current task. Also clear hw->core and hw->clk on
> unregistration, so that a reference to an unregistered clk_hw is
> treated as an orphan.
> 
> Fixes: 0214f33c4e0e ("clk: Overwrite clk_hw::init with NULL during clk_register()")
> Link: https://lore.kernel.org/all/179545567027.246915.947299820828330388.b4-review@b4/
> Cc: stable@vger.kernel.org
> Co-developed-by: Brian Masney <masneyb@kernel.org>
> Signed-off-by: Brian Masney <masneyb@kernel.org>
> Signed-off-by: Joshua Covington <joshuacov@gmail.com>

I understand what you are fixing here but it feels like we are not addressing the
actual problem here, more hiding it under more complexity. It also eats more memory
for every single clock on every platforms, for something we could still be storing
elsewhere.

The problem is clk_hw stores data it really should not. Because it should
not, CCF poison it to make sure nobody does uses it afterward.

IMO, the short term solution to the problem explained in this series is to
stop poisoning the init data in clk_hw. The framework did not allocate the
data, arguably it should not be wrecking it on purpose or otherwise touch it.
Just leave it be.

We should however put clear comment/warning that provider driver should NOT
be using that or count on it being valid.

We could maybe teach sashiko to pick up on this in reviews

The longer term solution would be stop it storing altogther. I think that
would mean adding a new registration API that takes the init data as parameter
and provide the clk_hw in return ... them slowly convert everything, then drop it.

-- 
Jerome

