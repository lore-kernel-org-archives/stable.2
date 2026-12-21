Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846840;
	b=LG3m8Aj6ka592uGJCpsI+Fr6hvmFt0+8kK6H9Xx/o33ftMYwQUV4ZWCD2an1B+XUkVsy
	 y3etKLyVUVeOpnMlSD2ysxFZO3dzcAAJh6KUt6ftixVIGcdWJpv0hoUQYrKGWFObBRaCx
	 1OQEq1cIU5HeJY9stfglc7X9VLzvala5/VQky31Gq7jvBbyYWBRmybXA008i4F320Z8p9
	 Xop/ZrLDASA3DE+EJfW9b4OES/EKaqibA/e0/iXSvlFTboreaqSDXIuXvNB/1IJbos6BA
	 zQOGM/PW3CJLm4OvwnXC32U7zSXSrQVR8ThXYe9x6yr0n13+WAhgggWj/xkGGMqT4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
	b=McIiTTNVIXVhKmMNcSuFwwUNL9GJjnwx3Lj+0VOvQKGyUcNcgdakWAYeulSHVfJySDkV
	 OeMlqkbRii44VTUD1nKT/s4EBbOUrJKFMXBDErC/znBOLIBYsgMIecRVH+ss7T704UQbW
	 suK18FDtSdlIlUpmqqxUwAa93Ek1mnL93vYtKhnrgbJO5E+EAPeCQ4VxpU1mhDRJI2VUA
	 nsXLQu3Ucy3g71wVBxMkFTeNWVgXx9Nm69FRn3T2XUw4puzuOFFo0uOv/KebhMERl7uM9
	 yFzDWhICdW1StO5mjjMvSsXIEltC7MRD/A9Ngeb/VfTsxPiw3v2K82qnWJixRKGEtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNUcNyO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C0E606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C0E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNUcNyO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso158267f8f.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846839; x=1798451639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
        b=ilNUcNyOwC29dxYjZ5uTPAFFwzNnpZ7AIAUdBrMduwrhJh8XeRC3QXdTY49Owf3UKr
         gKCBtYtuzZDlKRdEx2Mpg4sd+ztpsqINaDrjYHuPx+csIZVKpiQGKSY4mbV98qipJuBV
         mp8K2zfiSXTcQCy934S1+CjXs0TTFDB0xl5LYrT9DkcGLJdAK0rJsKXZARD30SIJ/79g
         fuSE18qOtL2anDoqrGeuaJWHGKEtMm49Kz1svjTwOTlkMAv/03+QEjfNHKhHZRJPb0Rj
         +njhxwmxCK0zN1/Zt7b33smC3IpFPOd0ZdnVrIUc61vxUqKUIYp+1j1zVdsuTxPa0vTm
         b7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846839; x=1798451639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=38XlB2nsgUx3QKKIl3SFpl0FlKSWRD4VwXfubgssm1g=;
        b=lVwUeJ5ggaA743MbK/n6+kwmzdCUWcxC6IyG2jgg5GpMPnkubbvThdKvdd8Dl8Ob3Z
         PsIqo3YqhKDgeVuqV95R4TKvEb/K3vVoQcjVI+AN59mZkZIzLIGb3JMW2MS1lmDJwenm
         /pgggmLnEk0YX9ABH5l/pjZallcHEkzYrXG44oHvqdlOfSwouInYXs9Tc3cQMEPoGKXX
         sOc4Vf8Ds7SHFKrQ21T6SURNkas1NkDmYsB3PNmELM67Zsv3PRgufFq6c7bJ9vG8SBGd
         0PoovPlW5HkQYx/ciBs4kzUDFcs0vEkqLl/iCjQ6l76gd2tAgAwcGMwfNEyoVqO8z4/1
         6K6Q==
X-Forwarded-Encrypted: i=1; AL+hErEGSwgU9LkqdjErcaIdC7jR9FUTaDoffLEMyh9UpmpfVotbGGKBIW0ZUGaxh4u5L4iuA5+drzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGozwAu+1Esb+pE9Y9bbT/BUO30x7SCBQ7wK6qsgSpH8wH0Rctv
	Mnnr+/HAycK8P6LorzW7WXFkh+tpK1xJjz0OGh3Vdzm4pu2TLsPcsPr2
X-Gm-Gg: AZFdTZfseDLhHj9Y7zmV+/Y156kCdf0IEkIe+7/bKiA7c22h4tk4ryxeqbVJqJsrodq
	PIF4uqrKGKcIYHHdRJ/w8GpvpNwKAVbJCjmndxbSP/jvfhDAtgtj+PG6zpDV5u4wcYBBJpa4i+o
	Jw93O1WjRf56q/chzePtqsTtBdDnjmrwjilac6iIYrYjf/OxOkqvdkkUwNP+vUbRHkxgl4sdeYT
	souq+IIn90Mb7ysVnuvow/inFoC6m8c8XrJEx7gH+ZvM8eWRpFLapmA1F83glWelB01efaCyAVe
	n7znygddQnEE3w4Qtbi1Zgs/2o3+Tt7zZYS6nqDFf0T3kopPskCEt8qeLttoqfIEX+3LGiFxjch
	/CE4mOA4o6s/US+gfyccnMTMVy5TQyQRxYFoWkfc6IJ16ljT8M/QufLumqDG0AtAaA9TKCapqqo
	Pgxezziqt78Wmlbby+gQ/fuDG+bEMOuvfLzFORpKtQ4vCsAg//ToeIkDlC/43i7JdAvUY0dfuA2
	z9nAA5R4G9bcWh/I7np8FmVci/qdJF3fEJeOfimoXcMwGeJeRmvkmjZ1jEooOhng80SXXMkMw0U
	AkFx/GqVqFxag4En5LWlYhiSEJFfOJ9TlpScqFwXno4G9JyaiZTbRFbqjaKajFbWnyjAeEsx
X-Received: by 2002:a5d:584f:0:b0:4ef:eff7:d973 with SMTP id ffacd0b85a97d-4efeff7dbb5mr1850053f8f.51.1797846838774;
        Mon, 21 Dec 2026 01:53:58 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm8211259f8f.37.2026.12.21.01.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:53:58 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 21 Dec 2026 11:53:55 +0200
Message-ID: <20261221095355.59807-1-jeremy.fareau@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092130.278246-1-luka.gejak@linux.dev>
References: <20261221092130.278246-1-luka.gejak@linux.dev>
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

On Mon, 21 Dec 2026 11:21, Luka Gejak <luka.gejak@linux.dev> wrote:
> What happens if the user brings up the first monitor interface without
> the control flag? mac80211 calls configure_filter() with FIF_CONTROL clear,
> but then calls config() with IEEE80211_CONF_MONITOR set. On an 8812AU
> this changes the filter from 0x0400 to 0xffff and the user starts
> receiving control frames even though they haven't requested them.
>
> I think the same applies to your question about two monitor interfaces.
> Once the last monitor requesting control frames goes away, we should
> restore the normal filter.
>
> Maybe we could remember the FIF_CONTROL state from configure_filter()
> in a flag as discussed for v1, and use that when restoring the register
> after power on.

Hi Luka,

Thanks for the review.

You are right: with v2, a monitor interface without the control flag
still receives control frames. I forced 0xffff in monitor mode after
Ping-Ke's comment on v1, but your approach also answers my question
about two monitor interfaces.

For v3, I would remember FIF_CONTROL in a flag in configure_filter(),
and in config() on IEEE80211_CONF_CHANGE_MONITOR write 0xffff only if
monitor mode is enabled and FIF_CONTROL was requested, otherwise
hal.rxfltmap1.

Ping-Ke, is that OK for you?

Best regards,
Jeremy
