Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343983;
	b=nXcl0d2fm88WmZcXGx9+yjxlNHTRGcXYMedbs3sF50FY+cidrKDCBNLRZtLSQpfjrMKa
	 oWW/WwoU8nxPOsgIfXSxRqHgDJNB8Zg6Uid4uH4wlNgw41RLsX1c+A8VSHmAD31jP3zfY
	 /+3fM8wzZywOGL4ofpevDArZOw4FFo17XXGDtxf3HehslwX5Bg/dC3LNRIuqaKyED4tZa
	 9m+ce3nYWxMGyxgFyGZfbuInPlxDzyFLCHJx+1SiazpKvR1v9/ZYNdEemBP1yVjVzLpf/
	 a0UqfQuj5+u74286fXGLXnfIzMA8M473VKFw9De04O5tPTh+iXlNtPj2qDJscoQ6jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UWLaikqfQnW1m3bmwnersGAK85uOvKv6aPsAxh0RkuQ=;
	b=m2OGB1mfQbD1y9NWmSPkleVjsKK6ddnkF6KP3BEyWVBIH+1XEoCyy3UIrXRmLrz8LPNC
	 cuksrw8VuGBkVLR8FyB//Zpkisml3XHH9q/dp9Qb1gbrHEN9ZZk/C3T+tdtjmskL9yGU8
	 tK2Wau1CIyas6sjbWs33jH/9x7yAtYDEX0/GoJpMe1RiiiFkHCK0Lslp9/CW5HJ9bOKjC
	 jJZGN7Dk1y9h2pzIeVgoAfdMyfa8PSsBatv5okLFoNElqnfxBMTCA0At5Go9Yh1FLYa0W
	 KBisJJvBmTuwoZtVh26CXraYKVc2hi8eRT9CdRKQgEuTwP+lAU6UM8wRUHpvkj1NzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mvista.com;
	spf=pass smtp.mailfrom=mvista.com;
	dkim=pass header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=MBT7241X;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012B2606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012B2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mvista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mvista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=MBT7241X
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e468d51b1so296097b6e.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797343982; x=1797948782; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UWLaikqfQnW1m3bmwnersGAK85uOvKv6aPsAxh0RkuQ=;
        b=MBT7241X00Q+YoWqhJL0rfMM0B9DYuRjodbHzvdmWQTVH4OBeEAbi+ulkwtPfwob50
         pDNjPGzXa3LkKgyGAwy+VGCFzy72zKJjJWRTL7lfpVa3NKvHOu9AeKRuGDOPfzN9FyJm
         v79NSEMHr6w8UPbNyeynJGo2Oan0TROhiCcA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343982; x=1797948782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWLaikqfQnW1m3bmwnersGAK85uOvKv6aPsAxh0RkuQ=;
        b=UvYjc/Hylw63LwAG8Ij3X93XshPWD046Vraz3Rq4QUq7CM2wVo8LLNPwEJC+WIjmSJ
         qrZcEHP38FChSf9NS96OCoiRWgzkaSxeoUtBsn5uomO/DHSE2KqzjW/+w2pqRxyhpRm2
         BaLg6fQty5JLJr4N/0GSLMaZV+OIL7RnORIjVQ5yNYTkNrc5Vwn5AVPGYfEAZGohVR1g
         B1GvQVPk0niLwnoSNBnXYvZ7Hs7uZW35ZKWQHdzl/IYSpSfnVDCAO0Tl7vI88a47m7GV
         cpoVP0UuKPpNdfUdBehLDGWCECyXG24noW/S33p+0RHvYv+xjy2bPxtqw9Fg2KiWZuNd
         08Lg==
X-Forwarded-Encrypted: i=1; AL+hErHMSvt1LrFvFNQOM7bip4+DCM5F6bzCDasolPb8FmXyI6QEs69jqpSmRoFuwZ1dPnaKz5GhkgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z90qqkplQ9lxyjHNDwcaaDikXzI/bwbPlr81iYPq/6DVqBuPTHW
	2uyTevPruzYKyzmRYWrnGfhiAJlatvfIzM6r2OtjpqlDYtGxW2QA/4UlKERY7AWLOtwfUU0QOIl
	cYI9G0eo=
X-Gm-Gg: AZFdTZdSLu93kTW0oRUx0T1wcC0c9D3YS7gggi4XiIkJOhe7baMjDl848eiK4bMFjHV
	FdWIcM3itTJB7+rxGOBkv9MNBrmg1nEXUV/FoOIEVKPzBzidqSGHjOm+ba7dmJdwv39FlY5+MYL
	fjy4rPHFXgYOyXBrb+DzjdM4nxx0TXh0tC+pT8cLDicHFvWW6Ayzpfolk7x5QNR8ZiJTbBnqZ8+
	Z7pw6Wo3gRyAuCC5RfMBiGphfWC7yWmfLjcMwD2hemd/ky7UG2wclRqNW/I727VBcB250+H5tnh
	WJGBOGz6L0ovdA6bmBg58I+mztig0JQTOPAwX0f/A7sr5aSiaCplo+VcSEsgUdHb3nXvH9l3khX
	VEUwWtyXjcRMYQUVK3w4ZdveYrnjmKs4qkpC8VIR0c1OHydJEQspYd4ev94/VjE7j6eFKnPKPMD
	3kv50nBSq9N00mZ5/Koi/mbJIiDpWocGaG5+BwUZlCOx1heNIuTZnut9XK/bYBhcPmt1GBvObHn
	TD71atBQ9EOHTRMFIQ5mJPvV0sU25VjI4SN2yKURg6JQxUfi2VqT+GEFVsOlipUV/YjZ/pzueM5
	QednaDn9ODZvIYmTIPa/vop6FYhQ9DpPq6O0RE6awHYWWjVSDJ7e3W0p0uuTkmEY39I=
X-Received: by 2002:a05:6808:ec2:b0:4f0:1f76:8ca0 with SMTP id 5614622812f47-57fedcc4081mr8979865b6e.56.1797343981584;
        Tue, 15 Dec 2026 06:13:01 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a11495sm1315278b6e.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:00 -0800 (PST)
Date: Tue, 15 Dec 2026 08:12:56 -0600
From: Corey Minyard <cminyard@mvista.com>
To: Changwei Zou <changwei.zou@canonical.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting
 the oscillator
Message-ID: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
Reply-To: cminyard@mvista.com
References: <20261215123342.120479-1-changwei.zou@canonical.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha-256; boundary="nfCUAIskkW5sYmtQ"
Content-Disposition: inline
In-Reply-To: <20261215123342.120479-1-changwei.zou@canonical.com>


--nfCUAIskkW5sYmtQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:33:42PM +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result. To reproduce, on an M41T83 with no backup
> battery (here rtc1), remove power long enough for the oscillator to
> stop, then boot. At boot, the driver reports "Oscillator failure",
> which means OF is set. Then set the time, check that the driver took
> the OF path, and read the time back:
>=20
>   $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
>   $ dmesg | grep -o 'OF bit.*'
>   OF bit is still set, kickstarting clock.
>   $ hwclock -r -f /dev/rtc1
>   2026-12-14 12:00:18.237742+00:00
>=20
> Why 12:00:18:
>=20
> On the M41T8x, the seconds register (0x01) holds two things:
>=20
>   - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
>   - bits 0-6: the seconds, in BCD: each hex digit is one decimal
>               digit, e.g. 0x30 =3D 30 seconds, 0x14 =3D 14 seconds.
>=20
> Because they share one register, every write that changes ST also
> writes the seconds.
>=20
> When OF is set, m41t80_rtc_set_time() does:
>=20
>   time +=3D 4;                   /* add 4 s to the given time     */
>   write time registers;        /* RTC =3D given time + 4 s        */
>   write(SEC, 0x80);            /* ST=3D1, oscillator stopped      */
>   write(SEC, flags & ~0x80);   /* ST=3D0, seconds =3D flags         */
>   msleep(4000);                /* oscillator runs for 4 s       */
>   write(FLAGS, flags & ~OF);   /* clear OF                      */
>=20
> Step by step:
>=20
>   1. The driver adds 4 s to the time it is given, assuming the clock
>      will not count during the 4 s sleep, and writes it to the time
>      registers.
>   2. To restart the oscillator, it sets ST and then clears it. The
>      write that clears ST uses flags, the value of the Flags register
>      (0x0f), not the seconds.
>   3. With no backup battery, the Flags register holds OF (0x04) and
>      BL (battery low, 0x10): 0x04 | 0x10 =3D 0x14. Reading it after
>      boot, before the time is set, confirms this:
>=20
>        $ i2cget -f -y 2 0x68 0x0f
>        0x14
>=20
>      So the seconds register gets 0x14, which in BCD is 14 seconds.
>      The time is now 12:00:14: the seconds that were written in
>      step 1 are lost.
>   4. The oscillator is running again, and the driver sleeps 4 s.
>      By the time it is read back, 12:00:14 has become 12:00:18.
>=20
> With a good backup battery the oscillator keeps running across power
> cycles, OF stays clear and this path is not taken. It is still hit
> whenever OF is set: when the time is first set on a new board, or after
> the battery was missing, flat or replaced. Without a backup battery it
> is hit after every power cycle.
>=20
> Fix:
>=20
>   - Don't add 4 s to the time.
>   - In the write that clears ST, write the seconds that were written
>     to the time registers instead of the Flags value:
>=20
>       write(SEC, buf[SEC] & ~0x80);  /* ST=3D0, seconds kept */

You are right that there is a bug here, but I think the right fix is to
write the time after the OF bit has been cleared.

There is no guarantee that the oscillator is running during this time.
Just because it works for your chip in your situation is no guarantee
for other chips or other situations.

The datasheet says 4 seconds for OF to be cleared.  That's what needs
to be done.

-corey

>=20
> With the fix, the same test, with OF set, gives:
>=20
>   $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
>   $ dmesg | grep -o 'OF bit.*'
>   OF bit is still set, kickstarting clock.
>   $ hwclock -r -f /dev/rtc1
>   2026-12-14 12:00:35.225771+00:00
>=20
> This is the expected result: the time read back has advanced by the
> time hwclock --set took, about 5 s (time(1) measured 5.1 s in a
> separate run). This also shows that the clock counts during the 4 s
> sleep, so the 4 s compensation is not needed.
>=20
> Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
> ---
>  drivers/rtc/rtc-m41t80.c | 9 ++-------
>  1 file changed, 2 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa518..24bf9e87ff74 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -229,16 +229,10 @@ static int m41t80_rtc_set_time(struct device *dev, =
struct rtc_time *in_tm)
>  	struct rtc_time tm =3D *in_tm;
>  	unsigned char buf[8];
>  	int err, flags;
> -	time64_t time =3D 0;
> =20
>  	flags =3D i2c_smbus_read_byte_data(client, M41T80_REG_FLAGS);
>  	if (flags < 0)
>  		return flags;
> -	if (flags & M41T80_FLAGS_OF) {
> -		/* add 4sec of oscillator stablize time otherwise we are behind 4sec */
> -		time =3D rtc_tm_to_time64(&tm);
> -		rtc_time64_to_tm(time + 4, &tm);
> -	}
>  	buf[M41T80_REG_SSEC] =3D 0;
>  	buf[M41T80_REG_SEC] =3D bin2bcd(tm.tm_sec);
>  	buf[M41T80_REG_MIN] =3D bin2bcd(tm.tm_min);
> @@ -273,7 +267,8 @@ static int m41t80_rtc_set_time(struct device *dev, st=
ruct rtc_time *in_tm)
>  			dev_dbg(&client->dev, "Can't set ST bit\n");
>  			return err;
>  		}
> -		err =3D i2c_smbus_write_byte_data(client, M41T80_REG_SEC, flags & ~M41=
T80_SEC_ST);
> +		err =3D i2c_smbus_write_byte_data(client, M41T80_REG_SEC,
> +						buf[M41T80_REG_SEC] & ~M41T80_SEC_ST);
>  		if (err < 0) {
>  			dev_dbg(&client->dev, "Can't clear ST bit\n");
>  			return err;
> --=20
> 2.53.0
>=20

--nfCUAIskkW5sYmtQ
Content-Type: application/x-pkcs7-signature
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIINIQYJKoZIhvcNAQcCoIINEjCCDQ4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0B
BwGgggpVMIIFXzCCBEegAwIBAgIQD/rh8xorQzw9muFtZDtYizANBgkqhkiG9w0BAQsFADBl
MQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGln
aWNlcnQuY29tMSQwIgYDVQQDExtEaWdpQ2VydCBBc3N1cmVkIElEIFJvb3QgRzIwHhcNMTkw
OTIzMTIyNTMyWhcNMzQwOTIzMTIyNTMyWjBqMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGln
aUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMSkwJwYDVQQDEyBEaWdpQ2Vy
dCBBc3N1cmVkIElEIENsaWVudCBDQSBHMjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBAOqxRa06rLwKBvrDb/qQ8RtXfeKA9o0A42oZbLF4GYr4Xdt9JE8r3PJRIOUZD1U3mEln
4S/aZoS54Q+5Ecs3q2GGT/Z82VeAPLeGvJoT0LS5t/zXeUcbMuDFWgyj33kiesnuusnOWvpI
SoxN+oBH4oo0+oUiHI65mMjMAlb93x6sabh9kKvHQvHC4x2u7wYv5+NXjnbOhJS/1NjGq+ug
LMXeldFMz0O5qFIDpn3aQGU0htyJQ2SZyxEqlUrgunsrYj9wgfW7XuhAi2j0y5d9oMT0SuVe
KFFnQhTEk5B3fq+OBOW0AU2JdW1r929UtRbAr8RpLt05WI2G2RNVVlHYaU0CAwEAAaOCAgQw
ggIAMB0GA1UdDgQWBBSlYiBQ3LtbV5etI4814lRsqX75TjAfBgNVHSMEGDAWgBTOw0q5mVXy
uNtgv6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwTAYDVR0lBEUwQwYIKwYBBQUHAwIGCCsG
AQUFBwMEBgorBgEEAYI3CgMEBgorBgEEAYI3FAICBgorBgEEAYI3CgMMBgkqhkiG9y8BAQUw
EgYDVR0TAQH/BAgwBgEB/wIBADA0BggrBgEFBQcBAQQoMCYwJAYIKwYBBQUHMAGGGGh0dHA6
Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBFBgNVHR8EPjA8MDqgOKA2hjRodHRwOi8vY3JsMy5kaWdp
Y2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURSb290RzIuY3JsMIHOBgNVHSAEgcYwgcMwgcAG
BFUdIAAwgbcwKAYIKwYBBQUHAgEWHGh0dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9DUFMwgYoG
CCsGAQUFBwICMH4MfEFueSB1c2Ugb2YgdGhpcyBDZXJ0aWZpY2F0ZSBjb25zdGl0dXRlcyBh
Y2NlcHRhbmNlIG9mIHRoZSBSZWx5aW5nIFBhcnR5IEFncmVlbWVudCBsb2NhdGVkIGF0IGh0
dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9ycGEtdWEwDQYJKoZIhvcNAQELBQADggEBAHZrbCQC
o3MAIqR0kekGYrC70EAGRDRq11COufNEXhcpv3YH6BMhUoVinPPNgfo5HPrZAFrLK/KPXYdJ
dgkASGsINabAfY2ljUaJwKlpIewwjS6KuGEn59MgidaAUPh6lbetIoRsLhCqCzAnX1aL99fj
CMf4NMWLUC8TqotnnrKNuw4JSjx4fcQs+U5T1bbgnyDx+8ybONuIEDvinHdKDu2VjoECzez2
y/1IVTPlh57zBfjHJQFqLWzHdou8M+ucdJtr2swXII6s3nkq4pfEn7KnbzMS9quFSuyOGILc
g/3qVwaHNLM5R+8nB5gPI5+u5Uh56w1i+9Ds1pjYAiTHdeUwggTuMIID1qADAgECAhAImztE
U4o9odkEsuVgiJc8MA0GCSqGSIb3DQEBCwUAMGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxE
aWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lD
ZXJ0IEFzc3VyZWQgSUQgQ2xpZW50IENBIEcyMB4XDTI0MDUwMzAwMDAwMFoXDTI2MDUwNjIz
NTk1OVowQjEcMBoGA1UEAwwTY21pbnlhcmRAbXZpc3RhLmNvbTEiMCAGCSqGSIb3DQEJARYT
Y21pbnlhcmRAbXZpc3RhLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAJm1
ZE9brEiQnF7EKiV+aYzHyqPFJ+z1wwdJ4wvNiwUCgXJejBxFj04Z7A62Yx6Sp59vfjbo05eA
IOyaLOFp3vbMBQAe8Qe4XrFv7wPcKZxwS+sgCuBvNs4NVGKYGjiKZW8WPq9ZcEl5BM8BLMrl
rchAUHJJcMdcEJUsed6rIB//EtnGOe74/vR1Tz3sN1WzC1Wa9COvcbLgVvWC/o4WysUfC9+f
9/5JzAiib7U7S/iRigkmEahibZgYKB7y6F1v9hxUwHxfa7GtJ8cv6LtRcPLhAO86GgXMfpgq
k3fxzQu8uwACpINbmQNLcRzg6mHFDYRK3mFp4puUnHO5EUJ8RgUCAwEAAaOCAbYwggGyMB8G
A1UdIwQYMBaAFKViIFDcu1tXl60jjzXiVGypfvlOMB0GA1UdDgQWBBQiHrUOKuj1vJe3OXAz
gOP5Qbl2FTAeBgNVHREEFzAVgRNjbWlueWFyZEBtdmlzdGEuY29tMBQGA1UdIAQNMAswCQYH
Z4EMAQUBATAOBgNVHQ8BAf8EBAMCBaAwHQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwME
MIGLBgNVHR8EgYMwgYAwPqA8oDqGOGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2Vy
dEFzc3VyZWRJRENsaWVudENBRzIuY3JsMD6gPKA6hjhodHRwOi8vY3JsNC5kaWdpY2VydC5j
b20vRGlnaUNlcnRBc3N1cmVkSURDbGllbnRDQUcyLmNybDB9BggrBgEFBQcBAQRxMG8wJAYI
KwYBBQUHMAGGGGh0dHA6Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBHBggrBgEFBQcwAoY7aHR0cDov
L2NhY2VydHMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZElEQ2xpZW50Q0FHMi5jcnQw
DQYJKoZIhvcNAQELBQADggEBADkBdRyx41eUGmsYXBXt3WCsYeDr26rJL7lbx2PvqaZyRCJm
J9CN2TljF0YHsXSPU+un1RfUlYz+PtcNFIqNuSf3N5fGU0bEpSzXozd/nZ32yWFLkd5CzYyN
F1xrpbyP2a87jKM0uqEHXZFl7NPiAfEchjFCddciHTOXjN66L+kJ/ZsOoNJLG8yFN401EGew
Nk8z/hJjWqR7DG0/YWn9h7jQ5SmqkqyhLwTO9s6KoByacWuKpKWSc/DaOuWmROlROrOA1hD8
0sKqC6jGeLxNpiYzSwBy8qKF0weZdhcHUeO1HOm1csrvWl1UghnlR7SLir3bb5LiesTVvSuR
Q3aDywAxggKQMIICjAIBATB+MGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJ
bmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lDZXJ0IEFzc3Vy
ZWQgSUQgQ2xpZW50IENBIEcyAhAImztEU4o9odkEsuVgiJc8MA0GCWCGSAFlAwQCAQUAoIHk
MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2MTIxNTE0MTI1
NlowLwYJKoZIhvcNAQkEMSIEIEyX1u0nO3L2mhJRY97B8L+aU0MZaTLLS1sWOGVoozo/MHkG
CSqGSIb3DQEJDzFsMGowCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIw
CgYIKoZIhvcNAwcwDgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0G
CCqGSIb3DQMCAgEoMA0GCSqGSIb3DQEBAQUABIIBADvaR2biYIWux5VQOiIbG5JUTdEKS3lE
w6aqEFgnyIBioWmE55khLRT2/oHRWzCfVowpPzlk8HmfChnyEWVfOU2YmPaBCYUN6R6qowC5
7BtqNogPfLuR6RcbKnKPNHuySRcY/pHIkF0SXa3ea1eRWw/7NAht6K9lLDWGIevAFe53+8hG
nWt+oHJ3t5WBKvipd8PeyzHIRaBUs90PRSYV0aDMfqByVnuFLgEOFfGiVBlRVbwkjdwNncK4
eDiGG0S8O/nySDF+7pwyGmGvgofqCSjnx3pucjgQA1iSrob4lYt0+5rC+2DkZUgatf2gDvPu
Ge+aSPblS3gWkNjoPARosuM=

--nfCUAIskkW5sYmtQ--
