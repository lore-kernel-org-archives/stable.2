Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601155;
	b=qAx1fF+c2rOTKUEskerBgl8eLEVsc4qUMM5XWl+NmkZYOVE3DEUAHm3Y0kNZUxDJT0Vz
	 dyfmQkdnRZETufKtcJm9N2ZB50lixp/0wMWh2rlD8Sd/e2HrdVhty6tDIKT+ThLS04axa
	 Upbm8pI7yW7WuiDhLTumgeVqK93WrvKbmPq6ursckgyneotplMakdjudDZ+/ixmG+5kRA
	 K/5t8AMV59gRd6oZp7dGs75mEMwW4O5aWOvbaGaODhD//0SfbZW2fsCzOrHeHRYxvCXgx
	 uSnBrgDrSd520rQk6B/NOBAj7VguGLcqdJ8gfvax3KfDyLRhwlJsw6mwjckBj8URTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601155;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=NtNWtonr0AQGQv/tzznLrJeFZfS5Z2dI/WQ3leeLD7U=;
	b=Qanpz5i7TltUPm9XZ35YVkgpDUeHMzkLXd2rPNc8mzCN8YiU7TKnEcW04LkwZu/MmIKh
	 0rKjS7Uc9+ADhWesK8eQgBa6K6eGn/7AqRe2q3+VDbS59HSqxiNI5nmh/I5ZHf+94u2Bw
	 +qAsDlhZvMur2V/AHCKIEOfjyNZBy4rghaBqDiZ2+4bUYb2viDV+sG1kaiTG2dpgEqSLK
	 9qcjXHW+6elzcR+fqyLWTpKRuVHhpaW8U8Oi/y97COu9ngL0wl3kxiz3CSafW909R+jEf
	 PpIBdAl0ZLpQuSrmo2Y/lFyFbiT4/sN8n/IC9z/BtTd5i2ljtGFZXayvtVCK+eRCB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=jKxSUKGP;
	arc=none smtp.remote-ip=217.72.192.74
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39A6606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B39A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=jKxSUKGP
DKIM2-Signature:  i=1; m=1; t=1797601152;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:aMbBxLNfwqPuHHhgD1JWI1Y/KIE/
   qo95NGPlvKsuRQ2W71XZA0Fprk8M6sNssja94oqCA3pmC0z85JQUrdyyvjC1sQhwooVtkXOChs0
   xWn0YIuOB96Y8me29BHWPbNGhPI7XP4OTwMmgkQOcV7BrWqH0ewy7J6Er8f55z4CMVUHkSlW6X0
   eZhg+TnrfdSL47lGdoq2cGuwmWlkBWy+Oge3E/NVqDOaieBYE72KYo843BfHaQyCig39AyDC/Q5
   F8qOlx8P++AKQDZWFAU6nsYHTHiBJ+4cRiWSqiQyieioG/ICEtrKGqT/7liCYs6kmcizRkTH4kq
   V7RlUULZiDxhBg==;
Message-Instance:  m=1;
 h=sha256:
   MMyziVfT/rUOpa3SRFYSROgb5AHYtAjPaVeqLw5OVJo=:
   NtNWtonr0AQGQv/tzznLrJeFZfS5Z2dI/WQ3leeLD7U=,
  sha512:
   4IQwzTvJ4CTTuew6QCpSuDNTwDrWRfI4vDaKkQpSd91DHk0TOu8odG1s6QwzlHUvBLVOBa85qnWNYw7p09890g==:
   cKUg+5YvzV6HdrrtpswOJ7iSlEm0Z1hDW4snFXjtkwFAaHWoT7CGul/6lNWty0NpIJaEwtJVf8uU0R+6KtW/zA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1797601131; x=1798205931;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=NtNWtonr0AQGQv/tzznLrJeFZfS5Z2dI/WQ3leeLD7U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=jKxSUKGPuIxFSkIpj7iNzCvZwSJgD6jPiUcADhZWaR4wtrkSknUxefse7JSST/xi
	 X6G/7/CW1HJIhhwHRlLKMIZWRVEXHHf3sqOPUduz7ZpmS+BI8MOvrhztdEPImogqu
	 1TfTckyS2oLBk/MEidIfJ2JUHF8QJsTgo3A/PR11taaF6WvRrDTBmGSRsN+LGVYpa
	 JNyvzSo0wIr7SlY9cQWduHq6oNWeJke3z90/2E2yDktOkF7ClfWsqXGm61WMTe8yg
	 O4yVOR6NIsBnXtAC+9fGhG+neP/1Oium6jTwrxVauVxnbsaZS8yad+AWiAPntUbbh
	 kggTDsYDQcKunYawUg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue108
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MPosX-1y0s7E04Y7-00Otno; Fri, 18
 Dec 2026 14:38:51 +0100
Message-ID: <2275554e-14f8-425e-96e5-039c477dbe91@oldschoolsolutions.biz>
Date: Fri, 18 Dec 2026 14:38:48 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: typec: ucsi: Leave the mux to the altmode driver for
 alt mode partners
To: Joonhoe Kim <26rote@gmail.com>, heikki.krogerus@linux.intel.com,
 gregkh@linuxfoundation.org
Cc: neil.armstrong@linaro.org, dmitry.baryshkov@oss.qualcomm.com,
 tvlad744@gmail.com, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261103135046.1654-1-26rote@gmail.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <20261103135046.1654-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GI0F0EGuPRIk28oiZpxw0MWPgBbAu1wcNyIRntfYRzkwcpErE9T
 KCjz4bjJYH97+ahwG8IAdbbUREZxlARcDqpB0My8OlkIBF5GzWb98ZPsIh/Tchssp9P6A3z
 ASI2K3IVVJqTlKscSNufJA3eC5nBwHhn6Ji7OABuriQBMFZqPxiX+f3b/LQfO5B+/l37zWz
 //z0xJ/aI8Jgu4lV60g3w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:fiXUShe6WW0=;afcC2rwaoWxNy3XEYsz+tsoxf5d
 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

Hi Joonhoe,

On 03.11.26 14:50, Joonhoe Kim wrote:
> Set TYPEC_STATE_USB only when the partner does not report alt mode.
> USB4 partners keep TYPEC_STATE_USB, as they do now.
>
I tested this on a Microsoft Windows Dev Kit 2023 (SC8280XP) with a 4K@60
DisplayPort monitor on the front Type-C port (8903000.phy / ae98000 DP).

Before this patch, on hotplug `qmp_combo_mux_set()` would enter DP mode
(mode=3D4) and get flipped back to USB (mode=3D1) ~5 ms later when UCSI
processed the connector change.

With this patch applied, when `pmic_glink_altmode` switches the mux to
DP (mode=3D4) and UCSI receives the `connector_change` with
`partner_flags=3D0x3` (`usb=3D1`, `alt_mode=3D1`) a few ms later, the mux =
is
left untouched in DP mode and the display trains cleanly:

[=C2=A0 371.588378] pmic_glink_altmode: notify port=3D1 svid=3D0xff01 mux_=
ctrl=3D2=20
orientation=3D1 pin_assignment=3D3 hpd_state=3D0 hpd_irq=3D0
[=C2=A0 371.590659] 8903000.phy-mux: qmp_combo_mux_set() enter mode=3D4, a=
ltmode=3D0
[=C2=A0 371.590979] 8903000.phy-mux: qmp_combo_mux_set() exit mode=3D4,=20
new_mode=3D1, altmode=3D0
[=C2=A0 371.595406] ucsi_glink: connector_change con=3D2 connected=3D1=20
change=3D0x800 partner_flags=3D0x3 usb=3D1 alt_mode=3D1 partner_type=3D2 p=
wr_opmode=3D3
[=C2=A0 371.595439] 8903000.phy-switch: qmp_combo_switch_set() enter=20
new_orientation=3D2, altmode=3D0, orientation=3D2
(no mode=3D1 overwrite from UCSI)

Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
