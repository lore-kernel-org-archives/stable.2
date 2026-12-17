Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547130;
	b=N5R37D34Kl1ik8ZmaiCcqjyiMCDB2D/DkZvGM0Jdvd0Uq68A3ZRSvmfvXq3XGChPbhB/
	 ID81gtm9Kb38cH59CBbG1H5gLMbkM1ckfb/extfSHU9LX+JgfkcPwvGiGql2ge6pksq7f
	 bXMnf3knJgaTJv2Y1C+kmBDObFHxYrfUZ2P+KGdc5VQrB+CsQyiCr9c7IqX8jwR3HBWtR
	 2ADVlYgldxAYel2mJWtyERP63MY8AuGGvisIxtcrwOPBAYmyJoHtzvq6/TV7I53zkl3N/
	 3CXm0Js/B51yJsXEbvvYvCn6rRUV153DydVz1fWx1sISq7KnrNe4jefNKHByaRyV8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=GEVWVfKja4ppNRGksc3hOtHTHbqXoD7APkgmKLryOoQ=;
	b=TJur2zDxtQ9PzRzwWfjqBogbE1g3jBpbxrkyvDFX6u/VLvvFE3WEo3SBLJvELX4YQzjd
	 lm+BtefkNE+GGI/dyDKKVe4SsZgnn8bPaQbKcunrs/Y6E3wYP/UyZX1NQpfk4hnN8FFW4
	 EtECWhBB98eQPlYqxZa/tlaRW/B34/6iwuNADblmpQfWJk5EnmZaXSPlFQTFUC65D9CL5
	 ciIccFEaPZN+CFuRd8kehS9etjti6CBaSeuNxqnLNVMCjc/HOqhmTL+FsHRzOwmxfC3Ld
	 gyxNJT52j8u5VIqvVqbrcaqrMB34mZFm8+x+vXBJY8Kt0D1wQUXKc/fezszDV1KZkww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgJcJ4Vp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3615A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3615A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgJcJ4Vp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so8049585e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797547129; x=1798151929; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEVWVfKja4ppNRGksc3hOtHTHbqXoD7APkgmKLryOoQ=;
        b=sgJcJ4VpGZ4+pWKCwtlXKXhyLW2eIRZGrlfe2NrNMDi2MlTOYdFgPUiz+MK3lKHH2F
         2YiHF5sT1LdJG2e+fXogN1L04cZ7ALgj+Jh0Ugr5yNQT9FwC6PtU2abzBMALpvg9chUq
         jFcaKn9UhdQDruK1utq1N48hYR9j3v1Wl3pJQaZIB5ZFMWDQF4dIpuPAhlFH5yVkiWlp
         HMH/t0iAJAbbadxQa+hyyi/TRQtw93QhM90JUUHsnveWVUcQ0oD/S14G1MWZFj800xV/
         GKGzIbhrrkZxcpqocVuAdxY1K9QiDZ4xWJN2Y5KEXoOyVND92Vrg8mG+odJI0ewcGtPu
         wVnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547129; x=1798151929;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEVWVfKja4ppNRGksc3hOtHTHbqXoD7APkgmKLryOoQ=;
        b=uSPUMH5J9zRoBiQYhIbPTJO46fF06NPLpw98FzHgSgcbjYohvlE8Ip4vgvsEkP4vLo
         izi9a5kpRglWNwzCk2/qtdHOyV2qu1ypgbsT0OE8y93kPlonNUYmYbmsbpyrFB6c9CMQ
         vGAD/Yv8kRcuJJnUjdQsq52WD5BxQ7h/wowHNHacgkzIkGI3+xfbKOZenusVT2SZ9K7z
         UzyXDiU9fRO42DcXuxlZ/RtFqzFC9QGUbwUxDJuJt6V82od8XAJwly2u7gGPr2rbaHdH
         Qbk5Jrx6dEVxHosKRVo4MKJ219n+0aHExGM+OLqGnu4M5R6vBrXkDcm9dt8eFdjECBm4
         am+w==
X-Forwarded-Encrypted: i=1; AL+hErEda+aJHx08ka5SudN/4i9Ji6dcFZeruVF+0taeSEkHVB9YDFLkoxv3DjEqBb3B7hjmGxBgBEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6j+xNFlNJE3aK/4My2PocQNRLQIE7bPKY27A+6a1t0qw4+DJN
	eFopzt3CRaSLpow0SBFygkzhP9XjqQndxgdP2aeXS3MFyhu/RutOYBgv
X-Gm-Gg: AZFdTZcJcm6RBOMy4PezldaJ8hW8bxc1P2Hwhb6a7ds9theH3r40Gja6EHRJx0dS4Of
	2S1IzWvE6MmhBU04yIA8lp3dUy1QRXZocP7kR/OXq+YOTpnPzE9MbIAXujApYjuzdReb8YtyCN0
	6D43oqgXzjfsW9Js7Uz9nFRnKUnibytbYE8eZ4kR4SvGf9+LdOA85BMld9in56jyJfuu1r8jbld
	PTGSCnn8a2VdX3NyAXfns9ESO3ZWDXz2lpzlsJ53xDv6WohBqH/1wvGdwayX/MlcHvEGWFu3UPd
	OKVOWjBfkOXOeIpI5rd7F40pYMe7DVTmhLP6Ygc5DNR1OcJcnIVKqVyQu39CzIISAyKZo6npW/c
	Nh+B4bjqZkSkWkoebi+4igrwTs99oidzI6ItZ4Qobnbfkv1LdTX/mJg3YECarbLmnfA/anfzkAo
	430sSizXk/osEWizWRoRTx3fTMyxLa/Lnl/gIM9mADbHYGX2TjHkXQ6ZZ3/2hssF/3/9mDzb0jY
	sPt/Z9wBtmYhjmq80VUbzj4yILE2FpXtIPrW16qm+H9079zSa/HUXVABp1I+pwviCaXCL6rkoUO
	i3igec7sVcwCQoG+Dktsu84wFzIP0h+yHV1d7Rnn/M5wzskMNzBBXjfAbZZ4aoTuEWV914DEW7E
	eGWsiD3eZMDUgmeo8ElWcq9sAvQ2IT15n
X-Received: by 2002:a05:600c:1989:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bda5ee16a0mr1619005e9.3.1797547128448;
        Thu, 17 Dec 2026 14:38:48 -0800 (PST)
Received: from smtpclient.apple (netacc-gpn-5-113-179.pool.yettel.hu. [84.225.113.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm208893315e9.5.2026.12.17.14.38.47
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:38:48 -0800 (PST)
From: werdy27 <werdy77@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] drm/amdgpu/gfx9: deactivate all compute HQDs before
 MODE2 on APUs
Message-Id: <072EB76F-2211-4B08-8646-AFD84CD81CA8@gmail.com>
Date: Thu, 17 Dec 2026 23:38:37 +0100
Cc: caberliner@gmail.com,
 stable@vger.kernel.org
To: amd-gfx@lists.freedesktop.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Tested-on box (second data point for the same defect):

  AMD Ryzen 7 5825U (Barcelo), pci 1002:15E7, gfx_v9_0 + smu_v12_0, 8 =
CUs, 512M VRAM + ~10G GTT
  Alpine linux-lts 6.18.68-0-lts (has c3988a7ad479 KCQ fix, not this =
patch)

Symptom without the patch, after a MODE2 reset: the next HIP/KFD queue
create or program hangs with "qcm fence wait loop timeout expired" and
"DQM create queue type 0 failed. ret -62", repeating until reboot.
With the patch applied (out-of-tree build of 851fb23c38be) the reset
completes and KFD keeps working.

--=20
Zoltan Kovacs=
