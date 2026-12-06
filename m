Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554205;
	b=32Gd3IlKhdxRx13cjQLRnLlngR+ohf9Ko6ZwbtR0DCoxujpzNZemHwyFuLq1ifpknJde
	 D2uZZaumgwjNXNhh7iR4cPAkx6b/LhESzC1XgLyQlcSikX9pg4rcmSOum8yZ/yQdLnskV
	 zx6d8H/68ornisn3xJjLg6vchUIxfTkyAm/If5VYh+R5lV/TmnrMUOjNmkKPJerqjB6mo
	 jWagBP/qTiLedxaMcRcBLBHpgPPnAb+bdS5DibTRPyeBEtzeS5PxvgOfqRsV9GONfxADS
	 kOETpsoyYEfsrW4sjYVMfQXbemd4yO0ky2+OJjFhmhi+zz25ZQWTllJ3mRxNWeulcxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
	b=2uB7zmxFwck/Vzqdz1ipI7Cm+QRNVJGm1J8qgrcigtLbiciqWmZUDy5lmTkRUKf0tvyb
	 lhoqDpRyR8wsoNE6WMHCFz4bbNanThtHBb6cBayItrgnTW5eGa7eq1fhWwMSNZEh55+yQ
	 8d8O6OC9YJOvLqarnjHDpqv+YAWZm3CsxnLru3L7HOaiG2MaRWgctOIU507i6hxdJHDg+
	 fp6WIskYCS7njicWbFqVelGXuLp9eepoPMTe/cVIw7MMdhuAqOMuPk0tRe8JJKV7alQv1
	 bU0sQhKISG0kK/QoXlZ1fzmn9fKCVXH16fGMZ7QNe1VkG8HveZsurXYJu1ng3Gkx72w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC35606A326
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC35606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so135101e87.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 02:50:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554203; cv=none;
        d=google.com; s=arc-20260327;
        b=sjTUWwcr1staOJZE/6CXN/TIRO19hJ44PQVhl5uwYIaXQu9gm4NfFiTLg2Y6N6mByV
         HjcZP9tZhD2Ch8BWEbG60WZg4GBGhTO7V16egdOTvKqGFltVgOEw0kf+b9tdLGhUbKMD
         9urxjC3QC+IcZ0rLPUD2o/6LAaapjFAP87uQNZj+QXnZET89/bb7mpagIdDQYPMzAq0G
         Yhv6o3xV9CXi6v5HJL8HnOhPso2wFkABkT68QqbuPQeXXRlPf+/IGFbz9pRFBSX1+GAb
         A0MfMD+GY/+zKCxCDcfzmsMcK5adM8zt8W2Klk17gs6TwklWqFBovfAcXHeOpjWNcOcL
         gFYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        fh=R6GenGo0MA6AgFzGTf+i+fdpBv8Dthnz3YYE76qDo+A=;
        b=JGg2mnN29uhVTdVa5FP1rDJ0HvKc3aXFqj1rW6XcdtzGhPcnqg00jjKlQrh6QLXGS6
         z36H7dUtV1zwmTVi8VGBHFGKtKpb2A6E8Z1uP3qpHyUDMtF9PaWRsUXCP1/y4fNelG0R
         lmFMcxGNIhd3+Q645LUdHMx+cAU4ecWDaYdTkicchW4mlO81NaZOAztT5XzaCaiEkfya
         oVpF6d8wKN1BOcQE/hAR6CFq7QGxAOLvFI3cHSKojNAHyQkM05plQojsM1NZWavV1n7E
         dNiiiVCPzFdxgAwFeQgHy3oBhS5uw62BStxRsfcjaEvH8cGaNGzFMDG3UAbHJhsgT43H
         m3qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554203; x=1797159003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=b8awyOJY0kFpt1pVj9S7Y5r2Ky7m5qWPlC7NrYlb6j8u6jhdT2dOaxYg/J6zyHcoD1
         DReVeE3aQFWnLNHHU/qiJUsUdheaCs7WPVsw6LiR2Zqcrc8FKlrArE/Q73EnckHIJF47
         5ZvOr+OpxiczTSmKlYhfhwO9Bejk6R3p5rFmuIYsxU22l7UVR/1oGNM15hGpMaUbnfe0
         5nCDFphSy/jgejE1NJtyNWaAv9x/s6TAkR42PMzPVK5Un/fe8XYY1FDodeDhnBnG9K/c
         88PvTyCZo6pirB4d4x0ERaRaRMx3UllnXAb4mLYBNVje7JQtugmo+cLUgQVgGy9zUOLR
         NRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554203; x=1797159003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=v8izJOJWl0y5RQWrsKIGuhKDwDI8ijUQucgGbBYbY/KzLc95CVn7s2gdkjboehrl7C
         51zbnMcgujgwxjLyNbldyqRc4TdUJK6QN1Ieq6CuNUrF8/kOC6tK2Fu91mGSH1ATtHFL
         hSZisENprS0uJTzj2OqhZZMhZvyqfCa2y72Yjw7rioO/huCprXqF08ko4KyovE48A/Dp
         uED5eQyPr6XnOc8eOirqwxauz6F53AV3eguBml5m2ChYNwcFTFmYxvE18TV3buyMfxZ7
         GtmpgpTUaosIupYEa//L6ty+gtRFc71oVambvmw4ML2D2J2ed+JwyETR7t5XoBB8bNZ9
         I2+g==
X-Forwarded-Encrypted: i=1; AL+hErH5ZpMo3qZ4eZVx8UkTjspBeRz9CXg556tINN4fLOtn0kvTgk0NGkIwWU8o9LnHmy6hK9vOC5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNamDl4ESatnZhE+z2wsFP3n/ldEMTcj6UaqYH8guT11jzqGXp
	qPRG1dt9dl/2ZL/6C6Q3/w1kO46t2grxJpFgJGwXOWJ4u515O5yeRYZASAsmJd8NbAKUXx8xz59
	KCX58injcwuS+DUTZOAe5hvWO2quGm3w=
X-Gm-Gg: AZFdTZf4UEvoNARBlowqWzQ0pyRYQTzSQeClq/hs9qbG9kEMhlE2AJfcWKnL6OLp/TN
	eJ9ylP5PVsXcBP8LBxS/aVgb++VrgxUH1h168wpEG/6dyNsDDmaz6M2b6GwCFBUojs/36FnpCE1
	UP6+DoGbo+5Xp1u1YAPyxzo1Nf8qXHnDE30yIMOwEvddahyqZKiK//7oSxFebieZl2tv8/YrGWa
	Q0XXYG7gACoVj8S6FdIIkEPM8YCkJNTNTGm4+if3xIRkL1lpuj0iUm89nn/W6vEYXVbAzp1ViSj
	J+wyug5TS9hLEf4k85A/d9ufbRYVwLs3hwzXYD1Urj2Z64o88Dx1Y50zxRJN/N+Qeb4dDo3ZBYP
	can1gObhSTa/5jlUTGEPWrcCLz6CeOSm0tsFRu0prfzNRMpvetXKCoYD3IZMxymEXw0iZ+QEj5b
	RcVMthaJ0sTb6Te6qwDOtxtXfdAr4HXf8RtobRB4sjM1mxAhFGU9GY+Ird/3Xl/zSLa3lYT9dZA
	RErscVwV2KLGZKUdyum4A==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr254435e87.22.1796554203169; Sun, 06 Dec 2026
 02:50:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:02 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:37 -0500
In-Reply-To: <179645387999.3146.387259976163135946@kernel.org>
References: <20261204060656.503-4-luob87709@gmail.com> <179645387999.3146.387259976163135946@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:02 -0500
X-Gm-Features: Aa3M54o__H1WMiO2XkzLXnfL6S1np-VhuaHSsayJ7XH63e_6RH2YQhdh2_ORG2U
Message-ID: <CALa7h7G9BLqDiwqDrcs7P5QQKkXRxRSuPw04tYnCZ8sAVeSMCw@mail.gmail.com>
Subject: Re: [PATCH net v2 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, krzk@kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the detailed review.

The Medium issues in Patch 2/3 and Patch 3/3 are legitimate and I will
respin v3 to address them along with the Low-severity fixes:

1. In Patch 2/3 (nfcsim): I will keep dev->up = false after
   nfc_digital_unregister_device() so in-flight digital_wq_cmd() requests
   are not silently dropped without invoking cmd_cb(), and I will update
   nfcsim_link_recv_skb() to also wake on READ_ONCE(link->shutdown) so
   disable_work_sync(&dev->recv_work) cannot stall for a full receive
   timeout.

2. In Patch 3/3 (digital): I will update the drain loop in
   nfc_digital_unregister_device() to free cmd->req when !cmd->pending
   and cmd->resp when !IS_ERR_OR_NULL(cmd->resp), clarify the commit
   message regarding the in-flight cmd_complete_work UAF vs. defensive
   drain reordering, and fix the first Fixes tag to 59ee2361c924.

3. In Patch 1/3 (llcp) and across the series: I will update the first
   Fixes tag to d646960f7986 and fix the From:/Signed-off-by: author
   metadata.

4. The pre-existing issues noted in port100, pn533, and pending_sdreqs
   locking are valuable findings and will be investigated separately as
   follow-up fixes.

pw-bot: cr
