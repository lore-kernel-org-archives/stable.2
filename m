Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850238;
	b=K5slMldQbvz03HcRdDoZANjHxn+MZ4gGov1mpIarmwAWq6YwwR6rhb+GHFsY3Vhu6mWU
	 Wm7twCE8OhK2Zbcaxt6JM7d+lUttsxnI8/O4z/kT2vvRzwzSZQBq6h5/IerQzHY1Vkwjc
	 ubVnJqv/ORWlsxjeyIVB6/ZqpIOHasPHjp+y+va7h803mzodOEk5vIhy+VMqOLITtPRbk
	 y28OVXhLJjZdXRxbcKYCAMSc2yV7diEKg6B8baaY339u+uH6KeoVgMmgIKozgyhAbMJQ7
	 BDwQwFzlaSIbVfCP4N18QSRTB4kgl/JtW/Y27O1nevZ7DTHtmbCsNSf1lIIBiOyIE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
	b=AThKzOINXGIAlqDzG4543yOqzICDLYz3+PNodKdW+LwFPvhqsCy6HC3dgZp6X8lzXm1U
	 TCDk49OTxuqbMeD2BoV49xCHFXwjyplghSeZP68q1Zva3TqokTFLW8okWuXm6HDeDIvZd
	 SRSlPsbemGJzVCboHjkAGzRKn+5m28yMjvXzLLhQMH2huq7cjUH18Ld1I7FT+2uwIKTHi
	 zmE7hhkfOJPfGSV3CXNg8w/4qQxuiXrRf16BzSqQVKhddgxLJsckfRC9rvnBW8vcqduuI
	 5DytDryqSrBj009+8G8HywNOlNazZ2doR3IPGLm0y991HydM+M/+rq5LwHmwOotgMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FUJclJZr;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC96606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC96606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FUJclJZr
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso5977674a12.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850237; x=1798455037; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
        b=FUJclJZrR07Djq9VDYVvLE9Byq9b9/r3GDxFf2jLQVEBZdML3/nPU4/oTSmGl/fOGw
         mD/QqNmVw4Yrb1DZuJXFMziY/2KU1dRwzvi9IaCDOQ6UYfXPabnyzbsVHCo/vIXZ/Qsz
         lBIFCs7lWuxFJU1CXakvtQYD5kH8xrp0QViv2vi353yF6lUmPzgDOiZHaFoNFvnHaGRy
         3+BnBw/Aib9cH27WPYl5NoEMXw/Ayr0Y6HBH5jx8AM6rjP9WSx5Jkujghh4u6BXxUZE8
         U6shJcztQArcdje/djkmq4oQoF/BgsDM9OB9xLA+w/6lp1Cw4v/rI7xRuzffJufee6aL
         M7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850237; x=1798455037;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
        b=xW/11AXB1zE2qdpr3R/WppBfCr+rgsVBygMJPCRIJ8xUPD4Bh21HiUnU1aauRj4NXh
         Czzd38yoj89EiC8k+7ou84usJJvgzhI6kOiHflNHMYBIvf4ZwQj0O/GgjtMDUrwMtSBZ
         4bWGTAfu3DOSSZSTrBs5G4uIift+3aAmT9iXjivef1vfH9c9BH3/OZCMoerEH2fmXPOm
         HduKXSuKhNbIZap+rNYBKBrGuKYlJSkoVuKne1us4eL/8w5W6WJvKciDxhSGFhnhhMHH
         uD/IZunYCRAi8UlGYIo2/164okTm0seDKqXhJuWFGPRBNLs0eFE0RAY3udmozi1HLqmv
         ougg==
X-Forwarded-Encrypted: i=1; AL+hErEhEBCekk5yc0asjFtyGgE5zwlgRk1+uJmKbEyaNzJtNwaR+sE7rh0nFGGS9qNffjs3zwpmr1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTQCLQ1uH9OnhAxw0eGcSrCZSR8WFoPy+6VgFiIFLeTj9ep/NH
	inwyKWEDWaugApS3TJs/ZwkjfmztdAw4VNiWscwUI+AKuSw67DaxgH9PFISiOh42YX0=
X-Gm-Gg: AZFdTZcITbElWGHo6trRH0QQkyLNW+eKAEReZuzYuB+A72S5dwoa7lDz4exVfK9H9dv
	EJVFrWfOYlIbwCCfxQephQoPtNFI4uQixvptB3sJhCpIfSc71gMznif0022nvHK4p9hTywfg/Be
	grY4ofWc3DaDb8HepM+9RDoNsKoVrq7cbR/urpB5bKnVUsNXr2fn19EB5ARJ6xvo/8vmb9QaAMg
	wNR5O3BegCl5dnFy2dzibdYOf805E3Hc293pZbTM/toUqRkhkL/SH8S1Zk9GcQsvCo+w3/QD1Om
	vMUjytyWZ1uWcw7pOOjaokU/aR/34IRxFObXJ/j9Aru5XiIfyETN2dXv+gSAPYSYchvXny7AbXf
	Wm7l15SY5PETFCW+Ydi8E+2eE/4h9u86pvQr0Mk31S5nNMRcyGfpV8BIoUKIX+Kn7xNMxbirFIg
	Zxdj83HrkV89hhgZbLcZXhf0D75uGSuJ17ZlMrsMF2xmLmiW7rUup9Lgv2JP6cYXdPqb1Q9WNUG
	5wAEFUtivkpEqLdAg/fmPCSWKRLB0qZCcSPVV3QchYK1pwIDsjR6zSbg1JsgS0AmBmAL2tb7hQ5
	Y8RGdJ2zGjn4WogMxiSmVfgVPF/HuZRpqGKYYyCe8rt7ZQflfLkd5g1irB2LArw8Tp6b8X6M8LZ
	24hbcxxQt8FtE4a/JpMZgDt+m9lnq/Vh2vDfzohxlF24b5RXgw9rZHw==
X-Received: by 2002:a05:6402:42c5:b0:6d0:6dbe:d960 with SMTP id 4fb4d7f45d1cf-6d06dbedbf7mr1845616a12.17.1797850236583;
        Mon, 21 Dec 2026 02:50:36 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:36 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/3] drm/display: hdmi: Keep TMDS rates without SCDC at or
 below 340MHz
Date: Mon, 21 Dec 2026 14:50:23 +0400
Message-Id: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYAgr6KsNDl6Y2Qqc0UwZj7
 75Oj9/h/1dwraYOt26Fql9ze00NdOpAcpgeihabgXu+EDNhjsXQJQqWsGANs2LiK6VwHoUpQQv
 fVZMtv+lw/9s/41NlPk6wbTtq70/7dgAAAA==
X-Change-ID: 20261221-hdmi-scdc-max-rate-f291fa5bc21f
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1911; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wDTEyJ/TXQOSrFx7Rsi+h/XxhbQlBkaScVtbApKySv0=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstQum1eiPufMd9EjWu3Hfmbae6m9cnnln+BZ+jSz6
 /tyYV/1joksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZ6CjvD/xyXpnuiEQwOJfoeUr7NaklH3jyd9DFfsFU7o+ugr+XGVwz/i+eL8uh
 FeLLY7+9smpRzdGHOz8COxc9KrCKW8V9d5LOSAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their HDMI
Forum VSDB while leaving SCDC_Present clear. The HDMI state helper then
accepts rates above 340MHz for them, flags them as needing scrambling,
and only finds out at enable time that it may not set the sink up for it.
The source goes on to send an unscrambled signal that the sink can't
lock to, and the screen stays black.

One such sink is the Acer V277U, which claims 600MHz. Its preferred
2560x1440@75Hz mode fits in 296.8MHz at 8 bpc, but the helper picks
10 bpc at 371MHz instead. On an RK3576 with dw-hdmi-qp this gives:

  dwhdmiqp-rockchip 27da0000.hdmi: Failed to enable scrambling: -22

and a black screen.

Patch 1 stops rates above 340MHz from passing mode validation and the
atomic check when the sink doesn't advertise scrambling, the same way
nouveau already caps such sinks at 340MHz. Patches 2 and 3 add an EDID
modelled after the V277U and tests covering both paths. Both tests fail
without patch 1.

Sashiko flagged this gap on the patch that added scrambler_needed [1].

[1] https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/

---
Alexey Charkov (3):
      drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
      drm/tests: edid: Add an EDID with 600MHz TMDS but no SCDC
      drm/tests: hdmi: Cover sinks advertising high TMDS rates without SCDC

 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |   5 +
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 119 +++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.c             | 126 +++++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h             |   1 +
 4 files changed, 251 insertions(+)
---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261221-hdmi-scdc-max-rate-f291fa5bc21f

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

