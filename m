Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036825;
	b=MvtyAFt0E/iyQVgT/nmvxb3T9tf8D4KwnXf4IdCCXy/MDKdUOno565HnaHLj7kHrSdoj
	 hxIycjnKNpZeRD7gZbbyAwv/Ev5fIcX8r7mb8rKb/Tor5LDt3yKW9u7gfpidkwfLs9JCv
	 XfZZyd7s0xt1hl0fwGoBmJtbwLttmO98a9t/0MMx8FAqXt99HEukfjZYnnHiTEAAbfHEc
	 STeQxcjTsfGCSc0GiSZlL+4INv3ZjNMrvPX+YSo2Nky3Vn/kewvaA9YiXxivbJUHPPfHS
	 HslC69wP1K/4lHa4lUNosTXmidW7miiqECIZg/RqIeDa5TqV2bG04wRPQZuANHnJjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
	b=rFwvN227X+udUhJ4Yoi5ey63dYT6cp0mkWMFP5+MlLHjSUA5nxVPJLjgU7J/eUO8Fkla
	 UcVfeS6xFFlyUtQtS/8PD/lQCX62EOkju7dIcoBKsBstUrlA8St3Tu7YIbxPCecOwcjcv
	 FhtfO0B5AgeTF46ETjr2KOcn6cev7i6Bz+BimFMDnLsKSCz4406aJgZ2XVKHBkE+Ej/rn
	 SKwm4tzYsCWe7uuWJFsnq5/9SVbbqW0OVoQ+JEQgS2DTSnTFlVVkbTQBiPT5EMqNpxJM+
	 M2weefvoEOVmbORMiHuV20Jr7Riaiy5U1XRrKAKxKi8s0JEyzcTxFgbNn490WhpQWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBE2606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-77bf892b496so508304137.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036823; x=1798641623; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=IkghtJsZzOgcyAwmLzNWtXk5EVPNhrxoZCkyZyvqy3VCpvYVNFJS4n23TCoWQYzjf4
         ugcuWK1LGjOc45Jis+JHTpPXbtDz8pfYQfYlQuB3d/6G/Rjm84imgcGC14A6VARYX71J
         GevRbjj63z3b/F2Wfq/IxWhFcVJMZzHGPkjm81fJ6cEF7Sl2Ld14leOLKzTWu64ixvok
         lnd/tlcCWM3jyIPn0lGMB2q1xAiwrN8Okj8BSZsZR6kZzCgSNArD9mzRXE5uDPn5POlx
         +68ranEx9RD56T5FkGe+Kyjt5GUVXnDXOTmBpShiXgILKQPukQA7vzRru5OQgqeOm5wz
         oNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036823; x=1798641623;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=xsHyHhXdcOQPm9eZTf/Q+KZuE/Pn4JSatguGmAwvSLTqsvkZkIQ/+5Or4WZbzM9uOk
         XjeptrdZAVd7rBNhxYboFogMcbw4PRHuesqRyMt5LffhU6BSSEDighbsy+1Zb83Lq9X+
         MZ0e3NT7KYOJj0Vsx04VdVp2lMPkjW109VPgEdNklaM3tGpkP+FU50vTOFc+o6oL9qTZ
         tM2VaK2IbpbsAJz87pk8gPKMqLfeImK+I9pxpwjo2tQ7U4yb+0urD6hlnVZNkl0Z3aKL
         OLK0lp7dIHNBzKkkATN3PxAWlcQRkWe+ckcCsf3HRvQlrZd/qHYxcb385zm9WnGnUpNv
         vF6w==
X-Forwarded-Encrypted: i=1; AL+hErGakoTjjNmn7JoBe8lMilzgoqGh3wESv3LX82B6S3k81WfouBDBzg3qpvCJyfo6x6kmtLD30js=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8FH8W13QSNjKQaVX6eStYvM6uDK84JnxNTlVndrKx9Hwt81Zb
	oTBZ0024Ef+KmBnpxLxEM/6RgSkhnHgDxJnBV2LlptHodRyAHDBE2y8d0JFsFuGQfhSWJA==
X-Gm-Gg: AZFdTZeTjAOPjfZ49NrjiJMhpiEqEOo+LbfouqEGzCC7vPMz1rI5zac4lWns42r+fxk
	wjrUUSjHjAdzp3RMZORXjL43Zz4nVVicwvLx+nnc1gRdKKOgSOYKUadePu6witXOkulU5Ur0o4R
	wdOHv1iwzzg+ZagrOkPIvfk3oarq9j2hP8nXLr0be+H4RpPfJ1esQTqEYvGimLSHDPQY9sv3p84
	ICcwpdTDzAFpBoiO9ULF4tLAOlPe42+pXqdAwD6rNCZnaKc/IXHPHH9p/FKFGfVx2Zlc0FYSu/y
	KnfUs80eqnz5vcweo+3LGc+TrCEaASWcb1ZzFTwW9/NB58+V0bEcxE90mUjyccRfUvAqwF0zrMT
	xPXheGJPVehFG45rHOdDn3aTJ4nugxpECGEzUv7q4pHNTyyMzukBFQVf5IQwLI/0SD9eqQBwppR
	OemFLQtLfpPdlXGar7/nP5x5CYcZggNE3J4mLd3lZnrM2PogpwS0TuUzvK5GSM94MZOrnfw8ibS
	WrxpNWFfOBwxU92QafoU699f739mjezMqQIR190oJRu2YYQmE/0szIgwpllGls4Y9R0ljzr3CpR
	4TuiJhubynDYWiVvSUGPy2dI0Ngl2t9Be6CV30NLt9QU0im23NbE94aqCpVqMqncta9/2O5qS67
	9lAjGanke1azmMRwEvtXpeUYAqo+mgC8c4g==
X-Received: by 2002:a05:6102:3e90:b0:7dd:7c5f:271a with SMTP id ada2fe7eead31-7ddc0064d49mr1896825137.33.1798036823493;
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
Received: from localhost ([2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c8b78sm4355873137.7.2026.12.23.06.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: veghag@gmail.com, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 10:40:04 -0400
Message-ID: <179803680451.12650.6541914022071832815.it87-tested-by@gmail.com>
In-Reply-To: <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
 <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
 <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026, Guenter Roeck wrote:
> Your call to make, but if you want to be officially acknowledged as tester
> you would have to send a reply with a Tested-by: tag.

Thanks, Guenter. Please add this to both patches in the v2 series:

Tested-by: Jerome Tollet <jerome.tollet@gmail.com>
