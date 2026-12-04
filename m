Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364122;
	b=5MTfDG2jY6Ss0AwNJFttZPuNPOiDa0TWGHNFuK2t4NGDGZv2yseIXisdgrcdgcqlqjfH
	 ZyvpdxtpWa4i09VHNK6nYOMXHBo2xUG+/PnQIn79Ci/ch7R+VC1qoenPEER/mWt7uSd0h
	 wjW3D5atyL56WQWufNaURoZ+ZCHLa69qzKDBaG+B5P1KV/Uj+nBNBipyqvVkfAiztK8m1
	 oPRt5GAIgM3kQBXqHurDnds4v9nSXd93x2BnF4LmspzWocvfaazpKCO1Ybb6Hsg/uxavl
	 cIE62i/0KHTR0yM8lWl8DMaT2qAw1LaiVaUrYw9jUYjHf0399YJdwy4oFB4gjaKUzew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
	b=k2DEWUHMkPYWSr+KnfXNQDd7GzUbfsA2Rz/QNSgTKDGi80Rm3Bb+ON44WzN7mZMO95VZ
	 Z1M1gNCdKMNjNpF4/K/cnrU4cRw8Lg6veup4DFt/FUnv8E86wVOx+Piok5Twwn3HNzqLA
	 lCpquW62JgdlMABWpNXRRsEW9PBuAO/l7iFZYEijNRA3rxQl1+nYek6fmJO2JorSUiQiY
	 f+fuMYOo98EJc9pXFN45kKk5B3DKHHOOCjtQ/9QQMy37r1A+albgi6/3SlXE+//ByZYPX
	 2codJZrsIZbgSgit/oz35wLiybGZeXDHm8bjpHQ6XWhn0IM18GJKfKI5uFhHWg+4Fxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F63606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 06:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5adf7eacdso952364c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 22:02:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364121; cv=none;
        d=google.com; s=arc-20260327;
        b=mcJTxlg1X5FHBtCjnZ/UY2DBExWGlEScl49maGORRQ41jGhdTEQAbiWy24DYO1jRRe
         QXg2hF9TxGDRBIiCoiowpz+DxW51yyMtJn/YtIt1BqiUnoGVmwJx5rckSv+Ng6aYknAd
         6f1Ic2tXScC1NC5/iAB3yIY98m9vH8wtSYluaJ8ZjLorzGS7J19P3PpnFwZ2P2sKi2JR
         0Q0l19/0CI/SUOuVxEIuIVaryjizkcLH+6R04TQe5vapDWSK9kX1aRTrTVLyG5muUahg
         cmrK4JZLpO+2OcQomUM7blgxyCdOm9hAaDqGjB4DjPCzN3oUfAMI5ji/wa21LXP1+hhm
         aS2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        fh=GuNEUra74AxhpIiDxXUsOzTdcC56DUarCku1cOps168=;
        b=bkrkf173BHH+1vEfxo0eObPnIX2U3KvsHhlWkUxqZde+iW5YJ7XEc8/WVjEPssxBIU
         UdAxFGK5+VlyC8cr+iF5LnSCffeQpcUb6bBA/2gbpVpe811ClDBneWQ842Ca5fcvgZGx
         xZOfeyvfjI1tF2AgAjaLWQjntJ4SYIQRklUBg8TjaUJZain+mn1vBDbtm+mhRFjvoVAy
         F98SAF4PTLfhczS8tC24AF1U5WaG7OTucTZxDETE1Nql/3bokdmAvy1+BoB78bmKrxSC
         CbauuEQPj9aOuw4s3vaktotcHCeS5APo4NGi928EnkjU5xb8KgLUIqXl5oSOBqgczynY
         LhdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364121; x=1796968921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=jjlmrlW7PLuysq71GBRjCJobU/4hG/djJZhCBLqagiD5m04NVuXAr1WzkKgt7h3oDo
         kIcvnEPgFX6HLIG3bEp1oVn9gR+EUio8chM1tCs28d4g9oO9ZtQ2R3tUUlvHf06A/MP7
         xS8fhBdwmT99vzBNKs580F4sEwmI3kHyC/0+RJa8t3S7jXbGK+9YXhvOa3V2eckTKdcN
         6+/eCr4zfuvOUtPJiDoVzOHv7dw6AzEkdHlfdTxx75wbp6XK1LsHQ2l2xhB69zQtRdgC
         pHkPrRq2PkH/JBAT2kQGMKrAtc5I5nBPcFFbliBh8YLgrhLS+ycZZHkvGkeBBL1PZ3Wc
         8u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364121; x=1796968921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=pr//S+c1WWCcBEIs3jXJb4K6s4rBQVZ4FiJn0Kt4aX3dwENCPl8OBUnlK1phhl9DJW
         MmTD2REhAF/WgW+1WWq2NG+BRGC+F9ca6OIsWNtzKb7PG4Sacw/xV1DM+84Jnx1GYIX6
         2p/HQF4nrtUsqpyzVffUvZiQkVkNxA0uBnj/C77c7fTlOmmbMFMNbD7MepgUncMjJZJj
         19HbBtyzlQgpRCLnVHlcW3fSMDYOzhp6VeqQNF6LJwpF6V7K04PfBJfLEPSuiiby1iez
         voqgDVh5y5fJbd/mHRzy/Rqe5dd+DfGfB85nxk28P7iOjVlT+Fsa4gmp60sZWWdr/ieQ
         /fSA==
X-Forwarded-Encrypted: i=1; AL+hErH5o4S8iJWWmxky7GEMjNGZlLp0OloVDfp+fit5Ca1ohExCD4syL8SkI3IdlZXf6cDhfhAalGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yqz6Ra/Z63ZJVPWfzugJtUc0cJV+3rVS+UM3yoikQ6bNHHxFp
	r5DsjTaXwr7nhytcc1u8ldfz952GrX6anwyeS9VvsmKdKlWfaUXxIP31axl6N+hsMIkubXwmx/x
	PDYoxNqw3bkgAGkdTfBDnGL92NyV92uM=
X-Gm-Gg: AZFdTZcOxeDg08+1nsju046833heUEPkvVoEwBwZxssu4VHxcvjRKIx9eJI6gkhKFnz
	SDjAGJ5LfQhCbh4O6iBPjsGd4e4el1ttiLiYFbWMkTnC0DpG9v8capE3T9w7+v4Ozuzu1m6++9/
	HT7j8mVtyFSeYZ9vSq0C7b7EVcFkgP3MV4YMaiKRmwfr1JKTbB/1vvhTP2XU0AyDaHeTqXSpsr4
	1zL/2YZbjeWHQSacWiGmbH9Y4KDwncu5PRXhNJlmcs7BvCiH4ueBRM2kdA9Tj1Ic9pB8VKKzwCf
	s7fmx3p7nzz2QQHmErPv1a3Pt/oUJVGJzcyHAxijqAQFfKbDOJZejQpX3+yHZ2mLT08AQzdVPdj
	IlJ0cETIqFdBWLdAcOu3fsaLLets3fwV1nbVr9K+F21tCcJI2rV0QtTVeFa49OK+WBicMB4K7cw
	lovW/TcSs2GOkzvAQRTstDgQtr3i1atw==
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr1594591eec.35.1796364120907; Thu, 03 Dec 2026
 22:02:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-9-lee@kernel.org>
In-Reply-To: <20261203161316.319090-9-lee@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 4 Dec 2026 08:01:49 +0200
X-Gm-Features: Aa3M54obKY3rb5UOgMydiUTRltTeyp04fHQwZk0pDlX1CreMm6wR7tSoBy8_a64
Message-ID: <CAPVz0n3X-X1GE6g0kUCtQVupQus5xuJjtGhbCWPL-JCz11aPcw@mail.gmail.com>
Subject: Re: [PATCH 08/10] power: supply: cpcap-battery: Release battery info
 in cpcap_battery_update_battery_data()
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Tony Lindgren <tony@atomide.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> cpcap_battery_update_battery_data() allocates battery info via
> power_supply_get_battery_info(), copies five integer fields, and
> returns without calling power_supply_put_battery_info().  When the
> nvmem device is absent, repeated sysfs reads invoke this helper and
> continuously leak devres allocations.
>
> Release the temporary battery info via power_supply_put_battery_info()
> before returning.
>
> Fixes: f0c8407c83a5 ("power: supply: cpcap-battery: pass static battery c=
ell data from device tree")
> Closes: https://sashiko.dev/#/bug/linux-02b35419-d9a3-425a-9d0f-1b01b1ec2=
adc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/power/supply/cpcap-battery.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/=
cpcap-battery.c
> index 808714c6ce95..1981d52a3ed8 100644
> --- a/drivers/power/supply/cpcap-battery.c
> +++ b/drivers/power/supply/cpcap-battery.c
> @@ -426,6 +426,8 @@ static void cpcap_battery_update_battery_data(struct =
cpcap_battery_ddata *ddata)
>         if (info->constant_charge_voltage_max_uv > 0)
>                 ddata->config.bat.constant_charge_voltage_max_uv =3D
>                         info->constant_charge_voltage_max_uv;
> +
> +       power_supply_put_battery_info(ddata->psy, info);
>  }
>
>  static void cpcap_battery_detect_battery_type(struct cpcap_battery_ddata=
 *ddata)
> --
> 2.56.1.911.g883d8bcb20-goog
>

Thank you!

Acked-by: Svyatoslav Ryhel <clamor95@gmail.com>
