Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621350;
	b=try5CZ99OD4s3fN6lF4jCH8hp0zN6UgI6Wk0RrcB28Qh5agw40sbHRJ/EkG29lhwuL9O
	 izIwZg/sniLJjlehvtp+ERW08ULSlXjbPh5KRl1MOAGGAFqex5RDWLOY2KnUhFa47qdRc
	 e2VuepFS/w8eh0LkzPQWuGQ3wcdV7SPkRw8whyEAZTVakdRUfSQ5+SeSkTVDVg9fYf19G
	 lAZSClPC56tVRtTr9oPXJB1ejU9hrOrnVm2GizN4L/ZE2Q7foK5EjHr2gk6X0uvP3atz4
	 wGToQ/sqchI9hiZxOAVqfOplX2+7+XdiS/uSn6ghsvdxCMkbHOFAFSVSqxTrspvROnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621350;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OV5uKmuHj6rNGRmF7qKMz3EnE2s8zesYbxC/XOXiErk=;
	b=RDOefNR91yr5CZdw6cgBNQ9EQ1qY7407G/d5jYGn3Tpo7U7fRrSCuOO3BbPwD0H3JtvF
	 hTCKXR0iLz4aJm4YkhdnOXw5yggrCo28HewxZqWdqkgwe/SebIs0bMpmZYyMzLnUthJeh
	 3XCMNPlip1BmkrVUuxVyrjCXYc9bQzrEZ/b3JBavcz4f0fyiuSfyiLp7k7EkhC557Bt+k
	 GFxSKXh000gGvT5jWdnDtJlUmzmuthnJXifyXELQkAlYsMuBt5Ttx09y7qx8ay78GPiVB
	 2avabhQD5QkK20Kir0goAYablUYsvgl1/qXfPxFcZh4Kb4JscKVGonRLGDqBgaNzEQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZAZ007nu;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D614606A688;
	Wed, 30 Dec 2026 09:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D614606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZAZ007nu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OV5uKmuHj6rNGRmF7qKMz3EnE2s8zesYbxC/XOXiErk=;
	b=ZAZ007nusmPsbsGSKwF5Xhg0k8qdnn2ixfEvje1DSeTdmtbU327NgJ3BW9iQjs
	8tFR+vGyy6RQFlSie+D8M5mOQW1AY2Zsggpdd+G1uEiH1G9RZJ/5zPVqGiEvmKC4
	4DSL26/pZhzKdhS5rukVcYh3XLjItzBE1l8omOKtaMxVU=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3Nz6ixzRrK1TvOw--.58813S2;
	Wed, 30 Dec 2026 16:58:12 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: david.rhodes@cirrus.com, rf@opensource.cirrus.com, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, rriveram@opensource.cirrus.com,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, i@seaslug.moe, j@metarealtyinc.ca,
 gregkh@linuxfoundation.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 sakari.ailus@linux.intel.com
Subject:
 [PATCH v3 0/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 16:58:11 +0800
Message-ID: <179862109125.17600.13250338500916123870@163.com>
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
X-CM-TRANSID:PigvCgB3Nz6ixzRrK1TvOw--.58813S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF4rJrW8ZF1kKw4UKr17Wrg_yoWDtrX_u3
	48trWqkw1rArW3Cws7GFsIqFW3u3yjkrsrG3sxtw47tryUCr4kuasrCrnavF4kXa9IyF93
	KFWvqa1Iqr9I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnPGYDUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AQDB2s0x6TSBwAA3F

This is v3 of the CS35L45 boot sequence fix. The v2 series bundled boot
remap, SYNC, firmware-uid and hibernate changes. Following David Rhodes'
review, this v3 contains only the DSP boot sequence fix:

- SYNC is already handled by upstream cs35l45_sync_controls, so it is
  dropped.
- cirrus,firmware-uid is left to Ricardo's separate patch.
- Hibernate handling is not included; the upstream hibernate code needs
  separate discussion and testing.

The boot sequence change flushes the wm_adsp download work before the core
reset and then follows the vendor sequence (CORE_SOFT_RESET + PM_REMAP in
CCM_CORE_CONTROL) before wm_adsp_event() starts the core. It fixes the first
playback mailbox failure on Y700.

This applies to current linux-next and passes checkpatch --strict. It was
tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support; other CS35L45 boards were not
available for regression testing.

River Zhou (1):
  ASoC: cs35l45: fix DSP boot sequence after firmware download
---

