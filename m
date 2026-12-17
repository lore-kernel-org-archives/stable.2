Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537473;
	b=SS56Xo1kc/OkKF1RPfQerBnQfOgpy57BXkHYLVFFK+/YL/dmf002COHN2dkTpuLt0Uiw
	 0+tPvO/E2conR9dGl6zvN+Wb+o/HgXB9P3tl9MG4h7GftToGkC53YbCMIEcmQ9QAmrcPc
	 iMUhqkrV++sqLH0lFgf3E7kSIPVM2kNuwgadz1IBVnE6aZ4kplyL9wueuKZ56AmplM5Ur
	 TAA9lxn6BSddb2+KyC6QTp6NLP00KxgCbBS9Er9VTYCMUqoxYuNvdBeTYNltauLQ8CW7L
	 5N/ATbcxaVOr68biI9LYmecEtgaECOM9DVxfrs3VZemalM/eKXwo9JlvCSm+GCpreEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
	b=aqCixskpT2qfdKcOSYNccOdG2S1auGM67shRzwIH3Y6jxrIfwnGC6V4j0Nxb0PlFak/D
	 yFFLjfAxKv8QyFHSUk5OpvkPmk0cUYgalChi3Cop4biEnw6NmaK+87uvhPttf7FhYYoGc
	 I67q9DzqORy6qH3xwQ3+dXRbZo3lSvs3P8HbUWlgsPBukUDhY48GqKVCo5YQqFbryExDp
	 O1oBWFAaoaMflMNbANvXg0W653W8aGQcKfkOk6b+HfamKMPaZG0/GIFtqI/HbEn7GYXoV
	 XTHmfg6ObOCQaAzJ+OuZVD8N/WPbM1DEh8jCuxsG6q4/V/YgiiAze2pDbWupckx3MpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206D1606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQcg26Tn
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso400251a34.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537472; x=1798142272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=vQcg26Tn5r93AzolL5glO6xa2zr4kynr/GGwltj4f07tRjMqwdqm/SiLEmxCmTtnuq
         QTwl3m7SZ5f1leTzAP0s3m81XnQ9XPdh3vQY2j3borR04wAytC3IZe3pZP2hf8OzycC9
         MPNfpCYmG2CPf8t2me7HXRIAckIeVd2vDiaVzE0xcQN5mmBoVHK3Ybb0EFJw2weaphZe
         eSve/uWObyWh2oB8VYfR2scCYdjmoqgaAHCUqUmr6ptUU7RFGd1hwW+mEml17RPgPeC4
         pvDQAbytwawd0syS+cRBVEz+i0avQ5KEUOwOHh71TY2YkW/8tId8v/nhCPuEgKlogaiR
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537472; x=1798142272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1n4FTMExyvnfb0o3l679uGXg5+Rv7zs5mVpf48T+4E8=;
        b=fQ7IXmHOn1EboBjWt1FmHDLuAgtbtIsspmlX2r2RLPkldbwAvhU4cmePxnfX4Y1cJn
         jYJ+yTF6nyjQqln7Ud27hvnlen5UmQNoAc60pW1QygJFUHUN1SdL2hNDdohfsEN+0fO8
         sQBkTtycRFaJnUoTNb6HlPAbcw1xSsUrzwrsYsVnbUzHfjA0uVwEcySkGKgZgaMjUquk
         h5RWYCw0GWFUTp8JLpba+TxO7Od8dueoWe9qY6VH4FGnaGTv7OJnDaXHWo3uiabCMMu6
         t/qTJ5yI1Efe0+Yu5Zi44kd370P12s7DdJRuQrVe9DRcjfIot5YXoEsnD1chSbevVOaT
         tDng==
X-Forwarded-Encrypted: i=1; AL+hErHj4V22kYiaA7gARLGAZvgDBmutmwRuHnoZSRqsTnCpnNg65mFMmDGi3kGEAM2dtvfvXym0WZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+tiYPcCCgg+b5mdh+EeLokhymzZnipAOzYzCnI2L8JUY/uXy
	xRyU80T+PsHNrnt+pvgMDSk4Kv9E3bYq2JHJaTlh7ybKgUV1jwkF15Ue
X-Gm-Gg: AZFdTZcSejCiB26+Q+D+MJ0hEHKkgtGwhQlX1dasPPWse8yfj/w5wQPJfWIYAyvY4iR
	rc95JQihQNF7hiP1bmWSpM+VMmYelFgm7W9HWVp5gjvaHc/mUec9XR7VF1Uguq3CKSxbSYskWf1
	Mzqo2xFZrE60qBIoF7orthYuQVKloPsWwCb7XSKnkATzGxYbbyqEZYszkvJZ1W7b6HeInFY6RJn
	fKmhXoDgddti3d9Krr9Zteyfb8g/ispfXthBiKTGWdCgUGV/4WGscv49JsUmyeqoeRkDExWEF5h
	kUpFdwy41j8Tcuz6oHreQEm7+ProYFjgisft24SJZyqvpfnE8YkkEQmLYCxdzxkWBt0d5U2Y9c6
	XR8TLMGamY5j05pIzr+haM1M4+e0+5+NRTdbtfW/4XpzRAcMhm5jCegBBeQXWqbN65bnCDsF4Xl
	IDJN2QHKKI72snwJTNoibRxT/chb8zKQOz2hvs/rQ1oHITqpoMHenaLEdlLA69l1Xy3Pjo6mlN/
	KLUH9mAq609Vd7pH0/YghZKTSvuwbvgSmQGtJoTvCDtPL2d0dtUA86uQFL96v8hiKuc1TD5I2a0
	UvotxsCAEqc4mUqeKhV1vfXiMjDQX9fHylpLfa+GtHroUpnMKcTTTMyvdmeZpTDaYhQ=
X-Received: by 2002:a05:6830:4127:b0:866:fc1:58ae with SMTP id 46e09a7af769-866304aa5dfmr2407678a34.12.1797537472066;
        Thu, 17 Dec 2026 11:57:52 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d896esm9555012a34.1.2026.12.17.11.57.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:57:51 -0800 (PST)
Message-ID: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
Date: Thu, 17 Dec 2026 13:57:49 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Mika Westerberg <westeri@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
 <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261217180611.1137866-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Priyank, thanks for looking.

On 12/17/26 12:06 PM, Priyank Rathod wrote:
> Instead of scheduling data->work and downgrading the spurious-interrupt
> pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
> pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
> be cleaner.
>
> pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
> and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
> pcie_pme_handle_request() ends up walking an active bus for nothing and
> still shouldn't clear port->pme_poll when no IRQ fired. Clearing
> RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
> pme_poll intact, and lets hardware raise any PME Pending event via a
> normal IRQ.
>
> Thanks,
> Priyank


That's a lot simpler, and after testing that approach it indeed works on 
my 16APH8 :) I will change v2 to use that approach.

I did have to clear it in a small bounded loop, because the pending PME 
doesn't raise an interrupt here. If Root Status is 00030009 on resume, 
clearing it once gives 00010009, the port's interrupt count doesn't 
change, and the port keeps waking up. Clearing it again fixes that.


One question though: pci_pm_bridge_power_up_actions() only runs when 
resuming from D3cold. From D3hot, could this lose a PME that the port 
reports on behalf of a conventional PCI device? If that matters, would 
you limit this to D3cold if it were you?

Best regards,

Ryan Brue

