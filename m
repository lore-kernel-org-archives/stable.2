Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622221;
	b=1B2vaV8LQRNqwOfspwkefpNFLoPrqIaq+o6sFCNBd27sg4UG5hPboHNPYJIZ9cJRgTwp
	 eF7QEytSF7OJGhmpA2iPqaMYR2zyeqnp2i14D7vLUx+WNSLu5UowF8aror1AlJf4IvYWM
	 x3G95SCt0q8B3i8/0y5thZ6FJiM83mq33aaZPJogc/2UEY0F9+fu3qrbA3z0l+prBmJWH
	 oj8Mrn+hdXhQOkTBSR5qx2kGUCZEyJf5/CQ2H7s9MKjgOapxU3vuq4bod28Lit+Sms2nl
	 w8CIxIAjkcYeF1OsTh56O8Vo+UslUu00dEVRaCZGQBG0HKYTPWS8ODCKZxDHO9lZljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622221;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SipP9AK1z3ne6PKnCoYT5a05BXB6CN1c9WNr1ds0iag=;
	b=oK2dIMTne4a/0ERjVmNldDyUHFM0VR2saL4e4ldx40qTnbSO9kb0T3HfXTO6u3qVB65Z
	 JpYbpx0onhernXcYDZS0LcTNseWL+E3YAysscg6xwUvhOgt3BoAhnAjylkkKWKRIP2mNc
	 a6XZnhOqXG+4Nqgx9PmXSslqCJXaeyiTfGhnFA4NDwOu4bbjwFqvDBCjHaXW+zvER7yGQ
	 bSYhJQI08rQYlsrcubSmUEgXFocc5snLBfC3ITU5LCTcfcA9r0yjPxg0lD6IeTvOLfL3A
	 x9E8hsg7kQM3mtqDPA+6DVSETAqzyRqOYi6Ry8CyoruIICq72yyYCQCDeBdMH1Pc3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UEIfeW6z;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65702606A31F;
	Wed, 30 Dec 2026 09:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65702606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UEIfeW6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=SipP9AK1z3ne6PKnCoYT5a05BXB6CN1c9WNr1ds0iag=;
	b=UEIfeW6zuVKPq5+kHcHwT2dqemwcvpZ/PtxlDNuDzv8OSIi6WUrKS5y9fxyS0L
	nZfOhDjGMxFj1OxkPhcZ/14oTgruTP4x20+N858B6J360kd64JHt6PRHGDY6UMlQ
	HDA7Jds2004NbVhHOn83ZcdcsJCuJCpjnZzbUiCBJDg1U=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnt79VyzRrDysqSQ--.11589S2;
	Wed, 30 Dec 2026 17:13:58 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org, gregkh@linuxfoundation.org
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 17:13:57 +0800
Message-ID: <179862203732.18732.9212662964634363694@163.com>
In-Reply-To: <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
References: <river-03-audio-cover-20261228@163.com>
 <2026122843-sandbox-preaching-c14b@gregkh>
 <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnt79VyzRrDysqSQ--.11589S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1rJw13uFyxXr4UGF15urg_yoW3Awb_ur
	Z5Gr17JrW8trsxGwnxGFnFvr1Sq3y8Gr15ArZrCFWIyr18JF15Za95J3WDZF1xJ39YyFnI
	qas5Jay093s09jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8O_-DUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xbv82s0y1aZpgAA3c

Hi Greg, Mark,

You are right: the v1 [PATCH 0/4] series was sent without a clean
checkpatch/applicability check, and Mark's point that it did not apply
against current code was correct. That was my mistake. I withdrew that
series and reworked the audio changes into separate current-linux-next
series:

- qcom-only q6asm 96 kHz capture: [PATCH v7 0/1], cover Message-ID
  <179862194654.9920.5140754385607753267@163.com>
- cs35l45 boot sequence: [PATCH v4 0/1], cover Message-ID
  <179862188331.18100.14129856246413087224@163.com>

Both apply cleanly to current linux-next and pass checkpatch --strict
with 0 errors/0 warnings/0 checks. The SYNC, firmware-uid and hibernate
parts were dropped or deferred.

Sorry for the noise, and thanks for the review.

River

