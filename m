Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944662;
	b=dcRK+EaritttAtKZhKrSSpof3Y2ED6I8VTJyTTg1CE5CU+V0Vt9BtDLE8uBsWb+DQXXU
	 0cvbtVu+IdV323qRGC6780NMnAqoPjipwfszSfGnMTFqRf4vXYI80bvug0OuwZ7wqW4i+
	 OsoZih5KSdwXa71tCdO1ThPubzgBqytKtJ9klRv98H6SOr2KNMnpF0GrVzOvnvmXySmTt
	 dboCWEUwsyYocyidYA6RSYyqVDemxDT+9a8LTi6moKCiZzDqciw8x0AHrf/+mjPuNyxzh
	 UUVde1H+YP+SF3MgJW3EaX+znfuE29gtzPu2wKi54jUxouVFcBMtyPCJ5vXgJXno+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944662;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=8LWs7Vf42rG02yi8XpSR6GV453ES8jpCJLlNoQj/Nk4=;
	b=riPhGuhBhse69qf1Ndsg3T163+RfVWBG/ftSzQLAEk5jYZpdVNLt5SRPh2dYG5IpQMOg
	 s7OiOlsWoQyKSE7ALLwU1JFhWmbWYVJ0R9JENsHf3A/vUKvcAsK7OV2hPWaJbRH3XuMjA
	 RuVaaM2WZZuwtjAZQaaMEMyKetg/+0PflZwWO0d9mf4vLDB5k5eIsgyMC66BmDeDdLcsO
	 3ibsIkD4Wwd4VJfpCtstj2Jg15Dcw+QkRWL1dyygeWNgLaBaNrAqYlkr7fwWs2YF2nzzN
	 9H9dECmhCHGRtvvJYFK48nT1DeTKUVtvfR4OC+Cmgq+tiSQ/TnOjs9rOBVeL3TYVQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XXMyAVJr;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82658606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82658606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XXMyAVJr
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b8e3244f6cso7355387b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:04:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944660; x=1798549460;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LWs7Vf42rG02yi8XpSR6GV453ES8jpCJLlNoQj/Nk4=;
        b=XrR8PSgXK//YxX5SGpMLQdRtahr2JpJi9/w7eHIJ+jkF0YSq7qTvX5gaH9esnVk0iQ
         KeN6falHsmtgR/NhJjmG2fde3dTtgbfQ4ES/0y0TfxN2mVXpIcevuzpIKaGqMfBGL/JP
         oNsUjh1bueJghbi8gF4dT+14w7vp+zEJcw+2/6Bcqm325T+SNFrVCKr0lMjChef6KL0c
         pLaMa9asSpEZ5zgLMEiIggnd4vlu73dqDwiCJsRu//p4ToUhnBd5iIWoExSPtRv3JBju
         9RPmb8yK3EnPWQwwRT1IyNmeuGRyPBqvuMT6XGz0LP5fo4inpYnz07WwumOiWi8KYjf1
         AoKQ==
X-Forwarded-Encrypted: i=1; AL+hErHz4JHB6Mg5DMBZS+Ahv5y1HcdgLgU4JKx6ocIZYIdNdyoKo6NV0F5Hgk/vbGNhR+PDgiDtCKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTrysx8VyjGG58WI3QSZrZg/ZicJ6E+UykSiA+EC1g6cFldOs6
	8/+3c/2p5LGawmZlg7r0nzTC/kvLn4xrqPwGe34XxZQ4JLq/S8XI5E8IQmVIZqYKAfDL/d62fE3
	xVRf645mRfHfNKBqKaoBmHna5tjxsv3HHoBid3Ii62A2vSYrdc2W7snR2cvpsTtiky9Ni6PszUs
	8u6wKss/0hvMLtJe9iUGYa6PGk8anMR90uOK7/i8cTbAhOrvLb03x7sKCDcT9VUcSLe4uX2Q+53
	5ftDC7Rr2L+VzFCyqlL
X-Gm-Gg: AZFdTZfrMyiRshfxAkspmu6dAOCXKY9oh3hSNnhd1ejeH2G7OIk+jA0lFTwG2O6Ze13
	VrNy34WJYWQwmVPkKjr+ersiEkhmKIlo90UcO1bUO1N7GY0D8EHXPVs5ek9jo9RpUO49QLc4cKF
	Oh3KnnC4VlM81kc46edtM4i2weO/Md/8bO6l9qvx7g4+qejpIxdH8QRftW3Ft0cJv+SGBbxYR/c
	I9djr5BDBUb3OD96nQLC6FrIZEJTs+Na2Fj2n9CCUMQd9YrpOLvgZf2+R2fwTCTOQXLSNK/Mc5E
	zeI+pJHdblR2fs7olNkhKeS0kvN78sr8fcB4GkkaErLxSH2nR9odwHxp5ihOg7SKdfTyrQLaN0h
	im5BTTVOCcGfvIDKE4etF5bJcwZ556UeSVAR+Mqdgb/cxbihPuaeQd2Ed/MWXhwMXVnTtU7mtOk
	SuGm6+jREkK9dHf9LVvB8vFlusQG+lEmdJZDrOTPSAXzhIgpsAHFQEOYM=
X-Received: by 2002:a05:690e:1918:b0:67d:ea5e:e504 with SMTP id 956f58d0204a3-6820eb927f7mr666283d50.103.1797944660424;
        Tue, 22 Dec 2026 05:04:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681e2714c90sm306194d50.44.2026.12.22.05.04.20
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:04:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38abcd4209eso1221183eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797944659; x=1798549459; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8LWs7Vf42rG02yi8XpSR6GV453ES8jpCJLlNoQj/Nk4=;
        b=XXMyAVJriXuxf/U/rpBOp43Hxf8aoUv2kShynSAkCg3PRCW1T8wb01MCr7WJu2zlPD
         G8hQeeGtAciJwWXso/QiJhNeQlWCza+WmXndUt2WYIxNP/xCqgrPxDvf7/6Tvfh+RoI2
         YTKJuewXGs+njnnU+6Bp0U0hNZ4+QPWOYeGf8=
X-Forwarded-Encrypted: i=1; AL+hErENiVhw9ByL/RHGZDRe++sqjiBkOQSQlLHFdFkAmycnMI9GKcvwxivLJPevYaNtGD9DGggrlqM=@vger.kernel.org
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38b2787b77dmr2423944eec.11.1797944659020;
        Tue, 22 Dec 2026 05:04:19 -0800 (PST)
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38b2787b77dmr2423910eec.11.1797944658356; Tue, 22 Dec 2026
 05:04:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222084020.896514-1-liuwb@xiaopeng.com>
In-Reply-To: <20261222084020.896514-1-liuwb@xiaopeng.com>
From: Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>
Date: Tue, 22 Dec 2026 18:34:04 +0530
X-Gm-Features: Aa3M54oas7vjzPuCeMchrenX7ULA1IygKvvDWUxjhS6U3XopixaoCq7dv5atNsE
Message-ID: <CANXQDtaUsgobSxg3Gy_Awo6p_o1CVBM9JBXwiR+nDi3ntpYoUA@mail.gmail.com>
Subject: Re: [PATCH] net: bnge: reject an out-of-range HWRM response length
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Vikas Gupta <vikas.gupta@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>, netdev@vger.kernel.org, 
	stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000c099ef0663389ce3"

--000000000000c099ef0663389ce3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 2:10=E2=80=AFPM Liu Weibin <liuwb@xiaopeng.com> wro=
te:
> @@ -285,6 +285,19 @@ static void bnge_hwrm_req_dbg(struct bnge_dev *bd, s=
truct input *req)
>                         dev_err((bd)->dev, fmt, __VA_ARGS__);       \
>         } while (0)
>
> +static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
> +                                 struct bnge_hwrm_ctx *ctx,
> +                                 u16 len, u32 req_type)
> +{
> +       if (!len || len > BNGE_HWRM_RESP_RESERVED) {

Hi Liu,

Thanks, the patch looks good overall. Could you please tighten the check to
use "len < sizeof(struct output) || len > BNGE_HWRM_RESP_RESERVED"?
A len of 1..7 would put "valid" inside the response header, where
"*valid =3D 0" could clobber error_code.

Thanks,
Bhargava Marreddy

> +               bnge_hwrm_err(bd, ctx, "Invalid hwrm resp len %u: 0x%x\n"=
,
> +                             len, req_type);
> +               return false;
> +       }
> +
> +       return true;
> +}

--000000000000c099ef0663389ce3
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGqjCCBJKg
AwIBAgIMFJTEEB7G+bRSFHogMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTI1NVoXDTI3MDYyMTEzNTI1NVowge0xCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzERMA8GA1UEBBMITWFycmVkZHkxGDAWBgNVBCoTD0JoYXJnYXZhIENoZW5uYTEWMBQGA1UE
ChMNQlJPQURDT00gSU5DLjEnMCUGA1UEAwweYmhhcmdhdmEubWFycmVkZHlAYnJvYWRjb20uY29t
MS0wKwYJKoZIhvcNAQkBFh5iaGFyZ2F2YS5tYXJyZWRkeUBicm9hZGNvbS5jb20wggEiMA0GCSqG
SIb3DQEBAQUAA4IBDwAwggEKAoIBAQCq1sbXItt9Z31lzjb1WqEEegmLi72l7kDsxOJCWBCSkART
C/LTHOEoELrltkLJnRJiEujzwxS1/cV0LQse38GKog0UmiG5Jsq4YbNxmC7s3BhuuZYSoyCQ7Jg+
BzqQDU+k9ESjiD/R/11eODWJOxHipYabn/b+qYM+7CTSlVAy7vlJ+z1E/LnygVYHkWFN+IJSuY26
OWgSyvM8/+TPOrECYbo+kLcjqZfLS9/8EDThXQgg9oCeQOD8pwExycHc9w6ohJLoK7mVWrDol6cl
vW0XPONZARkdcZ69nJIHt/aMhihlyTUEqD0R8yRHfBp9nQwoSs8z+8xZ+cczX/XvtCVJAgMBAAGj
ggHiMIIB3jAOBgNVHQ8BAf8EBAMCBaAwDAYDVR0TAQH/BAIwADCBkwYIKwYBBQUHAQEEgYYwgYMw
RgYIKwYBBQUHMAKGOmh0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzZ2NjcjZz
bWltZWNhMjAyMy5jcnQwOQYIKwYBBQUHMAGGLWh0dHA6Ly9vY3NwLmdsb2JhbHNpZ24uY29tL2dz
Z2NjcjZzbWltZWNhMjAyMzBlBgNVHSAEXjBcMAkGB2eBDAEFAwMwCwYJKwYBBAGgMgEoMEIGCisG
AQQBoDIKAwIwNDAyBggrBgEFBQcCARYmaHR0cHM6Ly93d3cuZ2xvYmFsc2lnbi5jb20vcmVwb3Np
dG9yeS8wQQYDVR0fBDowODA2oDSgMoYwaHR0cDovL2NybC5nbG9iYWxzaWduLmNvbS9nc2djY3I2
c21pbWVjYTIwMjMuY3JsMCkGA1UdEQQiMCCBHmJoYXJnYXZhLm1hcnJlZGR5QGJyb2FkY29tLmNv
bTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNVHSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAd
BgNVHQ4EFgQUkiPQZ5IKnCUHj3xJyO85n4OdVl4wDQYJKoZIhvcNAQELBQADggIBALtu8uco00Hh
dGp+c7lMOYHnFquYd6CXMYL1sBTi51PmiOKDO2xgfVvR7XI/kkqK5Iut0PYzv7kvUJUpG7zmL+XW
ABC2V9jvp5rUPlGSfP9Ugwx7yoGYEO+x42LeSKypUNV0UbBO8p32C1C/OkqikHlrQGuy8oUMNvOl
rrSoYMXdlZEravXgTAGO1PLgwVHEpXKy+D523j8B7GfDKHG7M7FjuqqyuxiDvFSoo3iEjYVzKZO9
NkcawmbO73W8o/5QE6GiIIvXyc+YUfVSNmX5/XpZFqbJ/uFhmiMmBhsT7xJA+L0NHTR7m09xCfZd
+XauyU42jyqUrgRWA36o20SMf1IURZYWgH4V7gWF2f95BiJs0uV1ddjo5ND4pejlKGkCGBfXSAWP
Ye5wAfgaC3LLKUnpYc3o6q5rUrhp9JlPey7HcnY9yJzQsw++DgKprh9TM/9jwlek8Kw1SIIiaFry
iriecfkPEiR9HVip63lbWsOrBFyroVEsNmmWQYKaDM4DLIDItDZNDw0FgM1b6R/E2M0ME1Dibn8P
alTJmpepLqlS2uwywOFZMLeiiVfTYSHwV/Gikq70KjVLNF59BWZMtRvyD5EoPHQavcOQTr7I/5Gc
GboBOYvJvkYzugiHmztSchEvGtPA10eDOxR1voXJlPH95MB73ZQwqQNpRPq04ElwMYICVzCCAlMC
AQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMf
R2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0EgMjAyMwIMFJTEEB7G+bRSFHogMA0GCWCGSAFlAwQC
AQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAsMj1MShoO4RwmoRerv7+MTUwk0uVEyX5BAxFoaO8FejAY
BgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMjIxMzA0MTlaMFwG
CSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYI
KoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQA8F4ys
Egwvex4HAvBP3mi+otsIN8Hwo4Wi6H+0S5nwBpxqMqRnYNCyVjy/5F+0DFOeL6vbBrVwK6gWELU8
JowiRKf6bKkTPQUi96WyP0QXtSJpB5f1ngOOQhcvaDYAd6jXhGFlBg36h48RhzwAsmRA1OooBaC2
ncPJoaynrmqfTOwhTsClyLsE35Z7leZ0aXJ0czfvO2VOnlIzcvlfzcCzaXjCnvOxpfNqJg0PEMK3
LndMJuhFlXXYouo83h+JATogTvYMWfJ62jvlVVc7PO+LTRFb/ZzyxzykYAYg7gcyK7kIy7jpmU0E
DQ/RoAtbTlBLYW24aiK2YURMN1Mv8ZYa
--000000000000c099ef0663389ce3--
