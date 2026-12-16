Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420969;
	b=RlexJw2OOad8ZeU+HUi/AoEWDeA9va0rsodELEFts0TFciGWellgVsZiCqLbyTTuSumb
	 aa70h2SCyHS7lZ3I21mM/GU6+xTLdwcPFeOPmHIx+5e8bmkOrH33PWb6nwBA/VIExzXc2
	 KI70IQQ4Q3n4KzuFfyqm0n59TmQO9RG4wX24ocXtpLA6B0btlKjUt/GXH0Wuw4rL53nsG
	 fiGdYJAymyWfFzA3vqfyDXraqgtCBP4VAa6ZyNr5ZKAZQA5TTyZCIqVjODsxHnjeJdnSm
	 d3DrPqM+0i5jeTGcevCFvUp5aGWMawtJPqmTKtZMz2e1wjV8M/527ZwRh1SB9S5GzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
	b=SjaFYhMOFZlnqR138gQ3UkdJa2gqLQbgis28uVh8AbI2cskBAabPM9Xpv5GAGzBW79AC
	 IXywRHfjaxRXr1RHy9a2IIk/e1h1Qf9nOTcX90AROBWC4Um1clmKb3FyJ5fCp8ZDFWSY8
	 Gtqw8NYj87XFWWJ0PqMZliZ1bqtLc8KDfvXXRYu6gCkp3k7Rx+3fhwas2nJLpiVE37ia4
	 TbiDMXQs3aCcs85WmZAECnFT2Q/6DawTF7OoPVLC0M+Q8T1J31IqdiFcuAPT95uK6DrKY
	 jhGmxNAX5KoW1qwizxVdhDCXKQPyzcHHM/uOc8Q3whmatUukoH/51nkboigaaTw5s1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F566606A68A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F566606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CplAadXQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4370715eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420968; x=1798025768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=CplAadXQmAqG40+jo+O7G2k+QOW1oF8wItEpURazCbGyP0zjnSc/KZ3+e/fdLPFDlX
         6/VdrT6HofZ/Psm13yMdLIcdudda9e/lCE26+PE+jnoHTrf2U4rltToiLjfP7Q2vKCb6
         tynQBN8GYN4ugL3H8o/SkMykRKwRCAUXfbQfHInKQlScx5wI/Z+y2rTjqfOMr6uiys1H
         i0hnFiuiV5nvk0EngDfN48eIkaJFLcTZLBxIpqunsn774S/gmaQ5xkcNc6rozqzGI37m
         cpKeY+azYgV1lkTO6q8HMK0jmAHXEySNJrhb4Y/WTuT85V+tcBVQcXsUu7+YyJaE4MEr
         TNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420968; x=1798025768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6yiqpR6Ut5CIYwjQxknRCnwjMqryn147A9lBdAQc/T0=;
        b=QtYKASkGXzxug5m7F0nQNM+vCFKq/LEyP3AYtO6TgnVn9SOtNx5iEcC23FdgItlXMn
         mNx1+yv5tuSSqTVLpyq1im/ZF3U/lyb6NvVSgThvYdmx4d+SZGc1KwmPfnB1D+ZGWdT3
         3lgX2rm1dxITtgf0r7SF2heSUTIZUQl7p6qoEgRmqrnJOcTIKs2QMTeSd3ftkVrtc727
         tsBiBj3C6ExUQGdDJbUOPxkyK6Q+2drCmvUs0etxqT7Q6sZlaDenUvbBsF5+cKQcXT1l
         jWCx5sg0m5KfKIctRSg1+r/5VGGY4iiWP33qLWK3XAsMl5MRfn5yT/Se4cfR+/femPG4
         A54g==
X-Forwarded-Encrypted: i=1; AL+hErEH/HklzAdvUERF6ug2dbp8n3Bx1HclBzF6VrUzq4RyyOk0D3I5GgjyAORwJeQMjOlp+etiIlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6nGF6Hm3Pihq9ov6z2h5O3c72wEFPE3Oa9JRQs2XGKzTt0sQ
	ZttaJlaSFExQsBWA5qSsA0hKRcmg1bLV8YG1A/Zwh9pg1QHOx3WEjJY6
X-Gm-Gg: AZFdTZfy4eMDO2RlPoRHvHbq2VokUfj0xuLnhxjQIzp5Y6rHAITBnnK20qNfjyeFOG2
	lWPTJshYxZaebRHJKtcy56uSn5PIa1odvl0U3vxJXRqsA55UHgD+6feOgrH2EVrR+WAfqCojNJ0
	fYB0LYw1ydLbKkTx0GFJjLghNeMPqdzR0d7XB/Y+kOjSRhuf61gdxZjuXAsoja7Y+ofB+ppBi3d
	t1mO4p+B7m7c87VMlFdCIma17veHVu/6X0URl7F3wxbekxhquX17WTGtH23r1eXFjfJyNoLgnnu
	weVppxv6YfoD1iS+qVeIy6TQUWsx6LKh9qeLOa4nxtH09kbCurJN8iv7dUnZoJmmwUZSozZGgle
	9WR/AGCR3ISTuREgyVZxPJRg0Ambg/86BjwxkCnYDlBL6wDMhLGQhgHzke/LwACSB/Y1wrGQi2A
	AdU+QqzkYdkAEbMdC9Xc+lbm/brcGbjwSXpqDXXqDa5T+/CBrRRgMTYYSd8MXIXJKSt1iNkSBLL
	rv8AhPf3IpgY1APxcwAkTXnErJ3Q3M87UwV5sJmgSWCX62L6xmmY5/ilJnydw0N3H/DMPhngrt2
	dIYrSVigoOotZY0vneqGbd06Zn9WCcFlmNlN/kYoCuX0i05SJwdA0bdlSPr/AbUZs11BwAncjBt
	Ka18AWQ==
X-Received: by 2002:a05:7301:9c90:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a57804f17mr2534019eec.31.1797420968336;
        Wed, 16 Dec 2026 03:36:08 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm952961eec.2.2026.12.16.03.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:36:07 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: busanna.reddy@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	bryan.odonoghue@linaro.org,
	deepa.madivalara@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	hverkuil+cisco@kernel.org,
	hverkuil@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	quic_vnagar@quicinc.com,
	stable@vger.kernel.org,
	stefan.schmidt@linaro.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH v3 0/3] media: iris: Fix issues exposed during decoder seek
Date: Wed, 16 Dec 2026 20:35:14 +0900
Message-ID: <20261216113514.4095376-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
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

On 11/25/26 11:10, Vishnu Reddy wrote:
> This series fixes the issues observed during decoder seek operations.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8

- Without patches:
  Seeking in Kodi (using FFmpeg's h264_v4l2m2m or vp9_v4l2m2m) caused
  playback to stop for both H.264 and VP9.
- With patches:
  The following scenarios all worked correctly for H.264, VP9 and HEVC
  10-bit (hevc_v4l2m2m):
  - Seeking 6 times, followed by playback to the end.
  - Seeking 3 times, followed by stopping midway.
- Note:
  V4L2_EVENT_SOURCE_CHANGE no longer occurs after seeking (checked with
  H.264); there are no errors or warnings related to "iris" in dmesg.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
