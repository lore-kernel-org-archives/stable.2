Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797127688;
	b=Nw7Yhi9Odunt+asH/su+ysUb6Dz6hAuKBAZEYZZTLd2VOm0p488Vnz80qbD6MbDeXtHv
	 av/ZstlMoj2sDyfcPeGN+ZTEXTyQ+HHZ2pPA040zMqgnOMboMpG79GADAWOsT77HWQsfR
	 uIJraU4uIbzi135/rcNKoZjdYsFGx4YFFqh8wvAHlcCEqEZmXgXA8G2v8RgPuYT2LScJB
	 1X58PQ3fDSdYLiYDUvOaCFJPTT9KYNhu9y/ULqvLQKZBzAVVGWyYiZxHD8aCyOxcgbb1h
	 +hfGsYoI45AiEalBd14WjicYQrc7maCyoLy3RvUARiB3qDIskC3n7p5dgv9G82x2Paw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
	b=NEUylxeIrMDzn7r1iJxRpiNtgvsTz2z4C0ySsTmsUt3gLe3m7FI14MpOmB6DHst3VtDr
	 hXj0XsAyth5oLG4//xTal4QDCa2LCbKtiBZFSXgDUPXWxoSIHTg/3nvCYZMA9PFKLnmqk
	 8NLMEUzYgU8Eu56KORc+QtTVy/XgvsqdL+qXTRFXk8bmybHGjl0mGPK0f9haKeCHbw6H4
	 QSZv6OoLl0HZMh6m5YdMQzxNlSJ0YQ+D5U7V1pDP5EctyVI9eMX/MAyT+Rtzt89r6iu9/
	 s56h7vRzy6kZEIs6fLe20nJsL82/9J+6pp7TXgbNNrIimKfoqCzzjmdfKlGDRlaVm/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delmaradv.com;
	spf=pass smtp.mailfrom=delmaradv.com;
	dkim=pass header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=aUFRM4Ux;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35320606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=delmaradv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delmaradv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=aUFRM4Ux
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b00804c30aso18845571fa.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797127685; cv=none;
        d=google.com; s=arc-20260327;
        b=YKww58qf929mPRmMFatkS2g+hQU5axIVJWjX2kAHwCfIcmZp8GpTK3Xx0Uh8Z2qNLY
         6H05HjsChOCn1Wyzj5kBpgqr4TfjPjR12DmUxC3wSNDSeodUpuH0QAnBWhODjvRBbYcJ
         rgIBkGqKNMkjtKJn7iy34aaAOjPqtr9tq6461A/PoZCGN8I34a7FL2iyqch33CKH8V5g
         bLV5Qjd+FwqwJ+LaTZfyImV91WkRykT6mvHT4214VzdSwRTh8xVzM7uIU5LfLMuJa77l
         suvIngHzKMundG+diudzFh+rH20/tvKDfNuURPZec7W45BjEMKgXXkGMHsI+EryhngRl
         8L5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        fh=KTU4LDtsI+VTgmNBEYnSzYbjv71PP98/ELFyYyRKdCQ=;
        b=BlEKDCF2Vnyrhp5zTrz/yFNg475jBaxRwiiBcLmCqU8Kb94gZ0ojpulz3G+0OCZ5Ek
         Y8zUuJYNYpkqhy4nquDKKkOWptaHopf6pXisMbjoYeN1nL3GCQCzNY4Ze7qFTCGRRNQn
         ttsHKjl0gf6MxBSpVCqiC0ZAVnpM8wDxdcAY/5tXEw8zeiY8QlNTeh773dFA3WCHFclr
         7sZfANiySD01tyP5mrFE2tgxFj3rFNamCuSkr1bOkCqQSzEiG23JU1iuYmxnNowKNE1E
         wqRhLLmx7hOhznusW+8bBW47oBS+cpgTU3JFfNxCcA71BFERhjhdPAoSMalFzMRRiHAz
         7c3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=delmaradv.com; s=google; t=1797127685; x=1797732485; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        b=aUFRM4UxoCZsmup3jjSkjNwhSDCxYqubVqH2P4KCKaI0Wqu+EpdfF7SdSVb8mqSI0L
         W9vkVw6lvlRdM1rwfWhOsIqHzpmqXn44psFKqdiWHLjg8FZmGPC5o+QDhKT8YRW3LAA6
         LWePSdgEJibJHqcuTzF6sk2F7ptoqX47Oupgciz+/WZRUEx/cOc12PH7JkqdbA3FITko
         eG/3HeAJG6sdf0KZVhTI1iMgv7TOaB49Afyf95vk90aHNELf4KI1rzB9D6ArRGpQMc/b
         MmmXyVN8nQxBFIodEIrHUOF5TYi6xylnIZS1fvUGA2lsSm4yIYqSto4SaeIeB/AOzfKH
         IN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127685; x=1797732485;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        b=cNxwtMF2Y7i2MWisoln7Wpy8U2A3eauCW6Ju1+tVwJZp4Ru9xzvEtUH0+nI07go0PV
         EVnzDxfZeRr4jf+xLzNL1mHdKk+ZeKVRZlqpCk3nkZC6+bjnqJqxJJ6Cex3X1JkLf6EW
         MzwtSoo/sGdbpCR82Tj2t3IU8kpVgzMnYZ2KQyO8g25coBZ23geK2gIMiGGZdqVb305y
         XX6s8hv2dmE5FY2nh2M96q+N7hTsZQVbYkphv9kYEtxJoOibj71x1SxTwUQOMBJ6GNlh
         QMioCwB+WA+hEFscASYeNB1g0v17CO/RilPwv+S1FkFHaSd6UBOrwmNovXaNTHnwuvR8
         zhAg==
X-Forwarded-Encrypted: i=1; AL+hErGrN6T13U+PwrhWaXnrLLDXMYN+kGDl8viAAxtumXXBpGpx8qSIUcbt8Siahm+pxBa9GcxdMqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt1niqmd+tc9t6k3s9Udr6khXJLFoHhA6TRcmBWTUT2vd/q4F7
	tBAWDoHVc7bnkDiE6aFAxRpaeDLgSV0bjFlmI2/Xg2Djeu3DtB5Yy/QGVnSnPGJzLI/hk36sjtF
	4axoF7HiKem1gfODCEvLHoMHiByS/u2IUG/Tx18mWSZhQgd0fEHEx
X-Gm-Gg: AZFdTZcidSKNwxTQNyrXicvLGeOqyrWTEnFMAgG9CylCkqUjD7GesMFN9Z39jx48tmF
	oW/oK1msY99yzYspP76RT3iA16LMuArXCFDOD/ydlKV2k/2WR+Xn0zPxeF/kkvg5yhBtwKcf+Tb
	hgLVIWPZBth3cxWeuIzQk1xfY8B2jlDtdksGnjqsj1FjFZ9AbotzTS5Sxc/1uSqFs2XZMdhUisZ
	RgRV0jQfjxxAAy6Dep335cmsTXVJSzOzMBXZJPvwOh12lKQozrYOu2cAt+l63urZDQz/gqEDpzh
	J7jonnt1+kQQrzu7GzehaVlyNIzdLlmggrsOUP+dziHb1WPFVMNHynqRWYU3xcl2OnwTU6zFGT5
	8RT9mAgBQJt940PGIFTObaZLO+hbkujYLC3qI2HqhkH9vKrooPpnmVdAkINflZKfzQDNikYaDeZ
	rbv8a6urAZOSSWdLLwwSDqAukS9E/AjZJxENNpDvV6bwoTusUGEhsINdmsGIAZFtJOE1UXqEAjd
	rETu1KwznmcE06APen8LcGHIXjAdUTBOmvdG0GnXYssqNUIRXU0QW9Hco12AeSWmsnkSvsUmwWv
	odgBKG0PNaFuSVX+4+oGpChoqu4q/z7lJnE=
X-Received: by 2002:a05:6512:a88:b0:5c3:a4f1:2528 with SMTP id
 2adb3069b0e04-5c5128df14bmr707045e87.10.1797127685274; Sat, 12 Dec 2026
 18:08:05 -0800 (PST)
Received: from 673534119842 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 03:08:04 +0100
From: Andrew Kellogg <kellogg@delmaradv.com>
In-Reply-To: <20261028070404.1913843-3-vidya.srinivas@intel.com>
References: <20261028070404.1913843-1-vidya.srinivas@intel.com> <20261028070404.1913843-3-vidya.srinivas@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 03:08:04 +0100
X-Gm-Features: Aa3M54r7YSxe-wau7mQk_V062QVgjaaENoXHU_ejelIRQTB6J40yQ-nHBcOXfJM
Message-ID: <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
To: Vidya Srinivas <vidya.srinivas@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Uma Shankar <uma.shankar@intel.com>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Charlton Lin <charlton.lin@intel.com>, 
	Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vidya,

This patch took away display modes that worked on 7.2 for at least two
owners of the Dell XPS 13 DX13260 (Wildcat Lake, board 0865D8), so I
wanted to report it here.

My setup is a 5120x1440 ultrawide on USB-C DP alt mode (2 lanes HBR3,
through a dock, DSC on). On 7.2.15 the driver joins two pipes and the
monitor runs at 144 Hz (about 1306 MHz pixel clock), 10-bit. On 7.3.6
every mode above the single-pipe limit is rejected with CLOCK_HIGH,
including 120 Hz (966.8 MHz, just over the 960 MHz single-pipe maximum),
and the desktop falls back to 60 Hz.

With only the intel_dp_has_joiner() change reverted on 7.3.6, 144 Hz
works again. I have used it daily for two weeks, including dock
reconnects, with no underruns or corruption that I have noticed. The one
oddity is a WARN in snd_hda_spdif_ctls_unassign() at boot from the DP
audio ELD update. It shows up on stock 7.2.15 with the joiner active
too, not only with the revert.

A second owner of the same model reported a similar result on a Dell
U2725QE: 3840x2160 at 120 Hz used joined pipes B and C with DSC on
7.2.15, was rejected on 7.3.6, and came back with a joiner exception
for this model:
https://github.com/omacom/omarchy-pkgs/pull/3788

The commit message says joining is not supported and points to the
documented 4K60 maximum. Could you say what goes wrong when the joiner
is used on WCL? Is it a hardware problem that some configurations will
hit (underruns, hangs, power), or is the mode just not validated? If it
is the latter, would you accept an opt-in, such as a quirk for systems
known to work or a module parameter, instead of rejecting these modes
for everyone?

Omarchy, the distribution I use, plans to carry a model-specific quirk
for now, but I would rather this got sorted out upstream.

Thanks,
Andrew Kellogg
