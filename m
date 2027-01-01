Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798793390;
	b=rC7enGaJGGYVacObkHeB2Hr3LrEIFq8nG4Uua2Vi5Hke0LbSisyRKvdXjFKkhNV2U9bQ
	 FkUGQmotqIjj6yHW4uPzH1RdBZe6V/lZS8K3+Bz7BiMgzea0oQ+qNCjsVz8KWydl4mR7S
	 Hq5LUBg64TNkQhMYC5D4+CUVCXtdKcjcaD6RiK2u3F39MeVkPTfTE9ivEZTAn2U59J+r2
	 9FA3XvQ04IxquyFJNEshC4lV+C79bG/tlQ0CKSjINyb8FNg3CpocbWKqX+cgxIFUHufGX
	 L2LQ4XSuFwN+sM9Gxn9RmDCDXuLZ9eubOScu7RZKf2427eg20z/n3PQY/4XkfZyZLkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
	b=Y4sNky968y8uTs3SpYRPZ6+zbyAeAJoOo8owncY1YjfR1551gBfGfes3ejZj0Th1m134
	 HRZnwIf8cCYSpx0aAPwTbgqwwoWfJB/W14M2KHJ0LXFii5pORQCd6EGiY3JsGZwhPP+cV
	 H2tA5uopEP8K7EhAv1YQrreNknS9nMQMk5cAaSHYJ5sY+5Ah9a6fpPtfJi30XcOFR3Vnh
	 jKLaAIY4H32kBvz1MtYE8TByEr6UVryx320YwuH9CLMfSGSvVOgSy6l1pe94SElZZuZvQ
	 18O4S7o1TDlne9Dy0Bx+MuMtelkU0M9PJS0gLHOb1E8MIAb3nELn+oK3DDntYv25I8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn937KGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA81606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn937KGM
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71d96a19c28so2955598eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798793389; cv=none;
        d=google.com; s=arc-20260327;
        b=AdAyFZXoe/woXo/OwqXBDJoK2eZoK0OrKBiT+qXE7IY4La5bgMvzDIcR04Urh7FgAY
         htgSM1HEk/tKOwUhUKGQJU50shIstcJOv/lmGl5UdPfUeyw343Ty0rPCmcGsWFfCCNld
         pU1GP/ITHycGRB4KERkAGbbFQw250k63J5QSwxqTz7YqFwcbtMlrLcPOjf9fJg1AuYfW
         oZN2glUnQtcnpECDtAgr+qOd2zmq/jTCSZfwMBn/1vNas9EGTSlbOW9Hnxd0GPEuPWLm
         cxjXveXwpehLJKfaGWdfH5AUXnD/ZvUa6B/IbbbsL8ic9ArQcWIfKfLdya4bQJ3xEyfp
         HNQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        fh=KxzEi3JDp5vPKE6Rk4aGEB9J/DS+Z4T54b90Khc6uyc=;
        b=rSgeKuWrxoTq4fP7Q56/OCN5hdW+eaJgzvUxjqxQP6R96K3ukqYzOsY2TjzajbVM9m
         e2e86G/rBlNjfjKOgtqf2Wrblts/arwHRZQR4BalqqHl8rkJ00JptvYgdA1qiH7B1ryZ
         aglZG7D9+DpkpITa6FLoPdj9XZMwztwe3ocB7DBYL12Nr/VwSBt6fkrFWL9GKSjYpqeX
         AGts6h2zJyLuhgnij9gwbYjnA4RWJTJ0yvHd7u5MsZqgqJ3jIcbFVt84dJG/h4wymiHr
         Wh62Ft27QEvnJBFwXhzTIS6vsW9yTiPhcIKNfJS9eLIdON3d0o5XIS9sReXflX/2Jyas
         Hgig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793389; x=1799398189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        b=Bn937KGMWTWGQgWx+6tMwnk5rBHPVs2dTMWQO/BeEiWELSlNn6irZbd5hs15NaGRhZ
         IK94bBFArCv0hRDszfVtW6+sO/+nqtxYE6g3HhTeRoAFYIJETdQCw+XdOy6zIz7pcoLh
         ELYCxIi+zTLJ01AbyBLG8frH8QjVTiHKTSnApQGzgAMaFI9ykmyDOPmF7mlfwJ+t7AxW
         NTI1T3Jy5J1q/Im1neAIJLx0/A7JPLAeEQ19cm+9RKNMoZx6RpsHDaEgOL9PF3Hj+DC9
         UF1qgru2OQQUI61Q/SeAM/5eKBlatVQDlYrMIQfmXz/tBESAkZuVVICN32h+WSxSjLVE
         XFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793389; x=1799398189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        b=udEWbMDlbqB95IwVF2WzoP7EbBOW5W21TIIk0e2TimxjgFD9NYbG4eeFeJzDFQQxKM
         i+KefixAlzdYVJq9Eg5mIjcrKDJKgpchOYsN7h246YdhiM8uX2o0DP9IDAAwkyk+rw8F
         egCc1C4MPBMvvPVVDChHuBccmWeSLRXu/xm61hERkRlSWQJ7kJuXJZ5C3oLXHDMSgQek
         BaxJml8nBxiMsAJ/gj7dPNk1NB8wgOPx6D7vYwmQHakQGJ5Om5dW8zBpv7ObYaRW4TeE
         GPqLhVGYIJ2kcLpgZOYGcGGaZpPYZI/elYl4DHvPGw9Ph0YlWBoC0PnCYzlQ/T9aASi7
         TFQA==
X-Forwarded-Encrypted: i=1; AL+hErFwQHBhobnRn0BJGxnxRsFG09Vv9f6Kxm/Y0NeVAbUQJaRUMvLdyiwYlr5WJ1n+dyo6wEHRZXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzOyziZ4PWXHd2Tzdn31707VM7hgZp1dOfHrSwWVdA95rMjz9b
	U3pLOnK/+85qT5iQBBt9K6jtEiC+aT1RFiRfFs+7bafoRm+MSrxzSkEkF9Eex6DBQUg7Kkyt6tV
	QpGKgJfSr0nUprByoSXTa9FhYULB9JQE=
X-Gm-Gg: AZFdTZec7HTgCMA7BThu/EbvP0539JD3j0Stby4/ntDD+0I9puf+S20PJqSl2pfqwQA
	0GriZtHood9ATS3g3mK38ooaGjXKZWdL4ppam6lzKPdtFExCZnm1GDuoJ5YgfufbedyePUpR4hv
	dYQOilNGwJkCyJrmMCqeNV9JzitGf+zn4qAJPNHRJQAMqq5r/cn1hkG9DnUZzIbZ88UuVTV36BM
	J54dZ8MfHDKfHfPMJGlW4IR2UlW7P5e66SSA52SQAqb6I+k8JG1ZeYOONmkPevapV+/5UcamF1L
	I1JXV1v6TLW5b/UJMMgNpY7nmTSHd9skZGIkmiq9io1P3JtxfoF7BgqaakgMJ68LsOtcr4yEfYJ
	PLxaKCWU8nntOhGLj0qrQCEHAN9xDYF+HAelmbm/89lobK8/sGymfZYZsekct3UKZCkCghymSJE
	CECxFoM4uh7hlQEtdAfUQ0ZlINgHjZ
X-Received: by 2002:a05:6820:f027:b0:71b:bfbf:d457 with SMTP id
 006d021491bc7-73ac6398c64mr22466973eaf.50.1798793388933; Fri, 01 Jan 2027
 00:49:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231174531.31814-1-kaloz@kernel.org>
In-Reply-To: <20261231174531.31814-1-kaloz@kernel.org>
From: Manuel Lauss <manuel.lauss@gmail.com>
Date: Fri, 1 Jan 2027 09:49:13 +0100
X-Gm-Features: Aa3M54pxq_Cs3Bd030QevmkHhjVky3i6iLZXr8sVsbM6_j-30BPtRmK70r325QU
Message-ID: <CAOLZvyHhc4QsZyJAN28vhBkCTX2C5Ji__b-AvW6iyayvn48AbA@mail.gmail.com>
Subject: Re: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-mips@vger.kernel.org, 
	Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann <arnd@arndb.de>, 
	Linus Walleij <linusw@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 6:45=E2=80=AFPM Imre Kaloz <kaloz@kernel.org> wrote=
:
>
> Commit e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
> made the boards pass their card detect GPIO instead of its interrupt,
> but the driver takes it as a GPIO only on BOARD_TYPE_DEFAULT. Pb1100
> and Pb1500 are BOARD_TYPE_PB1100, so the GPIO number is requested as
> an interrupt and GPIO 0 is read, and Pb1500's GPIO 201 became 1.
> Pb1550 still passes interrupt numbers, so gpio_to_irq() fails and it
> does not probe.
>
> Pass Pb1500 GPIO 201 and Pb1550 GPIO 0 and 1, and take the GPIO branch
> on BOARD_TYPE_PB1100 too.

Looks good.  Unfortunately I do not have any of the PB1xxx boards to
test though.

Manuel
