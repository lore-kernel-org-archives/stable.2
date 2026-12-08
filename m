Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740420;
	b=K4GMtkOomyGfgGiuuOksCqjUohSeCQfLzFBed4My0qtwNJ/Lx72TMG/2dNQgxE2Njn+x
	 JVM/ERsTEFvGRGT6ubi+wm4pwA5ppSBUeYw8AS93mEaQvmhWuV19u13sDx1KZPjbpdBGI
	 3+jq49Pqi2BE926mOSgnaZQ9QiBUQxTDXV4zr6hbxmrFcW29uMOxzHqbMezrcNa7G05Jd
	 mkJWczvsQ3OSy26Q+cTVCTLio9gubLclOTVb+lwLB5Z69zG8fp7AI+IFNryGcBvLAqQRo
	 eYbANMW3Rmb4x5J0aVEEzoXF37BYxnrBySDU4k36vdwTgHwT1eRMfT0IoYZF+fp715g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
	b=d4dDNHrSWBeQz7TdMmBZGY1a0ioZ5n5mTMTuYXpo/B1o9MIbk8NviOl2gmw3RVOkiQCx
	 2MkQwm1/KuZNb8vBblD8owEAcMYRffw3GdIwJVevhjTA0T/52oCZvcyEutKFRs1x3rOQq
	 jZ5/e/eUtV9SCm2Hs7E4q3VC92eQSwohVFOgJzqaNxeFhSvWF5FA8c6l0vY9QBNRIcr+L
	 OmXiuZkYAMBWKcm0YHCTVqxGkNIzry4ZEA1sQT4ufBeVFz66JZ/evRMVeJ0YON1kTADTV
	 IUmjRedX4QAPQeiPqwSs0H4Plvq5+e4OnI+fQP9UBSMms0y7togRUohPgOw41PmDWjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EgVwe/5q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92379606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92379606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EgVwe/5q
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6800e87.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740418; cv=none;
        d=google.com; s=arc-20260327;
        b=aygDJns4DUuimJ9s1j62aKNAOSMxCHHYh7q3qnOvNbdif+i0f8FpSAeXK0lJl0l96w
         QUlorIeZ6VxawS2DejaKv3ctKhH210+fg8kWFByFLAIH+W2FDAMhYytz7/Q/hI3eSHLa
         smqC5f4z5DBY8UEYN6giFCEvRV/MN1qgpc94OAvTnXfnp3R5wvGWt8/xHT+xoVKjUYIP
         Dc22N888CAM1O9jx1nH+9NKo/SveCmMnAeE7PETHB9WZWjXWWxrWfsKihXGuAy1jEkP8
         7wHz+PtINETfLSBUhjaAoU8yaCYM4VMbSOdEKh9feyhheje++Px1hdND4l7U4TcIvGDM
         ONAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        fh=LHL+YQTYENBsMzPxi0xGNrXFm06S60tXym5+4AXqr4E=;
        b=c13+VaLXdLdo92kNqmQxZ0C8wjs/9baK/Wc7sm2KMp158Cb0T5wy5h5HXv8Biklo+B
         QqQU+aCj2YrzJPxpjPla/URbyRLuLP+saS4tfVk+cvVLdw+IAMtGMHlIYuMG7v0iWO8m
         Ph8zBCJ6ezcMr68SeLmmQE24syhR5HHFCiIFTJpAr1Qn+mOYtqJupAGhp6gA3A2PSCb2
         4B+1em1P1QJDFIIPEXsaGwPQmFXZJIhzGqOS7P45sUQsmKf5XT5fFHw3LqWL2gittP/m
         v3QLEzDivV/1FcyxiQA/X2IzDVFNbV48e+K+3fOeFZeUPgAUdPlQt+Yp4luwCllxjiLC
         4Urw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796740418; x=1797345218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=EgVwe/5qWRd8ninx88QxEDD85Wx8MZFml2tATZ6KMms7yOC9PvNH3aho583Acz7C6r
         IfkDhMQDqM2Oteke0TK8Ds1vWNgRoV1ijL53EVxz9DWnEc+nyLnIM3aCgYjAZ+crjpt9
         cGXSyf8hil1Pl7dJvF7UECBHfO4yz2VFexg0zsGmeNQbP4UX+Ft1AZxfEixd0mWmNGwi
         EFh6B9HaJ2ShTL7zt2DkgBU/sp1LG6vjHumyFCmn7Bgp6lzBtm4CkpSUxNNmzBtu3si4
         kv30Ft+MGOCDikGnA+BoyS5lf+bBsiyroFZMyt7zIpjGZtMBjfG4UgWhACM9GIgwIvUT
         v2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740418; x=1797345218;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=dHYWq2Zvxbnr05T9g7Ahp4n6vZTOjol3E2scjNjydMgCUjWz6VcyJfmpKtwmj9iOKs
         NSVjlB77fjHVJE06yJSuViOvASaBRPs+8UnfoOsORKauGzLt60ctimHp2caG+zSIG39s
         XvcydiYyUfBwfOWwCdoE5y/Zn9KibVUrX+BS6g/ESJAX58vuXo12+pW1GDAspFS42xe7
         G1DNhu/sPsXIu0ItFtSaXoIyhTnf9T1zauk5pOeF+DKdaf9xaeGTdSZUv3EGsBEGFqY9
         4k0xH0CNGFPOZ9FPUqRXUjScrTLhMxcQaCwG2KqE+QElQc5it6rLL7N8NmN0s7pbc7NU
         jjlg==
X-Forwarded-Encrypted: i=1; AL+hErFJNuUo2qWKGbRxHhB0btMgBzL+592awgtsxa9YFUTJQb0MOQtnNo24miU84fHld8ilhF89+s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8PwAnC7j2xFfUZ+qxAzFb6EQoobzwkVYUekelC5rCqXanxJ7W
	WlJZMGPwkHsXzWjXHUQ0vtsAm+utHACnHtbwWFu4H9Z1ptCG4jmhghxD28dX3F6FRmner3NnBy3
	Ps1EJh97KlXFH/OZvbYZufSnsQH/sxO8vbuRPvEMQ
X-Gm-Gg: AZFdTZf48EHQnW7G+5bQ4CrmNYpkp3mnkSbJPKfVPBDo9GZl5nTtkQxLuFfHqxWdJpJ
	KEruyTwtBv3r6QmhnZY1/KmO8jt3TuxMbGSVvEVt//7YVxjus2KwlIH5XNl37ri6jMIOzuXRIze
	+tAOSSw7HwLUSjRQkCCP5iOmPHMiJJb6sBQMF0VDDMfTQyY4IZcJ36ZkIss5HJaJUwhcpgN2elI
	aqvweoXUdlCxjiXGoN8FaqzKEGaSK7+XANEs8bGyekHNIf0Rf8pHdWyfALbNJpwLjubdiGs6jdr
	WbULxV3Bavz/zht4oiopauuNzUGYucdOutx2s2kv3i6J6n6fxwmPMw9Z6Mm3J3GwsuBX0iKb2bt
	bwPwKH5KRWZIy9T12xdSBIOzVvbZybY6FnGiatRXI15kNw7Gn/RNoy97Gdlz5cF+yXdEfCyZyYj
	Ifrg==
X-Received: by 2002:a05:6512:2c8e:b0:5c3:9b97:dd08 with SMTP id
 2adb3069b0e04-5c3a955e5bamr102185e87.0.1796740417149; Tue, 08 Dec 2026
 06:33:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026112206-lapped-unvalued-8696@gregkh> <20261122115639.2912666-1-drunkbatya.js@gmail.com>
 <awaqAnBF94n5t3sC@black.igk.intel.com>
In-Reply-To: <awaqAnBF94n5t3sC@black.igk.intel.com>
From: Kyle Tso <kyletso@google.com>
Date: Tue, 8 Dec 2026 22:33:20 +0800
X-Gm-Features: Aa3M54osDzPNg7i27igPaPV15lVIVbxjD_ttv762IH_ADUW0Ha4n740KG-lI8fk
Message-ID: <CAGZ6i=1_uR-_vFWDJx0iPe_QdWSHbACx0Ec4F5KVkbrncaf=fA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix missed frs_sourcing_vbus() call
 during FRS
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Max Andreev <drunkbatya.js@gmail.com>, Badhri Jagan Sridharan <badhri@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 22, 2026 at 11:56:38AM +0000, Max Andreev wrote:
> Since commit 0908c5aca31e ("usb: typec: tcpm: AMS and Collision
> Avoidance") the TCPC reports sourcing vbus while the port is still in
> AMS_START with FR_SWAP_SEND as the upcoming state. Because of
> _tcpm_pd_vbus_on() ignores this state, frs_sourcing_vbus() is never called
> during FRS.

Nit: "Because of _tcpm_pd_vbus_on() ignores" -> "Because _tcpm_pd_vbus_on()
ignores".

Otherwise looks good to me.

Reviewed-by: Kyle Tso <kyletso@google.com>

thanks,
Kyle
