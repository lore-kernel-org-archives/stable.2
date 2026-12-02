Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229539;
	b=0iCp7kicrULFaDPyjVJrpjp/0IRNQA1a3eXAirSUsGdTOcdxdyQvD+t63CDeHS6ytJuG
	 FRP/nIO80BbHv1eHSaRlAgxJ/4S1LGc2h7okOOBibxsy9NQH3v2BlDgpa94yt1pPUZexp
	 5XXAiciyW5wk9oYET77DlNpXRJ7Gnco9BH0XXpSx7BguHz4hyhXlBgmPSNcOTJx+4cIVm
	 VxQb3gYwkwZTyfAitH2yNuXCwM+jCN/XKv9MOCJiOUavSzYFG+mbMWKCWzZcbh7n+10QU
	 s/G4tVwxov/T5mkKhC37VDNenHeilvlWhLeL/BXUkoXcmPLCseRfjZJGY9QkZPYh3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
	b=jacgHQAcjNwC1bQykeOlBeN5agrUKKBe9TNU1CJmjc+O9/T+p35OyAsop7ym9GdGXaeb
	 4aFVN6WKZ2adieJ0/j98gLHU1ag+Z8qsQQC9/BxMCkhv1nLnZg+AXUWH0aX2gvQbEwcFr
	 IBAHKOpU49OdQTEAi33xhKDJA0US4EV2TLhPcM17G2HxAeIGWG5pQJIrPaW+G0YVA+67z
	 brCbVQumBDE1+bDcA/hNyHR6t68N+KzUecvdkWyUeshAn00tUuIEUutLfPwye5Sedqwlm
	 lq4187gkiFDLXoWEd+gQmmpoR5ropu3rY8oE4x2QC0TYxUlCGEJRRNlHz2eFJuMA8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E9B606A337
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E9B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9437233eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229538; x=1796834338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=p3YfkJpIW514gbmm08lEtZh/6wEJ0FVC52GPnLd+XauKaqnzMAoxYQMQcVRmi+0oXY
         JSyj8uy9jkynmoANsXwlcFYmCr0NDF+31ko9YVGZ3MPtuncj1uFZth3+spu8aAAWNLTd
         tXxpkAG8MapCWSdO93hgOICecCEh33iNtW7BPT0MpYMYLKwSnzoA8s1Gw+yThuc3rDaN
         VpzweRQBQ5VDzAX0qjMwu911o6uQt0BLi3MLM7MtbbDwwFFCnDF5dLn5DxJq7il9eFZc
         YnOqHLkdRwE3xX45KY8yxm/wew1HTgXe7nwOzFBiUwBS/CjDY4l4sVlju/FK1sW5DiDt
         /S8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229538; x=1796834338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=GUWLT2mWN2kEbM0K9SYB0GxHNXQD9ZEB/KEhO9kS2NEBw60cD8R0LtAWs4wByymi0C
         i9cG7IDKWOvIITQslwDNPNyxpIrnVUg5N88VS+XOpngN/MJYTWSBB+TDslykAqVXKIAx
         HoufpBaRfr8RIpdghrD+AueIvpkHuNq+QivVnYMw4dBrp4K6k+Xq0YC+/dUvsKRQ72PO
         z97NgPUeWJNGHU1HARdb8/wh3Ec9NkJt/iJcvhuE6iM1sKtzhIihp+tHHMoqzb+11+4b
         CYS5/0yF9INB4MyIu5DqefMFf3HuxWVyOoJuRfbF/eSusvHa3/z7zx90/v1CxALVU07A
         AHzA==
X-Forwarded-Encrypted: i=1; AL+hErEAqVsbDDFiBaloo9RAdD/AJdQQvBG1XZjnriDiM6B9JhVcNjoPgLy+tIxpQnys6/5zqdhSfrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qa4D8CQAhQ1EoBzukWUqjFfTUJffnTC1z6vgLD5eGQ0vfWF8R
	iZOsc+c51Fbm+vM4DYoIB6W+B5ZQgRPbpHbt9GUDjIG7C1i+GgCSyRgQ
X-Gm-Gg: AZFdTZdmsRHsOOsgypn0+Qib894KNz9zKb02+hx0VEWpwcNVBB43etkap15yJJf1aCv
	cmRaQGeqEAfdvld0zQeAdjcKsP3Ufma+MKzEQr/KwXkN9ZTAQbVf7XKCSlsnI7tiMcEDNKtV7iN
	ZcZQaNYkCps8k08rztgdgrCzOI/2Sd4l+/ELy7pdgYHSRTVSeQHu5DPuw/oQpZ7CfOoKTDo17BB
	x7qfhO8k6vm0+bacyLxBp2SWL3hdy6mvE708N8Ueb5baWxstcp9suHPoKG6IBf0nr6ngpnxyKSR
	CPhtsIsx6nthr7XO0W8pNeoOTzU9XlDvf+x29ikplwOdy8KcM9kaK59H6YFortMiNEefj3UITfl
	6WqQ3xOkKYxzFB+QBOImKx1d2UmxwSF7wIE/vMqzvneSDZdzvxgY4npSkfSV3OtvHPzhmGwkprz
	vNRt8UwthMoKVFgZ4wQc5go0mCU9q0RjBLAh5chD0Q0bY2gDXXaJNpPptJ9i5CMJi3e3PrjRH3N
	ppJbaDKSsQ/+7vX92heXKYHYteFgZIy6GAM2sMGdhxIdvWncbOgtydKj4o4H1osrYwnWT+08TEa
	dor2r+63TfH4Tp1DYVvzGNC3KcgEv6o51+rPgNzQowE1WyNHpkQnVRFNJx6hNevHtkXjQau8ViE
	1n1Z9HHyxOnfOJw==
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-386a0c0757fmr38947337eec.20.1796229538019;
        Wed, 02 Dec 2026 08:38:58 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62969704eec.4.2026.12.02.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:38:57 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:38:31 +0900
Message-Id: <20261202163831.743683-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202162645.GG3157946@ragnatech.se>
References: <20261202162645.GG3157946@ragnatech.se>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

Thanks for the review.

On 2026-12-02 17:26:45 +0100, Niklas Söderlund wrote:
> Nice catch, but could you move the magic values to defines, maybe
> something like,
>
> #define RISP_IO_PARAMS_HEADER_SIZE 8
> #define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)
>
> And use them here?

Will do in v2. The check then becomes

	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

and I will also update the comment above RISP_IO_PARAMS_BUF_SIZE, which
says 2048 pairs.

One related question, also in the cover letter: risp_core_job_prepare()
in core.c rejects the buffer if

	pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16

which is 1023, i.e. it counts 16 bytes per pair. Should that become
RISP_IO_PARAMS_MAX_PAIRS as well? If so I can add a patch for it to v2.

Thanks,
Hyeonjun
