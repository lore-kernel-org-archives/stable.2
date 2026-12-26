Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273546;
	b=xoIdoriGkr+33iR0ko1bPsnLgWRsp5Y5uJfuSId2t63rDGSvwUZd4w4ENrCr+ZaY2xbO
	 fhYRuYc841UPgh7P5ivRTx2TE7LHHnE7SBxxGQjiLa8nBNoyw15P80e6wTqMQNj5MzycA
	 RzoBBDILwkGtcHr4DLw7CwGVW2CevOub/C8Gz2H0HpfUlHve+AypEB6jXW9io6nXuq4XG
	 OJcr42qtQJ9Ik0m9wAuU6V5WL379ujrhlXJ2FMoyBKSr9rrip1DMVcPFvW5DbJ8zqqbN4
	 UpbHQaV6DmkloF+QL51/G4a6ldzGcVIIRTHA+uRl4f6HQekkygo/fbKR5XuLLGyfHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
	b=vONneTF+LYQOYiEJZ6BgvyVnG4fiAQgosr4ITh73N2FwCnhmtSOQxMwTrqYBdnGpW6SX
	 4nMux992CNgNfjuHjvveDhSvqTnX31u31aHs+VYXLg3iDoJZtS61dZSMz2cItoyjGdLxM
	 aUkiomicckNORF/AcMxIv3EMj7q9i9iYA3gr3RkJJVVhZN/QZIckVfzkBAciPm7lIw0Rk
	 GQn5dfrRqSOxvZiBZsESHp3w3uCi8Lgr2mN1q3LrUToMYvINJqeu8vKjTB/HhE84LZDZG
	 dWXzsBIjH2oAdTbjmoYGyLx/KH4VmKjOFk2aP/fxRNmp0zSOw4OcLACwELP9hA4fn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAEE606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f712c0186cso23667495ad.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=vdo7RB755b+fHo7DPbRpTWsAoW6yVLkEHNYRv3mo0wA5+LI1tBCFJO5AmdIwH3Wqk8
         rv1ZzwPQXIdidoFAtbQX9IdyL6mXu6v9VlFxh0t+PoS+wL4x6X6t8NkI/M7iGV/z99J6
         4g0aRsSxzxcZ3fpSY449+8FBvZVjy0gbisExnJQLYczA6G15ACLIYCAcas5z9/D/P/TA
         17mBTq0naelbr6y6V/a+oDYgP9o9ftztxWjK0kJyDBkC+Y/K6pfC2e31iI1ojT6r+l4f
         D0+UaYbu/0QUe2Dpxgkp2Wg9ld3+6fLaHoy+rjmWaFI/Y/cTK+xwmQXY2vMbQZUp2BKM
         f3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=PbnE9+b2dPzPBmQ/KNz40irzjKs2q/UQE+v6nu/6JZ09CxOsZyU97Uzgph5PlnC7Ph
         84tYYDO8+B3usoDLC7mnOP8FBdtwxCeH90IxbtkFsGw0H8c/Dxo0rzbMNFRrRWi0qxW6
         fs0AdCDSNgm6frTa0lyhgB6k1aaqQEim2NiavG7n3KKPYivzWjhW/sbYm24Hpkm1ku2m
         6pcnYwi/Vg1hEIEQOhqLjX/X0yCTK6/MGXza0dBW6HGVChAT8/ctDGtmhtm/e2S4VJu0
         uRpTuR3goMJiW7nwnzdWw56eubkfZ420LQEWzrrFRGOPr4dkosS0jtESym9eWVLPHuL3
         7C+Q==
X-Forwarded-Encrypted: i=1; AL+hErF0ce/Kf56AOnaYSIcMdgaBs1Jo7PILX4N4lR7+D/6MkRiqFt9cPpfsSYh5yDaI4kWVyPPE0no=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfhNjk4yyhbYW9+qyHVLJ3tsmCzf/UGt+gYUYX6ErU7tr14Sif
	KHrRZ9eyunWVdfygb34U7KrT3BZmlxYhFWn1qKOAr6F4gzBF4qhuRpT1
X-Gm-Gg: AZFdTZf/StbA2c5bXmetY7ZUTezS5Jx0Z8EJcXzU4LEokmJRUJId1v8dyHYkYMK9JF8
	6xBc3P8B+0K5KetdCFSUhyy9Sy0M4Z7mJcagOJSC+Wn/FtuPYHR1NwH8WDgnouEdOSoSqTn/keY
	zOcjTr6EinPg2gADn7SHFeXxDqaF5lGHpZUGS77s1xAAYDT0laCdLnKS2gniYkmsH/QPK6Ydr9N
	3jhK6c7nZveCxjFUzsz9qxfZGBTgIaG1UAwi+XGssAfr+orAW9oSHTJKdQGIuX8F4yd+HEUksg4
	r7S+wtByJ9QaNl+T8WF3xhEzoobfZ6jCjAvGlfIYLpW7hVtUkpeLkY2t5WezPt9ce1mzXUzZ9/Y
	okd25KS9YoEXET/IC03EikhIcGOtqyRe+zxVyZ9l1fDfEygL7MrGd+mQqsEQrumIHnrZxRzdpVt
	hqH+50gKb0Fc3N0KWqFiGXKwrxV7wMJadCwYu7oleRGucTI9bWLmSv9VG0ZjeUpMUUm9uHr4KoM
	ubK97Mho8Cx+YyW23/hY5c0exgG5jCLG5Bf7zI17BlkMIkes8PLO4XQBIy7vzEGB92mKFd0uKdi
	xGO8s4LgX9UjLhYMip3tY0lDxh0BvTnilSNNdoMjUjtckINh1K154Ou+VZZ1Pf1S4BiKlQFUl6k
	85RSCj/TsjAnmwa3E2Cw06qsSTGOXzQlE5EEE81FxIifyOgslEEV0iInPrnFkgePNmeK4mfP5ok
	L68Fa/DaroAqiP4UazP8zqSxC8tC8TnxwcZgzSssqp
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia
