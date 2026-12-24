Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126485;
	b=JKQt4cQ2WGte5A0NfQNj3arWf5HNYZXwglmA+QjWO6i2wAHIaA49h4G/wbLlAGHAHsxV
	 D4l5AGqfCbjXs/e0EXtAXx3WFHiKQGA1ulqo1w6AxWzX3pF2h0s+za5VyMHw77TOMl7P8
	 iIdbLbw1xZUimqcZYhz6EOq8ErILufCZLt8xnsMACR02Jk50t+8qdOauiRzDL96CLrntC
	 DZRO8DMbKe9bSs1bRLxAhSDSxyk3gbq8wJHnAbeyELb3N0g+q0rIMgxb7fBERNcIVoz3S
	 wXbB8+f+uoS0xrXUv4Ot5xNdmdDkCbkkvGGip4Zf+k0mQymggTn2I8nc9VxqgRgqbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
	b=ms8TZzgNry5aAFeEEt+icpPmip2Kmxi0jbeOZubkmkLP1K535InnSWRGjXewHWzAfiwC
	 o2DdbQj4c4vXFhSK0wiko5z6hpIoiNX5i273qAFuAww/eFSuLPpITk3grDISX7CrQeI6s
	 N23pUkuyjhX5Eq5EFpkPnMQpDVibHA7CpZG4KCPayLnDwvf61JFIZdid1ectwk9a7QK31
	 sUsDjhA9E/CITcK8mu7V2RO5PIpJrlA/Hx653PIxs81kGSnJRe5myy+5A4Dx+GfKNkO+R
	 NdFYTr8BIJ5eTW18yagayvMrhtP0UOyx6hKY8IjxT5dV1CDIKV1hqM8iajW+L1rj6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11387606A687
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11387606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2598862f8f.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126483; x=1798731283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=hcsZ9YzXyuuPSoTOcCWWIS049yDMs2NZHqc4jzge+JiEZmBrVk2aZSQy+Yu3U4hUEo
         JsWTBuL+Oe1nh+tufB2/E3dmxBBPrVWOA+wRLzIPVjJQc2gLIG4LFCXqml3Y5KXlmaHA
         R0ILxMTQ7tVQn0b1RfC+m/z/sHlxt58IBByrYO7cm6yz/rUrnkgHeQoH9upfxCD2aaOl
         0Bulcn6NOBieEAlDKaVEq+R0ntw/S5yV0SUpwBaRMBsS5hMgWl5YkVah/jmk3H0aBuyT
         k91BJBLfbzCPXQ8PM7g5150sFq7NKoPZaI2LYeuaMLZ6FnSv9m13sKwvcarMxyAO4JwI
         nlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126483; x=1798731283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=S1N4jBGYUC86bh0HEX37i1uyG+q/STLndLO7DY5L53y08ED3LngSHwWV9whxgwpI7K
         VMrCNymtZk4U9UkybxuAid9Ce97JE6j2EKygOfElHErp5ctYSjRCOkhk6v7gaTgnObLE
         d+oe2Q3T1NO1sSbDb0G9rDsbjJifPgKCyijgkWevETHX16UXYcUEQH89vnQaZ2HUbykS
         aIRWVy0OKjR4UA0iL/+u2ws2E0VW5r98hNURmvvlhEfePrL30juAH6BwbKutPiqPGXSP
         IAsNqwEfGFVZi+GIDXTmZY0W8vEUsTGfx5ndmnbv5+n3nAq4d3fNRUiMkLvYzZhcSA/A
         tKOA==
X-Forwarded-Encrypted: i=1; AL+hErEsFJona4Cwlbr1YoqMgxm9ua3O7yIMDLtXXnhrIUKtl/eKKHMQ469ShuiJWHVKOUkRQWk2ghI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc1c4u9tNqjzgdvKHkxCicyqv5lHjFEq6rHrEswv9at1rR5jtN
	+21LleDXpKPBWE2G6l7gVsk7ONvbOGdivmSDRLtQ6vxCB8fK/aY+5mEq
X-Gm-Gg: AZFdTZfOeLkjF+4q+9xuOspF411f+sk9SD9UuDturJXXvbXB12mIatUCwtJZvB71B3U
	ziHyD4udv78oySfK2y/OiORuPgPffnqw2Y7bQANgHQxJCb13W4hwufcmKjQzITDmsGHTndDgg5o
	Jimqi9Y0hs4mJcmiMTHJ1w8pkRqRc0XGbexQ8BC+Azz7hG1ybCYWZ3dPbFPNUfRWmbVwpBAW9Qj
	7G2L5/9xSDlPdYcAJi/5OVsMhvAml4MNeR0vp/fO8SlXiIXptHktmIiKcMWEX4XOHjR7Y1yNrL9
	LmvdOqpMElT/cqSIB5za0uFOAIlubzKKggH8VjHNV4IVXHLh7lLRLdjq6Ui0BJz67lpco6clBZ+
	OhQi1Kd6XOWrAbVgp45oXILb1aPYAeS9fhpx6XKB5DB6PLi83E20mgOP//DszIR94sVWguCeLB0
	KGSPm2N3vugJ9rlrLJS4vwBQfx1D7z9gHWUvgDp9jpaEovtsWOLpOnfIP/UkHUsrQJ2HUT8zDWY
	skEZRW9tHEbLLWO0oOWGGsu+/DzVu7P2e1lWhEQEktTWbZ8yybOv2isiO+pAqrs1or+Ekokn4qL
	d0vbuLGXFIFOtU9Eba/0lQTit6FDAxzeRaCAKkmox2bQy10nCTmt2ufx
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr17334067f8f.34.1798126483314;
        Thu, 24 Dec 2026 07:34:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:34:38 +0100
Message-ID: <20261224153438.320788-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <aysH9KUSoq7pmCxs@zenone.zhora.eu>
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

Hi Andi,

> Sashiko's review's still make some sense to me, can you please
> check them out or at least reply back?

They are right. I replied to both, v6 follows.

Mehmet
