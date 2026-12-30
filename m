Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635702;
	b=axFqLgisWVGKB2ebk9FbVRuPLi0ELLOgDyWPWgoPN8gmoJsA5V+SFhJ3aJ3lArXL2QO4
	 Nuv7XBdkBX9DSB203A+15JXVDFLhMbqhnPpdR8rAX4xJ2sbvro0/FItmxw2lFI0mdIFsT
	 Jp+dFUgF4mAnq7q038axPObptUH1jWTbSvhsddZ7mvQxNGnOhf/RL6AN3znWeH3+4tCUh
	 txW6SS0Z2LTNJvOtq2ZKOrc3uPoI/sUHAlp011sRJeaZVY2x0KBQ+fgR+U3DXkhJllBBn
	 m5ASp7SnQn1Gm21uxDRySYU51i6fRIq1Xcwv5P/Jgban5bKiMgsBdL0wIBb6l4tjFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
	b=YnbDOer0ttzdnpS4i9FERC/mtmPmmZiBVI8SAtE0B53QmhUCXCg8M0bu1VzbsS/pUw1/
	 ca4rJJEwemVXxZn/pbWXPVQUoAFTkRXUTf63M07nZ1q64FIQ9ZIheGAkA9zdRX+5voYuS
	 LEzLgtnvYsmSSa/kXeFv7+n5EyJk/OTyArWgZYZywCBFvoEcZbO/D1Ym+AZwgcvdpqvi8
	 WwJeKLNQH3lQKmStqx1uZw2mMaokBd6vdHSOSgKXUUTzdyPdnZbt/zUR7eEUpUzngwBry
	 h+3C/5Jlajgb9x9q0VkN+tF52okfzIR/5tITv9Fk0rZFa7cT1Hb16MPjliP4s9sCaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qyKYo/N0";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B216606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B216606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyKYo/N0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so51601505e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635700; x=1799240500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=qyKYo/N0VkhBViXaI5RWInqPM5o+32gf0St/yEK6brD3j8+3KHNooxNmjrTkjX3v69
         hYornxIZOo/RmWyC0QE7N3cE27Pll0nbu0lfN7nZeVy+J8mCe+84T/e1N5zcFlf8RCWq
         o2MCz1RkXsgGop4J9d8GyFs7lLynFrDx2jjPAj9nwBIm9Nvi+gMiX7X1Au0bSTqRKJgh
         4c6dHr2cTQE0BF5uOl/D2NzB8A81ZWArBT9izc18oU8ILo/N/B4aVO4tXv7Hcf8BHFzV
         bysCxEz+8tFNIGIVYhWungWLvCjF3s92WxMBh7YokMpncFF5UpytQmUH8EOmx+kXXgx0
         9+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635700; x=1799240500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=zBSepDcggK8Uvr03tkuoNusPD0PZIcwJLPmPrZWFXBVHSuvzuJWLKGBx3Z1mbGDAHM
         Iqg/AnI7Ly216EDP/LEpp7dBG4JixRT1J+787LSMcRSr5gkmNrPvmd378iun7/3SIu5Z
         hh7zz115UZWhUivTSS6hce4TQXYKm4Vst/ASK9rYRlBIXXhdyDZyu4D42cqsluOjom6F
         +vJFsxPpnecvA9+Yw8CogtKgiGBCFhlYEjBs5YZNklA4RjzbLM/fUZWWg/PNY3S9LHVd
         pB6nTE6WXmvmwPaz+iH5qW1qhX24swA+iofOk4WyADKn+6Mt97Kqdcjm5dJy3N7Mf+HD
         5ajA==
X-Forwarded-Encrypted: i=1; AL+hErGMrVFKjep822QQmeH1+ZUezVUOu1oY2l7tbL36idSdPR6g0KsxbBJomHJbWBdVlgtr9e0rgnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuK1wD9pBnNinwFQutGf+O/Cjy0okfeA84sPQuHqpCu/2zp4b9
	RXfLF3dqCIRu1riJiX34Sb16h9ApjuggS0rOk+MshnXlXOrevcngbOd9
X-Gm-Gg: AZFdTZfkQz6bRc6gbvx8L2zr0/S0KvoZRi9MVlAs6n7ofdmdwEQghrRovU8NuP0N7U2
	TiZ1AVHjKdsQZnu5uD9rm7lJtSNrTjXc8NyBy+M123VY8AglVgicFs4FbdQYGLdONXBx7vEGI+n
	LuR5kePAl90y17AxaUSiHQdVbrw75Hn01s/m0TrkicNDCoqXDV4AN59P8/waELou5EkfFP6Qt75
	qwnutT8FkcE3DxYFroc8SZtwlnmHJIHQyLMPnNGzdU29qjALM8dQ1FZwiVg1DpL/3IaQ5SqVf9C
	7HewsF0p1Z3k0D+VoNT5Y2W4ZC+0lIlAs5YqBku87zZQb8oySzfgcN0760HeP5uRj4unyHpXxJQ
	L2hazmz4aCtNpkp2mCE6mAzwVlGTALQC9CpsxytBaLAauoibZLb9s0rHDnrZQl7FQGrsQHUHsDB
	x8FdCzd4ULgX43OwWCfhlNY1gjlRvj0pcdKIHdyx7hjm7NuhsVrDCmMtCkB2lVutxoIxLtE/oXd
	fzsd5UOjqnV+BPAObKCY0rAavD+S76pBrUlWAy7L/EXaXac3IRM94kIzQT2ZqWQYHV8RhRDfRHT
	dnZLXrMHjOXcZRvyWzoR2Ue/1Ot7M6y0/NmL/XprW8/e9kNc5EzVYgy0OgXMP9Dtdx4=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr436642015e9.7.1798635699419;
        Wed, 30 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm639844455e9.10.2026.12.30.05.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:01:38 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Date: Wed, 30 Dec 2026 14:01:33 +0100
Message-ID: <20261230130133.424646-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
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

Hi Igor,

I tested this on a Khadas VIM3 (Amlogic A311D, G12B) with
7.4.0-next-20261221+ (your patch applied on top of next-20261221).

On this board, deep suspend (mem) with the default ondemand governor
used to hang on resume; only the performance governor was a usable
workaround. With your patch, the board resumes reliably and the first
OPP switch after resume no longer hangs.

Tested over a dozen mem-to-RAM resume cycles, including:
 - ondemand idle and several cycles with both clusters forced to 1 GHz;
 - performance -> mem -> ondemand after resume;
 - switching to the top OPPs (1.8 GHz little / 2.208 GHz big) after
   resume.

The firmware leaves the PLLs disabled and in reset as you described
(e.g. HHI_SYS_PLL_CNTL0 goes from 0xd80204fa to 0x280204fa or from
0xd8010486 to 0x28010486; HHI_SYS1_PLL_CNTL0 from 0xd80204e9 to
0x280204e9), and your hooks restored them in these runs.

One observation, in case it is useful for a v2: when the big cluster is
parked on cpub_clk_dyn at 1 GHz while sys_pll was left programmed at
1.608 GHz (saved CPU control 0x64010400, saved sys_pll control
0xd8010486), the resume hook occasionally timed out waiting for lock:

  sys_pll_dco: restore failed pll=0x18010486
  sys_pll_dco: no lock after resume, CPU left on cpub_clk_dyn

The board still resumed and a subsequent switch to performance and the
top OPPs (1.8 / 2.208 GHz) worked, so in our runs this looked like a
benign lock timeout at the lower OPP voltage rather than a hang, but it
is probably worth being aware of.

I only have G12B (VIM3) hardware, so G12A and SM1 remain untested on my
side.

Tested-by: Jose Nieto <jnieto.alaber@gmail.com>

I understand from Jerome's reply that the notifier-based approach is not
the preferred long-term solution; I am reporting this as VIM3 regression
data and am happy to test a rework on VIM3 if useful.

Thanks,
Jose
