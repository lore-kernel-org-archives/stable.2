Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618809;
	b=KY+WwWdIsWy9B6Rv5oZmFio222f7KFT81c4Iuaot3YypmjwuLWJrWDAoi45oTZc62LCg
	 baoQ6OyaTsWQUGZp25P0NybiMd6GNGcoqvERuKdm8XCNOkr2mxTTtLQVM2BDYwqeMshpz
	 gzUmYXa6ovTxC2PQ0heob4Gc5s1lPysbOeHMPGbnO7G592uOqePnHZdvqhE4r79fuH9+d
	 e/zAfZR2pR2yUf8DnJRyKh44AaRSk9VDXGgbx0KO5blQ2DU+xtocVEeyYqvZyDhukTIoF
	 3bRjuGz9nf+ou9FXXQPxiUdGNkLQNuhs5NqH/GS/CQAEw3e23PQKA24PWA3kVu+seWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618809;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eJHkAD8Jv/maztAosIpWAezz2l9Ntsd30ImEeNeeigc=;
	b=dGvJyM/p+fLAwddOU+9ZwHCnkNEskA083GskZWBjvrZTFdFtbLPQHq32gJqvtxtlcwvs
	 o0r8kn13cqL8YSp4bY7ymGNODqNhKkBnT0IoLhvLB7DKDqMWlAE2g2fInKmyF3678j0Dq
	 re4bnqwVVj5afDc2ILzLvq+5j/QpDf7jeFjbxUgmLtVLXvmEQeub4eg8GBKOAfkt8FWME
	 wqzfMWT0R7mYBd6xwKJGSQs4vAPTgkgtUedyhsp9bWOYJoKk9+ntrkOzJTLrzmZD9kzEu
	 M0DAxCLU6mPohUeixnHHR6TNXIIVHq9eluGCLrIq2vIvlkCRpTwLMJudxunma4p+7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="inJv/xFN";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12163606A682;
	Wed, 30 Dec 2026 08:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12163606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=inJv/xFN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=eJHkAD8Jv/maztAosIpWAezz2l9Ntsd30ImEeNeeigc=;
	b=inJv/xFNXltTR+S5ulTT0NpjXu9+rD/wzbyw6baK4ncLer9zn+cEGpdO5sapT+
	y64OJUlwgc/+UWxXdoT4TPWV0L+XzbxSf/7s5EuKw/82gjFTe85YPjdNNkRHXST5
	FU6wj6Kq2rCyw6JI7lgBwLlZc4z4zEf8gwf221SwBRvrM=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S2;
	Wed, 30 Dec 2026 16:18:47 +0800 (CST)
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
Subject: [PATCH v3 0/2] ASoC: qcom: SM8250/Y700 capture and playback fixes
Date: Wed, 30 Dec 2026 16:18:46 +0800
Message-ID: <179861872626.9388.4041115127084787641@163.com>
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
X-CM-TRANSID:PCgvCgA3O3dmvjRrquIFNQ--.63169S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrykWw18uw1xAFyfZry7KFg_yoWfCrgE9w
	sFga4UK34xtrZxJw4UJr13XFya934UuFnFyrsIqr4xZF9xG3y5WasFyF1fGw48Xa92yFWS
	qr95J3W2vwsIvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnfhL5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wewtGs0vmcwlgAA3I

This is v3 of the qcom-only part of the audio series. The cs35l45 codec
change is being handled separately with David Rhodes and is not included
here.

Changes since v2:
- Drop the q6asm S32_LE capture patch. Current linux-next already fixes
  24-bit capture with S24_3LE and maps S32_LE to 32-bit samples.
- Rebase the 96 kHz capture patch onto current linux-next and update both
  the q6asm capture DAI rates and the snd_pcm_hardware rates/rate_max.
- Keep the SM8250 playback 48 kHz cap; its complete commit message is now
  included in the email body (the v2 email lost it).

Both patches apply in order to current linux-next and pass checkpatch
--strict. Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.

River Zhou (2):
  ASoC: qcom: q6asm: allow 96 kHz capture
  ASoC: qcom: sm8250: cap Y700 playback to 48kHz for CS35L45 protection DSP
---

