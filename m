Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579513;
	b=uVqC2kE7NAZ/8Ir6XgzBgUjrJ7z3WdE4CzFTL4bBeLYgtl659/kZhbQdTTOIz4/9TXqx
	 Of+K1E0rtY+IgPJe0SB64QoEAXtxcFPZsbXDUfG5egju921bjeT39SUzj9/pDe7ZTxr0+
	 upCOSZApOAdi3Y1hRXihZjOEmiXn5P5y1Qc4HPVbtz5pPYTYNqpwexANAeRKeePvAZT1c
	 aWqyl+ctu7OyzOrHEZdibDP1RSiDcv+FMUbS0qcKg5nwRu0OdRPTmc9prEjguhIguPGLx
	 AdBLTBXJFDDnsW66c2USFHka0KFRLWqxfVV8Xku3mvchspL7Le4RKNI2YVMQb7R2uqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
	b=0a+6cJp8OvSWDXuAGE1FlYFANEmCyezkgNBGYv70OSnowh2QCcn/OoObWIF2WUsDShad
	 6+6lqYWk2ZTCuxw91YSL8fxqM0F/Y8J/o7NqxQ8fCfTmctNYdL3skIpdVyizELYaJ7L9J
	 BkRQF7YIvMT+PVVGq3V8Gk/eDSjS1zCuudedQaV7/8CnUwDE1HmiOxlh6CABn90FRrYuw
	 nfp8LMfGoSe+uyRoQ90l+gRVBwcYSqDq9r6TeebWdCoCMd37+jaGrTTu9fwW6DV/fZawg
	 G8/JYSe9GgxENLcyhQrRCcD4fU6cRrGTop+WNBOby0w8HgT03OTuw3qLWsGKWGU4EmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ECF606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3ECF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQqvraPl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so41124875e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798579511; x=1799184311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=DQqvraPlA3LSBM7Y0oPNuuh8hkZfd5pAO98LgMenDzmGm/gE7KfzikVr8zhQ4X0RcB
         Uh8Iq6iiKeuNKm998ti6nt7L2F0SdeVjZlZm33+4rUsX1mCN0j4J5ISh9IvqZkpVT8n6
         N17cykGCeWssWUtJGyuUl0YsEFlbW7C2lH6xpyRKEXKfZ+/M2X+d32Rf9Czjutx3rV/E
         xYrrlMbgcO4JXcmAFkGVvwXLAbh3suiIUp+WdiS4wiFODiwsB2SPJfaY4uzMqLa/lahI
         99fF8VjO8WZfrLERoBrIUOUetZYNaqHbKdCE70oS1TJKfDtBP9vkbbie010OxQJGoCpe
         vfBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579511; x=1799184311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=xsdWkjIxCNIjE834oiWDpLIzwgV3qpJs6v24nxoYzCifgYdlJVisBGbZyqGCNUMg6u
         ykEixIE5DG+WBf8O6dISzwLJ+19w26f+BSziNxWOm7AT2e5bUcjbSSWUebYwLzwyVcaV
         zVFfrj2Yx8K2Mt+BgJA5Tz+avTaJkChaJhlf591Uo9NecqU+UN5vxfmAevp3E4oo5G29
         nRXhZ9dJNC4dEWbrM4hIqTTZk571O0XKwb+3KCMm/A1/WF5PsEmh7O78wgI4YNPdjjuo
         BEkOJRtL46wQXKVPCKuUca928QmssWbKwgPrQqS+LGxusOv5rXucYbxkZ77a/2KW58E2
         jRbw==
X-Forwarded-Encrypted: i=1; AL+hErEJIycCJemj41wuEkPlrcKH6oatir7BszPIfBukPqEqdgG2mx6YzNQnGUqqpA4f2llhQkdxZ0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkPue0lQJry1YVM+U84yNb1gYaJDMzNZk6UXmk3PMXzxE/BwQQ
	XlqVBXLyB8PquqHDhzQjjeCkkgWHinAhpBYgXPB+rr1ascxRIc7p4W6b
X-Gm-Gg: AZFdTZfeQy/2mbFIU4h9CP2n6rky3zJaQqo96LYaTuWXQFMnI5fOtGKInsdVFIPuAyi
	PhyOqv20+2nkIX8XmL6s0nxtdCVgGWfqMvEMzwu5JkcvFpf8W5J8TFsoUoxj/6dYjztPnNxnTyH
	tIyBj2w2xa9T6h3gNX2guAkNr2ieGAMFMxsym5L6GOJR9INC1CN8WqJeWBPlnZkm7MZ/hXmif/Z
	7QvG++W/BLkx/Hm/dG1w2oxC5D+jDCUg4GZ8SkHVg79QmwBaV9vLWJapiHzpaNd0l+5wtfCOwmi
	gYwr1kPZhAZxjjfgVRiCBqQLRlciTxGKL1ChFr9f+HJO7iLI+kavmGVabixkDKNTfvcPTMwEWKN
	xxO6n72Idj9Frr8ev3iaHrG7uWel77WFce8qFxb0QqGb5WirFs/MlqZ0z6xJ9O+WHd2I5Y0ZX3h
	hiaG5vir43LzfI8KZ+iW6eYbBnh6F/8QKVDr+TFFYN/Emz0UzoR+9z18PsNiQYm6jcE1qqy0z1f
	ZrcOfLrIBgH1u3sy1OJqmUdTgbj5BJJaI5CJzb9qYsAeaHV8iMbtI4fpCuKNWTGdGWoiVZxMLH/
	L4xhi/OoSkEjamPOX6lllNzThEQAwzHbnRQWk/DAAXJOk/WshImxqfzlDqxGLNd4v/cVKePq7mY
	UCoZ5OfqxELaRsWk72RQ=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr411899145e9.13.1798579511264;
        Tue, 29 Dec 2026 13:25:11 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm810063555e9.5.2026.12.29.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:25:10 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Tue, 29 Dec 2026 23:25:01 +0200
Message-ID: <20261229212501.383-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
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

Hi,

Thanks for the report and for testing the changes one by one. That
commit is mine. I have no Q6ASM hardware, so it was only compile-tested,
and I can't reproduce this here.

> - New hardware pointer calculation only: playback stalls.

I may have an explanation for this case. Before the commit, the position
stopped one frame short of the queued data, so the buffer never looked
empty after an underrun. Now it does, and userspace can recover by
preparing the stream again. Without the queue_ptr reset, queue_ptr stays
ahead of the new appl_ptr. Both are unsigned, so this in q6asm_dai_ack()

	avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;

underflows, and the quotient becomes a large positive int on 32-bit. The
driver then keeps queuing writes until the SMD channel is full and
qcom_smd returns -EAGAIN (-11 in your log). The ALSA core then restores
the old appl_ptr, but queue_ptr is not rolled back, so the following
writes can fail the same way.

That does not explain what starts the stall on unmodified 7.3.11, where
prepare resets queue_ptr. Could you please send, from that kernel:

- Whether it prints the -11 error too, or only goes silent.
- The full dmesg from the start of playback.
- hw_params, sw_params and status from /proc/asound/card*/pcm*p/sub*/,
  with status read a few times after the sound stops.
- If CONFIG_SND_PCM_XRUN_DEBUG is enabled, a trace of the snd_pcm events
  (/sys/kernel/tracing/events/snd_pcm) from the start of playback until
  it stalls.
- Whether plain aplay on the hw device, without a sound server, stalls
  too.

If the -11 error is there, it would also help to print appl_ptr,
queue_ptr, avail_periods and i next to the "Error queuing playback
buffer" message in q6asm_dai_ack().

A link to your kernel source would be useful as well.

Thanks,
Vladyslav
