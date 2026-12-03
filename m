Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292699;
	b=Dg9EY7GFwVrapfNwz38V5Fqspg2aKjb095eY8J4Oae79pCDQespK3EbjDB3wmvm5uqDn
	 t2a3Hk2MbE5ukUAO6dADv+01XNHXaZmfRw5lL5DcVDrWRxGYK+ikEfbDC9DqGk+QMZsLh
	 yeAyELXykqiw1SEEZfJdVRFIhT9AfVEg/Hz0HTtlVNyVcM994er/VEZR1Z6IOeFDZ3N6M
	 0KYtVBlDUiVV+VydArSe42mGYfV3hCp/6M41dsOxOHxEoO5RHgW/ptivT6mvmdhzAH1Vb
	 uSj2MtuYUXLRThb1GnNx1dKnPcCYQdDFXQ/i5XyseAhFz59F6AZV7MWCU3Eq0Y5+lMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292699;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
	b=BXIq1+3gzPoa/tHxbPVW4FTEbINLCUZP9HlVT7WEKZeT/XghKv+DcmC6vM6pU1yJIgDU
	 1UPlYaNzSoOoergPe23GqiT6t5IRX5Zq5gzB6P5KbhfO9jpKqZoELUmzwLEtLDtoZ3hGH
	 CAWLh0ceobjQO1EYuV3tJjv+TZ+TCaMpZLgrNvAJnn/BcDKI2kGaGNfMSPtRCiUE4+WyT
	 WMAJERE72lh8xbYr8h348rf9UPQ6Uh9JcUvJYsvYUrYeCyMUnksh57O4UdEo/b8u1TPeW
	 yKzz8z3w7DFlYmrPlT1rGhB5Gqrz6BmKmq89oE9ufzdoU/nzjBckZ37bukMQBpXK6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Gmj0+kn/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="FKjua/Qx";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BB1606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BB1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gmj0+kn/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKjua/Qx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796292697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
	b=Gmj0+kn/KAigbDcywCeUcJ6otdNFAJu52+C68EKqEnAHjsL5KvHtDK6eBDI6P9quYubIwi
	9RUIHpObPOcgXhoqEWZuUAvWFE2b+qs9nGYCFypGdN9y16eNFtmEAbX91mE8xlWSBkQWCv
	sKP53cZ53LEs2S0tvT7aSrvF0q0Eiqk=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-hm6uFDTeO8uFVVwHM7ou2A-1; Thu, 3 Dec 2026 10:11:35 +0000
X-MC-Unique: hm6uFDTeO8uFVVwHM7ou2A-1
X-Mimecast-MFC-AGG-ID: hm6uFDTeO8uFVVwHM7ou2A_1796292695
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so16085953eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796292694; x=1796897494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
        b=FKjua/QxFkdFG6fX7PxHdUoDvuxVVl5zMbQZqWyFIWh9U5AySSfXRkPryGkEB2kB4B
         mWPz9AE6iUE1w4D0bd4+MQDdwmI4ghmOrpTzgggiwCUQK/Kg6KaETMCaTpsi2wXLvuxz
         Tpa3kOcsi1gDa8nE93lj9uDmH86qTiUxyLowrQsDODVc068AIpFSgmGQ+FZEsst4u+5f
         hBUl/guilfIVPJkY8/OGj7L8pwT+Y4Ih/uCsfu55C1WlcfSqFI3ouUchfHV+WNjbBPn/
         aRCI8pbOjAbMJX8CeE1JOSaH8I69I/ZgicNZx5CrNO4M4d/zgaEFOgDlGqBIvT9dD7Gk
         oGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292694; x=1796897494;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bKVaYu74wXzSx1ewU/egUoKoB74DWbS0/ME3/UCHpg=;
        b=rgqMv9vBzmTWZ7BiEIWceyWNwc5RS47wxzn9wGvfQyLGIn9CsTND3Eup1DJUe9BjvE
         /UQpBdxpNWwXXYC+h6Vteh+aujLkq4wte3UiLI6G0yXLkQQqZiv5GIHBBwFYp9V48LYZ
         8I9wcqpEK9ueWuAiR1TL5VyePOHItJE4txmuYPqhrXoXSXrGpobdpTIkghO8k3FMqysf
         eUckM/Ca1oQ0DOoW0YQBOoBziAuyZ64+HyK6avCNJ9Q9CdH+7I8/ShnC62ONTLkcfIyf
         UXsfuZWqmyGtkVj4RtfGtrMtmqySh21X9H+xuW09TNtghXGaMlmvFqwjdP96oER9sXjf
         zONQ==
X-Forwarded-Encrypted: i=1; AL+hErER7C8c7LroCj51r3t1o8vxjrFvxNlTIS07E2ws9N82oHcOYTX9QZqMk7bEQkSVN0npC2MlruQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z98zw74cESF+FPmLxaJAi0lh/++phziT+0iMZlJLU6lK8XOavxa
	phuXlZenNGUJ7uYEBo/DUIMPC7sBNAIV/1dtXZzNDU/vR9D1UXesKcYra7SVzcKOxUAXoDkp4LH
	LBWr2O7T9M543fYHLOs6n2VEIGhTBvm7YBFwM3Uv9tvF0xk7PQLRR1oq7ZQ==
X-Gm-Gg: AZFdTZcGxFhinKH97relCPQKxl60XAfb12Dpcsf/fiJhJlfWPTRuayMK/HRX694FteA
	tYiysrB0o6AjiDxPJ8/vRBIKZPGIPiIvCqVPQUiVDnC4uuJAl8Tfm1/u0Wf8t8yZoci5BMXobUU
	Fnirw0KWUAwE/fxNFBOjYh44xJICEb2pk4D9mdNL1eqMh4MHgAHXj5So5ZDmvAAhIL/wg+hPgV2
	U4SJKk3ceZZNAYIMECkV1Q70wZ4YpBTK/H7Ie9K8kVVXn3NGB15H3DXpCqgTbRW75UPnErB1zIO
	dI48lH26L2GdbWDXrHfzHQX9X814pkinEHv3+K4KTKSw7e6vLgmqoM79OMs75P5khAf4a6UWdPT
	y64ATAda6/IrqgcYR8QFsFbN96A0mqgL4X6JiMjlr349/yHdKWjEjNcVwtfl4vU+zBKOSm+V2a/
	SXusJFwlQ=
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr44738753eec.14.1796292694174;
        Thu, 03 Dec 2026 02:11:34 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr44738721eec.14.1796292693228;
        Thu, 03 Dec 2026 02:11:33 -0800 (PST)
Received: from localhost ([77.67.24.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm120263043eec.16.2026.12.03.02.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:11:32 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: =?utf-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= via B4 Relay
 <devnull+cleverline1mc.gmail.com@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko
 <andy@kernel.org>, Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Akinobu Mita <akinobu.mita@gmail.com>, Wolfram Sang <wsa@kernel.org>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, =?utf-8?B?S3J5xaF0?=
 =?utf-8?B?b2YgxIxlcm7DvQ==?=
 <cleverline1mc@gmail.com>
Subject: Re: [PATCH] iio: adc: mcp3422: Add the compatibles from the binding
In-Reply-To: <20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com>
References: <20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com>
Date: Thu, 03 Dec 2026 11:11:27 +0100
Message-ID: <xlv1o6b2ptbk.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay <devnull+cleverline1mc.gmail.com@=
kernel.org>
writes:

Hello Kry=C5=A1tof,

> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> The MCP342x binding, first iio/adc/mcp3422.txt and now
> trivial-devices.yaml, documents the compatibles "microchip,mcp3421" to
> "microchip,mcp3428", but the OF match table only has the undocumented
> "mcp3422". A device described as the binding says still binds, because
> the I2C core falls back to the I2C ID table, but its module is not
> loaded automatically: since commit af503716ac14 ("i2c: core: report OF
> style module alias for devices registered via OF"), the uevent of such
> a device carries only the OF modalias, and none of the module aliases
> match it.
>
> Add the documented compatibles. Keep "mcp3422" so that device trees
> using it keep loading the module.
>
> Tested on a Raspberry Pi 4 B board with an MCP3422 described as
> "microchip,mcp3422". Without this patch (on v6.12), the device's uevent
> carries MODALIAS=3Dof:Nmcp3422T(null)Cmicrochip,mcp3422, modprobe finds no
> module for it and the module is not loaded; loading it by hand probes
> the device. With this patch, the module is loaded at boot and the ADC
> reads.
>
> Fixes: af503716ac14 ("i2c: core: report OF style module alias for devices=
 registered via OF")
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
