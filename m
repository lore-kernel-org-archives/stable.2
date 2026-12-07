Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638273;
	b=K3FfEeDhTnTlj4SD2i+Clzjnr7P3HwhgIerC7y2icArYWGR0+QpLB1LFe9pI80rSaNfC
	 99ZxrJQfuOz51ZBECzHY0nVR7/JobGLMifHi+AnhTc4JwmZpa9o785KJ+xTMSDZUBQioG
	 60TsTkaLVn5qR83ov+ZQXBPFw0zMTLl2iKzbKiHLGBWvz3jP5dNXLVNxGS7yzAij700HG
	 4UZ+5eSmpOXuvFsMsOmEuViYZn2fY10VtiujK9qyHRR9mczPSIaA7y0DiNe3r+BZ6jEZa
	 TIAaiGfC82errdoj7OW9JGO+DAuYUS3GSWhuBgJ13b1N9ng56irTuCzVb6/N1uH7kbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
	b=I7bPUZJrXmAaMT+FU9il5jDzGBVeWblAhJXiUHF32iFTwRGq+H+x2QzP4hUatp9NvQ+t
	 W8IAFlXqxBLtfrQilUE7QWb87YpoRaj4DlcO5AWXx/fiBIi1goxwEUMDNW+BF99+ds4U3
	 1F8Zknu5dygBRYE6EBxuv+s+rIpH5lR92HfeZj6XKlubtPV8/8/0baEFM4paZlv+6+YJN
	 Ao0MLN+PqJ9NZalzbEpROzuUyBp5W7WqRgeLIKvtYU0IJTk2IFZPgv/N1XHvfb7sEMwFT
	 72h9pLhV89G98TAV3ixPvT8hEYQizy3/XCR6pas1ZmvTdHrKHhFEMl5RoM8uQjW/mGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A05bVoKo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7008E606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7008E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A05bVoKo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso20555475e9.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 02:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638272; x=1797243072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
        b=A05bVoKoKIVX9rMOjV4+E523LFFolZHUaps268fKDg/G2TgBb1T+dljKetPqg8d0GY
         OC1IHXrQZUpL++aUn+6FK5b2gkKMINK1G7Fyxpr58L5cTmePHYTSM3cDIoC9z0jSx2HJ
         AboRhpq/yF+7quOwSkwxccfRwAkAcx7HGPYRQxPcxTTZyDj49sZzhwX+vxcaxkmp7Ez3
         PAxDkT1qhJ2CPf+tgXcdu8wVXDH/VnpZL/pGVvDpMl0D5sO1a7247iDCVnr+KXJt9j/m
         5wgdwNazIrwS0QYvFdjllXVwfZi/ML+g2+8phQ1nn/YSQ/XAN9oFMICv+QCFuRvgvh4e
         tgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638272; x=1797243072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gnwpz4rJO4kY/cqGZHCR4PGUXepXlJb8ULTGcBiDmSU=;
        b=LJOgiaoy0yZOe1WTLoUpgH012zQ7IraD3uBUEWtmRg1uy5y/2GuXIs44kQS7/MQbKM
         8IhmWks83ZtMpl98jNZkZJx0ZIMPk+5qXse+N5sEbZ1El66+VYFnBn6ApeuEH8MUs/Vt
         uA2FjMNxdaQjvBpOk8X0q+SZrxQtN07HiiHkMS/pK6+RpL+TSQmENnnpyc150Hkn99Y9
         iOPLtSaGoxNUIAvAzc1f8MVFb8PJAQfTBeOZnr3aJncf+uB99Px9Vx4EUCqjVrYKGFtE
         sxjMH4JVFDjCrP+P58wQGFNqQEUlcM+w3L0BcPVfPly1aEFU2FZo16VtLgasdYVOQshr
         iMsw==
X-Forwarded-Encrypted: i=1; AL+hErFpmniHnOlQFDlulQE4NDy4VETgbRSHckerAEgDeQ5dPXocfRdZRvNqWJrAZTDqqnD+sEWgeOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sDnChsiBXF/rJfdEq9T9p51hUWElSSKnb4OiARA9eki1ivfx0
	hTGADIsXKsI7buH5uyDDyWyNRIIsvXtzWSIqgDghRtjubG6dPVe+gb0N
X-Gm-Gg: AZFdTZdFttdISaRteCqxDGgw4cBh9EQ97PBXRlRvbc9hNdsY2lv/9yi8KX6mXs7sq0c
	3S7MGKV0JxGdBDpqq7U9xQNW28CyM6EW2+T7J1wkoh5o2I5Ote3e6KhcY7lQFwdoUzd2Z91mJ1H
	FxFRCDXuodFCyQTfRkJdC422iTvYpaVJ5yjpB5sd8n6TuxaQZDa9o93BBOBByV92tAHiksk+WIG
	MdfCdf1I6GT90RLj5qprsp9YZQiPSn+MvWShjwkT/WHCutSbBK4mTkg98nvXb1QfrbKdzt/OkR2
	N2Wv+oVGM5cVDPo2gQOrAVlC6k6XGgfOi+BnUM4kN2yNFFmFHOSnVe53x6fQZyyI1dZZZT7s82d
	VXYdN8k8GEBxCo6y6Vs6QU+1HOi1T4Jn4iPj+4tY9OtFNb/ArpBm0LEVBzPX4MpLf5QOD4E+Gp0
	PQg/Qmec8+QwyozVfSzBrQ0a9hzCNwmqFWnhOKvGHhy+HpJNJ7rJ+IaIuo99iJGYzltDcdKa9Pj
	P7QDu2nfMOc/INunJmxo8p2mdR0QcXYKRWq+T0K3hFYuvr81t+O1zS2myoRcyaxBXIsN4Vu9YYG
	0e+tZji5tpkWl/KOcnj6y/tJFMprw8DZicsoiOFn1d+sqGs93ebpb7Pb7w==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bbeb8bd828mr184578185e9.22.1796638271585;
        Mon, 07 Dec 2026 02:11:11 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm115694245e9.2.2026.12.07.02.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:11:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 11:11:09 +0100
Message-ID: <20261207101110.3541448-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207085338.217146-1-dmantipov@yandex.ru>
References: 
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

On a WMI timeout the command was sent, only the response is missing.
The skb then belongs to the USB side: hif_usb_regout_cb() frees it
through ath9k_wmi_ctrl_tx(), or in its error path. ced21a4c726b fixed
a syzbot use-after-free found with an emulated device and dropped this
kfree_skb() for the same reason.

With an AR9271 and dropped WMI responses, the TX completion had freed
the skb before the timeout in all 14 timeouts, 6 of them on the first
REG_READ at probe as in your trace, the others in station and AP mode.
With this patch, 0.9 s after the first one kmemleak reported an skb
allocation overlapping a live object and disabled itself, and one more
WMI command timed out without a dropped response. Without the patch,
no leak and no report.

So this turns the leak into a double free that any device can trigger
by not answering a command.

Do you have the reproducer? Does the object stay unreferenced after
the device is gone, when ath9k_hif_usb_dealloc_urbs() kills the
pending command URB?

Mehmet
