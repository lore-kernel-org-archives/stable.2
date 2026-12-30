Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617224;
	b=Uk3ga5wJRCGLsR8t1iQiErANiok+0L+jnLOPaAGRj00XbkGMvz/+uMNQeWlQo24XUKDw
	 /pUv+7e555sWGn7ghKAvg5PytqEqQulUa0TVDH4+0b/xKVPoBcadiSmu62kAvKalkmOEl
	 TO25P8iJJ7jwngqXBbr/T0++4Lmqu/WnCWD/mho0ijT9+4XB3470rjFwUyd6kv+9wzcsK
	 w2aDpjl9jQXPgzcb/3pyG5PwBBw7ranXO5rov0NoPVRAtOCjH+fPC1wufFhhvCDVL4fMA
	 QcmnwFPyEdstNPvS9pJ71SglD9Vq5qvnw+Ra0Dm4zJxNp0U8Z7yBbrtLhWh3EyhTOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617224;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wM+dDGi+8PipcXnkxNjgJTlmwU0q+PORdNGcyCsrARk=;
	b=YmGIMhYnE/nPJyoS7w8W2NaoxaI1sAsWdGPpH/3sfLw5QQ8gda2oVmHapVgRtRCftwEu
	 EzjFD6a0rkFKyecIt84QuN4Tms3TSB1lIyNsJ3SXPjPlzD//6116gakmZSpsaKoIhxDAG
	 IpCIyxADG/zwrW+tZuLiloSfQ3lgrwoLQ08Q2mHs6ey5oQ3va4ZiHyDApVJFXx11NMDvs
	 1iffo0YK+msEPLz68mnInONwr1FVXT+fsreqUdowOP00qT48UJwUJVpDbDfk+DJfedStz
	 ZAoBMldUgw9sbzxluIxezW9S8fe3SVCPgllMs+Sd5QfE9mv+wm0XefBa4/KAvZyDA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hfKhE7HK;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725B0606A31F;
	Wed, 30 Dec 2026 07:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hfKhE7HK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=wM+dDGi+8PipcXnkxNjgJTlmwU0q+PORdNGcyCsrARk=;
	b=hfKhE7HKTsajqRdgvA9EG9OzxRdWJuNk4n0CGkYiJEeuAmFFsP2fwfZ2xFCor8
	Yv/kxnWaax9ymSt4I6miObleDH/mw40uzD2YEjUwPSomDgOKZoROSwM8XHsG89Ah
	C3DLoK1J1yhVmujcMTGd3vtb15D1qUk6iHyFV+vkLzkJ0=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCHZhJPuDRrTm1WSQ--.17080S2;
	Wed, 30 Dec 2026 15:52:48 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: "Rhodes, David" <drhodes@opensource.cirrus.com>
Cc: vkoul@kernel.org, Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH v2 1/4] ASoC: cs35l45: fix boot remap, SYNC and hibernate handling
Date: Wed, 30 Dec 2026 15:52:47 +0800
Message-ID: <179861716722.8572.11349460217121676981@163.com>
In-Reply-To: <bc7ea74a-1a0f-4d49-b21f-bbc18ac3ba61@opensource.cirrus.com>
References: <river-v2-03-audio-cover-20261228@163.com>
 <20261228161417.2804-1-riverzhou2000@163.com>
 <bc7ea74a-1a0f-4d49-b21f-bbc18ac3ba61@opensource.cirrus.com>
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
X-CM-TRANSID:_____wCHZhJPuDRrTm1WSQ--.17080S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urWDKw18WrWrXrW3Jr1rtFb_yoW8uF4rpF
	WrtFW7KF4kWF1S9a47tF4jk34rZ3s5Kay5JF95CryDXwn8KF17Kryayr40vay7Gr93Xa1I
	qay0ywn7Ja4avrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2fO7UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xAqLms0uFAG-wAA3x

Hi David,

Thanks for the review and for looking at the series.

On the firmware download / boot sequence:
The failure I'm fixing is on the Lenovo Y700 (SM8250) with two CS35L45
amplifiers. With the current upstream sequence, the protection DSP starts
from ROM instead of the loaded firmware. The first playback after boot fails
with "Failed to set mailbox cmd 2 (status 1)" and
"ASoC PRE_PMU: SPK1 DSP1 Preloader event failed: -42" (same on SPK2). The
vendor driver does a core soft reset followed by CCM_CORE_CONTROL with
PM_REMAP set before starting the core; the patch flushes the queued download
work and follows that sequence.

I understand this is a generic boot path change. I'll split it into its own
patch with the before/after logs and a full commit message. I have only
tested it on Y700, so I would appreciate your guidance: do you prefer this
sequence to be gated by a DT property for now, or do you think it is safe
to apply unconditionally? I don't want to regress other boards.

On SYNC:
Yes. I'll drop the "SYNC Enable Switch" control from the patch and update
the Y700 HAL to use the existing "SYNC Switch" from cs35l45_sync_controls.
The HAL change will stay out of the kernel series.

On cirrus,firmware-uid:
Understood. I'll drop it from my series and defer to Ricardo's patch. I'll
rebase the Y700 DTS on that patch and won't include Y700-specific comments.

On hibernate:
The behavior I'm fixing: after the protection firmware is loaded, runtime
autosuspend hibernates the DSP; on runtime resume the mailbox rejects
RESUME (cmd 2, status 1), and the first playback after boot is silent. The
current patch adds cirrus,allow-hibernate and disables hibernate by default,
which would change the default for all boards - that is not my intention.
I'll split the boot sequence and hibernate changes into separate patches.
For hibernate I'll preserve the existing behavior by default and only
disable it on Y700 via an opt-out property (e.g. cirrus,no-hibernate).
Would that approach be acceptable?

I'll resend as a split v3 series with commit messages and checkpatch results.

Thanks,
River

