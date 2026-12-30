Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630621;
	b=v1TfxvyKfBhp6LbNEZ+Rxu8Cvr03IV57j65jNB42j52rA9H/ESzA3dTKwCrURbnrRd4q
	 Bw3sddVDMP57cMeVias5roUzdl8DSY/iWMUwb9jUVthB0wDFVKGj9ZlHY29kmAAHAee4F
	 W8EL8gfhmxYuHmsL3In+ysGPL58kEsVog30mwEH6IjgzFwRwSEaPMTiSUFfORZne9Z5Rf
	 BSzl3CxGFGDj2dTMFj34QtEtcUTPuzC3IJhXQeQKE28ltgIfIBMHY5uNXaG0C97tZjWh3
	 o80CSJd9/jxY7PHBRtQa8aVkVtvfQxybJr6nDURkPrTuNT5aD8kyQFFQzNOBL6v6zYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vpCLiESBEjGBUZlBmsHqwzxisvdR8mfcDjagpAnj/Tk=;
	b=un+oxMMsKar5B5erFxesxI7615zTl55Gp50N3r7FSod3eQbiBlbRnV6qmSlfkTSkiBdO
	 PFj7XS4/cRyQJuXRhso60B93i1/EPSiBgCvC9N+tMqyWeXutFnySbHwa375yRqjEZK0IL
	 P/QzVnf/VKUPXSefzIusqC846IqlSwdxr0DsLRsiDlP3kBDOQbpSNaE9La+WQejNo810H
	 rCYZdNxYhQ7XdjcEgbXJTfc0/Rj6HzMPQ+jcfkGJAaZBsIxTOEvnFEhgSeHzP/9EmM6z2
	 jqwo3ziZxtJcZ2r1bLEHQ/2U4orHjez6K76EPQChc0ueY1DKNWLvxi6CGUqi+V6X6jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OSsYjq7A;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B75606A31F;
	Wed, 30 Dec 2026 11:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OSsYjq7A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=vpCLiESBEjGBUZlBmsHqwzxisvdR8mfcDjagpAnj/Tk=;
	b=OSsYjq7AE0pJVlmYCc3GnnG63ZFtznM5bZYdZQxIa2VgmZ7aHkmcIGvgMAnB27
	UxMqjqJUoWY+Fk+CCDcgB+uyY4DB6ABVDE/ryQyVyZNwwbKFYuOJyfNqkDpyPljE
	DXdfavtQU3D2eda9E9AA6MrdJ7U3vBtqQk3C+mS2EHwmk=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3UXVm7DRr7EoeNQ--.63134S2;
	Wed, 30 Dec 2026 19:35:03 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, gregkh@linuxfoundation.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v7 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 19:35:02 +0800
Message-ID: <179863050229.17652.1734249037030575295@163.com>
In-Reply-To: <179862194654.9920.5140754385607753267@163.com>
References: <179862194654.9920.5140754385607753267@163.com>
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
X-CM-TRANSID:PCgvCgD3UXVm7DRr7EoeNQ--.63134S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw43CFWkWr4kAr18Gr1DAwb_yoW8ArWkp3
	95Kw13tr4Dta1xArsFyw47t340krWkKwn8G3WrW3yUC3s8GrW2qr92kayUCa47ua1fWF1Y
	va1Sv348A3y2v3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UvZXOUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wc8QGs07GdaxwAA3Z

Hi all,

I am withdrawing the v7 q6asm 96 kHz capture submission
(<179862194654.9920.5140754385607753267@163.com>) from upstream
review.

Jiekai He pointed out that the capture DAI rate-mask expansion in this
submission overlaps with his published WIP patch (0042 in his TB-9707F
tree, published 2026-12-13), and that the same changes are already in
patch 0041 of the Y700 tree under his authorship. The DAI rate-mask
changes in my v1-v7 submissions were derived from that work. I should
have identified the overlap, credited the original work, and coordinated
with him before submitting. Submitting overlapping changes under my own
authorship without doing so was wrong, and I apologize for it and for
the unnecessary review burden.

The v7 submission also changed the capture snd_pcm_hardware rate
constraints and rate_max to 96 kHz. Extending the ALSA constraints does
not by itself establish that the DSP supports the advertised rates; the
DSP protocol, sample format, buffer calculations, and actual captured
data must be verified, and runtime validation of this exact upstream
mask was still pending. A local build/checkpatch and testing on a tree
containing other patches are not sufficient evidence.

I will not resubmit the overlapping q6asm rate-mask change under my
name. The prepared v8 series (not sent) is also on hold and will not be
sent. Any future work in this area will be independently developed and
validated against the target upstream baseline, will state its
provenance and prerequisites, and will be coordinated with Jiekai He
before submission.

I have dropped Jake Steinman from the Cc list on this reply and will
not CC him on correspondence intended for Jiekai.

Thanks,
River Zhou

