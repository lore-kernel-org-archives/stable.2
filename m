Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622195;
	b=218qi1VjKmQgWIlGX8m49WiK+FVekAYCsngstfWt4wcrsPRbQ9KrTPtqXpPpfM5V9T5S
	 sUtFCRU7ie/6VehulN8/Ob21mejqvKdh65t3slnyCoDEk0WD8TXPH4P0JSre5wtbrTTwT
	 0fDWldwlYiVsfVyTa3/eYU9lTpgDDtfULsyUZNJt+v0UoPNg9YpJwLO6fbv1MDfh/t0Au
	 fRYXMr9TOevclzUy9Mk+11asn2+Q7XCedwy9nOcPhlIg1l6RUxagXTimQ9aJK+kwMGQqP
	 fRlROO7h04Aoxrx8XFdivRz6CU35ZdAacQOvSg9BSL871rSufdCTWMGoJ63V10kzrzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622195;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6Ds3wZxV/H6o0Ipyh9178OguedNbKxd3Rpt+3+W9cY4=;
	b=k6hEvI10uiRehWXN+R03TFgysUTwoM6FFQLVCnL7eFG0GZWiH6gYlN12T66jCgVpWGVh
	 Jjtxs+wCd0VKlBiEHz59WHfMUCPcRvdjx/bT8P5t5uLNQESneVD02oszIprJemHTYqHU4
	 CNa0zKT8t2vMKyb6uRa2iJUXOFEkEv1GUrJ6EEnwL+D0Rg5bLpr6twqTQ1wowdWjjprja
	 vuiUpyZs5xrPfxOLzi26g0S+P/DoA3gjL1wLRtzi9wm0MTG0BCsnR118cmhEdkLeTCB4E
	 8a294O8zkJRnaNp/JrrsW/vRxIwH8rKeTALJIWVbtwWzBWmgl65enDDZ4SOYH6M2rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IVslQXFL;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0532606A31F;
	Wed, 30 Dec 2026 09:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0532606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IVslQXFL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=6Ds3wZxV/H6o0Ipyh9178OguedNbKxd3Rpt+3+W9cY4=;
	b=IVslQXFLxgs80Cw8fqrpflDI1c9/grVEyezoKVtjMiBxpaINTf7lOa+krWWku7
	0jM+nZPl8xVsPh7fnKmOY65vthw6wLqZI3WRXN449yT3Wgu+T3BUGnZwWvo/7Y0K
	c6iBzZJEo0tyUu71io3rrELEB2u75bgt09juFiJXW4msM=
Received: from NUCI9.lan (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXvyZUyzRrmt_HNw--.62449S2;
	Wed, 30 Dec 2026 17:13:57 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 17:13:55 +0800
Message-ID: <179862203595.14616.1316208625411328879@163.com>
In-Reply-To: <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
References: <03-audio-cover-20261228@163.com>
 <61ec3b3d-5c74-4920-b5f9-986c9b6ab77f@sirena.org.uk>
 <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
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
X-CM-TRANSID:PSgvCgDXvyZUyzRrmt_HNw--.62449S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr48WF1rWw1UGrWfZr4xWFg_yoWfKFX_ur
	Wvgr13KrWUtwsxuan3CFnIgr4Svayvkr1UC392kFWjyr1rCr4UXa95Arn7Zry8X39Y9FnI
	q3Z8AayUu3Wq9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8OAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xXv82s0y1WZcwAA3J

Hi Mark,

Thanks for the review, and sorry for the broken v1 series. The v1
[PATCH 0/17] thread was withdrawn because patches 10+ were missing and
the series did not apply against current code.

The audio work has since been reworked and sent separately:

- qcom-only q6asm 96 kHz capture: [PATCH v7 0/1], cover Message-ID
  <179862194654.9920.5140754385607753267@163.com>
- cs35l45 boot sequence: [PATCH v4 0/1], cover Message-ID
  <179862188331.18100.14129856246413087224@163.com>

Both are based on current linux-next, apply cleanly and pass checkpatch
--strict with 0 errors/0 warnings/0 checks. The v2/v3 SYNC,
firmware-uid and hibernate changes were dropped or deferred: SYNC is
handled by upstream cs35l45_sync_controls, firmware-uid is left to
Ricardo, and hibernate needs separate discussion.

I have not resent the old v1 17-patch series; the corrected qcom-only
and cs35l45 patches supersede the relevant parts.

Thanks,
River

