Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365225;
	b=G80OPC+8VbUVc25/pE2/wqzScphjlm+3J4hOyH12sDbPObg+OxgnuC9WlrcVao0HtooY
	 /JDXAqx/plQuYwH8/XrQ7S6mJgwiLeBZg0eQlYUwC8OG+PzBIbyNT48kYQZGu/V8mYwhr
	 XEm0S9neb8Z17ByYxMjL4miN9MfKja5wMsXhX9NFi0a8k9eHoOgbysCNd1iTFsSsck4fW
	 7KwY1KtHJZRSIEUnKhO1PBWHyK0QUmWWOfhJIimUdpVwBIXtzv/rht325SN4gvpV1NsgT
	 u7SDozfLLX9BVWvRPpWoU/nTqpoNzZa/xq76WSAvuDs5P07byzwAzlvlcMvanBwf1pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3yyrWB10Gtk+nSrBDq+lhPo5FNse6MenMqEFDqE7WCc=;
	b=N8+hoV+Yz9lh5J7sMTb33MWu15ej/olEZXthv3svw8CF5LVLat7etu2zkGTdNUxnGOpm
	 CH2ofR8tjKgNHLEnd1FoGNu0VXXRXrvJzk0mfSeltUZQrObKIunUDETrwf2I274PnXIyX
	 L83eUuA6vdXLp6UrZPxAsw/ahfZ3x7FI9d+CcMKYk9/AYPRNwvPWUxWEa8nfxJiTNIA03
	 MDp/014ym62DjKpd20vuX8iaK6dES19uF3QcQ62qHzeLtb3Pjp/6rz2jqnrsflX2Z/W6O
	 s78/viVQ00fQZVoGUI3B7JV9b/1D7rO14UR5MNuQgWWR9MaRwTDlgyCpByFRgGiJXBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiNws8q0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A9E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiNws8q0
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b025eca586so1007441fa.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:07:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797365224; cv=none;
        d=google.com; s=arc-20260327;
        b=heGwThEALHp2qbpWtmsPCzFu/m+TxpVuXF+umHBBd25p8dzRn0iWV+hvZvZd50RZTK
         de4vp+e8ggJAQpz7gx+WHwgQ6YNsA7r7sTRzBdu5oeIjciBg4Fet/Iu1ZKld4erAD6lf
         6BK0RrccLo9W2LcbAGeT/ItD0U/3GOn3MZ2z7uniSFDGd0YIBL/uxIpcIsvwLyB3egxK
         xZ+ZglHeaXKkD8R1AqO0NDmgG+6Qfsz2twWltYXy/Y1TbIQdQky4Ndu4Degz/LD45rV/
         AOAwjchYkjc//MYTeqpA+1s7AQQStICCrCcoZ8JlWlRbFblUU2plzMJhaqVMCLaILhel
         SKDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3yyrWB10Gtk+nSrBDq+lhPo5FNse6MenMqEFDqE7WCc=;
        fh=rXJfKObvAzZ24KzmLHBNTKanWkeKPzN5YPP0q7JOisM=;
        b=lAGFRp0/L+VhFFbBVLZBjh6xLSuov+CFef5zabJf2f+eDPUUfUR4E+I24e+h4G6sLi
         l9X3EqZwBOM9IeebsK9WN/+48uinmqkFwTh2gd2ZG93S058EAfqaPxtci3lKO1hWhhxZ
         /oKj5+CLC5piPgZFthCCAyoq5HKjTmNRyvLM3kYeWG6CiT5esV/GkFz08d0NK+UWUkxM
         eypU+p5JZzv+mzFJsmTK+sjwGA5X3D0X4VnbXOc7nfTGCi4DdHhgYHAS2Jkek7z+2X4k
         blZIjiLMaQhPWGvjlCJsSqPhUcEpc8Vue87Ok2+NAmoCB0exVGurzObp1ALfyIXfoQmT
         hxdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365224; x=1797970024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3yyrWB10Gtk+nSrBDq+lhPo5FNse6MenMqEFDqE7WCc=;
        b=QiNws8q0lK3KnMQehpl2rw3JcyE2xIk2DPvviS05T+kLQn+t6fnLGBpzenDMyxN4k/
         OTdD8Afx8qYGki2G6eLyR7g4nO7YUBzIeIcXQynAlNIdpd9qnYHvTx0ojQzHhEV20pIf
         cFVjH22z306rXeBnzhOoW2n4I8lBPXIZnQJRrS2oXKonaNaBca7N12f0+d2fWJeWczEx
         nvDYnpxLsHqH5zYJUbylz5FnbwbNL84VJO4ekskHr2iG4TjlAwetmz3Xn4FZaM696TYa
         6k705ZONqYs1P6wwJldVpZd14qlo2ykY2G5a7zmfMW7T8eGwhHw7PsIazhoNrvIFzUMd
         0nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365224; x=1797970024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yyrWB10Gtk+nSrBDq+lhPo5FNse6MenMqEFDqE7WCc=;
        b=Evc7Uavg3FcaqHg+KmoCpBcRMzUq/elkOYz8aenedQc2HQnN/e81HTmpUKsciGl7N1
         +baIjrR6x0OPYc5zNXYP+iMUUg/Q3AYAyyiK0PlVAMOxdemZcJaCy1RhzvF6GoeFWjdd
         xwZ3lqb34xKpZ9s7eh83IkaKrlT6gwXbgLHj4g/0UaxHRAjXB7gq+Cznqp4HhxKU7I+q
         lKva7j+5/rz6HHCP64U7zbOk7h1+GPmVr166V5KND8fHl2ECB0rhO9tv4+//j43D3hur
         FcKtnsH6oGlsufmiVZtiDImuQn3R8/jmyKq8k/kUgzM9N8L9LZ9GmSceUuH3LXnJvSu9
         WQuQ==
X-Gm-Message-State: AB4q+uHwr+15v8XBz/TD5+5mQ0nTJkRyAJx1t9dCbl0xXALQ5MlX50k4
	LBQIAKH/4epUbBUZ77NeyEkmnCMNFC8JWa26itrRehp1+3kwejf4mJSqtzI6MKZiNOozUhGeHU6
	O8LTegoyhR6PomGKoDhIxGUwiNlmjtUvnjQ==
X-Gm-Gg: AZFdTZfWv2zz+JWfCEDDTTjVwHULtTrIW/42vLZA1dyLob++KcgL0CfqTOml3tt/7jB
	/G5YA+iThKXXAcS1UuP7RgwAZfbKK4Rwi+H1lDo8N2BiDSqT59BJvNfIi8dtYqbrWHqWjepsio4
	UI8OiqJsKRnsorm0BhLpTXeJCUN1uJqnOl8U8f2+Pdq9A1rhn1gWcFoMj1xhO6cAoDd7E3Ow+hH
	ba4xqmBY/RnRCSQwT/FPnVRSkwNLgEj307ZK0wDgV8dWGGp45g07dDkuN9GtFBfPzq1t64tG2CK
	YbN1mp6sVGfetZO1n7p8zB2HsxCMpx5KVofi4dyS1s8GMXGtE490oALnySOqtxo79YdcL3kYTj4
	ghxe3XCdpnOMfV3PQt8OPGbnnWWTbuNlEDoHNpuutS5c8VKKkI6qXldFan/3cOZ6S60TiFJkobf
	PP7xZFdjgiawMMjzEtcY/LIHskOz3+LPE97T/isyrmyXwn/GVp+kHFLDxBNj6e1Oe0COKrSwXSF
	ySfbrIZAUy1Th+YZAuYwLJBSUlHi91PIVoqBDChg8sqG0Yu54Ud5iHW8iFNxvenDpsh/Ao3k+sN
	qji2hRo6sGfwcjPb+Q==
X-Received: by 2002:a05:6512:32ce:b0:5c3:8f67:419d with SMTP id
 2adb3069b0e04-5c54c011d8fmr104634e87.3.1797365223463; Tue, 15 Dec 2026
 12:07:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121501-aluminum-dividend-e410@gregkh> <20261215170343.773120-1-sashal@kernel.org>
In-Reply-To: <20261215170343.773120-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 21:06:51 +0100
X-Gm-Features: Aa3M54qCyWzibfLFUVkqVP0A1cCJmuD65La2pNB3cEKND5fSZ0dVIorcZieuwqU
Message-ID: <CANiq72mG6yQCO3VA1oXBUxbsGg_usgAcgYK4dJQSvLVpzOJVOw@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] rust: bindgen: Preserve sched_statistics alignment
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Peder Bergan <peder.bergan@gmail.com>, 
	Jules Mercier <jules@les-mercier.fr>, Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:03=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> [ Upstream commit db75368a8696a63ba83b56ad8420f1e2fe3b32a3 ]
>
> With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
> still cache-line aligned. Bindgen omits the alignment of the empty
> type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
> fields, so fields following stats can be misplaced in the generated
> task_struct. On the reported arm64 build, Rust Binder reads the wrong
> pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.
>
> Make sched_statistics opaque so bindgen uses the C size and alignment.
> Rust has no callers that access the fields of this type.
>
> Reported-by: Jules Mercier <jules@les-mercier.fr>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1269
> Link: https://github.com/rust-lang/rust-bindgen/issues/3549
> Tested-by: Jules Mercier <jules@les-mercier.fr>
> Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> Link: https://patch.msgid.link/20261123-fix-schedstats-bindgen-layout-v3-=
1-ef7e83c32b42@gmail.com
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
> [ sashal: Adjusted context because the CFI enum settings following the sp=
inlock directive were absent. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Miguel Ojeda <ojeda@kernel.org>

As discussed, thanks for the backports!

Cheers,
Miguel
