Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622116;
	b=MO3+l8qiKxfaxWy6EiXHTX1eorZ88SdWNAjWdELgxaDHIE0aDoXGbJchQ+iSNfsbEl9m
	 4KJ/21qcH+4ygBAehPo3HRJvDb9jAl1KLv5uw178818ODv/S4OiBHywfj2Hro2Hw6a3OW
	 Iz+AWcA0MwOoKfy4jCuGXx7QhrxV2Y+FkyJwkNTyf1hRtPltZHoyfg0d21hYTH44Igp2I
	 yXVOXLWN0n3JUsIjEn/DDsjiELh7+BR+cNDsni52kJuYNZ8Tumvp3OlLtmYq5pwuFeOdM
	 /tmbegjfFHUkeTKqabJcoCadzpRgnymhQRbuE+9qzcYgBkj2EG+xLuvetmN563SP5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+eAZKUyPbEJ0SWoCaAVTH3agj0C6LZSvye+NitYOigk=;
	b=qpcu448yHs0fkYKMYAV9bJRIugeuarSDH6/8O/ek58URZZe4DnWr2wIrcPlQ6CBYxPMl
	 8WoIUOUvvmKOcdj0rIaz4F1lZQBIBvvDcRDR51hfrADwgnGLpDdS+0oO0Q/jRjRI/nMmS
	 m4tLRpAk8WZagaTbZVyIYYR3nA3GaNNk2UBmcAfsMfWgzqxKgOf5WCfcT4y6iTimryqTW
	 U3TtKwRVtP3PK7Mb7nzZeLVA8gVGIWMMOFKTvFVJfjN+OqVkBBoUktRaaPfXKSz5BhCJm
	 ouSiaNSVj2SqMx56S6Dq9GuT66vw4SzYNuoRFqDUWH90ulKkpHs644e+R0eg2DRJVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CTaaTX8a;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F65A606A6A5;
	Wed, 30 Dec 2026 09:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F65A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CTaaTX8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=+eAZKUyPbEJ0SWoCaAVTH3agj0C6LZSvye+NitYOigk=;
	b=CTaaTX8aTgLCY2EvKmr6VnIbtTAcTcXdX3HfO5DFxILNNrEpQa/A+Nrxz/ZKdH
	mDoLs86yGUx2R1FTDrbcbdx1YC/r7CjCz+cnkuSrV80OKRbYnu7Ht3jimjTX+50F
	TBJ709K32OPXUuA3UPBKXCu2CD6FOBG7eGvRtDN4ga5ME=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nL6yjRrJ7pjOw--.50323S2;
	Wed, 30 Dec 2026 17:12:27 +0800 (CST)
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
Subject: [PATCH v7 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 17:12:26 +0800
Message-ID: <179862194654.9920.5140754385607753267@163.com>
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
X-CM-TRANSID:PygvCgAX6nL6yjRrJ7pjOw--.50323S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZr4fKr45Xw18Kr45XF4Utwb_yoWfAFc_Wr
	9rGF1Yk3yUtrZxJa1xJr13XrySkw48CrW7Ww1kWFsrXryUtF4kWwnrZayvyr1kXa9YyrZ8
	Kwn5WasYv3W29jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0b4S5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xvY3Gs0yvuJKAAA37

This is v7 of the qcom-only audio series. v6 was sent and then sashiko-bot
noted that the commit message described 12 kHz and 24 kHz as existing
rates and omitted 88.2 kHz. Because the hardware capture table previously
used SNDRV_PCM_RATE_8000_48000, the intersection with the DAI mask masked
out 12/24 kHz; v6 therefore newly exposes 12 kHz, 24 kHz, 88.2 kHz and
96 kHz. v7 updates only the commit message to state this accurately; the
code is unchanged from v6.

The 4096-byte period cap remains documented as a separate pre-existing
limit. The patch applies to current linux-next and passes checkpatch
--strict. The Y700 96 kHz stereo S16_LE capture test (384044-byte WAV,
rc=0) and the compile-test of the equivalent mask in the Y700 7.3.11 tree
are unchanged; runtime validation of this exact upstream mask is pending
a reboot.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

