Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821227;
	b=cY9Uo+rpX5w4XIPqUOHDWhGS4cT8CYNkWMajr3Hori7UDCspu3oFs34EaauJBc9s2EVJ
	 ddyUomaTAp4h83YZpYPTpjN9f5n4qVfv9gkns2Iz9EmLp0F35gzw+vMyjrEg62trSGiSn
	 bRU9lPiBA/WrVn8W0os4ovpu3XWv75j9EG2DS8JQtn299fGOcCSWCHExvqhhT1TLmtqXi
	 9IxKbhgw5PerNZukZMpjAISQhV+eeALnwZfL67VbfEQ4ZIGWJcH+XbdbTZjPzdCyDa4Qq
	 huCwOHdzsAGQqW27YDuabF19j6WezD0V1OJ8/gJ48mrppzAyW2ZQBKxVpKH9V8zOL/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
	b=s1OeNPP7XK0INSyN76IPk7lHlDCtoNcCn5V0jlKFKnY7TfXi4ENdo7DMIeUHXm2CZ76H
	 wWYvNo83hw3UwsI26JHRMPQmlw4YhGuPT1Zpmp+HHKo6oSvviYMTuZLrSdpbgj6K7baW5
	 00YEt5BMACWw3LraYVR0pwUhjwUU6/wBj1UIZvk6OZ0tIb4Lf+lGKwNm4HG2gDnZ7XmTO
	 JmHj5hKLNUU3FB8WkBU1kPynZsv6UdkSsTk7iy1bAyDRAeoZrgPkTNnYvmdmoPDgSfWPF
	 aoHYod0TLyp8ZylOB9BrABwjY87W9IYHJ3D2ToZFU9TLer7IqRGY7pUr6RuKJoV09Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E668606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E668606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2f5f1e26so8534091cf.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821225; cv=none;
        d=google.com; s=arc-20260327;
        b=W/tGHRdLqLLJGgAGFoqDFSbC+NIm4Uw7Vc+O/45PzY03uJYbjdDsS6ejZE86I/wRm5
         pP2g7IvLkV8VI86QNF4wFsBU+eYScQvwwlkgMVzpm2zWl+sG7LJICVb7pJKqWBqUpxq5
         eMjEL76UGmJGxs21B7rCGJ7AOLh7wgDIbMayzv7R5VO+16aLhBTIJlOdxilwbTZOmtoG
         yZnYsj7hJsop8uOiia/NPMfIaQJTwCaFKEGX0xwdEwiTKF4MFpyxUHJB3HD7pUL6UXkk
         tm767iz62mXt4gbbePHXUN6pczpG2WUzDJw8rTSq8mjKPcbBq4o1Q9ihsN/gPpzDxdyh
         MEMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        fh=u0zapSfF/7QT0teMADC7vljbGooP9IoFHw+zaTMW3RM=;
        b=SlbivqbOgZbUZEsnTXt+/VG2aaDgwRK+2lkiwHqrNAYXvvzS1krnWO8Ba/2tnkWfDH
         o/VLKFSIcxBMAEI9QlLKZthOn4tsJ0P9Q5hNHvH1bipiblilO2SQnMSYSlxlb4P2DlQa
         biKDJL768M3Gapmthqk7DNjdhdN+QrgASJ+bA6UnJ6zuJqdYkSNM7P0yJZqCyeNkI878
         e+1kvyJy2PM3zcimxH3mn5dSeGTqmGrmAqzREGJAzXrNposTzUIuNqbwamTL8HLE26aA
         ZAmwS1PzxxV9Q9aikREQPvTCBZ556Bk4v6gcgb9OyHyW3ql0N+CDolzJkEv/3P8dXxm9
         V0PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796821225; x=1797426025; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=hryopZIjnOYIo9a4UvNbUI9DORzHeciymOA2o+ZyFrIRaJXp0BK4xGhnTXVoULhB0x
         BuDmmEXm42ZPWoSVcyZa+RnWU9kZqaLwyAdguFVTcjLnhv3/MgIvkjnMMiPN75LJSNXu
         4PqnTVBNhn6/I2XQOVYQUaM6p8SErYW8Z54NQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821225; x=1797426025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=DuN6GGkX6/cvBSx/GWabYemdNwEhZBdC/VrwmFRDNhG6ey1x7lTREGGDA00K4f9lg9
         OXYPIWrVZuse7OCxErlX/gRnmA4SP3Bd3VenU7PLUiSusxkXvdq5fL2HIupB5ozShbxh
         hRSBudPdzW3r3USquGni1ldKSxJjtKBdRmNqyFCCkxhzgr8E1/ury6a9jrMcUEejgdxQ
         xaNoN5TQ1XW7q6HcYaz23bBcoM+2+efXb56aBi7vRu8jetu7jJ4UNeztoHizByFBSRnw
         5SVHTSH9DHidQ4EtOhGiD5HaxdcTWJOVg9LR0yGSClUPfhi3R0Nfgb0H3e8g7gKmCdYR
         Z7+A==
X-Forwarded-Encrypted: i=1; AL+hErG3hwaeQsuM/7XXht6FhGOzDAQ/OS9fYpOvvVQX23JlRcfpHNYBohNmIEsz285t2ZFPfymJLl0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BKI0enwQV8KjtK8LMEHV8eTP+Vftc/IUApEQGn4uJPZWZPvcI
	mpobWOswxWMb7yoHizWQeJVhV8DGYlWhIZqSrtSbaeuQ3PhpdkDCamgL+HpWRtXFjEDI5g7hFnp
	1VdJBIMgyOKMsh9sgKcQq7+xW+bBoLMGumLggPwVhzw==
X-Gm-Gg: AZFdTZfc9zqf03ZtGqRyalWJG0S7h/SjsZtBs0O1rImP/LLQTxChYAPd/7vTkJcmOFb
	oGvTFlmEipw5Mbn9QX9/kzsBSOleJaV/Ey+InU7BferN3ywlaT4Vm9mszRJHpPPoT8eJn9kWDvl
	sdaoGlZrKYu0lIYmByiTohLj7sxCcl3gEEPRLUUxK2FFPf4yQvBjQRd2zXPXOe2Gz0GLC5Aj7m0
	qkoJ+9pE6OtbsOwc4SaJ0+oRT7RLinn9za+zxph6HaNz3An7YxeFyaDAh8Sha1RMEeZm96FW5zQ
	KHyfYHYH6dfr2/AGgNGafFgSDmD1fAkGTTqytHWPPDXbobAVoUym5CRl+FEXgMaZOCHI+Q1TRaC
	q95GarYZPWzn3VM/yO5lU7lc5GjWss6HWKJWB0av16C6FKoLomcvoolWbzs2ZsntlLKeuHtCoiy
	sVul6cyfB07xMXtVnb
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id
 d75a77b69052e-55e7da59fffmr31507781cf.38.1796821225442; Wed, 09 Dec 2026
 05:00:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
In-Reply-To: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 14:00:13 +0100
X-Gm-Features: Aa3M54rI0Z05spZtEyShBU6fxTZeH3d3-wD_e3z_ooyJJGZ0ucTO0V7Rw6XHcRA
Message-ID: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a
 write-through extending write
To: david@exe.dev
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 at 05:09, David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
> a write-through pwrite() that extends a file inside the folio
> holding EOF can return success and lose its data. This happens
> when that folio is dirty and writeback of it starts while the
> FUSE_WRITE is in flight.
>
> The mechanism is that fuse_perform_write() unlocks the folio before
> sending the request and only updates i_size after the reply, and
> iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.
>
> Patch 1 keeps a folio that straddles i_size locked over the request
> when the write extends the file within it, and updates i_size before
> the folios are unlocked, like iomap_write_iter() does.

Please see possible deadlock scenario spotted by sashiko:

https://sashiko.dev/#/patchset/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d%40exe.dev

Thanks,
Miklos
