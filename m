Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072979;
	b=JbJZ5xsBfQtrn1wf9O2OoRWYfVfNH2YXP0njtlMlG3yAKLklhQfcygrUoxh1kl+2YY0r
	 44WaVVbv7K+VlQ514RSUx3mUXV00u4+2HYKT08E6pdlSBFxyFGKp95rSY64mq7gsGxUMR
	 3w2L3t9RsgoVm1VxVxhD8rOJStHpq339Lt0pZndjKp7OpAmN2ORU/3G4IIAK8UIvHwGMi
	 VcPlLTrnNAhVnlwUc/hNmQUrdae2ZFPaxdsY7t/IBKCKmKrXeuh8mj/2QAMLtnEASYCtu
	 mcHS1rXJwMNdAK4xeDDfg3HsRUWxsAIm6yzVkinTxctLPumz0cKN0dsLA6FElZkKyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
	b=mQ6VQzeQz85Md4NxGqzEFZINSFo93MW1ug4NeKAbMH73ndW23gBAWRyxKTC8cPzvkY1I
	 TvM1QWa85njANWnJH5TtmMIGghIPOOiuZOfpEn46p6YKq96hGD5CJOJfa1x3hb8bZBOkv
	 2oQX0DdNvoB/blzc1ISkxfDyYaJVZ1QISVJ+WTAXO5m1C1wBQ+IMg6qgYo2r/HkjWoXNq
	 4sFxq8BmqT6Z8mLEPOBzcEK8Il3pVT6f0b3Aw0KOqXEQFumtr/jIBr0GSjnS1NnVNXavg
	 Pr+cw7ZBO0/dqYSL/1+XLTMkjl5RPoeiRF+J2dcPgTC+QlwElZXBgMID3DkG2dd9GGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33841606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33841606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so4095419c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072978; x=1797677778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=CRR4kVVo/YsRHtzpj+DoI279IS+NShK09ybNWoJpxzoLtenpy6eKfcVkT8SY6hc89O
         IIh2wO/oZkfCTz1JaM4F83qgJQJ051wgocvYd3goDqNGbgj4glRFHoN0EuRb8mtR/CM1
         tKsTLX+RYVlNy7XPkPqS/CYHZO6NmwVmFWa7wtH+3f2A8pxJ9mvI7SJ8xhoLVjtB9ZEk
         zuPHGZZyxnP/3og0ULsgO7EnqGpmnzN0VSCm2/fPepq8ty751H0ukungPgb9wMCLTOC1
         z8Jq+alOySu4WG51j3kPZ+4b1OAjcaxEp7vhbjSMEzDE4EETzGxjUAQyT8/1+MuvPIZj
         J3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072978; x=1797677778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=mACOWx2Wc0EeKoVcnqVfTwZOwQLH1DagJWFf8yq9vjrTi2oEfn1ihZm7HenSfFw38+
         7tgpxANFrPkvakmYU+oIDna8SH06bucXWop8M94wAH1aHOj6ftevsn2drPBS1rp2oLnK
         s9ahmiJnyxww+IiLRP3dNcvr2AujtXPP46fPzRtIk5DyQtuTVys4NLSj6A5bY/j6UTTo
         Q2cvsGco2AtbFMy3k0PSmW05UFOs3IOXcC/0OWXNhx5Y6p3hTBtIDxCPQsNhqcYhbjXL
         5uk9oHBlv4m/yFqjAm4Wo5Liq3vgKRJu6PAXxY+4uDV/2AplG2flug4XynGuhdw92J/+
         mgeA==
X-Forwarded-Encrypted: i=1; AL+hErEkIw1w4JbqyoIv6Vx1rVaXwLwOZCJTndz3ZmrCdyHnCLU4m4CT90oddF2ChUVAEBuPHC0sQj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F+UXwfQ/LPVkH1x6q5TzaXkpfJlQUtE1QoXvVLyZ0T4+VAwZT
	EyNVhSKX0vJ5EBc4tO7u3a6qmWzmMjRiU0Xa+4T+fLnJZ18Xii2UYnuM
X-Gm-Gg: AZFdTZf1enIBdXcNyRFqk0Fbj/DmPVzti0v/xTg/BQ+KaWZYOjLqCDnnkXEPEi7ew1A
	cUAFOOXdyyde2twQdUV7EHa/RfMlJSfaNfIJaEeOyHJpGqMDBNNBgJ1mBE8vmb/G5gIlhCi1z2O
	VxPT6xUb+qiU95ErPlP9iMEeXTkx6zv+XfovXa6aq+W3/ut2VPDdZOQAxAHmlmYVlbmyhotH18P
	oOZ3AYsBVYL5peTV2LRMCYUT809rqaxUMf+WMnbkVba4P+lvOOJ4ypplpedPMtXacdo+7nXQSju
	8T6+OIozL9HPXHb5yZPw2PJl5gxerFHzvhS+94rEdXyN+Sae2OW/ymcCPdpuqn9fTtGpAtLsf9N
	7N/izlAzdU2sHJj38eKbuzm37s3U1060xBOPoZduRB0HG96+tLK4uDyCPJRi3uAUZL8PU2tFmQj
	UztMnv6TEzmFn47BvrAmg7Ympwql2W1PfCERv7LXjivT+DFwMNyAOmm5wiK4T3HQ3sgSy+dOTaS
	ikgnV6ft1QNjFthq1RuB7j5qJqHD2U3feFHPJs1VSMu4b5iJGN9QH1rdeF9xFeZIhlrDDdYB13j
	hc3sRMrNPPYmv38DDfrkrlW+AMxQPQcF4GS/LjkyIn7aod8I7j8=
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr382052c88.3.1797072978272;
        Sat, 12 Dec 2026 02:56:18 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm5591730c88.2.2026.12.12.02.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:56:17 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Sat, 12 Dec 2026 07:54:55 -0300
Message-ID: <20261212105538.1061143-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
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

On 2026-11-18 22:16 +0800, Guangshuo Li wrote:
> +		dma_free_coherent(ctrl->dev,
> +				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
> +				  ctrl->tx_base, ctrl->tx_phys_base);
> +		ctrl->tx_base = NULL;

This came up in the review of a driver that is not in mainline yet
[2], and I then ran it. The NULL dereference the Sashiko review of this
patch describes [1] happens at an ADSP crash during playback:

  1. qcom_slim_ngd_runtime_suspend() calls qcom_slim_ngd_exit_dma():
     tx_base is NULL while the controller is suspended.
  2. The ADSP goes down: qcom_slim_ngd_enable(ctrl, false) calls
     qcom_slim_qmi_exit(), then slim_unregister_controller().
  3. A device's remove() disables its stream, which sends a message.
  4. qcom_slim_ngd_runtime_resume() returns at !ctrl->qmi.handle, so
     the buffers are not allocated again.
  5. qcom_slim_ngd_tx_msg_get() returns tx_base + offset, and
     qcom_slim_ngd_xfer_msg() writes to it.

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000000a0
  pc : qcom_slim_ngd_xfer_msg+0x290/0x5f8 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_xfer_msg_sync+0x68/0xf0 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_disable_stream+0x158/0x268 [slim_qcom_ngd_ctrl]
   slim_stream_disable+0x98/0x1bc [slimbus]
   madera_slim_stop+0x7c/0x208 [snd_soc_madera_slimbus]
   madera_slim_remove+0x84/0xdc [snd_soc_madera_slimbus]
   slim_device_remove+0x44/0x58 [slimbus]
   ...
   slim_unregister_controller+0x34/0x60 [slimbus]
   qcom_slim_ngd_ssr_pdr_notify+0xc4/0x124 [slim_qcom_ngd_ctrl]

Seen on a Motorola Moto X4 (SDM630), 7.3 with this patch applied. The
device driver in the trace is the one under review [2]. I can change it
to send nothing once the controller is down, but the two paths the
review of this patch gives do not depend on a device's remove().
Without this patch the same message fails with -EINVAL.

[1] https://lore.kernel.org/r/sashiko-outbox-221213@kernel.org
[2] https://lore.kernel.org/r/20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com

Thanks,
Fabricio
