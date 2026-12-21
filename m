Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840560;
	b=G9a/5+miV4NFhOpNLRyYIztYw/EawDXxk7forkzGpq7FFsOKGEO+Vh2+sKvvgDMAkwFk
	 P4y5AHyUlY8IBJECtmPqfGg+s8yYMWlUKEZYY6Ov54ChT0wjN+V/H4ggRzL7vrQzwTxuv
	 6Lxhi9RedQx3BnshC7NN1ukMHNBJ77J6teNY6wRBhubfcEOWEYPq/3hB7OIKmmXm2GYIo
	 FbHdHOpdT6qmvx3cunmsBhE6xCd/ux+PKUHP56vLRiYoNNfu905ZVzsDR43CNWyG8N8oD
	 dNin0yxhvDZ0T6PvwQR06mKNIwbl/ZLsPtJcmUvV1e+lCOcTrtyrBzMu5djbE75H+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
	b=QWZqbhui6pUKya8HMfbt2KdyhUU2r9eFptg8f3Tz1Lh38HVMJmCNsSaRdK2Xqt8JGVJL
	 oqWEt3Hj4zAUIv03h12rhm7/OJRIUIgJzQsJr5yO0ppL07OyG7BMVQTc7YiZc3u9464sP
	 1LxsYcES7oYkSWtY+wctswmbZJvmuyofQ9fs3VSGaQFrimc7/9zu94tuD9R5oN8stzs1Y
	 is5wCh5zX5Ngq93/KGjzYjC/O5RjBdwFtmhSyr2qO7PZCjSeQIdULACdUAhh6vzHDwvs6
	 v4VAeav39+d8WEIS6Py/CTWMHuBBThwt9cvuOq0KHsDMna18ySKELEjEr9ZLKbUxROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asdRA92v;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB15606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asdRA92v
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24193835e9.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840558; x=1798445358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
        b=asdRA92vY9vmHEeYF9RkOARwt6ir0uUqSYwovZa+Okbj2nmkzwE0AVvHt2TlFAzvkX
         CGAc7T4uLSnF9HOFjyYk9SxvsWSjrokriuvWop6I/AiavYJWVwQDopwMAIlblowKXzVb
         iioC1U0RBnD7UapjwnJ3mRi61ZrQXMQfNkOYemo8ggnz5d8U5TUituTQf9Ao7BrtAYTw
         w/zbmNH0z2AvLkzUrEhYcOzwGtTR0e9Z3gTk2P1hJTPZGR7CEewpC4sCICHbiFNqeYdA
         6xLIsfLqXsW1U+RqOJm5SZJ3WgnTk6ggRqERv//SliRR0hUme2QkkqSXWy7321JFKVCI
         +A1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840558; x=1798445358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
        b=vxmsJfRYed+uMZHPZ9/Bk8jPhXqAUxuWRWTZdsDfppg2s6PjXVFcHj12l/TsfvS1V3
         hiVhkbxUmZVMxF6xpfrjrvoGWMvyWKcF6+/CepuooN0SR1+LiWFs1PclJBFcKMIqedVw
         aMFpP0wuwoieZzldaquI4l06FyFOml/dkRStfEU6I709OVpoL8C1jZ9j8jRkEuMrqWi9
         TWd8fiFhO1C6Df+NSkPm5GhVsL1ZBRF+PrFnMLztS6KIk8dXNKM1Ztq0bmsSBiE6XQCO
         3UJmGdBxseVNMOEGujboDx1EGueYjTZPiCtuzDr602bqkdIMKy7M7hjoEB2eg6iVS3zf
         K7Ow==
X-Forwarded-Encrypted: i=1; AL+hErF1E1r2HWbcM/+lJUPMTLMA87VdecpwIhpiyLrXs6S7eDvO3lyT+7iD6Jor+g3nH2Axert4eN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB6PU8syaSqzinGdVx7shqumHpnOHZOVdUzCmsQM4opPMsKQFN
	1FR59uJ2K46Kdhr1SOkoqibN9qhwZ85USfo2NYIpCClBCXoIMWeMRKmh
X-Gm-Gg: AZFdTZfzUVShaX3pKiG6RhNt1hKw92+u5JHM2o3MzuebufuWRjyZ+WGKMUCArlVyI3o
	QUjQjMDEYs0CF/SfYZ4aaeiaVP/KwceHz3JfawVM4rYfWBXjbe7R7e1WPYn0MrujDBmCDqAWS6X
	WrN7OGIt+g8ijR9NYVmngWfhEbc8CasSvOFP0kma2a3DGUU0Qnw+8uG14HvGT3z9iwuEyI3DfCm
	7DUk1B3nX5bxpLt2BdKNtzOOecnEiz34XodyeD0LKKwce63C/S/QE9j82sqmvs+zLZlRTdctZJR
	Gg/9TSyh0k4+ZvheqZ8rO3xGnk2kKJe4TprFKifPBAZSYI2xDXXHJpypaKG3+TzSEzoGuSK5b0A
	aPJUrKD1iBUR9FUQMadnmIuf6GiNsZSEm2I4JnM/EP7hTSYBehWRLsLl9w6MK1fwcsiAOWzLft1
	Hz+dW7woMWffEciHhH9YWOx4hyz8Pl0sAyK+FO+/pdS/aSZLP8gLydDnRVZE0qpdzzm4GzeOszY
	ODrmBwRc75RavodpmJzZwokhY2L4qfRpvfQNyQupe4aHzFHpbY6x62+KI5tRRbJRE5z2cWm/mDo
	yvGqVI553FqFrekxL/0++uWBkZ78tzjfz97yaqTboATG3ATeyzQJx/12jzOfQ4Xqi0sapXk=
X-Received: by 2002:a05:600c:a46:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bdb26a58d0mr98762315e9.0.1797840558393;
        Mon, 21 Dec 2026 00:09:18 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:17 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Sean Paul <sean@poorly.run>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maxime Ripard <mripard@kernel.org>,
	Joonhoe Kim <26rote@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Rajesh Yadav <ryadav@codeaurora.org>,
	Sean Paul <seanpaul@chromium.org>,
	Jeykumar Sankaran <jsanka@codeaurora.org>,
	Chandan Uddaraju <chandanu@codeaurora.org>,
	Sravanthi Kollukuduru <skolluku@codeaurora.org>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Archit Taneja <architt@codeaurora.org>,
	Jani Nikula <jani.nikula@intel.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 0/2] drm/msm/dpu: avoid division by zero from drm_mode_vrefresh()
Date: Mon, 21 Dec 2026 13:09:12 +0500
Message-ID: <20261221080914.4731-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Peter Zmanovsky <zzz4android@gmail.com>

drm_mode_vrefresh() can return 0 in more cases than one might expect: for a
mode with a zero htotal or vtotal, when the calculation overflows, and when
the result rounds down to zero because the pixel clock is too low for the
given totals. Two DPU encoder paths divide by that value, so division by
zero is possible.

Patch 1 changes the frame-done timer, which is a watchdog, to fall back
to 60 Hz when the refresh rate is zero instead of dividing by it.

Patch 2 makes the tearcheck setup take the same early return
that already exists for an invalid vsync clock, which leaves the tearcheck
disabled rather than programming it with a bogus value.

The two patches are independent and can be applied in either order.

Peter Zmanovsky (2):
  drm/msm/dpu: avoid division by zero for a zero-vrefresh mode
  drm/msm/dpu: avoid division by zero in command-mode tearcheck

 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c    | 18 ++++++++++++++++--
 .../drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c   | 10 ++++++++--
 2 files changed, 24 insertions(+), 4 deletions(-)


base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
-- 
2.43.0

