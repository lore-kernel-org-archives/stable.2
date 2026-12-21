Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870478;
	b=XzMD2odWRFtYhSCCkpKA0/ki06AFH5hkTiubVEJhjnhxvksty0zYnVXeeBiM6mWkun/M
	 b51RRdyBG8XQZXKHDLSEbdWsNosu3c0zLzubrxMY9ZY8Eph6cs/BKO5XMtB/FaBzC/J+h
	 MkOIfL/syNNZD16YRu34Vrw61+YmtvnjLfx0nGurLZIfFFWXvCXqkUKcl2ClVuiSxFDXX
	 4XuWQJkVnWAeELQG4iXFY/ibc0QlMOKTheoAvKVbCTNjn+5A8EU2tf/NLKVbjVMq2DZIN
	 yvH0YQrswEO6oWIIsMt0X6ginMAYpgONQh4bDASPT8+L+xaMGaUP2UKq3gvKB/jogcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=HoMaPahvZOuM2oLQfSN5WO1i9BJs4/O+kbcRYj67bjX3VTpWI9UeEaGqlw5mFoOrHQtM
	 ObIFT1OfR7IOlpqywaNict0Bj5SSvGKkeikHMt/ateMw9xllMZeAcUHcK65K4SX31IiuI
	 LfsId+FQHJEBSS4147oKX7O6Lh2RMvor87+XVEu8GbC+iSbUs0y5+meqUO3qxdlcHYn9R
	 7UR+QRJL1oNyEUo+3RWesZ1E2YkAXj+Lii7B4fe7Hq8PPMmvKBrKN36N/QdAm0hcrlO2s
	 lhw7rWx9d19jfiBWP+NRjPX6LxeoxOrpzgn20BBSjMKn9cgVITTGpXVnRHvEu0JWe7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUK4meS;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DEE606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUK4meS
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so317670285a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870477; x=1798475277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=IrUK4meSyx7LpyNGvnRxGj3wWIpXVBQXL8TiUuoEqwTNhmc+id8Ho+sVulslBaFl+C
         5vJ4jPRuRaAMbrMIsAsBklSGdY5QzsM/XNmPBh8b0YhqJoncrehaQZkyLPLw17cRGiUV
         g9c62Pk9N+GNP4n9uo54HU3yJcMvkEyEPJ7l/BwyWfOesT2NaL++DNIhuztk/xyuWGiR
         z5QqcoBrQ1kIr7L/YnkF/WlJHt+QWtfwQxPod4i8dLqjZe8bowHbGxknZ02WWskvkKTy
         UNdQUlx4NQ1wYDaa1Ng54NWd6CmhzLfOvxvzpiHJAJi1itgK2yFfSXmALBq5/bJM/1cu
         nhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870477; x=1798475277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=Ko0wISnAvPydgXzdU/dkYzMbeaWsfPFOMTRwZhC6gE9+s9VSzTrQVebG/zznlubzU0
         2jfYu5czHgXX8zYIXEClWXvcJzbOR8HNTgAOuInzdu92fg5uwGdz8du/ah3DiwoR5pAv
         bqr/eNn+l1DOsK4004o8kyITTS2kMtZn6OWvoR2AcQB5RXGbgR24l0q9VztM9JBjjMJF
         jvUcezW0asuTiFRI+XrFJnQ0I9A7By705pvgBV64PrJvxYYvcCTaXYmuLGo5lfYGAfKt
         I5DKERwfsoX808fVEIuqHsQsjUGpvr8Uv6Ch86tGM57Sv7+PfXMzKs8fNhk0gFE0xMRZ
         XsdA==
X-Forwarded-Encrypted: i=1; AL+hErF/eJ3tVyr7E4IILQFYRdQu0hBlhGJa8xv6+0/xZCuyLjW5nlegp+aCmZauH41r5RkvMxwCD6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFly4bLoyoS0I5/fJnSIF7BbAVP9KwUJ8xvE7iy3O/EHombB6/x
	BwEuddGgC1oBoMaUpaMlYazc5gkvp2wIL1QJ8ErGLMC/UsjorGB4Z4N8
X-Gm-Gg: AZFdTZeC/S7qlh0Vh9dppoADZaToqgtCllhQArxsr3WR/FxhDs1p/4X3wWwPYApD0S4
	Lxf+eNl8CUg7EdBD9jhAKIUoXO8RjCL4sHD8bp2L58tdZx+y502Trfj176404P5i4A1ymDtXdU0
	P6/CncMmzNUPjs27NhzAbABDFG96RDzEvy6dBzR3pAV3t9f2MFAz0Xew3YO1cUNRPOrwqNHAUOx
	PWkNnYQP4XQvid0xosct5YfFF49qch2ziGQGPjEavSwP4vJyNvH5kzMyyjv6WKgknyUG4k5c5w5
	tmxi/1UunPEZlcxOC3HZ9GUb1M34jmAE36wxMhO8jdbUCvVklKpFOsQYDTzcbkuE+vyMzmKoWLN
	4SbsjipSF7+Qioa4epcucMHeGkrXfFprgpbm+gl6oIf2GSFeQm2ob70z4ziCRrIsuO/oNc3/29H
	Nqup9vExQjFJQh/ennwMsU/sTJn0WOcZDwdo/JmxW3PzJ/m1DtLOKKrBtfuRN5NIIwAqEYcA4B4
	15uSODdlqhGNYygyeVHgHkeFDRxE2cUMNrwJSSRGjXj2LgJEuCJKsRLyf1yNllLQXhQdmNp+duj
	Ua+xTiNH9vdkM2xQd+HBS2eoC/o0uETx5TCRDiCFs7ZzoHBGIwTuGF+fsRP/gp/OU9IMoXD7tPn
	TjT2nYTlDDJkYWTj4dULus01xHw8VAA==
X-Received: by 2002:a05:620a:2414:10b0:93e:c12c:fbcd with SMTP id af79cd13be357-951ddf8e4e6mr1029275485a.73.1797870477470;
        Mon, 21 Dec 2026 08:27:57 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm585142385a.19.2026.12.21.08.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:27:57 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: octeontx2 - Lock engine group teardown in capability discovery
Date: Mon, 21 Dec 2026 16:27:51 +0000
Message-ID: <20261221162753.15321-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011846.19515-1-gyf161023@gmail.com>
References: <20261221011846.19515-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
