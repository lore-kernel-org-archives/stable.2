Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985147;
	b=s8VVmEFsNPKQ3cFCzsSDvV4PL73H0iDT5dr0xiRGjwTvmRIzR7sso/eVieBrnsaTLqN7
	 f2Fe8MJ/JDi4RJCwjjNJuPwniSogQyka0uHVcFTI43R9ogL4l3hDdRhc62tIKam16DAis
	 u3bVnz3OSBFKarnnB0ri5dYKHminj3wrP4br7jqnFqqDUB4oIxWavfEPDpVhNwkLbe9ZC
	 DAPaky5ezwy/DuCiD2yYJ67+xd1ArwybXVewvFdBBhz7Sqz35uZ6fFY45mBMprfPaA2Yf
	 p9+YOaaN4m224edq0GTZf5voDpKu1mUVP4W52YQ3O1YmzOyv1xZD9T/gCalSWYuvnhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
	b=QlSzF3m4kbq/imd++0iecIFKFv4GXS2McrmUp1x3AL8s0EJjqHPCrSUQMFl4gCqyYFzE
	 85VNEL5N/PDhMrjCDfUiqfVz58bM/KilZaWm+EBxJm1686lOz60jnHZy+Py5ASr4BMaZZ
	 zupN8SXhJvdq0tOPJE1uLm/LTQVKy54gyNmsGaWkRU9hBQ8YTxjNhG4dRr0tMvHI0vyZO
	 1wAsi38/9WbpZ7mpGmmZDFeVTmgUuVqcpY3Byqe6jiaFHMA+rCNBUopRATQlSOSsrjdu5
	 sisdcqG8uXDm0duxnuOFrb0TVBZ6LPgxKq3Mx+9zff2zG2/Ue41B1SOv5GVjDeo2E6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F776606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F776606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ds4FnnHc
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b502b9b702so8011717b3.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985146; cv=none;
        d=google.com; s=arc-20260327;
        b=a+7SRmFiellQ1QqoNyfgqLxLPz46pyr29CvPMY3Gq5dADhMmP6bVTYXZlBE7xVsd+l
         1+tKul9rCTOW1SOogwWmo0JNUWczxg7kCZxrXHuQ97JIwxqmilIKUt3ha1Q9YsosnxjJ
         Y0ORlQCqoesMX2cl14SmxlXbZxWSo1WwwjlQburM0pKbxLipViR0/w6C5eLdoWZH+woy
         YEG0km8UpytaakH9GPKkED3cS/YMF1O2PeelT0nIOb60qQNJWcblUHD8GElCUOq35MjE
         eY84t7whUAKXlFr6pzf51Mi1Po3WfgS5+xTtyU3YqawOmOcXnLO/8sOUyKIBep+KvjFv
         9bSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        fh=+KDqHWW8vBGkFAh2vKy3vH8YAT7UOPwvkUCCJsfW7/I=;
        b=ItIxYrofakBYypu/OGqwcXIkEg/OhVJXRzFgLirdyNg2d4pjXeFtN29OST3ZPdF3NI
         3tyKITdQsbx5Lt0tUYZZobXO94TshKqxzZppLEGmc47tyAXUy0riQbYZ9caGhxLm9E4E
         zlh0XER5rBOT8hY4FII/fF8lmtoekJ0Ty9/OBTPUQ7mG8QvW71qvWea0PnYBdWkF3KTU
         vvViktMFAM4K9esAjX/w6oOkLJz0Y0KBW35Z746wHc/EEWheSYkAi/JHXTj0A+n5olWk
         z2UGKRqsHc3xU0WYyFxSZu3MBWJ4XIGaJ8ksExhQQC2iBNzMEZueXZnrE3CDXGdNpWj2
         edfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796985146; x=1797589946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=ds4FnnHc3UML43Y1IAgBSP2h+tE4oNCn6I5MnqoM4kX+oJRh/jec/we6nC9btBlyql
         dG73js1hghypLOsvNzZFVdZchb8PNO8eBONSirg8mYZerMe0Fv+yw/LqJcbJZvqNFiNy
         /bGpveYY7sV/hG9LWt+dszWdVBjBBr1EiAjhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985146; x=1797589946;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FRKRjKfn6vEVQRuWb6SbXuzdtTYDVFYqQTTCvd36q0w=;
        b=D4NiwGyVg1eeTJjp2GDAsuYj02co8LhS/5/ZIl6r3auy+bmOlPCYtE1Jbr5F69w29y
         jnlm/5L28Hejzutf8o3ZVXsODoCgEVeiWNrM03H/UgekZqM+aSi03uf8teaXi5q1FF3j
         C5AxNigLHt/3BNxx8pRyhI98ejiyMvL8gxwPlYk48ckpaCtDjSqNQ3ipHETru2s0z6oK
         giC50CnYemyBRFCLS+vJJEvTeUrT+M5gcAyEsfnGWHmD+BwPB9d+SHCWCvo/yguN6mIQ
         6WyZd+SYOhHPGGEpb/agDjohAJPJGpSppiog/QQOcxEzGAhO6sDxnQvoskJp9bpslgGR
         1gAA==
X-Gm-Message-State: APuU4Z8tR44D7FP2458UCt1Wi+6P3cc4o4rcHOXl5PuyGdf8kWyz2nhY
	vg9DS1ploDASqST1Z+ANh16jRIWz5bM4zNq4S6WXxLKkubLtqH6d7K5qitIeFu8c9ygtCwLiXU6
	yRmoudg0t3IYUXbGqRvfyCPiAG8MKYLm6o0PlGzJFTg==
X-Gm-Gg: AZFdTZfW9msyfmgIess/wYC8BZ4qIEiJHvUVgOkCfmkcsyhzVNEgKlNsTqol1LChiZ4
	AsEpL7fxPyAzGMmvjX2Vfo1vnnqW4eRPuKXmFT09IxRgZBi4ylaDmv0Z3PRUhegYSfsqOG+2guw
	sqYQr+oF+c7YeQpVJDVffBktmk+btd8FQGX44nyTKVFMaN38kqYrAyQNs8O9mkRBm+R50jL08GA
	zUKYMgT3s6FpaThm7ngvRSXBP7mWqJJmZlFjTep423+Wq4EnPINv339e4vjnqgoQYHd86WNit5v
	Cv9v9pxBbLMCPDxjQ4sR918NhYjnbmGO8I07PWcZzrd1Un9706jmc92FW4vUpAeAXjt6rYyGVPb
	7rOnwrAyZqDs30muC2ckZ9nZem0N9Ko1843rCSAgGaRfzhBge9pQu1ONTPXkak5pbbFKIZn855V
	utIQoTtlWPh8R2qYgRRR10KUwWYc0AerJ/GIblqu9sQD7UsJMJW4OPuQQTYavIHWstYLTmZWwoj
	kw3l17IO2myHQW/nXYTn2j8r/U326acIC6S
X-Received: by 2002:a05:690c:c50d:b0:8b4:fc2d:2fbd with SMTP id
 00721157ae682-8b75ea7c172mr10854877b3.22.1796985146266; Fri, 11 Dec 2026
 02:32:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 10:32:24 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:32:10 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 04:31:53 -0600
In-Reply-To: <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com> <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 11 Dec 2026 10:32:24 +0000
X-Gm-Features: Aa3M54ojCtrDFq48h0TBpWWyNdjtq70nZtu9HNq0y1uSR5ec-XZIAybDaDPJr2o
Message-ID: <CAFaZ9eoKggW2inHRE0cBG_RpyXST90Zrzwrj6GswRP6yUoHOoA@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: quwenruo.btrfs@gmx.com
Cc: stable@vger.kernel.org, wqu@suse.com, dsterba@suse.com, 
	linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, tiwai@suse.de, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026/12/11 20:10, Qu Wenruo wrote:
> Stop mixing two unrelated fixes.
>
> Mixing the two into a series makes no sense.

Agreed, sorry about that. I've resent them as two separate patches:

https://lore.kernel.org/r/20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com
https://lore.kernel.org/r/20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com

Please disregard this series. I won't bundle unrelated fixes again.

Thanks,
Dickson
