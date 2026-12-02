Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238239;
	b=OxqBhfHV8QF2pEu7q74ClfdLciVhlLjO1hH3m4qG1K2YCnUvcjImFq2lliyCXiLUtCxJ
	 H6OkNIfTKFsWgJ5FPGW3jRwXKJ88AHko5VqOUfX1Jgx3ebrXoJM1FPKcob4ZttOUu/P+f
	 gK8TRPZZBKyosNGPktvf5XVl67T8Z8qqcJkzUtZBWPYyWt4w00jCjZtrbvbqxUG9lktOK
	 /nUKpCTm5BZ71L4Pxtk5lN8/AEKFhjdt65Xr1CjowvXZMo+myoITSVTPvgbPy2YCDzQLs
	 8JH4OurZM5GdR1L8vv84mqyf6OFOjaItGGuS7oyJaFbraQApWGKHQo/wiTLwh/QREig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
	b=CczXS0tnAZ0ZQRGPWxfYC15pmozjdvBUJmnZFuTDVpsuZZSu5xQPYlaISmxOFoOYcabj
	 I7Pij00Xrc+dNDnOqXDZi195x5uM6OxAU7qmsDMP4uhV88tPlG8MLzwlw7YxaGmKtIgXx
	 VWr8UDFZpCgFrlp2AwkI1JdMn6JQym+EPvDnoKEWYDF8nNy8hy8Zlc+pMMAb+ByCDEiU7
	 Msek2Y9Cr1CMUnnzelKCZL5uB0xsuU13Eep4K4o7v2VDtvWrmKhsR7GeQAdnNKixCN98h
	 6n3yeS0jKyPdPQQlJC1G+/n/VecoY+CDYdJz8VOc1oVRiOJTGGEa2wPUryqu9G+8NBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFD8606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so17238301a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796238237; x=1796843037; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=JBkpnoxC/exktxzpv91AJDOTDnCRlRkILpogSw3WudfUPO5gKNVkXxGcaMrmgY0DRc
         mmFiHwpK5c1Wm7zDhMHwbFxYI2tp8jylX1GaHo6XC32eKm/u7DdpB9SB7VexWaav9gJ8
         Qn83HPcKGHVlj05luuAhPwenCYOQM56wQN8aj2J9JER9DwL02JLaT/ETtblZnaEQ9tqG
         7Pys8G+HiudsltdGNzh+/6KuQsW7QwSdRT+XTS0kEW2bwhd9UrEADIvF4Z8Ch2RNNJ9v
         Pgxoms7w/uSmU7Z+Qf7w2UZu/mkZ9529ian2qFzEdC/MnaAJqazobIZyJwNfXTWeljr/
         88cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238237; x=1796843037;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=dAM0qYbDyAQ7mf0EKAg2eZPtXIPsoFsWNPMbOetR/sJjeCNr2I10dVE+90DMARE6ol
         y2okDrIORJB1iRl0RJIQkIJE7rdHQnVaW6Su9lcU6LkTYIH4ZgtGkPsoRcf0/RVy1Tgl
         BVlsz15PTxbFKE8r3vgpe+4Cz3glYWq+ZlqU56ra5Yqzluo17jUivGqQn7692cT9G5ZH
         jC/+dmIs38FW2oXE1WG6wwLuQViunVsE3DXFWPMWtNfDJhob8Z+aTzJAIBucKDYBX7WM
         Ebafd5lRD/d4+HykxNXG6ajzRdbd567PfHjNzy6GZf715ER2TIRmmhYFs8e1qaZ5IFms
         6tgA==
X-Forwarded-Encrypted: i=1; AL+hErEYWwquY0Nl20fQ5qDpz8MUkvj3c7uMGQrTWM2qdPLD7octCFbpO/mP465zmoWl9gplD9iGoRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pUvG1HdmzeJn72gu5/3h4QbWH/wZA1+JR2cFX+XVejs6S7Kpb
	5IF0o0v8B2VRGTkmGMD1p0xjm1LVJKFlo5Up0okVsAL/9ini+FemK/O2z7EaO0ulTvI=
X-Gm-Gg: AZFdTZcx0E7n1WbVDt2xbHlnxwUVytGOShz6C5TFgJUQ5wSPANcbrJmxnNRPH95E4yP
	jRw/i3xORPkUwuFY7kbaLdC5uI4D+xhriIQWUxG8RejNFP4C7EyhZ/1J7qgUu1EVWQRUh0++RcV
	VvGolZT2lnDKRzF5NLvH2fI5Lz4OurqxILh2Uc5g7WsTVbs9Ar2hu/w4HDUSsoL0zt1xe4rFrwS
	McePadUSh1xft4w+pwGgKAPXV1qBQx+p5nRhakUdcqIDymWSQ9utWreK3QnUyYpaKcL37oMtnTl
	yHdy1GvPSo1cltDi4Gh2qhwAUSJa7gvYBZ/Zo8t2VTF+B1Vq6SNmuW+RsN0HzMvxGR9DPpLMC6h
	pp3JnBqxp3fg1oke6injsxalBRfUanAmUI5O/tEWqVIdFDmdO/jRudxKdLxDkPywU6xtHf5aqKg
	yi9XEu7GHlRxjn4ezy78hEkvbXcjCfChV723/bT0jL+ODXQ3ovylMk5RVxIOKid4PeiqNvgVDRW
	fiASeVh2HKbbzZ2neFmeMvDzEbjy0vKREZJ42xfRMJFyRwWHNqliOrd+GVjwnE0pA/cpctqVNKy
	oNNI2WKw/K5n4zL016+OkIy/40oTUHhm8tYc1plaYp4ssRLXqb2NdzemiWbbDt2OHlx0sw==
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr2323916966b.27.1796238236837;
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1369261966b.53.2026.12.02.11.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, 
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130145138.GB90630@joneslee-mac.roam.internal>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
Date: Wed, 02 Dec 2026 20:03:48 +0100
Message-Id: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=889; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rbwLqRBFMNU7bcPH6+54Ny9ZEAnfGMh8E4lR+27hYKA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkC2VPtgiNfTlbLP5Qp0Cn85k1zrqHAkZcObgZBldv/v
 Eze/vpvRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyhYORYUWm0sEf+uf0Dep7
 vmrZijPt/9R+lmfK45ux65aksc9WimX4X3DvxEWemTv8J3CdY1Bo/KxTHMe3KexepVVWrcd2r7e
 /mQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> 
> > Am Freitag, 27. November 2026, 20:25:29 Mitteleuropäische Normalzeit schrieb Lee Jones:
> > 
> > nothing against this patch, but it's interesting that sashiko did not
> > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > pattern?

Those and the other pre-existing issues can addressed with followups.
The rockchip changes are the only one that would normally go through a subtree.

Heiko do you prefer to handle these 2 changes yourself ? it might be best if you
have other changes for us in this cycle. Otherwise I can pick this up directly.

> 
> I have 59 clk fixes to work my way through.  Perhaps it's one of those?

Awesome. Could you please group those by SoC family for submission ?
It would help with such questions. Thanks

-- 
Jerome

