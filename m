Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608770;
	b=snOjjfvmnl8XPIrEtYYdLDYdpk1a6onOpBGYzBG6HPdcxXKYTU+RJGP6FMh4YxGwIW5d
	 2ayB0bnRs56no+fdcVjQvnvh9EIuDYxe+4ido5TjfgWKn2jEn6YCRIRFM1eQCSJKz8Vgf
	 wuZS7ZIOtcMNPhpAI60pvnI+Rp5r38tjNMmsW3VOCqecy6lRa92YIV7aH+0r/Ut2jMqnR
	 kI2HPoo8NpCMqq5Rh925Gkdgv9IuW3aPn3YmS8mcbgP50hhctpWNobK8hBOVaUtlmvtQ1
	 wRAhb61RUeITOP2WoCsNLBE8/aet+fthYeS/xqzoe0TZLK5akRx8hE2WMqN1uw2dvXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608770;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
	b=Ew3MIOnWziYQ+3rnUDTc4EFs2Wguu4CDYqUGO0b6BOwI6Oa8XMn/XU+RWxRBIqC4tdTm
	 uyjs0QMAR0gcuBBoMgmBv2CG1iCOEE1XbExFXycBTuiTkdAfu88ZbZXevHl7LmfUUvBhn
	 14UAfjd86KN3QtpanstJLm1N61YMGEbaSw8GA9BWRwukErD3xPvsLeR0/8Oez1j3mHYss
	 t2JlWJV8Dal/uFvalJ0DT3PTRJ4fhLq0OO9SgYRNPxPuQsqJFIuX1od4ge3E0rfBtLepc
	 +nROpsH2YJHebZ50zdfZoa7NJhTG9DhUUvAHfDHt83QcvysubMdecmZ8F5SiX/CUyaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O4gfWEhA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fx3tLPym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E7F606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O4gfWEhA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fx3tLPym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608769;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
	b=O4gfWEhA3aYJOaRkM8u+yvlwS8fDCxrOOv79IHoeG/87osW2msyiA0wicspxSDlsDaTKqj
	h1yE3oq7uDelWJ9RYmP8y+srYuKHEt3lBzfYjfvVpVjy7SpWN+2I7Y2GbpSwpApi2EmmJ7
	W1Zbqzu97xtfDXlUprVtLOYZl8zSTfM=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-o0NMfw82O9CbZZYoyqkjaw-1; Mon, 7 Dec 2026 01:59:27 +0000
X-MC-Unique: o0NMfw82O9CbZZYoyqkjaw-1
X-Mimecast-MFC-AGG-ID: o0NMfw82O9CbZZYoyqkjaw_1796608766
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so9390508c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 17:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608766; cv=none;
        d=google.com; s=arc-20260327;
        b=o1qyKX7YIIsTHIgnFjsu+I+KRp0dKMq3c2XC1lbgQlVPGfLUmAoh++3p4WnR1Wb17H
         rAlOsqxKAEtXB77m1rp661FIyXejsXWBeDlLUPSDzYMPMFjeOtiPRIhM6pLJ3GxjJeDT
         Tu8Jsqxt6+cq5hsgFVD0UotikZoN8xyZsoqBXyAEzIN5aNiATyMq9Zjudb4mXBZucJky
         elHPCjRnfhdsOqRIjm5XaJPNza8HRk49GubxwWLgsXGbHn4Lcq+S5MqsGWCEWIK4DDzd
         Q5b6D3XmEIB18JaX2POeu/eJrxp2OpoTafatfPDPDbf5YX6D6AJjSPpD0u4bJGB9ME/p
         O9aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        fh=n3bJx1QjG6fa83K349N5LiRHsPvV1eBTkxrMA+tB5Fs=;
        b=DVqfuWSB9q2R9ZsRaGas/Ba7SpXp7Dx9sB9lw7j7lw6ywxEFiK91jL1c8ZNmuvneey
         L1SGeRx0Lw3xak5F6msHwFzQqZ0VcB2FAOFaiX4UKe8qGFsOLkKyBR35Cvvgz/KrQiRf
         m+7GMRf2B2x4AFk/YFkT7PCtH0paAdaUZQQOIZEn0juMwe9MT2ofzvDkm2LNBKX6cOF9
         goyHUDlYmLPuf9spB0iDFNRlQp/wKrpSquq4Xcm0aerDIHE9BCxNd3zLvEhBMRRrKnuX
         ypZhcYNPUN15zgoX3Lb+v43xigP4rJy5MMHqCTYZ1HZyxa7OoFhszGeeDv4DBiEtyqzQ
         7g7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608766; x=1797213566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        b=Fx3tLPymLANKwQZDmXCsXvwTKewMiS2v2DRdhX8/jy6+AHhD4AYYUfWZH6ljkkEePE
         yrAKEB8xm+iYeT0N9hBFdTb0tfrtQVvt3OKmwUKl43YHuVKPtOIZUP+Jdrwn+hIxs548
         fp1yxNd7vQyUMUlOGTaDOLeITWUCebtEXNbywaYIWU9jG/8YH4xHeNMDhkpXo/S53zw6
         AzlrX21DuECBJAIDe4eSFk5sdaWCeYPm50pETKcQD13M1Vs2QKxLHjj9cwHxy4bA5yQf
         5iyhZexUvpRKcc8pzCfnh/DOx1vfr+/8l6swOz4NBfX+Ju1sUDKcCgsCxKCDupFbAurq
         9GiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608766; x=1797213566;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        b=01fN1qnHb8U3cdnvNEUwSuhk+ChNpEr2KaR6u2D7e7jPu/EXDfQ6md/4nsPWgRCI4E
         Bwee51cDqmFWf/3OIcujKKVTym70M6iCkYvk267yNTlqcIziFDuFPM7dIUpqJ9xIrtcJ
         L/zHb7ePK/Qq4z3p0ABaJ32u4PFkUeetlmJP1Ei7ed/aNWU9Dw1bAQj8jEk0HroBfZ2S
         T41Nu2SB/g9OZItrG1gpbnO3a0pOsKPTYiJHRjqocZ0+H+nW/9iEV2CI4pDJsp+UNqeT
         mcqirKV48vCyRiilOWABrcDpJYU/rOj6BTqhWDH1d8lvVslXe7Uchu1rEqxGMNNyyVzE
         zdvg==
X-Forwarded-Encrypted: i=1; AL+hErHWcXlaengIfjnFxv44HVmuuGmhSQIeT8kH4NUn0An1OHcSLiekBBgyPuKhHW7oPNrvBT6OgSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UofcZXZpJ3LolQd/h+Yk3/hOdwykvsyn9R96D5rIdvDkg1JGc
	kDLTy/f2T5UiKCWrHT4Xj3WwSqEqsXHG1x/4UQczzGWsCIjqKS0lfEGp6x3h7Ce1l+CnoZOkxB2
	hu4qvQDOELHgbkwdmYKdSxw+X4YeWM+S7TttoUCLZxhD5EQw8R5Jwl21Dfc/2X+AakyH4FFxeDO
	btsTiqwfPAkRTQwRESi3Su9+MGNZNYWQ2J
X-Gm-Gg: AZFdTZfILryqh83fJKxtNTUJ5w41jGzk3wCR3rKfeNMi06mRLnKQhND9oRwcDWeC+OV
	iMDWaRCTb5CL+Z8u/dfpzQHJGk8ux9l3JkOeFTGUrD1/HHzS2mF2+a45mqOZ4GeGL7nVX16bi3A
	J9l3eb4tB9g6wlxArinp+NCAMpDUd6ig5fglTTt3pYURiR53t2O38ouARtvhrWXTqFCDOk0MWC5
	B0dge2SbFIwvhvt
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr9465271c88.0.1796608765883;
        Sun, 06 Dec 2026 17:59:25 -0800 (PST)
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465235c88.0.1796608765422; Sun, 06 Dec 2026
 17:59:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de> <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
In-Reply-To: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
From: David Airlie <airlied@redhat.com>
Date: Mon, 7 Dec 2026 11:59:14 +1000
X-Gm-Features: Aa3M54rtSfiB1htb0IvxJaB4vZsAfGIMG8JVtxFW6WWAo8DTXp1BaCT67UJ22gY
Message-ID: <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on GSP-RM
To: Joe Finzel <joe@sudmix.de>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ben Skeggs <bskeggs@nvidia.com>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:43=E2=80=AFPM Joe Finzel <joe@sudmix.de> wrote:
>
> Hi,
>
> gentle ping on this one. It still applies to drm-misc-next and mainline,
> and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
> the past month without problems. Happy to change or test anything if
> needed.

I applied this, does it affect needing this?

commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
Author: Finn Zeruhn <fzeruhn@icloud.com>
Date:   Fri Oct 2 17:28:33 2026 -0400

    drm/dp: keep MOT set between messages when no_zero_sized is set

Dave.
