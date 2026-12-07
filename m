Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663600;
	b=sAR6QNtcXKuMt4NhTgok8LOYzqOBW+72IIkSVu1ZPl7kk3KgqkFWTvoI5a91Z+qOKkqW
	 nurX0eOVyy8hx4VEjglPR1tVYKcJqtHHq5WiVm88F4kriPHf8+qoRbDmi+eJ36q1yXcCW
	 XiqCuYA2zslj6uZdTJOxOtqHrjyvNs8aQmp44hKtANOxhncqqVNdlrF4JB/pElFo9Lix8
	 psoJJepiGIYZ25pYYzMpHtkGI8F8L6rzqwRS70qGjlSunEejsq7fvwVdl+OM7BCYaPrOP
	 fxd++H7AZwlwFoX23vY4y8DvcDzo/LZvcaZORiL+C39ZM3UIFiAwg+SiyE3IBr6F+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
	b=tmG8S+i+01JoiNts4mUZkGOlOZwfGvqK1uv3yeXoiYuMUYyurGzeyKdhmlxufvAVqXiJ
	 svh1MK4CTUaZWNMaIwsHWvUQjFXDmZsGgPzymsPISR80ITntItUR8iIbJVuDG/b9MMlNN
	 RUqNqcRAmWNDnmD3czWJ869ZZ3dLjlvppxbpVsvjcyTWLzb6JViC83TnKyu+td5BVN2QC
	 3P5uOYOKmApp51v06Pjs26w14iqZmgxuqMOifaFYU4fPQDy5T3jHXe0B4iYtvQYfAWLip
	 jbfO5V58XpmjHtqFLmKDH6Dn844tjeLZSh/gXoOVQ9w/uAV2gfY3HBCubpbvnIaLUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WYNPH2x/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0833606A326
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0833606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYNPH2x/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24458925e9.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663598; x=1797268398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=WYNPH2x/m8mCgqGvkDOgoiC2HDcvdt8eMJ9yw3zhwQK3hGldsJVRZztZ6FhncAKBrM
         OjR7N0vb0iwU645L0j+z7BrLgCqgEOBRZRwvIGZIPdarnHrU7Sx5GXzxgsAg0p2bAp3X
         PL6gYe0JTobLOcjfx3KKsi3H2mqivzFdugw+fdBNYiySq4k6tFRtLgMtvHJLcvXNT66u
         41qAR0y+dX99Bw9NM4c7hOlfPdCkr0WGorXHmY7BR873BP758Vp434UCZgI01uJgfym+
         1YXzILDv8iMmJwQuyQMj4BrCeUAw1sRuv1iTAfsTYPPUEXixC8f6Z5dn1nE1RD78d1IP
         JYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663598; x=1797268398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=IV3RSWz4kXrER1330OHdrB1arss3mSZ8D8zaztNz9DMxHrjZmnMnyUlNtBsHWIUazQ
         blAf2YY8E+B5hJ50DxIKQ6x1ZKgW3mjW774zEXH9eP/ncvkheLL4j83oyxhG9q18AhA7
         PfZHi3cjl4IenSg8r1wTMZCA+pEaxdOneP0P2ImbpHOOlz9ZwymxmkXv2+z6AnoI9Ake
         eQ9L6xvU7Fm3Dl4RmGCnUH5A/6Ofc/uKki2dTAaFQ76ht+Ie4MTEPIYFTWxeZFoD6AL4
         OD32Ld5Pr0AtKvBT6um/DCCgeO5JUQJ9F/1x7vsmsxomV+K0TWScbth+VfcekeUo4MCa
         72+A==
X-Forwarded-Encrypted: i=1; AL+hErEwRb9G1v06e9Tm4PtWn736LL8Vf9jxgOAlH9EiRwpanmk+e5EbbspajHfer5PdpGlVbl6D7u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z98Znk0B2QIzSVpd9hmLM+voKHIKNNqg24m8jlCoZdrIlHAybFw
	yxiqZyVF49qFN1L4oLM7jFVf606EouY771xNXk8HcxaGFz0UkykEqkpr
X-Gm-Gg: AZFdTZdxg+JbQGBVCChUCpQAtl43/E9vPFLvlW7gjqBHgYNau9RXvSIRjDhgjqF1Hd0
	urdNdRE5N9XYJuzf16jLgAr9YXtbvIKwgUt8ZPrc/ccdZWb0AyZ27VjmNtq/2zDN123GU6Pz8xF
	Dhtiu4tfd1NeWfrtuGuVrijiopm2xDYMz8E8reve7/3TmPkQ2K8d0UnsrzOnQW+me7rkmIYx0sx
	oTgSqEO20rEKnL0DJndcmCPtsCAU4KHXxINYhrZSikHI61wqiAb/jtR81wAmvJySM38Jb33xhXa
	KMpxUB5DBW+3JLi4cfDnnAaiZx3frTpABlM2loo/2pcY+HIGv25PfwJ5+uam+dXvamnbj7gg5K+
	WAEt7wHGNBORPyg6mVO1YSmMHycrKSuexR/Wg7K9yjX7lzPmdJ2KMm8ggQYHxKH77TEjTMWSfsP
	APoIg77gPAlFVvjK4fSq0/fR4OLIpX6Fk5XZM0G8XOkyTEgdVnIdiXZwNTfimXiooA5dCgn0jxb
	e0A/JbWyzQjW+/gXprtP+A5QdXwrDwL314Db6kNQA/OjJEQ73T07ksbEuH1CL0J3M8JAu2nWw/t
	VGKswSkGK/0ZuH4nMY+gdIeQK+b4Ywi5QV4=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bbeb8c9438mr235120675e9.17.1796663598117;
        Mon, 07 Dec 2026 09:13:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm25048756f8f.54.2026.12.07.09.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:13:16 +0100
Message-ID: <20261207171316.3607343-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axbfBYgaTqIhRzrX@SMW015318>
References: 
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

Frank Li <Frank.Li@oss.nxp.com> writes:

> Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
> to avoid duplicate code.
>
> the second part to move dma_unmap_single() to these helper funcition.
>
> Please use two patch to do that

Will do in v3.

Mehmet
