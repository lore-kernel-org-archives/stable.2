Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693329;
	b=MpGqXttkoPkRxXhKHPJVhBIp+K9Fx6dXCTKD3oaLhsavCstO/Q0xZ+cNH8qZFwOPAYa9
	 S0i/kYhlFkAJ7pdty3+KdgVT3v+G0Vktto2AvvGV/zTntvIcVKBPJ9UXoJqpjX81PiWxC
	 CQM4+oW7JxAYedw0y8S2W8w13lKAhIrgIVEGmQHOk/pneXy7Fj6j2tve65rY4g0+hT2h0
	 yDcSsdoTDIHROCWIoCvUPCQe/fQ3tYfr0+MVxR9g03VZAwlH7IRlZXb10D4/E0HVP9dWx
	 alA9HSA46Ct+7VqZHjDJTpOo+NyO4zjPX1Ib8cJ8ExYzJ2Sh56kFtYOe+vk2OLEmE3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693329;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RORARrEZjI62H3VBcrcfDr034cl2GzXEMern+J27CQg=;
	b=zapB2BdBdueBhZqmkWBfDFShZ1OyPq/zSuOwjBOASPQYhFMAyav6KqO47cPEh/pJYEXB
	 4ayrFWUVQX9KuFZqITHlYprsNPd1mXm+BvA51xLDrscmuowQx6hR3+Lhi++bUh34E6T3O
	 5PKV87nk2r1hzaPb++2ol8mY69DkCGWiUTyJA6465wHOEoBrAfxFQ+FXLZwlvf56Qjrsj
	 /QKI0MuwKY4X6zZQNpN3Fs6mI/SEkgN5u6M5dsGwP3ASFc7jPWv8t87NOIrp6X1PmlYRN
	 PO0e7OJLpUN38bKnsyugP77n1oxsZMbxQwBqQ+pxFtxzEVLTOevT2k8bilm7qSeVI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=kfdwiHOt;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3262606A337
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 15:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3262606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=kfdwiHOt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693326; x=1797952526;
	bh=RORARrEZjI62H3VBcrcfDr034cl2GzXEMern+J27CQg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kfdwiHOt9R/RxmSY1zhVLFDTCw34jXHiyq7NkKvWqg7JfmWxA+0tFWZTeeg/iFpd9
	 EgG3oPwu65By5zKtTNavRjsFMf81iDEohQQKhMO4YsEUEYNurxmgTPrNk61cvFiVCI
	 u9QKJ5KoKWCc/HP8zQS+wPGr8d4Zd0L4y8lrb5c06HeVD/st/ClLIo9trVYr1BGy21
	 PyjFYQ2ltylRJywEpTMYenBFgXgx5lQueP/2vNToXZZpubk9p9q4ofGs9aHN+IHMlW
	 dIpToN1FPdI42HBnN4e/faCscC7zwkDHphAzdvhlWpmkCWgQg2yuwl/B3oFhLTgjc+
	 0WDUTzg0Vh3JA==
X-Pm-Submission-Id: 4js7PP0T7rz2ScNj
From: "Beat M. Liechti" <beat@softbase.tech>
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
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
Date: Sat, 19 Dec 2026 16:15:20 +0100
Message-ID: <20261219151520.13363-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
References: <20261211065643.14520-1-beat@softbase.tech> <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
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

Hi Vladislav,

thank you for testing, and for the detailed report. The CRTC state on
ctl_0 with the encoder still flushing ctl_1 is the swap this series
fixes, and it is good to have it confirmed on SM8250.

I have just sent v4, with you in Cc:
https://lore.kernel.org/r/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

It clears stale mixer state on resource assignment and bases the modeset
check on whether DSPPs are reserved. As that check changed, I carried
your Tested-by only on the msm_atomic_check() patch. If you have time to
repeat the test on v4, ideally with Night Light off/on as well, that
would be very welcome.

Kind regards,
Beat
