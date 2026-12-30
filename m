Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635010;
	b=naFj/LNv+FPnRjX9ejNB6HMp/K6KJJP+9qFFIsYnQ6NFvNwgtCfKnA9gHsx9QcHOGdmv
	 FhXnEteKWNHc9/+BqnJtrE07BRqquDlzqPWHlD1SrVVft1IbQ1qR/AVBzFywUvielMMO3
	 fsBUmR3hy+9Z14dajKVcoQd4zLlYZtoEAB1CTd1Xb4MfHZLb08O6sA5sLdvvC56z//6Hv
	 QXl6q/YswhMgGzSMvfOopuilXLKUYyaktBV0gw1Cs3O4bZcN8LwsYCrNyCS/mIGLxKOtv
	 9VDMch04JmA+xHCi4NUme4Ow76qKy7xXdKdkt/j8pGRZJEv13c3lQAyuWVYCc9l/zUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
	b=2j1JTYwIdU+FwmXfLzDfwaAeTyWLpsEPjiE8vufs4lkSYCC+MKMbJ/TfiLcYSBUY0jFK
	 LXWEujGKGB6snlN6FHKi4JZJaYryAtmnf6XZCdByN6vCzgv2KIrEOB0aizF00zBQ6N7sN
	 efL10FaBTVf/jT8rjAkcp794vIp86fU6bnMnDV/+T05XV0/g2rEM+sGD7hObX7U9fXG84
	 77E3FxHSDmK9pQIKm9UUaPYbRDjs2k9gRZ5kV83gH9v3M7pKJ2VHnp4PB5Yp24gTEN3mM
	 n5d/E6oF6pwNOc1syq9JXorPRIxnQADs04rnVj0S7E02CktmxRs3sc3OByKG+BmDG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B57606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so6150513f8f.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 04:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635008; x=1799239808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=Hn4KG6YN9YlROEX2g0Ry/EI5NAhg8Mj8BbtXUwIqzKzmzVG2JWjIgDhJLgqZ4M+I/8
         lSjqn7PqMzZKGX3HiN732FZPUw0urmEnt/svmyZKMl2zbKi/XduJ0aiIjB4bkyi4P0fu
         Wm41ffgWG0JTAyK0TukiXsOB+BIewy7mn3riZG+RDcdxrZ82DYlIyqpWwMLhPzDqLH+4
         qX/QqDpp8VP2ZrEoiuUWblHiDY/iTp/A22wY88NnhX7jZgDDIzarZRqtZAjmxKGoF95J
         FJVvcNPs7fMn6yYYYLrJKevvPMGiOCgtWlc5wOjcrETdg5vN9L97kajXMyJbRJmchhwJ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635008; x=1799239808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=bbOTNyDDJu73Pk5xFnnrQ/euBDX2itlSXaX/Ce6et3r984h1/hKF3PpHXRfP9ax7j0
         uCDDSgZ7aieNjzoftMohfT3JxmKQqPHrZMKRspsq2sLASSnTWN/FzXWjDpITqaKRL2JR
         o1v+4KvxGlRO36uVAinhzCYY1i6GYzJX3BZmh9UzWOtfd6VbhvN48WpIBdbCiYdr2Ten
         wFiZQUYk8Y5xnOMB57CVeONL1ytRqsgWzbPB4rUYMu4uEdp7ybleQ+HZ4FclyAhi0/N3
         AlnTLWKbVBeL/5eqE7PMcsHWyDGRKjzQlpVwWFzqRSueypnePahsRY43cHG4AdoacSTF
         40PQ==
X-Forwarded-Encrypted: i=1; AL+hErHjxjObDIJ6qfA3ZR8lg1wUNg2xZW0/BYz4HGqV8y+Ok7YiWW3zYrrTvMzF6GLwptUlXt4LW1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDGkmQa+rTsywEOX53pz55F8mweItkRloVDJHxPT6+ZBpqF5rS
	mjZMjqW9XZRChe7UUWOU37YhfGb1NHtmeV1Q65BmzG3RsMCYsAA6Arm1t1ITYQ==
X-Gm-Gg: AZFdTZfKNWkhtGmhMXtg35Nlk7vyhW9d32rQF8FOQ8Ys7CF+W3boWxUkUuFM3jUX5ab
	9V8fBz3/c/2/iEONAVNy1MLJkBCHlaE6eXSWAGNePNKv/Ao58MWK/bHjm349FjeTWNrG5bzffJq
	gRTI2H2q++TFpERH09P5irYE0GGxwGe81hJ5GyfG2G77zo6Poz2lWTjxXvqUmd2/6ETX7fss04f
	UbyaraLYG3rHyo0csv5LtqM2kucph6H6/IBGEyDBZN2o7Ps2Uu5kmztX8csXciUxHdX7WHf8e6t
	b9z3TRhQSGkIBNHR+nJvgE6QL000/cUNXBo80X571vQ7QcR1Fpln/s7g2GmvFd74xcrOBJ1Tx46
	0AUGs5xTT79OoJE/EiVL+ycV2ugpFWcyAYRArmgd2V9+mKBt6RqcpTPQEFO61PoIdDU7GLSR8Ch
	yblWW7GgSXPobbi2D2rhTa+B7lgaoOWoT642VxuwUjWWtNTD1yONsRm8iRmr30B95rEyQEthvCd
	SvR75FJUs7mzcLOJY/UNLSwYpou6sSoL+dSZZTr51AfMLXoCOBTNSuY2xvsbCwUlGEUHmpKJ1h/
	6utCiBpnlIq/avuFIbiPQfnKQsBJ6RO23ZV7J7tIh65b8tzvv6CB/qceAd1btxc8bU0O6u4QUwf
	/4ZQCNqZ/CCAmQ4V971AbxOcHOSRshLpidxBGCudI
X-Received: by 2002:a5d:64c7:0:b0:4f1:625a:b64b with SMTP id ffacd0b85a97d-4f1625aba72mr25502480f8f.33.1798635008238;
        Wed, 30 Dec 2026 04:50:08 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm46290061f8f.39.2026.12.30.04.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:07 -0800 (PST)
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
Date: Wed, 30 Dec 2026 14:49:58 +0200
Message-ID: <20261230124958.676-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com> <20261229212501.383-1-tvlad744@gmail.com> <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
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

Thanks for the logs and for publishing the tree.

I think the silence comes from the wcd9320 driver in your tree, which
does not recover from an underrun. My commit makes that visible, because
the underrun is now detected. I have only read the code and the logs, so
this needs a test on your side.

xrun_counter is 1 and trigger_time is 63.70s, while the last playback
hw_params in dmesg is at 62.8s. So there was one xrun shortly after the
start, and the stream was restarted with prepare and start only. After
that Q6ASM looks fine: the trace has a period interrupt every 10 ms and
no further xrun.

On that path I see two problems in wcd9320.c:

1. wcd9320_prepare() writes 0x03 to WCD9320_CDC_CLK_RX_B1_CTL. This
   clears bit 6, the clock of "RX7 MIX2" used by the speaker. DAPM still
   has that widget powered up, so it does not set the bit again. The
   earpiece uses RX1, which is bit 0 and stays set.

2. wcd9320_trigger() disables the SLIMbus ports on STOP
   (disable_ports_on_stop), but only hw_params enables them again.
   Mainline's wcd9335 leaves them enabled.

With the old pointer calculation the underrun was probably missed, so
the stream was never stopped. aplay probably did not have an underrun.

Could you test this on the same 7.3.11 tree, with q6asm unmodified?

- Remove the WCD9320_CDC_CLK_RX_B1_CTL write from wcd9320_prepare().
  DAPM already controls these bits.
- Before starting playback, run:

  echo 0 > /sys/module/snd_soc_wcd9320/parameters/disable_ports_on_stop

If the speaker then keeps playing through PipeWire with xrun_counter
at 1 or more, please repeat it with disable_ports_on_stop back at 1, to
see if the second problem matters too. If it does, the ports could be
disabled in hw_free instead of on STOP.

If it still goes silent, please send a snd_pcm trace and dmesg that
cover the start of playback until the sound stops. The attached trace
starts at 108s, after the xrun.

xrun_counter while the earpiece plays would be useful too.

Thanks,
Vladyslav
