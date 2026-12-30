Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620146;
	b=wjwDYKk4FcUlS3rNbpvxBR7MjC50VOdLENUe2+ni0Qu3LOUT9xKnNKKE0Ai5ATQgIk2X
	 fdBSCVWai1IsuExcyrILoIbzvTwnQSsIqIceqWoqK7VYzvZFEjEkjSBRvJ4Sqo6vg7q6Q
	 nt9cD2WoLjgg1k+YpSzFlqJpEbCJWb274910AaJf87kjAxt3vfqoCeDN+LicYcJrVOnWf
	 a2i7cFTUK8toOwGNeeTRcMS8/NKIjDwuaxKGIASXfboSZN5Wd+65qxSEYHTTU47Kxw2kq
	 NjriuOOa6TOiAGT2HiD/2RrxjGGpQbG6l8X8Na95+reULCKX85lqjYTYNYnDBkOqW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620146;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MOjrbH5GiJnrwtLTl6yQeXE7yP8keGDqv9vylhiVEco=;
	b=OVm+Extn1RseTtbjHiLc27G1q99DCT07TBxhPqkPlY/t1HIr8S3BuGjxMHwOHrPjlX5G
	 NCKBg5nT//11kYbRZtgOJx1YUiggSjYn3tsHSY8/CP4AJHwkcx8226TBDjColtxBvCwc3
	 FRysTptBufmWONUDrrR5643ax3ayytwxO1aGkZB9KTy1Jk7ZCtCkR869gUzaJ0uVJJsdX
	 FzLGjKOocGso5emt22IRhZP2A8dUlqnUfdWP0Avtvw7UWCqfNtgChJt3Yqeh7EEvR5pgT
	 ps5zMYsoSB9HBIouOzMb5DRC3QCq3f3VNkVHpg37+lxlEdHfINXRvAafl0UOOAejNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EahK+CuB;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4558D606A682;
	Wed, 30 Dec 2026 08:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4558D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EahK+CuB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=MOjrbH5GiJnrwtLTl6yQeXE7yP8keGDqv9vylhiVEco=;
	b=EahK+CuBIjiPFew0g7PfVUMjtoBLn4fIEi4lpMDOpEBHdSC1g3pkMweGwP3xXy
	aFgDl7RueAD+uc2XF/1lZt1dgU84iWICWR4W+HCn6RrDIih8+zSDVnnocQUawh44
	9o+kywUS7VH/2WEXcxyfTkQbENaK4FVzlSW+zVdQsuvdg=
Received: from NUCI9.lan (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBn9JeIwzRrIyoIOw--.38538S2;
	Wed, 30 Dec 2026 16:40:41 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v5 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:40:40 +0800
Message-ID: <179862004045.11796.8543406607782416682@163.com>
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
X-CM-TRANSID:QCgvCgBn9JeIwzRrIyoIOw--.38538S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKryfKrWxJr1rCw1UCF43trb_yoWDXFbEgr
	yDGFyUKayUJrZ8GF1fGr13Za4akFs5Aa4kKrn8WFsaqa4UJrWxJwn2vwn2yFy0y34FyFZ3
	Krn5tF13u3ZavjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0DEf5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wn6-ms0w4kXwQAA3l

This is v5 of the qcom-only audio series. v4 raised the capture
snd_pcm_hardware rates but left Q6ASM_FEDAI_DRIVER().capture.rate_max at
48000. sashiko-bot pointed out that the DAI rate_max would clamp capture
back to 48 kHz, and that the 8000_192000 hardware mask would be turned
into a 192 kHz ceiling by snd_pcm_hw_limit_rates(). v5 raises the DAI
capture rate_max and uses SNDRV_PCM_RATE_8000_96000 in both the hardware
and DAI tables, keeping the 96 kHz ceiling.

The v3 2/2 SM8250 playback cap remains withdrawn; it needs a
Y700-specific/CS35L45-level design.

This patch applies to current linux-next and passes checkpatch --strict.
The 96 kHz S32_LE capture path was verified on the Y700 with the local
tree (768044-byte WAV). The equivalent mask changes were compile-tested
in the Y700 7.3.11 tree; runtime validation of this exact upstream mask is
pending a reboot because the test device is in active use.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

