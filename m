Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474672;
	b=Af/Asqt0DnXgq6AqvRr+goUmmmYkeNqzvdSQxJBIpVwTyy4vPc/uMk5cDGQPIDJvjKt4
	 wR8bzgfIML88633MTbNk96VsgiVIMJiXI0MLdsRKw4lsrGekj+1rZbc78PgbxAoBxFSsN
	 oKl3Q37w737CekBx+ljvUEYUqTiqmtzLbH3E0UyQ2d3Lg6UIqoHun7RJ1kuYQwk7Dm+S6
	 GDfAjz9HEk6pchljOoeGcGz0rO+tQoeJYNUJfJZZCC69X25wVLVAOTY94eAnI3TXoDYcC
	 zwiYzOqMUyb3luyXlJU0rUFnoh+U913R3hAkWX3/60aiGe1efa/godrIHPOUUMYQhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474672;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jNPpqXu4hNDdZA4OYNM4A1wdqDWbt1g2Ce7JJVQ0Eeo=;
	b=FOPgpJfLdntdiV38eInfSympK39Fzx4ZZKDD1tU6YBRPD/wUaRgp6iFbvUiyth+UuvbN
	 ArokV9KXNWLBVm2ljlrpw65rCLbuR0/8S83Xgys8LIiby0rbaxAWLTAbnnS2Mg9pFwXB+
	 0jZhpG44Ic7kyl1tXi7SmoLTPMtGw/9YIw9ICFR28FZqQhThqnJl5DVft5DOIbJ0E9tv7
	 vRJfwRZS2BQdML+sIEm/pOfjeRpbbHemsCtd1fsneapWT4o9B5BdlB+QCdvrJ9OSVUxtn
	 ECWGmYgeji1bRlnhS4ItXbq3n416ABu0Y3mImXAYjBAOlAfBF8B9KC0UJuwCOvH4Lqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iSnEemqO;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E7C606A335;
	Mon, 28 Dec 2026 16:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E7C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iSnEemqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jN
	PpqXu4hNDdZA4OYNM4A1wdqDWbt1g2Ce7JJVQ0Eeo=; b=iSnEemqOGpYJT5/ibj
	UK2r618C2GFBoiWifqTjFhCykXYeRaMxn1f80ACNA45CMO4ZY7IziP9NwfHd6mgU
	NpaQPRtN3OIewdB/4BBrYub4d8xtYhnf7vFOwIPr0DJxFmb2R6BacbARqWq7AE2J
	CGybUOzAOYWNBnVebTBLAgs6g=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCXj6UaizJre0ANOg--.7441S2;
	Tue, 29 Dec 2026 00:15:23 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Tue, 29 Dec 2026 00:15:21 +0800
Message-ID: <20261228161521.6158-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-03-audio-cover-20261228@163.com>
References: <river-v2-03-audio-cover-20261228@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgCXj6UaizJre0ANOg--.7441S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFWfCw1xCFW5KF4xtw1UKFg_yoWkAFXE9w
	s7GF1xX3y5WrW7Z3Wftw45AFWjgF47Za48Kw1Igrs7J3y8A3y5J3Z7twn5WrykuF18ur45
	Kwn8Xr9aka42qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1vD73UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BtQVGsyixtaKAAA3I

The capture snd_pcm_hardware advertised rates up to 48 kHz while the
lpass-tx-macro already supports 96/192 kHz and the WCD938X TX rate mask
includes 96 kHz. Raise the q6asm capture snd_pcm_hardware rates/rate_max
to 96 kHz so PipeWire/WirePlumber can use the default 96 kHz/24-bit
target for recording.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 44a047f82..3c7829d9f 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -98,9 +98,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S32_LE),
-	.rates =                SNDRV_PCM_RATE_8000_48000,
+	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
-	.rate_max =             48000,
+	.rate_max =             96000,
 	.channels_min =         1,
 	.channels_max =         4,
 	.buffer_bytes_max =     CAPTURE_MAX_NUM_PERIODS *
-- 
2.43.0

