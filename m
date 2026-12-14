Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251521;
	b=uCKiHWPBDRBfChnPY5xwNpakfUsjZM1+PSZdjYyIKz9tOwRtuhEylEmOAW4RCbYXZaWs
	 xybNM1d2/dZPyIi4AqJzwL9bt7v57CO/NFfzi9Gse+lXhYLNEqmFyBjW5FtdSXKHbpwHo
	 HcCjYM8bPPYnrgtv9w0NtjNrmjcjXEROqRPqGoMp/y58+brHtkXzPKW+LGb4K+DEtdtWh
	 Y/mXQ8i/2XZMw+69IYY1DLYG0B8bnW5fsdVD6mAy6KfaOjQ0CgaHDXaXRTfMEExeBxJkL
	 0OHkN8YzUYUzG1R+GUdmAUo1cjf/F5de/nSwcYUvxsBaH3gKHCOajk+x+0EqEvDgDXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=0n3BZP1KiXdIE1O+pjZajxf9RpjIR3x80UW5//lzk1fAtqml0IXSpwMX57ojCrJFbh6l
	 rMkjBZLhCFGIDxy15LCCkggyPso7gjtjoGSCGD81U08hYFCTQ55HNJyvG3f7uEYeZfUpy
	 afKcPzoT8Bybu3M6zrUvPhMAjqR8v+LBAh6oSxXO5prJA8bilGaoR8DRvfijeFujC11PM
	 k8qztJ1W/uSiwus37zO23u03leESn3ml8eXZIK6hIfKjb//z0IREUJcmrOgxqwIOawnsM
	 qrpRN/8438yBkIKGkAOnTsAy7R6Z6V35iVAEPi+t4b5tcizUPOHjNSNqu0hlGT3Z8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFB4606A695
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFB4606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so5548619c88.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251520; x=1797856320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=Z4gI2N4jg0PYCWIduzKEYbnefIp0b04AOZfZ22U51mnuD0SZI13ICi/HeXwhXxzqpK
         6jY2m+h2n8eAgZ4tt6FTgFMss5SFCNgadEXNMs8FbMis1k+YMh0fZJXh/54IitzwoeQD
         tqYKd86HbXyOhLc4P6oHrKc8crzG82TJHmik2kR3aspNZZTMIUV/2LlBVC3G/XPz+ULn
         ApLOcAuYW7bFaBIy0NnT16VrgzPGH0v0oKtbW2KDwIIy2o1ZeKDszSL88QGeQ7uh3Na3
         MPfQko1p3SLZjSJ+d6/UsndnZD1Mh+Zu/neGsvRxA9HIErzrT7vPSlKFfco3e5fHDVZ/
         3bJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251520; x=1797856320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=BsxdilfYf8q1/PzgFCQRzsu3i3RrSPKVWMYr8+dRw2obdg99l81wCgE+LTF8oXn+Wu
         nCDbUSkrDAoJp4wCXTj3QQlylAK3EHJdADbJQJnA2M3jrPduOUx3EbA6Q6esYoBywCJa
         EMYkF0wPxVAmDfT3w8D/mf0Vi0WBqJKM1lPpXpYNnXwMtyX6xXDQNeBMpQTrdUxa8Kjw
         FkU43jm5YA/dOh5Yg4btEwJqbaYlGID8lATpDJdWT8NA9+L0tDL5Wv2dQZoNTFS3sHuX
         G4VAJbd9QiTdJQ4pqPwFMI9MXuI1TC6oLza7AtcrLlJh9HOy71Tzey13CxcfwdIY+SjU
         Mm7g==
X-Forwarded-Encrypted: i=1; AL+hErGGZeDYbl2bDJXY099306On12mP0GFk/HcmSJ5EjZxJwyi3t89KeIwoxy2+n8+frJDpeULg/EY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TAOE8V2EPTvzKgzbaV3iZqmfdoBAHfVqVQ7QJjDpsfNbqOXFT
	9RMfmoSrGo9WKwdh/CFmaXqi5Oe4E0mXcH8KV9VOlO/RZgEqelL9YZF9
X-Gm-Gg: AZFdTZduXn4QMQffSg2Bl7Nq8zLLyYY/U+3/67H5stMaDdrLBPBuo8mQ8FN+eDTqhCa
	zy939EsbGrH/YwGo3RTuahwGDozOXYpKhCIFOwK6WQMbUiphoZ1bT65rx3sonaCFfH7KrfK9T5/
	3ZRv8Df0in+jiQW+c6b43GFi+S4TQElkcNwOGW5YulpU2bQZ0cXrYwkEkBYJZ/BNp/GlxbiOHAe
	4Fg3/mqJbGccybnLplzwPYPcHctuvboU0itVq2JS5M7SpB8vfK4KCcvgdmLkTwN+E+MK2r7+yY/
	iqrV1nMjZblPofmeheXBIeCSg8dNtrsqHMzRTsZAWCF3pG4CQhSjG3/KJIfKwQDByDZb1rSPOvM
	HWfGPHwDhF5TXcuhfHqCP/LBVfhDSPm2HAEJUn6J7AO31Ye8pgW2+WN8gcu1Gyo07i+odI/Tfnq
	iw7BwhxRetRKOSGzaJCw8LHRty6Pu8SYUED5GD/AT6nIdj+04GWyyHntbFb+yPk2u5AyZGKGI7y
	SRJ7LBofzv5QTIILm6n2wykIOJ+VSWNJMJe+QtqXG41F0N9KIAH1adAlezSaVDQLSlZPYzT6EFO
	nSLCykHb5qkoNceqtZaisM+UiMwyLHhjZgA2oFtyvIypjgaFXMti5/BWIOFvcWOZgcfJe9AoJ6w
	X
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id a92af1059eb24-1b6252bbab5mr5124691c88.22.1797251519923;
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Mon, 14 Dec 2026 12:31:23 +0000
Message-ID: <20261214123125.1896111-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
