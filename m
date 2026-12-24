Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083049;
	b=xiDwp5jTwUY/mOjcsj9DVq9CE/8soJQ3aGPhbbWMUh6kFrdNn3VTsEgYy3qD0//nzuJG
	 l+bo3IyvfUcwP6XYQQUUhSAaqw6RMPOg2CE/HagbJHS4sl6nY9d6+XrI68t6yqnrdwpqV
	 9o9cvYVZeRdxFtMJWcWIpPNaO9E3qhnfCuBI8qjDz8cQWU8o5hxK4CkRS+vQKGBYc8u65
	 AvOIwniRC+/nzapCFlTwrHAXE6F9JJaC6mKcWkaTmc3lWKd42E/es8QJrdwiRzq/f6pbq
	 SztIeDu13lm88o1gJOqCnzxOhBZwSA7Gc9WNaBzYzr63s/i8L9HSodJ/3Vhzc/CL7OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
	b=qqxCh9Qxa9y71KXIrTSH0Ux0qG24GE1pnMw9PCkHvrCRy3pOWZIv7Hue9tw1uu35ssIv
	 891cyMOnS8FwTqvlHN4N9erzb1WbpOwLDwYEk6FI38qRIYvKtzVHwGcxQztccvGA8Unl9
	 zLxdo61CQadE68c+LeMsanzBFQwDhNVIu2hVKRqWWHKMpOVmschiBoGT1GhAlgoDNpUpA
	 JrTB+I2V+9rmFq7sJScm//7a6xYXHkN6i8+J0V9bOnb+v0AfBr+UTvalbGEPM4J+btJqf
	 ZjqR+IbBYWLXxj/XTtrhS4gBKEeUY+6FIJugpq5Tp7v4nuANF0uTd40K6O+WsONKA8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OsufeMDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EEC606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=OsufeMDK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1726763c88.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083047; cv=none;
        d=google.com; s=arc-20260327;
        b=SPiZA78tBN22FTSOvjTT1woOcS/CynvQePqHvyZFCXAk7xT2Peabh/jeMOOos4/SZT
         oI4JYNeCPOvNJvYFaU8MjwFpOBkkQWeK83qJfdyD6vdP5yAnd+XbHTUvyQfzQ0xE3lxi
         CRyWncJJWMDxqwYzGY4i5/MD3aJdwJEB9RH0xmaMfpZTaEcVGtUDPTs3te0o4FyoaNxL
         dN7Yn9AC31yZ59OhpAcqGVb7uuoY2YqksxlRVSOp0ErqQqmPh20CM9yBNGnStijs+dfZ
         VPKOB0jjAYcbBFwYV7rqFfixMKrQQIn5gKFM4XIhlCN0JXBZeIZK9UCVPkOkq7pby20U
         VozA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        fh=Ssghxx63dZVaE21KZ7T9BqUb7nCwtc/7q6YKYK2epZI=;
        b=DW3aBnHZmAAQakNyElIOOfBc9/msmFT938CPsFMsaMUI2ftpoA0Rv07sBy3UG4mD66
         6NkKjf/4k9Q8ZZ9y79NL0CEglUMgdIf7IVtsHAYK2zKODCQOGZZvnOnwcuLiG0W2qSqN
         DVruShb3Iuz0dXtQGrqBBnOiRDGoZA+GgDR73RKavN7NMjSAWQHNSGeqdBLKvJ7SdXCZ
         7n5AQoMuntpmKSAOtd+KoDzDJEsCUSnGxs1pccsUU8DRBjaNp+HN6OGtCBhjnOCOjX9p
         aXKmVZJEo5wTcU/X2IczTKB1XNsI6zYCwn3HggO1aXI+FALPej995YfoYWXwGQReZvQS
         vObw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798083047; x=1798687847; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        b=OsufeMDKJIC7dyPs2mrTQEn12FBAmLaQDbEhtPGc1CwjrECufoxjKH+4c+W/JHWz0U
         6s/fxuGVZ/isN83W3qFIrLy02bpOtGz3mS4SEoGMTSbqC4V7fBL1cQV+5KuugpmUi21s
         l6s8TTtQL+dLorR4RrNyMTRiG+pLyMF46zSIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083047; x=1798687847;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
        b=H9R5gOjgoysm+h1P64J33D+1PwdgwJnlahiO9JIrBdf/Wrpl8uFCSAV7NB/kEZBauA
         AzFpQzKfCD5cFut0jyIGvCIxTLYiRYs6MIsp5D46t2BCLek4ecd3X+KQmu6dusy2jEs8
         tqYRaLea8SV73Amf66/Gjboe2LyOOTNpXW+7RxCjy2IiJ0s860Yj8XZG3ODzWEdp73se
         k2E+QWsUeRw59cR5t2KukNq29jCpsqSjIyizsHc/SFVFRAvYlW+wwv5ug4RdgrnPuL4N
         0REs9RuMi1ycA7g5eI6mE+YgAmjDNAP33FpQojoqIBAIy/Yn44MMKd4Bb4OqCpwzx6cw
         0vsQ==
X-Forwarded-Encrypted: i=1; AL+hErFE52LclDj0c3ro+o75MZC/AbDboQG4mVeRLAE3jwO1qSnfi4sfUqwm2D20H65gJucYjWrEGwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyZjvQ1Qrf4A0EdahFBKTmyXlVw1XYEKPCoX+wOgtvF65wcNyF
	pV5t0A+6JR3SYmdSaun8BhnYba1J7QE+FbGA+GM1gGC9eMmRH7VF4dgGaOpSPNddfBrOLQ5kA4P
	zjDIQ2SIiQ791gIqNMVCSHaED8Ti5DppRc1kj2O6Tzg==
X-Gm-Gg: AZFdTZeu4NcX2BMw1R928K0+YcJv/Mk8vDdBi9ueUEUp75qCTcdHOgZqKkg5ZUWWlyd
	sS7DR8a+gZagWJl/tlPJtdKDofbjg25jOqpic5w7Wd/CTmkMffaNZmhZsLbQfiwCEGzZi7HWfWY
	huweMTvfbqOLHMQ6vDI3WvMFOhli/rR7K8NCD3AoYMUQLThnnmtw2K1xinRn7ahZukmVMUJf2Ue
	zJrDTzYinIItPveBPkbpH5UNyS8uVDtpOFQDzWLxHF2LvdXwSrd+hZAfVmpJqjb4iAm5xqpyF8J
	uTsUNFdJSJLm+274obNRW/iXQY+0Mf18JLUSPHdP+Pip6JT1I3+RhjKwwbhwBr+N1C6zDqW6e/S
	gLxnJkcmqQopmISHfIizTCKW6CWhLVYNMefHbo38mMQPm1F1hm4GkSwwA12aqmbYu469hSU8QLN
	6xqJ9v55Edk6YMJ8ev
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr6520170c88.31.1798083047310; Wed, 23 Dec 2026
 19:30:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com> <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 12:30:35 +0900
X-Gm-Features: Aa3M54pBgEO485XkjA4z_MutQntoz9e29DPvmaKoWLvsUb2tsz8rnfNhg6TV9aE
Message-ID: <CAFr9PXnxzeXJLY1BeN6YNJSiueYm0_gbJ_CbwJ8cyGWj0maaJg@mail.gmail.com>
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Dave Airlie <airlied@redhat.com>, 
	Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
> so that writeback is enabled, where debugfs radeon_ring_gfx showed
> "rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

I tested this on my Amiga 4000 with HD2400 (rv610). The bug doesn't
cause any issues right now running some test programs like an
accelerated GLQuake build but that's probably because the CPU isn't
fast enough to push the GPU hard enough. I confirmed rptr is wrong in
debugfs though.

There seems to be an issue with new sparse warnings but as far as "the
patch seems to work and doesn't regress another BE machine":

Tested-by: Daniel Palmer <daniel@thingy.jp> # rv610 on m68k
