Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263666;
	b=19DZdwZXfzBe2ocBZjhN5i0NhRMKocQDNRLQ1V+cJ3U9oLrd2R9Vnl/iX8yBkZwjwHnH
	 ZeqGxhJo/zGhxlvFxFq+pdZS7/E82zi1v0o6g5xDR+rXMbUL233QwfP8NLAgNh/PNBXyJ
	 b1c/7oQHARs9xM7HwVwYQhwIJVZCsSv2A5CkyrPGFNp/uF9QDI61CdQtO4arrdLZW6aN1
	 8WZjySNo4Gc2uwpswviuwzl7Gy9CROgwGrqfU7S61eC3FFJoUN2iGg6U0uCaFJtB57h1f
	 GYXX9PmISHbYhjglNGVORoTde8PVabgZ/EyAgraiwYmc9Yxyjh3FYU/SFbOHyE4JZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263666;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=SJgtTv93qoMbgZoA/ZTzbbgxGHqM9N4lkyW1G/SLMTY=;
	b=mdN5mVnZkt9SEXav4qAYYnB32yaZWwGoW9E2PIy2wypSbZq4Rxvtj108Mpfyaeg/OCXI
	 UlcPTCzCgw2B47B5qrJkk++ZL71/4SrqH1ItWqdnU7S89AZMVwQXRWusjpgZfxhsdt7iL
	 kGPOMeGbKeVVouk/4CL+L9CUg0YR0umcOY5L6x50tboKMBCGDGk4KPzTz263Ro0C0NBAk
	 Zkb+cpjN1dv128ASEaxWtMZVOh4VxZ+vu45rTPTzkncpcF528BRIX7i70TFfOaB/vz7To
	 W5YLj8/jI0kAy50nwvKLI7Heq0kE4af3bXL40amIupRVuRDJuoNfuy7hPNn2Nd8XVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HMEhCGCU;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4484606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4484606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HMEhCGCU
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2382146a91.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:54:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263665; x=1797868465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJgtTv93qoMbgZoA/ZTzbbgxGHqM9N4lkyW1G/SLMTY=;
        b=kMz+E5XicIkHBsaafThqP1Eo/UKm9+OJDITxg3xxu0PrmgTdRIi3S+JR+bJ4eG0ZvW
         LOxcuY8alnv1pRe/y0eTKwEQ/+Xsv6hSJCK+rmdHE0QF/1N3KokNxFNTJlYEjW/HReMX
         doGcAQNyxumeIKqXYKULrTI32fJu6AV1UQpf7sYcJdwHq7UBAMSKN407Z7rnot6H1Pxn
         Gq2T1RDUU+RfC9odA4cZoIbJx9wfp+vXupdXsvvxJEJqeIRsBgW5zQfrE2eWvaJp3NJR
         IryEwDspKMY32v4r/0IlsN5qkjsopkDK889ciOSZ4rNoYOb+UhjraaWzkLU0gRsNL01x
         DoTg==
X-Forwarded-Encrypted: i=1; AL+hErE9Qaj2pj7i/mdXIo3eR3+IB7w09FFn5ez/YanBZKUqZVfaZl2IpEWWVeQpaEUDvE5KoUg76Ks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOXbKk97kG4H48oK/uLffvgI6X5sfxydgmD0Jh7IQau8wNgETa
	y1hGYPZYngQqArXnnJn4yCL+OZ8/OeXTerFXbF272/ycVekLrIECby29RUD15G/kbv+xLj+Ftzf
	TT+ke8FYWcD70WOGti5qxsz3qak6mdfAod4RAWgH1QMqRYjU7KK9vtblDL+Q1cX6K92lGfg9rir
	Dq2Wbz9/fDbmeQEOu1MzrcfV57EvgQD2AEgN0n8vZzsO4FUI8SVfSb8UFezZlkci++vHmHrrDbd
	L3TjdM=
X-Gm-Gg: AZFdTZdxwJUiBDxaljFmMzVwd8eutUF3D6GqyXm56U2+RMvBK1izxeX3OSSzVLlJGd5
	uakwLnG206SPKikH2KuHVJwLQVhUSZ2sMEQixWOLN1mvxRAYw6Tr9ct8Y7YBcmqSM9EKJFeigVZ
	vjUgakNaOfvpdbrKB3c2I051nbKnFP84z1TMtpQymT1JO71IornXvC5SlqVixtCotci+GS7mo1M
	im4qAo1x4KY2Bh2CY87iGNin9FLz3VjUD+nHzAZpLtVlT8sNs6IgDTmtI/NRRHJL8U9xnXBVqkq
	in2QaX5A+OygiInJVKgw8EAbeD2oqlIfkplMno2yhg4P9USsWr0KBdrwD0JjO1ZKEiDcpb6ZRz4
	lZKcMJfRolvypmeBYMfaZuroC0G6CLhW2o5Dap6dqKaVly5EBr8Yt5c0LCCF0xdaP0guV2x4P/K
	zwdj5xZJV6cUpcriSZ7auqR2z7A/cn
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr4926908a91.67.1797263664850;
        Mon, 14 Dec 2026 07:54:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5a041csm115535a91.2.2026.12.14.07.54.24
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:54:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so43793361cf.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797263663; x=1797868463; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJgtTv93qoMbgZoA/ZTzbbgxGHqM9N4lkyW1G/SLMTY=;
        b=HMEhCGCUEaQOwnFrwGpzRUPrY1HRDnjfSQBP7lcTMX0bksQnvGPoLtfqT4ARr2olX4
         ODXszKOD0PXfatrQtjLB82RJVLNtYn2MWJFzx6JYngf4wddo+Qvs9LXow+7hptP/ZauG
         5dObfTg4rWTAFW/TYQmsPPDPQJse3EeaElpj0=
X-Forwarded-Encrypted: i=1; AL+hErFHOmugmxfSj3wB/74R8VsWB3ZJ8mx69IlWM3LnJTNqL6/V1u3MiVQx0jybtwx2Wc1uRDTRDX8=@vger.kernel.org
X-Received: by 2002:ac8:5702:0:b0:560:29f8:d89f with SMTP id d75a77b69052e-56029f8d9ffmr20698951cf.4.1797263663306;
        Mon, 14 Dec 2026 07:54:23 -0800 (PST)
X-Received: by 2002:ac8:5702:0:b0:560:29f8:d89f with SMTP id
 d75a77b69052e-56029f8d9ffmr20698561cf.4.1797263662733; Mon, 14 Dec 2026
 07:54:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
In-Reply-To: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
From: Ray Jui <ray.jui@broadcom.com>
Date: Mon, 14 Dec 2026 08:54:09 -0700
X-Gm-Features: Aa3M54qPYE4iXgVjslAskdbTKeib-DCd91VNnscH8Ow9ZQK-Gv6nj6zGWUyyvVc
Message-ID: <CAJ8Y1dR3LbKXC8FTZDohM0QmY6hxcaAshXJkUikECAsBXTGrRg@mail.gmail.com>
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing
 prescale factor
To: Jingyi Sun <1045704958@qq.com>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Scott Branden <scott.branden@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000003de61a06629a0e57"

--0000000000003de61a06629a0e57
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jingyi,

On Sat, Dec 12, 2026 at 9:11=E2=80=AFPM Jingyi Sun <1045704958@qq.com> wrot=
e:
>
> In iproc_pwmc_get_state() and iproc_pwmc_apply(), prescale is an
> unsigned long bounded by IPROC_PWM_PRESCALE_MAX (0x3f =3D 63), and
> NSEC_PER_SEC is 1000000000L.  On 32-bit ARM SoCs, multiplying
> NSEC_PER_SEC by (prescale + 1) is evaluated in 32-bit arithmetic before
> being stored in the u64 variables multi and div.
>
> For any prescale >=3D 4 (60 out of 64 valid hardware prescaler settings),
> the product exceeds UINT_MAX and wraps modulo 2^32 (e.g. prescale =3D 5
> computes 1,705,032,704 instead of 6,000,000,000), producing wrong period
> and duty cycle values in both get_state() and apply().
>
> Cast NSEC_PER_SEC to u64 before multiplying by (prescale + 1).
>
> Fixes: daa5abc41c80 ("pwm: Add support for Broadcom iProc PWM controller"=
)
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/pwm/pwm-bcm-iproc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pwm/pwm-bcm-iproc.c b/drivers/pwm/pwm-bcm-iproc.c
> index dc1e792b1e08..873e577afa84 100644
> --- a/drivers/pwm/pwm-bcm-iproc.c
> +++ b/drivers/pwm/pwm-bcm-iproc.c
> @@ -97,7 +97,7 @@ static int iproc_pwmc_get_state(struct pwm_chip *chip, =
struct pwm_device *pwm,
>         prescale =3D value >> IPROC_PWM_PRESCALE_SHIFT(pwm->hwpwm);
>         prescale &=3D IPROC_PWM_PRESCALE_MAX;
>
> -       multi =3D NSEC_PER_SEC * (prescale + 1);
> +       multi =3D (u64)NSEC_PER_SEC * (prescale + 1);
>
>         value =3D readl(ip->base + IPROC_PWM_PERIOD_OFFSET(pwm->hwpwm));
>         tmp =3D (value & IPROC_PWM_PERIOD_MAX) * multi;
> @@ -133,7 +133,7 @@ static int iproc_pwmc_apply(struct pwm_chip *chip, st=
ruct pwm_device *pwm,
>         while (1) {
>                 u64 value, div;
>
> -               div =3D NSEC_PER_SEC * (prescale + 1);
> +               div =3D (u64)NSEC_PER_SEC * (prescale + 1);
>                 value =3D rate * state->period;
>                 period =3D div64_u64(value, div);
>                 value =3D rate * state->duty_cycle;
> --
> 2.43.0
>

This change looks good to me. Thanks.

Acked-by: Ray Jui <ray.jui@broadcom.com>

--0000000000003de61a06629a0e57
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
Kea1UXiDNimY9XcISXAUrVauS3TPqfSofCP4tOVkOfR2zFsciCJ7DPbmanfMXAR2cY6kCgkZCqxY
9Szy6beT2XZUSE9/jFymRSjXZNnLqAe30YCaVeVQUqW9X3NqlPdzO9Ce8AqKdgBlVt4isO6s3zJ5
djaWSUM3zrweXgaVpSRF3iBUxK45Nb0qOkvz0hrBYM2r+iLWR2YbF+Z7W7lw2QMvkbeT1gXn+4pC
K8f1aWKsB9e6Id7uBOkCAwEAAaOCAdgwggHUMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAA
MIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWdu
LmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29j
c3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUD
AzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5n
bG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmds
b2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwHwYDVR0RBBgwFoEUcmF5Lmp1aUBi
cm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt
26AjhRiwoJIwHQYDVR0OBBYEFLfOZFpVhKW7s+LOyKdJX5PQH0f8MA0GCSqGSIb3DQEBCwUAA4IC
AQB5Y3tHNG503cqE6g1lZJG3Z1SbuQD8ZXUbYqDNZCnUAd/+zUCraK7TYIOI83X+oof/CscTxVhf
5mazzhESPjHYlC3TLkkxDHQZi06GwKbI00651REpC78vd9dOdZnKnGjpFeDiwJKNxdarSaYiZi/t
6cZD3FIvDaJwYIQ+8HvZOm7FBicC41sMoaxGWZ/tdC6yRoLFckWRvhq0e7wyaBOH2ae8l30V6NXB
RtJd4XemoNk74ybCcGMro0zyBCzQhREo2slK5r/uflroC607XCCIGjLuB6TptSxV97L/9/QSrE2U
4JteFGVwRBJw1s7k8ICf4s22debUZ+OlB0mXjI+8EUDt6vdMeregn5ilQQSsDmBMnz2GzHfV30tb
X92uoE5xui1g4Q3BWkUVwd9wVHaganr3rzc+lQDnQq5cddu1supu3SWp5FqKq36rtf3RX/3zHZ0C
P2pCAlilDHYH2NRF8CYb+gqFySS/PUxwPmFWuD897Hewokex+ux0oZscsuRe0IttCbYfjl/+tSA0
a6Rd+AmkiyASFgEHsLGl6q2OTPYU1PikjUe5RXTp0UC7bdPQXzxaORlh/KWilnz/kV2XblDdybuc
Qz3eVIGvTANnIqPpz94oImrgHX48hMGiH5gGNznLwDBoQl4ZSfvlSi01TcUsYlHJD3LRZWbsh4VG
PDGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2Ex
KDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCsjlIbQJoxUU3h/cTAN
BglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgF9Z8YD4WydxEZRqqPkZMQRa878VbnEJe
LdwSJL5a0BAwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE0
MTU1NDIzWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCwYJYIZI
AWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEB
BQAEggEAqdXeR/eW9QNAl1i01fbLhz37AL5Xb+SSA1tBeDeZoUZYEMy/Alx9XA0mnqE6KvP6xU6U
brYsDB0/F4PgmZTd3BQ0VWjwaGAGQW27OyVw/q983Y1NOTAa69/x2phwbsrmq2f/oNwVFKzK4Eik
LycFx+NPZ7g+/SSnucHDzkZsRtRJCQhwK4P38waacMsH9W6fvwVm1wqry/uFCGsCoUnGxNsiKT6t
lDbVqdHKnu8pZNSAjxXgVWoMZFiaLbz3JxJs0YW/ztrYeNd9e8iUVRRVFCIMkqfpg+pszKiydxVB
e+5vvluAa2MjOEOSq3hnYkyGYhR9PbqavfpYRM6s9V9Y6g==
--0000000000003de61a06629a0e57--
