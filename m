Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816366;
	b=kKpyN3A56n0S99QJPEdN7UIh7ZYuID3DJUTmRR2gKc0LPOYbOVcrteWzrQFj99qkiMW+
	 kARBnwawAajEEBUw+h81J19fNbBeEf9GEEHS8z3aa9NZWiTIi8xfmmHPNyu9r4AkTV5xW
	 gyXnPJI3suyJyv1f/rvyz90txZE/IlM5d2ySUtPoxTa6y1K6Fdi5uQaSrbAAxikRtvpL0
	 JLzE4PnFgB6t45G0QGGvCM3Clg6bULCxyqvJgm7pGoIMaJHBliZfiyfI6NkGYt9X5PY8E
	 AgfaTAhOFE8pn2jDiAJ/FUdnTmH+e+qZnugMIGAxJcn+37SbhmpK16+3huRIIC3Uaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816366;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GLjq0aPjKSKtDcua/vwegpxZM//5LXVPCDEVPZ2v5Zs=;
	b=IxNRl99qTH3ZOLy3C1Sx8PJzbHiVnRIbynsIlSV6vvEim6IKjP2Xn7ZUwOoDzJ2q/9vO
	 dA3X5vDFDdxW9Up9LtUsQf1sw8DJMOc/29+bz9bnLTB9vpWMvekbMsiryz19w8AV89+1X
	 D3E6XLXY/eZmAYqqmfMfsMQhjXcZx7p3T1dFqktIzhKI6Ow1lze2DtwxvHiM6hR7pRGlU
	 GU8dr97MbpQXVhxkEgtQN1C/sGkSSxx5a0nZe5CcIVaCJfQN1Yo1KY5oGUB/A1NC9c6yM
	 pwxxlX9sc8B75KtbyJ1PoE7kMc5kqihq52uBPjh6jVtVihCSigPgKyBvKHdnVLZtaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F64E606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F64E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56225046fb7so48363721cf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:12:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816365; x=1799421165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLjq0aPjKSKtDcua/vwegpxZM//5LXVPCDEVPZ2v5Zs=;
        b=AiRFUVn97yIxF5mpF1I4HeI2tAcfarS3Xbgv/yExW1VQHgJxwaihFSwrCkGzJ1qS/n
         GQ2/zYduIdsUQF27TNnfs0VC9/hHxwO4NuUguDlBNyDzMExcvkYQwKi2r+NQZLYQWYFN
         VecivcQb1f4uyD5qherTvfEA3oBUYhSPMEdU6nqlzLTx0zUawRFmENC1PCX7tCsQl8+h
         /xiZNIDmpnKPd+wBDhKChbOFIMaEODoTuxToklkH+cWGScuQ74cYFYeZOk4GVClcxmHb
         aaqIF5rOzY8iLr4MsmY6g8voYa0L6j8Ly5CQ/Wm37NV97swxUvoCYwOtlsd4QRjzdnBF
         6XGQ==
X-Forwarded-Encrypted: i=1; AL+hErGEic7YJUeW6NNVNW2q1S11qV8Pla61B3LeYwkCJMxY3ZHN0C3UjcjDRFV/vfnC3yFDY9JP5bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA0G4xrNrlKdRtZrXlLGT5g2Xb5/37TSEzuF3BZ7o8jT/XHqWD
	EEYeluQVHf+szNf8ub/pGkprWPSGZjk+O7Ogt0a20S2hWUcLzb263yUiOCau71ov3Zo=
X-Gm-Gg: AZFdTZewPX69ANNX9GORr9pU1GybwGyCF62GWTKOeS+GvNzJU3OBXAZ2xtVQ2/GRV4I
	/AhDiC4nKijPUY6vYkaPqokWizALEkxJbu6iuo6SXZGQDAzM/0lGGBN/CcUKo2DlNFO9zmqre3G
	t54ezf2cS7ytQLXxNaye2/fnZHObT5q6ADvXcvl3RsAfmhLL6BagE5gcBJmVO6FN9yKgelo+QMO
	VZZoZyfdjca9TJOFCYlZL3fuq2DvdZgsthpM4+OzXAHNlSFVJPqtLJ8UgSOppZYKIr7nsKAh+yk
	E+XovKv+f1MRQDVrXO2KTFpYb/A7oW3iiqw0JV1OK9j2Rzrhs1+dtmf3C1xYKs2z/4wkSCEtJB1
	xLg3NvtIwvG3yvlTO4x9e8oMAxFcR3dVcOfrA5D0+/Ex9q+YTEw9fJC/ZSn32onSdMfK4e8W8CV
	YD6tQwckQ358a894HgbhJBKWifU16wJ+mzev77YXKCSWpbkhxqlNsBQaKspE0wlO/hn1Ee3SBkn
	DjAX/08qNirXcERKzRRn/UzLNykjX3AZlHRr3pawJdtd7uoZPs8YtaXDohXKo2USeU1GU6V3T+6
	Z6912aEK97vtCwV1wPoxKKrcdl9Uii12nb1CNNGWphfomyOo7km7p1Ok52hbw8f/5C8VCm+QjbO
	yuC82oYTJ0xmjazhBwg==
X-Received: by 2002:a05:622a:60b:b0:560:7ca0:f664 with SMTP id d75a77b69052e-5622cb3a6bemr343521371cf.18.1798816365380;
        Fri, 01 Jan 2027 07:12:45 -0800 (PST)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com. [209.85.160.171])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm177034021cf.1.2027.01.01.07.12.44
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 07:12:45 -0800 (PST)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56081eabcefso77681901cf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:12:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCke2z13tYLdaGBgq5TD8miHZSBz/e+EtHCg6P2Uv9WGOv7JWZEwlBq5nbxOduSWvXErk2rdo=@vger.kernel.org
X-Received: by 2002:a05:622a:454:b0:560:7b86:1443 with SMTP id
 d75a77b69052e-5608f478790mr546500541cf.34.1798816364655; Fri, 01 Jan 2027
 07:12:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
 <20261227235002.8396-1-martin.murilloh07@gmail.com>
In-Reply-To: <20261227235002.8396-1-martin.murilloh07@gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 16:12:33 +0100
X-Gmail-Original-Message-ID: <CAMF+KebEXUksQaNNRwLUoJQS0tA=eqbp5rv9aZao8GhAuC5mMw@mail.gmail.com>
X-Gm-Features: Aa3M54pSD5Idwn7A9YHjPM64UV7KtqYq9Z5_WfSm5-fOJbPQgI-dkzhTtYiwydY
Message-ID: <CAMF+KebEXUksQaNNRwLUoJQS0tA=eqbp5rv9aZao8GhAuC5mMw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: EC: Skip the clear-on-resume quirk on Samsung
 Galaxy Book
To: =?UTF-8?Q?Mart=C3=ADn_Murillo_Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
Cc: rafael@kernel.org, josh@joshuagrisham.com, lenb@kernel.org, 
	linux-acpi@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mart=C3=ADn,

Thank you for the patch, it looks good to me!

Den m=C3=A5n 28 dec. 2026 kl 00:51 skrev Mart=C3=ADn Murillo Henr=C3=ADquez
<martin.murilloh07@gmail.com>:
>
[...]
> Add an entry matching "Galaxy Book" in DMI_PRODUCT_FAMILY before the
> generic Samsung one, with a callback that returns a nonzero value, so
> that dmi_check_system() stops there and the quirk is not applied. This
> also skips the drain at boot on these machines.
>

I tested this on top of 7.3.6 on my Galaxy Book2 Pro (950XED, BIOS
P14RGF, product family "Galaxy Book2 Pro"). The entry matches:
ec_event_clearing is now "query", and the "stale EC events cleared"
lines are gone, both at boot and on resume.

3 out of 3 s2idle cycles worked: once closing and opening the lid, and
twice suspending with the power button or from the GNOME menu and waking
with the touchpad.
Hotkeys and AC adapter events still work.

> Resume of devices now takes about 153 ms.

Here it takes 106 to 111 ms with the patch. My laptop did not have the
2.5 s delay from the quirk before, though, so on this model the test
mainly shows that nothing breaks without it.

Great work, thank you again!

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua
