Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528958;
	b=VZm2ev9ndKr8h5Kg8C8D+L5FSM+B95L6EzCWMQ1eNOz17n3dY/7wc5nFmkhsSYPVz98C
	 GQr9CEWeSCbdMuSfdc8qA92cEwwe6DuT+dlhxh3QdroxJFqoIc5klFvr4TjwG71K4o/en
	 V6tb/1vTcQ0Zhi5TUWMARM2lAvUjLXoSMJa8FWCd5W3Gs8RKc81qYtDBguQS1Jy5jGvRH
	 Z6mt2N8/wZIqPg5Piz/RAznGYM/pC0aEzqtJsJteDSHEPInXh6gBcAWsYAw7YDNPuqy82
	 P9gv/eCS/ostJCWlQEQDgFW5SfrT/dxx07+Y+PSFnEEKSC61ODKZR9UYfSwyWNQRK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
	b=mIrKNVB6kHNRObFBv16O+obo3gxXrz+QcjJjAYAYfO0kUFvKwFOIemvG2+8B3jm9PH2N
	 5uA7acAT2TJfWWYmt5yyep4IFSI3NsG/xzDB5Avotw7yW98AH17xvQzdQIRLU8gOSHb3R
	 dO3GO+KnxzmLrGHoTpXp/TNEDXyi4LcFFMVyUaQPAGCHDe4q3wLfxDvF4G85XHSk9hY8O
	 kyII+qsLa4Adu3BcUaPGqorhCnyOwD1g2hGLjQW1058WvOnteT4xjqIaPOj+1JZkla3WW
	 wg1XXNsJY8wrJHfMzEr3UjSrqBsi1IK/AFVNUQBPx26O/A1vPHwE33cHAdLlKt/0bzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F89606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F89606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so577165a91.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528957; x=1798133757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=WqzQF1bCqvzLxsys54ZPA1fKxZvpnJB4QjmMAMdek0V5UdWqS/chj1IeVSt/MaZKY5
         Do+y9YT9OfKzh/IhN7wo8quJNK0QX9Vt1v7GhysXZQdZinfRupKeft5+KMZYuZO3PzRU
         55ro1sx9E3qJmrUikm6AN9SabfUys7BmasVj370+QA01wvPCyYAVjFDoo0/DEE7iX83Q
         +BmVMlolICHhSJ1tb7jKOJf1Xaw0EqUtJjkx45sgrO0jDAjdaFWczuwFn65zI6A8eobX
         Buu6KffN+flVtNBRDQLM/68lDJormVi0RhPUuP0l5vG3IxyK4SQ7U2WlO+0tS4hpNRHW
         tzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528957; x=1798133757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=gbpTUaQinM6ridfvbKU1jQCMxSlFcbUthSq+7fmSLEBpcf7m+U57Z9/ODHs71WjqjT
         xdhlvyYmZQR1k9MDSmZAEL8b8808VodYJa6CCfLsMXrTwXeNzHr0fKh6g4/zTgYvPxEK
         Sz/mtihMQWTvQdFHsoR/SHAx1usMzrPvoXIeoPENrTXH+XGSscWPzgTTnuJ6RPj/j32u
         q+ilNh+lhzLUVk3TMIAvIvsB3e0yy9GD4s7S33WJUQ9Fu0Zz4wTG8PBP7CoOkgX35M/w
         8YpqHxo4ZbZ1KBCgzS8ohpu5EwRfSBQ0MsFWLvpy6mqWEli/2oNMA1TRuqgoErC7tkD6
         6Aww==
X-Forwarded-Encrypted: i=1; AL+hErHSpFoRznM/XYuM2LF2qEeC5AxVg9qli88UwhE5PXLO7LEZ0agpK7C7WO/0KH8JC3g/tMc1k4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn4Fbv9cUVPQo/IwPsifOWI6fB7JLAIxTGDGLwZgy+Juv/21yw
	aGdGVz++4G5aBKMiEdGZC5VkOnvkP21UG9VuDyZa83WlzPVEJsvCzVGC
X-Gm-Gg: AZFdTZfwZvVITu+tvo5eB2t/slMOQ7RSTC21UjNwJZT4Rg5/iwItJgl1IT3W3GYltAc
	e91NRj2Xc99cCosfamYhn7qMOFdHSfTfbrPpzDo9aophl6GcVNWqg9aTeb8asUJMvDCwc5CEy7J
	C+AYqww86fAJft4irFx2ZqKTbgVRAuN+0HEDeaS331lMyfupoFAKytxqnjOSWU7hSCVJZYbuVSd
	g6SoEp8fNb2NLLclnCP7Izmeyt/lrP9dxvCGHPxuL37tmVqUK6ghD8TUqEIiEP8MhC61aK0K7qX
	sncnZyHX8UMhWtOSDsXtZCcLdDrCSfsqiFH4nqaUq26KH0d1Qg5cuW1b5AW4ZHTcWGi5iVpD/TZ
	yz4MbeNtVWovIGhmmTlXRuuNomVrI3xdhH+kwt6LFVetswO2TUKTUeEOeUehOcF0RIQ2bo/xIJ5
	SrPMMIodzCSp60pbanv4hrBOjhZ3uN56H1rTVdXZduxCHbVLuUSHhWxs8IHqxE1zLd7w5uhE0/V
	tiittY1kQYxV2Tufs8++H+tOn/fmvUv0xOzkikqkzpdWa9ynXMpr5uxWpHCQoVcb1B21LD1DTCM
	/QjjYUlmvLpkN9QDnsJEuJGqT2u/UqBwkbnHjXLuv+IzeOCvjJZXWsQNHzOLGpvUC9ULJOK2RS0
	KEIKwX1yi
X-Received: by 2002:a17:90a:1189:b0:3b9:86c9:3997 with SMTP id 98e67ed59e1d1-3b986c939f0mr344844a91.19.1797528957340;
        Thu, 17 Dec 2026 09:35:57 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm17071573a91.17.2026.12.17.09.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Thu, 17 Dec 2026 22:35:36 +0500
Message-ID: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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

I hit this on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8. The tablet
has a dual-DSI panel, and a 4K TV at 30 Hz is connected over DP through
a USB-C hub. GNOME is set to use only the external display.

After login, GNOME turned the panel off. About a second later the MDSS
started taking SMMU context faults at an IOVA inside the greeter's DP
framebuffer, in its UBWC metadata. The register dump showed the old DP
pipe still pointing at that buffer. In the same dump the DP CRTC state
already had ctl_0 and LM0/1, while the encoder's last flush had gone
through ctl_1 with an empty mask. The faults did not stop, both screens
stayed black and the compositor hung.

Without the series this happened on both cold boots with the TV
attached that I tried. Warm reboots were clean. My kernel also carried
a local patch that kept the CRTC resources on colour-only updates when
the DSPP need did not change, and the faults happened with it in place.

With both patches applied, and that local patch dropped, the same
sequence was clean 4 times out of 4: cold boot with the TV attached,
login, the picture moves to the TV, no SMMU faults. Replugging the hub
in a running session, which turns the panel off the same way, was also
clean.

I did not test colour changes on their own, such as toggling Night
Light.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # SM8250 (Xiaomi Pad 6), DSI + DP
