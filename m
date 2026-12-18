Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612219;
	b=3S3W8z5PAE68GaSc4IgLAyIpYrKjWJIniZXwW/Gs97XUg+O1SXvwOZywgzZHgdDCsksI
	 cn/PAib/eOy1fo1SBlsbZHLX+0UoRQ47knwv1s+BXeQ7n+yg7nJ2Rfw5758G/NaU7Vfdk
	 KHW9Lo74YOjp6yMJa+6vvIDdXLJByQ1pJvjHagCZ63ZA3w5A7hwGIdhPLmj2zOivuzfm0
	 wG2um8FFxruuj3tg63rqaz216K0Zbn/rmstB6z+YwkQocsXO9cVS1+iwVp//DgGE8LiaC
	 d3qkXEf1us/t4u+nGRZKJyblMMd1MJOUv+gWgA05V5Ivf+WOFfQ86vg0aB5M+qXC8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
	b=2LSyX8Az1a5rlRLJLU9L0E4m1hG+4Q+7skYV4lH0mhSOiRE/IDE24LaUak3RQ6HSjViM
	 opAb4O1/p8HC5xSoD4IzdvxMABFmvAbgY9+Q0W0qtNty79nST1YTl6h90CxKR2O2pLQmt
	 +YUwxs2BDuMSV+0O026B3LIHyxCZjYFTMothaF3v5Fh/7pEZho+YJP5eF8ui606rP7/of
	 R/B0IWv333N16gTcofXNd4xuKuYUkhTWRhMaWkvOaEZdxo47zckH3iej39ApbhkvB/qxQ
	 W57vBPY9Zsuo3CpLkiHjdAXreVhYdjYxARPWOvL2F79GN5m7BKNXsEAfxXThNkD2+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bBbJ/WoB";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F365B606A695
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F365B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBbJ/WoB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so6166041eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612218; x=1798217018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=bBbJ/WoBSOmGEXEbQ7HTZnJqYdrdgfh/EsOhcqONz3PHlN3ohWtkzACqByrLs8njBe
         4MQVPpY3mSLw1+X1NdwlY6L9rQNXxcw+D5bKypKVSVeuB3nZr/V/K0orUsd2AYGkvlRu
         D7WJxxqBT841Unt2AOdtWbwLD9p0ocgLLMYLjXO2Ph2cMLX8l99paiLq/6qWjqJnYDkg
         fGum+Zl2CgOlphE9BMAfCSp4/mfCZYbeQs4JIoB6XgkXahCH5XEIaXgzsTpzg4spQHkG
         Le1qxedKt0LXFe2R1LFP54Fb9ZaBSYR21sjdHHvZjkkMqgpcrwm4ve3KHHUhRGL9O4Du
         HbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612218; x=1798217018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=S3nqCCZx7ZFUISYtVGguUTeRyJ/kZDMckHuCjI9HxnCwr50MlXBo5XR2p2my9X+flG
         aqbjeuHhhoeeuTEMQeCowDToFz3+xUKbRHo2RrmfWxESRZWQtFpQIM6E/aaPt/kt5HkK
         jFz3P5D9k3HdSk2DalhvAV7WYXbJIYzmGWq30W3YYHHgb63c74YjpS/NgvTGzW3YUsPB
         fnxvhIz0XCBt5C/p4wT8qRYpm2xGraGyRIdt0IsfMRy59PYlMSC8JtqhCcaVN4Pi59sg
         pRRqdhMImQvbM9AiSIVGLD8iop1IhHkJF0i8H9xXy5UQHOzenJpuxFQXSt6t1CJJ0ZNc
         CXoA==
X-Forwarded-Encrypted: i=1; AL+hErG6laNeuPavTNHIDSFkOABV3WctQ+BqAxay8/U5HKrA1QxVeh4gunjEVkdstSAnsTrBX9j6OLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6RSOVcmE8xe649pT3RHwMYJu2aBkC6rPHrzJpZ+EW3cMcRSdz
	sIF542ry/8Aa3LMgcED4mczHBRJK3D0AUDJGf2mnzkqXKaKzgtMYuXBW
X-Gm-Gg: AZFdTZfzwWDl6npTH23wmpZXjG9X3DdNyfR175wDX5x7Tmy05H4iu4kTP7dLAq9qdbg
	hjvYq/pPoozcxU1ouYIq88H3VxkhvVp6nVHvYrcTgQOzcADqlhWewFGVE3Av3B5KZtE4fVC+qvB
	klXesjhuEgCjEwfuznHacW4ZzOLYaERvjY7SPcXTy2S5c6apnWeM2YNXC0KU9VQRo+hVkEgMMa9
	saAn0E2O8DPW2WPGZQnmD/XrYvpIU+GxdalpCbp8pKEwS1yLcXERiJ+RZpjsDZbyajQyhpxLffB
	sGOv0MM//CsNpUgqGF3VBP15Np/rOpEBIqPNLQIJYCnSQiDTVuN2ZTovIJfT0icQdN8FfZEoxe/
	Whac8n5Yw2pwlop2jgV8x9vffDEkNZzhoDCxvGSSUsIww95bnn6Q47/xR7k0YRlDzubKFA25QwN
	TeH0413V8vBiiI4hNtm8AeLsGGk2nrQLndjqBsrpQkRqHoZjfivncUsXjtZECg16jz1tngc2dDg
	l7fZV3lNmBNGGhSmbiKFsqszbpKLnMLcK4VwsK2nbjZhQE8ssYE252mnGfIi6XlPaeAs2chRZsV
	PlZE5cZ2hKBjW7glEjKtFTwTdrIxlLuCmN94bcbcptiMq8/32XVN2vQH7Ucm
X-Received: by 2002:a05:7300:80d0:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a7262b7c8mr7887891eec.28.1797612217679;
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm29452435eec.20.2026.12.18.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Sat, 19 Dec 2026 00:43:27 +0800
Message-Id: <20261218164327.275048-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179761065819.382569.7071826839439388289@kernel.org>
References: <20261218060909.55086-1-xyangxi5@gmail.com> <179761065819.382569.7071826839439388289@kernel.org>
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

On Fri, Dec 18, 2026 at 04:17:38PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Hi,

Here is the missing context for this patch:

- Discovery: Found by static analysis (LLVM IR lock/workqueue cycle
  scan) followed by manual code inspection.

- Reproduction: Not hit in production. Reproduced in QEMU on 7.4.0-rc7
  with CONFIG_PROVE_LOCKING=y using a small test harness calling
  nfp_flower_setup_meter_entry() against the unmodified nfp module,
  which triggered the deadlock and lockdep warning below (and no longer
  reproduces with this patch applied, including under concurrent
  add/del):

  WARNING: possible circular locking dependency detected
  7.4.0-rc7 #9 Not tainted
  ------------------------------------------------------
  hqos_del/118 is trying to acquire lock:
  ffffb563c0f2bba0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560

  but task is already holding lock:
  ffffb563c0f2bcd0 (&fl_priv->meter_stats_lock){+.+.}-{4:4}, at: nfp_flower_setup_meter_entry+0x35/0xc60 [nfp]

  the existing dependency chain (in reverse order) is:

  -> #1 (&fl_priv->meter_stats_lock){+.+.}-{4:4}:
         __mutex_lock+0xa7/0x1090
         nfp_flower_stats_meter_request_all+0x2d/0xa0 [nfp]
         update_stats_cache+0x11c/0x220 [nfp]
         process_one_work+0x289/0x7e0

  -> #0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}:
         __flush_work+0x239/0x560
         cancel_delayed_work_sync+0x69/0x80
         nfp_flower_setup_meter_entry+0x52/0xc60 [nfp]

- Hardware testing: Not tested on real Netronome NFP hardware;
  compile-tested and tested in QEMU with the harness only.

Best regards,
Yangxi

