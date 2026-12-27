Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798339377;
	b=ZaYd72hhx3kSQAZRHf7BrIbmJzQbns8/5NNZSddWNeA+8u++IBWzLXYcw/GA4mJXZM3s
	 uxOVeILaAEwHIJ2Lq5As71IXLBQakWDAM5gV3m+J4lp0u9Eb2bUz9pi2nbAR3RF2qyfpj
	 19fGvWCeZKflyBDvV7iYw8gFDbNjhXPkuOeXPQovC0bW/xrxl/nqrN9M6QfvpYP2ke/iq
	 iJiHXc+3gGE5FAtI5YUDJAplj/5A31ztlI1nKm/TGmPo9YCaYogUAHtmUZQIRRi/mJFrZ
	 8yyFKXuy3X7n35dUK5qkusq1tuIo1dHCHqQG/2KkL24brOYk8glBXrc4XqoEm3bNKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798339377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
	b=DBTDmovTfLv4SSNth+fd8bnrcy4NlmgngL8Mhw7XZZKFx/m8+Z85+gvQO56zgsdSxVU5
	 C9l/7McDvYj+Wt7vzMY6Cg0WfUFY+tJnh4c/7f2e5YlXaB0v0qQ9EuXTA54YzNoKC02rr
	 hu65W+2YmP9X9DehSGX8+baQxfxUBvvEEmKskIwsHA1Vc4Wf8Tb7hgkdNNHEEhnOZWHCR
	 SsJYOnaqfGCadPq8y7N6yTJcI90Tldlmigd3zAJUMqNnkXKpOQ/Gc/PDurugffnFegAga
	 uyUDYpE0QYuqGwFAu2qmhpANGui0XUD3gvQZtFcpeAPW2P90rXKFi8CLl+HYacsAZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2KoL58O;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997C7606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2KoL58O
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so7143478eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798339376; x=1798944176; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
        b=j2KoL58Oviy4gdXlTzZnzVniuTTd9u0OXcrALr0im8S3fZh2JMtDjzaaawLOWNhH6h
         0uVu0D+Iw8eTwYiu0Uwy7YvgT0bc2UH0lWuIFjgmKT2ec+hZ9tsKTVALDVFk01ni8beY
         1b5LCT/wuIuH/xSxsPoyzER3dWD6ii8pz5oJMxhPtXAXUsV9mHdRdNzdFIKEzayKA2XA
         tEmbXNZeXnqL1q3URggaEpHhoflzSWuXnK554EoEPqcjxm3Q1ZyrtII25qduLz6RLuRb
         dsRkK3kes6nyHuX3m5dR+FsCZ5hSJvKFHb/jjCe830JGVxV//eJTFtEadvlBmUsVwyY5
         vNww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798339376; x=1798944176;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5erAtG99aPVUtkCUA8+wSmm1Mb1Ih71X/ue+MkXpn48=;
        b=p8HBDqnhyWRChBz0gnX9ogUtrN2Ji/KndfqofiNekshNxQaxpHrjOd1gc59BRs30nl
         s/1hfecJ2fTKMUo3nn1vMClePah/m6rr4F+MgujMdQkETqA5YHRhr2U4uGfvd3w3dhk9
         KS2NQlIp87cBt62SioPXFNkKaPwy2+P9bXRfyNx7St0nHmT0rNsTQ5BVi83zuOmV3q/T
         Kh5Z9L1OyG0aeL7W1I6jt5ZLUFSoAnwBoXW99qzyivwY2dUy/KMx6xaK8SExyB50J0Kk
         v83VdqSbjYQ65XXz8EUTkJOwYW0uV0jzkUq1k8FMx5SNNulmxpzixpeRyMwzHyb+sGmN
         kxKg==
X-Forwarded-Encrypted: i=1; AL+hErHVjaRAKG33eJYIdCaZsUR/zN0Z8GYGz8GzYo/p24yOEEGWimjq5Fuxq4Q+ClFxlaHUaRZr5cQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvc+QEj3sYlamMJ84BQ/YpnqKqGpeyDWn3SuJoS/GO4gRxNrxR
	A7/TYLajvyh0b4IY3ySu/mQq6ef2oqtBdT1KSaOyHXH/NV1EIVS1gKzv
X-Gm-Gg: AZFdTZcp/Dtv45aZejfDNbKYgv6hyAhIqBXJV+8U6Xgp44gcL6jPocojyvb7cJMrJQu
	sJv8dabznRZfzOTKQDXPlWy1VYWppm67FYc7uePsF5Kh7YmD1ioidPClv1j0zAwd6VyNwLjZbTl
	hca3PoJBfc2Z5RC/nGQxv8R46Wm/wzUtm3IlxQRgfpgW+qRPW/wPNDIWXeQetMGuvSKx9Claois
	d4fSR6UVbUb7khejMwAnss5EwBSdOo4g9EJ+ZAlSQGTmeQMi/cAeuv0GA6Cqc32qhu0bTRDOjZ/
	DqFVlDEy2iGEl1JmaFcE5UjBOorQ++ngEFbnDVAXzywFJd8MRMN1etD4Wjp3f6fkj1A3om5Zfa9
	J9C9puMVHqAFZT7E4nyFBbqv+XUtHCxP9+Etpo2xWemvDOTWerR+KAgtG+y8oGFFW1H+HazLkDR
	DBzH++gEVdEMbRNHlRRRQE9iBNnVEBssP+6DU4IMnVmLCKAopbkI6AgSnGcnIIzfrc6Y7MIfDFP
	BVTP+k7RIfIF1nkKLssPfp+fFqC/enGcjtZ5lblvLOkGlLG/PREg6qJi3QIga8xWqGydg5xhVtM
	hCAIaNY3ni82luOuvoaJFgKVg0pSV5pa++fGK0sjHoS0++gKxT8628GozpK/f8wRTKU8/Iv8Fq7
	an6HcLqERJNBqHD0=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr24323356eec.14.1798339375490;
        Sat, 26 Dec 2026 18:42:55 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm41101470eec.29.2026.12.26.18.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:42:54 -0800 (PST)
Date: Sat, 26 Dec 2026 18:42:54 -0800
Message-ID: <0827382ff57dd32e377441d31c322be5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Christos Komis <ckkomis@gmail.com>
Cc: linux-input@vger.kernel.org,
	Alexander Gollings <levirootsmanuva2@gmail.com>,
	1971701189a@gmail.com,
	johncarlo.b.austria@gmail.com,
	doublej472@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
In-Reply-To: <20261226234013.11002-1-ckkomis@gmail.com>
References: <20261226234013.11002-1-ckkomis@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Christos,

On Sun, Dec 27, 2026 at 12:40:13AM +0100, Christos Komis wrote:
> The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
> share the USB ID 3537:1004. The T4 Kaleid is an Xbox 360 type pad
> (interface ff/5d/01), while the receiver uses GIP (ff/47/d0). The table
> entry for this ID hard-codes XTYPE_XBOX360, so xpad drops the input
> reports of the receiver and sends it rumble commands in the Xbox 360
> format.
>
> Check the interface protocol in xpad_probe() and treat the receiver as
> an Xbox One pad. The T4 Kaleid is still handled by its table entry.
>
> Fixes: 854d2233de0a ("Input: xpad - add GameSir T4 Kaleid Controller support")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Christos Komis <ckkomis@gmail.com>

Alexander Gollings sent an earlier patch for this same collision:

https://lore.kernel.org/r/20261115135814.34031-1-levirootsmanuva2@gmail.com

I'd prefer going with his approach since it keeps the G7 Pro in
xpad_device[] and filters on the interface protocol in
xpad_device_match() instead of adding a hardcoded VID/PID check to
xpad_probe(), and it also sets MAP_SHARE_BUTTON.

Could you and Edward please give Alexander's patch a spin on your G7 Pro
receiver and T4 Kaleid and let us know if everything works?

Thanks.

-- 
Dmitry
