Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751483;
	b=mNdihSRvImtQMXXd8VIRMwTsmBp/ZR69tUQEtvPUicKyz3EgzcJjYSQnczR/qYVPILeJ
	 fhOzls/yHB8rPsQEviwDLNUgvzXkNuTU6EOCh/03KB836Vog97a8ZgCDjURLyeuk/PkBj
	 54gYqzBDrOaWUXIvrtssQqE2j7qawpLeU/lsp/av9LlfSIimMun9eec/16a0o8uAExJFk
	 OhRhcuKU2B+qfFYk9+jkhha13Rb2YGUpXWjv5r0hcHcGtkU0ZdahGrUP5UzRB8HxJlSoR
	 frC1o5YDWUSRDONppGXtLwzRR64CQZnpNHbBItLCeKWJfr5sGCBaKqXqBYj5bFN6MTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
	b=NMC4RdOdhPs1AMBybm19acQPC3QZYnP8105D4isGqE1raSQzF3kXS/bHbS/O18FNv27v
	 0+tCiH/FmyEk+eSMaf1clo1rkSqwNxTtGbDuwXw8Sw1DKAm2+RkwNs39lSwkzfh4GRiv9
	 g7usWA/I1JnrL8P8vVgSf4AuIDuwB8BVBJaj5zZnQ15fguZfyql7iB8UJFyiX2Aa02ICH
	 Jcsr7Rhv+xr4e/mb7pGmEKO91dJmFLsmn0An5rA6SClPN53pFb5ifOfM/ejxswMtJGrh2
	 QdK/ah93G/l5RDjkHGyeLCTDRN8DcoUwVDLiB43CGim8ctHK8+b2lqN05obqXY4fOrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C576606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C576606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo7EnGGY
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7ce27a581so1758697b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:24:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751482; cv=none;
        d=google.com; s=arc-20260327;
        b=ibkpU0woyWeIYXCUD9IEVYarMqIu53boD9sQ3nXXrcEr1btFpGGZQTIHNz/OkXc/ET
         1wG1VvOXgeqHlXj2wkJzp449eNWDu89g0dIfo8PLWZnCXhuDGJbu/5E43R69ihQ+6GND
         IaM82FwAf7RbrfQRfusl2ZolHuAKfAJh+8stTmOoixZv1+bY8A1qcLkdp4Ajmdb9U3aJ
         7H3WBMsxXgZhM5hXWT138+5X+ylcvPUyzBQORtKzdesDABTDFJjxvfSDrVdrj6UNu6fY
         6vG3zKhab2bVL7hCdBPg6BzxcpEUA+AnaoQWlL/A9dk04V+NYHZBXBMrwgi5Juacdju3
         OPpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        fh=7sqphW2wY+HK18QCAejIrVOnf3oh6JqKH5r4hby2QYI=;
        b=Ige0Mo0wBn+rwWPzFwTOWNGE0zWbRhoQUeTshpHogKW6r/BJV5sS3vUNsNO4ITakdn
         qgQTJFzi+6PYP59rnpGSyWt5n3tHGHN3UTQ8wdZVjZJ0ep8KszFrvBjCHud2T2FAw//U
         GMryh/VWHifrsRZ4dPfcYaRjq6xUl+j3K6uNH7alQG3LU8SBkBFcIQqgdJ634DjbkUVn
         tytXVZwvo0O+vyoTBoK63dwvzxC7xV0rweOz4gaaALHNsyO0evaO3Gf6RPvR2UpcAgHY
         8H1YHpTHqOYmPpUyx6siktrZtaEgpcowl1tcCLUwwXNiJGvqrH8X4gM9gEv/0hwySQ9M
         9btg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751482; x=1798356282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=vo7EnGGYrFKEm/buZxFtNXXUefHyDUgN7NbcdnE74JtcEIn/FmQX2Mk6Zl1hQKX3GV
         +vaY8gwTvI8Z8Y7miAFvRfk4+K4szzuCv1wB6NDM0ElfIdNgGy4Fc+ROxyRZAv14U4l4
         6iaqimSpsTNV1Uy7hK4azcHBvKHj1OKnLIuGQqXU4m6NoZuByXmeAvX5nDFpIXiIi3CL
         3IHb4/sMm8J5CyB0sTVgpm0+WSvptJAKVE3gUj12kxSSmffCkbSXp0pQnXICp6OEg7xB
         55on3awbiYnnASMhllRahaHFZ7Y0ORc8fpoTh5s9vXnqv+YkPKUbYZf7Nem+UoBHOuvr
         9SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751482; x=1798356282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziUxpzU2aWAt0T32C6n+wZFhhjhIc4MdYOX1d69h9MQ=;
        b=MLspZSRErMquYZ+uohu1GYbiJNnlqB1tIvfkQBuvRbMroGnqX5Qjz15MZEYB0teL54
         lNMC5Qx9A7IDRBtePfJQsZ2rUdNY9S2u6ytQX5QjTq9JedIdHOs3+1D7nDO45UC+3Aqi
         EPd3NS3ByteoS3RJHVHAP4SRA2FM4YLy4ySzpN+xF0LR0dlr0hKFIJy4sbLGF5hu2KI7
         FfKjX1LG5qDGsLr1Hq8omKgy0Ju7FgTRuBqGTdB7EgfAW5EKRj3P8OdUnn8qABaU1bzT
         knR6eZDHL0oO6oIh5pRYDZA60WLVkxIGoKi1AO0zpsWtL/z/pFlVCG2cwmSGZo0rkjgS
         isyw==
X-Forwarded-Encrypted: i=1; AL+hErEjC5QURFAqb5CT6XVfm8LdlD7exDvkeChpJ7gIMNtlkzo/EJBfT/GppS112m/EWF03yRbZzo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPwB4wB9pANRoQiBSPbf7VNILdBkkqXgKafix7tnPBYdI+Oi7Q
	crJPt4UwYCPJyLLDscMwFUJtyfzzgxidbo7SzviEbscfJDvG6FzvsavnI6vTOqm45TXMhVgH62t
	HFbMKKS8WJFW7uXdPdo90FDNv797oY1k=
X-Gm-Gg: AZFdTZc0h4B0a0LlQjevHocGRtqzW8cO9e2GEFF1dsqAEdUsrmJWjh7ORe/woMlN3pl
	ZpDrvIQ+14EnpmTw/r6GN3a/DHg5V+5BYLwyfq8TZs56wmmSpoOBjkSKuKMGyw5eO6jaBlVKGg3
	+CbOsgQ8gQNgpVR/SXL1Bm07iasbwfUnR0XpVEUusogdEiWaEintAIMU8F9to9eoGjKNnG+EGMs
	bh6jYPBAhkHixbz3yGx/dEBILsoi+MCQHtuAW8pv/4yJCrhguVUdK8h49FTFn6GrVMKmBAJHEx+
	/zi0CVBe8Rg7lk8lISoA3uBRW73LPZVa2k+wkYxd0GBvjBAkKW/bCFVB3CVtQIqb1tthA2anVHU
	TnuAOJlh265FBp+jdyugWA7fVWWREBFAXePVUf49KYvmLnG1LaJ/TIgrmY9HCH3cBW5KWcEzJQy
	NSPrD9
X-Received: by 2002:a05:690c:f09:b0:8b7:f009:2560 with SMTP id
 00721157ae682-8b8e341f1b0mr12501397b3.24.1797751482455; Sat, 19 Dec 2026
 23:24:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219081937.720847-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:31 +0800
X-Gm-Features: Aa3M54p5MxT_elZT9Xm1-WzosD4gIJGsINAO5Ij4Qj-gxlnati3i98fKmwLFrIM
Message-ID: <CAAwbnpd+QL3iApoSiNM7gUDDuXRZFMOyiuJ3BcbOXETScHJFMg@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:19=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> An interrupt can arrive after the wait expires but before disable_irq().
> The handler also disables the IRQ, leaving its disable depth at two.
> After synchronizing with the handler, detect this race and balance the
> extra disable so future commands can enable interrupts.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2=
c_nuvoton.c
> --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> @@ -184,6 +184,10 @@
>                         return 0;
>
>                 disable_irq(priv->irq);
> +               if (priv->intrs !=3D cur_intrs) {
> +                       enable_irq(priv->irq);
> +                       return 0;
> +               }
>                 if (rc < 0)
>                         return rc;
>         } else {
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
