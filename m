Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320362;
	b=aVFfoQxkI5t9vHA+yCF99v5IQzgHu/P0BoHf4bRB7K4BWURmDh+XpIrBo6ssqXB1gM2h
	 3gRBiyoRxzgKKMz683xtiEXQ6b4BP0fX87V9Sue0ZVTzfHFXYRSeqQi9zQbWptCLRnRO+
	 c2VlkHFp0xNi3Jgw4+p3J47/o9GXWfKywZKFvKeJ72Q0ZjjtWvxrdtpESRpGec7zP1Rur
	 SdF8GsGJW8uNYEgQx3bjkkMCubtGsq9bshGqup2WDjgr+Y+eQyPz7bLGV9skMgrb7NiQX
	 U64YYh239H2+yRjkL5/A9rEdP6Osj/LqWa3saGahSGBnj0HTNW4HPhvt3H68D164rtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
	b=pLTxx76eta9LvScFnbS1Et3wBiM9IlQSAPSg4dFwylIZeJos6v+/P2zTTiYIdUMDVxWB
	 l3gtGHF0scq+GjDDU0OqSj5bTVbv5HbNnC8q+VC014jz3bHkypWM8+PKgW0opiEB865W1
	 Cb0JS87ijkdsbH4xJqLyeQ6sNWv0tKjJKtjk3fg+4INY5e0SR9h5RS4/MdJFmRMBxB1ff
	 EMlYQWIiPFX7RVAAxrB7wPZR4/j1xncO/ucHLEzUa5Tha7r0iW3UEDvjbafw0P9gyzj5o
	 yJRUrE3wMft2/qspHMCv6w8IlL1s0apPkChzsrSAWF0oNPrsShMnpIt99hIenOhUcug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3UEfH9J;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF27B606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF27B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3UEfH9J
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so32445a12.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320361; x=1796925161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
        b=j3UEfH9JIf0r8OW7XsNYPt7GYcXKZMefuWxUXYt9qwkssooX5ZiGPIzYrCt1jQNAln
         ufjTHr4dYICeiqDH9MW8ynzUr4Cd5Egh2h0xOGMrXsl0BWTrCQZcJ/r36XYdXG1F+3EV
         y4FymPxpabE4ohzgAj+S7vGUrZKmfCRB6MN5EeFAr2MJAhklAFZpHkBbJOMs2cPiPptH
         ps8Hex44Brdg9nSzNWCcxX9aBi7Lh2ZvlsEbD0laRD1hxVJEp8qgjutwdZY8Qr2vuQaS
         tKtlEM+gzXtvlEkmSxpTq7+NuTPrqbPIDIHcVPto+w78BGDpp5AwhLjbyiNRhvyim/Vm
         9C4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320361; x=1796925161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
        b=Li17Njw8DKKLbSEwd1fWKvDf0wamHZhpr93vrFj1eYc04KO9FZc8gyW9mqJQVuOXxq
         wp+lMLofYqUrVFuX1rw0/Cq3Dr1fzxOfjZi/PHAiIDT6hPFBvaNVbt+uhpZ2lXxFxLKl
         +e1BW54Lx42cOMBl2ZVY3t/Ynqj84DNNRwZnYBXTxRocdRARmrJnWBbiDssnTpIQyoJ+
         hSbAen54NoD7uLTr6xwjNrFPxaswb2BkBDeMM9FVvBH7J36Sgup3OcjZi+6L6FQDESk9
         iifEsRUIUkTWpQ29VffpZ5p8sF5xeKPmLVcBJW/73hT++AIHttaOJmg96mgzJ55mcSIN
         s79w==
X-Forwarded-Encrypted: i=1; AL+hErHUCoBFF2cfVVEwWhJOi44ypdjwb3V0eUk/p0Q1dteMWZyKNyweZ3aVFU2lUrOqLTVpK4IbzHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+laOsw3POZVUzVy0HGp5PTsDahftolWaGr+JyxCcNoGzz7U7gf
	Hy8ZDEVwWJgCjLVIRSWoeQ1l0IEcjsmP/0xCPK+ZMYPLRzvT8MlQOKZd
X-Gm-Gg: AZFdTZfz7skwzhEJxWsIKRY9XgfZXEs3qvAV2FkGhQeo/ODpg5SAWKenm1TwDnr4oTl
	RoAFpUMuli2z5A6jtC1fMDys4TPxqW8xIixd4AiJFay8fyghh9A7Xx2rN8jhomwcL70RjDpyR0O
	he4r5Uah04FJp5tHsaVDitj74xNCGvTFXh70JNWp7jMwiasdHv5nvaSafNcSnSxJI2R2eAFHRUA
	uksv74m+uUj9v1Q2dPqr0Fqhpui5LYS/UBpEASsEXXyhTzX3BPeBanN0yUZPa9OIT/Su4APPHq5
	LCOcsKyuYvrxwggQ87EzNWWHhhC6MTXpThm9QE/t3PrHps1/O+ZJ6cyqsH+cuSaSd0hY2nw5jRV
	FKZwCuhT7avsuLGnxSjfWo8AnvWVMW+mG0ElCICPvyPyZCUlNo5iFMWzN5DUW05+mZ1clBdFg+z
	BtazjdNcgKwRtrgBFlgvcfvkKOd6q3My+0m2btwmo1bRWyvLM5GIX99NHDQ2jzCDP3DPvjVOsdc
	lc8i4NDh+Ezja962ubOkuep3bE7wrL1PZRpAJj/PFTP8fBo3xZfAZFyUOkhxpRZBHShLkE6BeAV
	6XMkuwEWDjdCaol45b8d872fP0hzR6LY/6PuPci0QBJ3Zh1ApA==
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr1749552a91.21.1796320360784;
        Thu, 03 Dec 2026 09:52:40 -0800 (PST)
Received: from localhost.localdomain ([115.73.20.187])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm5597590a91.3.2026.12.03.09.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:52:40 -0800 (PST)
From: Nhat Tran <nhat.tranminhk2@gmail.com>
To: afd@ti.com
Cc: nm@ti.com,
	ssantosh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: wkup_m3_ipc: Use the device's own state in remove()
Date: Fri,  4 Dec 2026 00:52:32 +0700
Message-Id: <20261203175232.57338-1-nhat.tranminhk2@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cb290ad3-b88b-4917-9561-57948f3ee1da@ti.com>
References: <cb290ad3-b88b-4917-9561-57948f3ee1da@ti.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Dear Andrew,

> Good find, but this fix is incomplete. You'll end up with the same NULL
> dereference in `wkup_m3_ipc_resume()` should we go into suspend before
> firmware is loaded, same for debugfs access before firmware.

Thanks, you're right. I tested it on v1 and resume crashes too when
the firmware is missing.

> The core issue is that `m3_ipc_state` being set is used both to signal
> the core is available, and access the device structure in functions that
> can't get it through other means. It would be betterto split these two
> which also solves the issue here.

I sent v2 with this approach:
https://lore.kernel.org/r/20261203174139.55646-1-nhat.tranminhk2@gmail.com

I changed a few small things from your diff:

>>  struct wkup_m3_ipc *wkup_m3_ipc_get(void)
>>  {
>> -       if (m3_ipc_state)
>> +       if (m3_ipc_state->available)
>>                 get_device(m3_ipc_state->dev);

m3_ipc_state can still be NULL here, e.g. if pm33xx probes before
wkup_m3_ipc. So I kept the NULL check:

	if (m3_ipc_state && m3_ipc_state->available)

>>  void wkup_m3_ipc_put(struct wkup_m3_ipc *m3_ipc)
>>  {
>> -       if (m3_ipc_state)
>> +       if (m3_ipc_state->available)
>>                 put_device(m3_ipc_state->dev);
>>  }

I left put() as it was. It should drop the reference even if the M3 is
no longer available. Also m3_ipc_state is NULL again after remove(), so
this would crash if pm33xx is removed after wkup_m3_ipc.

>> @@ -601,7 +601,7 @@ static int wkup_m3_rproc_boot_thread(void *arg)
>>         if (ret)
>>                 dev_err(dev, "rproc_boot failed\n");
>>         else
>> -               m3_ipc_state = m3_ipc;
>> +               m3_ipc_state->available = true;

The thread starts before probe sets m3_ipc_state, so I used
m3_ipc->available here instead.

Best Regards,
Nhat Tran
