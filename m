Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081842;
	b=WDG+L0ycPFD3ZLuFaAMQVrZpJgH+LrLi7qcTy0QSxI5vArlq2j7XfxyVeDMNovpy/5Zv
	 AP6hI6Lsy8gp33PziAN7KMOVmWtPsf0qINQuGPTbwydK6030t/JD2m2m9Hp//ky0vRJ23
	 rYur0WNwUAiExCI0xJj9IeKwheoLPciqvkIwEdzpvr/dqmcF7B+m22n4gATpIbQA8ORup
	 h4CPIQCL3F1MA1QHY3hR5iBLIoG3fJxtJrmrMsy8nj6LHJTrdgcgW3rNVk1/X6KmJS/DQ
	 HTaLW/bkXc0BOwvsnLwO4MYZfurUM3IH8po9P24ZvNeJGTsw80GfMm+9lmcmo714lGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
	b=YcdhBfsH05Nd77aDT9UwC5m0SJJ2ioGr/x62kWwBRjTdzuyJfv9EWeOTD56tqvqgjilb
	 +taOBQWSPoMUNGgnxCb5sGkTwPa9d/Z18RE71bHtBCiYf/sPWuiYFm3D/T8Pr0Qf9UUV4
	 sfJ0P+9+RTGsL5H+ILRSzuXjsgyVh1Nw5CGjTgJGL8NDfmbUs+beztETyubblE/PslHt0
	 O9J9Xq0bIXhggChtb1+5TZzgbsS7g+MZ9x2kwjYyvJoF4xNtUJF69VIbI2MmNdhWfOPEZ
	 3F22Ud+I7XvliFtatod0hnJs5RkKULatXiES6qlDL33zQy/AIOhNy/RJxkSwf8tL4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDD3606A33A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDD3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so850800b3a.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081841; x=1797686641; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=NLbFIqWIjQ8xaXZ5FtbP3hwnW2rbMGdhQgeiV1Im/Jz5VYyXYWWTl+HwFHVrcwZP1H
         vPqRMjxmm+rAfXmLAfK9igVtPHJkvMN8vQ7giKoXIgv23Q2kJFlg+28WQDtb4H+FEH+V
         lB8ty1UTYmxy23y4tEH5QINQrzeEzz1omSdCrOfVciayXN0O2t6ix7zyIf5jklGM7ogr
         StNh5fr6mqlZ4+wa3CaqZoxjF3LRUNx9DI4MHE5g+K2W/3jUm3hc2SqcKitgsHmQ2Pv+
         cLLQf/GqRysI1ZdAQhKAtQ59fGUg0WgDfbeLtV0l477LNiehy5WFpVdiO4k8waNhpJ7Z
         w94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081841; x=1797686641;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=xyDORKGeaimyesin+WJlGaeqP1Vp+N4l/d3/WTwqrfxB5+Yq+Dfr8+GDEaZezNhzwQ
         iNoRiCcK2tdDucpX70QTgttjxk64IQQ1BlmGQoRCrBzpqZqwY1A9aOW/jRVFeT7Soz19
         9kCQJc/9O8/my31lZX1WGd4K5EXcc05XmyplT/L2ymnm1FC6tCIzpV/SgsDZBvVzqO9x
         TaCFw/k3KGD8fwidRhUmXvtmAh6FV9CNthIb5fKIcj0UYXS6JHbc7d5SBdgKDi8wLBkv
         mv+zFAGLDobI2O2Nq6X82pHHqAaHDrrP4Bkfyv0QFDTze2+FiKzZzSZWTMNHDYUy4rJv
         KE6A==
X-Forwarded-Encrypted: i=1; AL+hErHVAbTZYhvs+w+F9v/IMWbJRCl/bJX9Nks6+KY8hkmZXwQ7hgJHRAz8aDu4FNYwAopd9lEd/FY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjrLuJZH4pep5CwkMnZyND5UnkkwMXdELY1eC/jrkzlCMUIbEH
	a7yocdoyq9HORuL/0R9e9OUL4GZzyPY0pEF6rFLvLcMmfhDTPee/wYFo
X-Gm-Gg: AZFdTZeF+m7oq2I1RGVHqZMLjKlJL8CPoxJveCpI38bNviKmv82B7pLDPt6nwhErJiU
	DZOkgUHBPHClomHq2COcqpupXVDshYApHKlWG17vZIcx07SgcUHrtIs85ytjYrSOHF7E5ctTOjZ
	M/hgz7toJWgEWa+yVmlWAwN/vcBZQguXdq6ZbXSq8Shl+cEVKw4Fx4cqbuLTeeZJMmWXRfzGjgX
	NyXNvkUyHGZqY6MI0pj0eh7oxorEuLkOh0eBIL/GJte0Nwqvj1hy8W3hBiUGPvQ6L5wV1kE22sX
	HECsltjFDkNwrAEygPJa/TvVxrt9bdReFWDBXICpabgciZgwG+EeN2LL5O02CepIxQKXG25rKIv
	rp66Y1BhHm8lxvHdYpfVCzBfBh6PHMvZ/vF+2j17FZC/T2XJ4989pOTDD9xkL9oVV9ZYpSv1h2N
	UH/TuKoRXrtD+hmlv028eEnTWK4+VfqxGDcONPQ3GE4DTQjY4WEKOuFRoLawqTz9lRO0Ti0wkeL
	aiDlm8TgvhMwjAAITB2T75JnxhCuYVHEGfFPAge6O4umioxL6/ylpYvC1rbIs0/jWtbYeGuAYJ8
	iwF6sHiuJEgWHLSTBNIyvut9gjBGU44Vqh2RDZ//Us4DfT1bPZzqqX5/FhyoUxFXDbE1j7KriFd
	Ac4tKoY0TAEzMqNdYYIlTkE+tQuxxwR1xWLjKiNdY4Yg0aOeUptFa7MSJ
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr698302b3a.58.1797081841298;
        Sat, 12 Dec 2026 05:24:01 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:24:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB
 events per connector
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-4-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-4-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174101.96393.7071592579081158475.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:23 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 22ffc13c49df..6a9d50c1c11f 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -329,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> [ ... skip 69 lines ... ]
> - * USB event is necessary for enabling altmode, the event should follow
> - * UCSI event, if not after timeout(this notify may be disabled somehow),
> - * then force to enable altmode.
> - */
> -static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
> +static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec, unsigned int num)

You removed the note. Please add another short note for why we need
a fallback.

> [ ... skip 10 lines ... ]
> -		gaokun_ucsi_usb_notify_ind(uec, idx);
> -	}
> +	guard(mutex)(&uec->usb_lock);
> +	port = &uec->ports[num - 1];
> +	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
> +	port->usb_fallback_pending = true;

If the port is already in queue, should we refresh/stack the ddl for
the same port? We need one usb event only, then the fallback is
retired.

A little explaination:
We need to enable PAN notifications, as in
pmic_glink_altmode_enable_worker(). A single USB event confirms they
are enabled, so the fallback is no longer needed. The default pin
assignment works for ordinary USB devices, but notifications tell us
when to configure the mux (the QMP combo PHY). The EC appears to
enable notifications at boot, but the DSDT exposes no enable sequence.

-- 
Best wishes,
Pengyu

