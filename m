Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462261;
	b=Wbq1qj5qpIbwFkotY2JSQZhZHPHExVEQsihz+aeRdn18Do0DQXJgugI1AJpR050JOPPz
	 oxRRhZhQqtFW5jzFgeteOkndJUfoPbX4FToB92tZpfjyd1voY07/WAzRcrJr08IVxPFH5
	 HlPBYm+sXqsCS0N7U/AcYwvkLjA0npcN2LQ26FsEXlNI6qExOT5KbTAPm5xpyJw/PTGbx
	 lh/am7OkiQ9hJchX3Jkamw59PnLG8ozk4wN0GGJnRu1FdNWL3VS+nrFiEXFwWOjMwpazv
	 QXJyk0/MegyPRaPj6nqu8ZQq6bEcmzyOeGr1ORxlkqu4+YzSssknL57NQwVG5lF6FKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462261;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ui2p4h/Tv6Q+pPO5UtTVUTvnMlH2L+4jO61HHRCpx78=;
	b=rdhb+mDr/+5kKHgL39EffJQ1bUiHktddFPe6qLKOHbt7s/4nyM/dF/aJkzt16zYZIClw
	 wFwsHSSTPVLNUPh6D6iuGPByjwBwZ2W2mTq9YhwkFpMnF396a7IcY1LZTreIwvwmcje8n
	 BL7As055yNDj2N55FRqK5HROJcLBzzW/2d0PFbCyhVs/oOiFYmxQQ5UAWjTTCYjaoE7En
	 OcWPULw2CdDPxdAKU5ZC4Wds2peiPtvXzetybO8xm9drU6C9Xy59Ob5OMxTmeNkchh3Qi
	 6vMfABHQopyb8t3ILdb8DY0O4f6OSlaW1s4Hlnl/A8onJqan4vR0IEsvpfJeL+L7QsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=awEBRPEZ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E317A606A31F;
	Mon, 28 Dec 2026 12:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E317A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=awEBRPEZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Ui2p4h/Tv6Q+pPO5UtTVUTvnMlH2L+4jO61HHRCpx78=;
	b=awEBRPEZTrDids9GALWD5gnmRDrOhb6+gjz6DFyjj1hW6SCTXoEcim+ndDcqg3
	2e774/88nMB61R801PVOf6+NON0EaLwq5n2ECTZ6klA3ZTzQzneeg4rj256oSVBv
	MOGBsNrwbeJEegPCDCPVhDMhGAVOzvDaaybS+W9l/k7Zk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnj4TLWjJrcV7DMw--.22274S2;
	Mon, 28 Dec 2026 20:49:16 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Mon, 28 Dec 2026 20:49:11 +0800
Message-ID: <river-03-audio-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgDnj4TLWjJrcV7DMw--.22274S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUstxhDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wwxNWsyWsypUwAA3W

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

ASoC: qcom and codec fixes for SM8250/Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

