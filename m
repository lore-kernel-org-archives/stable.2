Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911597;
	b=UDTOs5PyygiTeYelsbvZejjPdg2Vph5n9IGpn/Ej6QPkriKQyifm3Q2tEawjrQARi+vN
	 ElcNp+8e9wW5GeMmvNV21AGMNNomdyvwkVnDXFb+WaDgbKIUMflBPmsKI2XjRtyO23u/5
	 d9w7as42GpDAKFtHvpL1HPvYd0LMVYwX48oPucM7CcOmNVV+UDBnfQGDxC5fyLoqxno7k
	 ZaRLjiqOBvEKVx8P43T26I1TR3xjvxJblwUwwjlaWnlK15KX5QUN2Vioftfg3YnHEFx0B
	 IbE1kwgtNj6dKS6Ar05M+ekCm0g88lJPRLs/NMMhIYnkql6BzOZsPbW9ronzKKdh1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
	b=FAXKybNJzAU8pyW6Iajo+036dI5TkkXy4SA8wSVOWXkzW/LZFSRNrNmlMDknClJS7GWq
	 KuncOHXv5ZKdr3ThF1xEFpEOtf8u/Hp2NfufVPuw1p1smr8dRPIoLib6LHSBqtvd8PVa2
	 ZMSehBaVoYPLvkFfZhsaJgTDVjzGHHXxurAHhVhI7Nadks4TOaudizpBRN8TkhCYNZ7GS
	 Yn46kTTSV8mXmLBI1xZ/yVeixYJPREiWpSshbznU8CoIuZT2o1RkWgRYZrgy2n9iPdUST
	 U6MLz0Ctuyechbhpg19i/etgprp8DblcihTZT0B4ddLwfFhiXszSBvCSQdEz87Jjb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E3E606A338
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 00:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E3E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so64044495e9.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911595; x=1796516395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=cQznylAjI9VDcE30aH8aUIKlVtLVKRZC5J1/Lb/QkyT+bSUY4qTBAxkBcDC/lwLmdX
         2Y4gXQyl0iXSRPt5TBrcaFWNLjGKLHwkmyBmcUuvDsEuIHVygRyWxebXJ+XDrScjecNj
         leocvHP+OVG+DKIU+rG5mzrSaMS+dSUYA4t9BrO53ZHm7dXmG5aqGHolNIYBOxSEEKWu
         /lPRqTTjtz1Mp3Z50Np0lclyQFjG5awgNKYjIrtXVeNVfDrq9VSwd2jEBbJDSK71nERT
         dV7DoZSqiJKgR+lt8eN2+X+yhPFLNFODKC9Zln5B4TBCe7phqBQ2hPSPtp4YqTttEnri
         /cYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911595; x=1796516395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=XfjiczdgDc1xA7cG5Yk4tpLLgXUZg5MmkipRJ5qxpu/0Af18aFISZeFoY5TuCymrSt
         nhF/qtv5tWgyOnsRCXXh/zS8ISv+jqqlHfgcOBEVNCUVRqnS/EWCkRJ9nm+Sc2uZy4Rr
         hY5ByqPxg3aKdRePgKc+rHF10wKlD62qIHEgxS8+aXc6i4dtXSGqbVxFH1Cfj1zDitPh
         /FX6/hnbhpM36dVeBGD29COc1BqeQPkjT+XbarT2eg+ukKhEf+NwW9ry4WfjXLbZfmO2
         MxVZjzbv0VfiZj7E4Wmzkeg8Tx2bWwACy8YjW+dqj3kjc/7if66qVi2GdtoiRYialOr3
         pjWg==
X-Forwarded-Encrypted: i=1; AL+hErGb5MqPSfKgmoMdNnYp102RC1FMjZRRlshx2YSMy4fy9idqxZnuPyRhVRnxXC1VaSGLOakIDLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Iuz4QGmD/q/4yA8G0VITtw+7LCvJmAiq/B9lDu5qrvYOUuRD2
	PE4CEJYXPeriSwWMhZeDKiYUVsTgh3Sq9Q/znKgQMW6rHq0brP4Htr1S
X-Gm-Gg: AZFdTZfhQRoF9zlC8h94OWDJth3991IxvptwGpxbFRwnogfqQ3yAjMEKmVgX4u2j2P8
	0FhiaIMB+HTFJiAX6jWATGeLZIGgKctyGDtzQaHy0jcKs/QhBsH2c6c+ouYD2YTx3taqKgGQtcD
	g1t4lwzw85cennoLzhNEibZ8bg7NQGQXZU91qJokBVCVvSXe7fhnzEGgP1OJPCLTXdIZpAg6FwQ
	qJlOmbdQ/mBN9oqtFBPPlbeeiOy2kDwsHLBClUS39p4qljchr5JgZJw+7MZ4HZRAvN0T1OxTdNe
	yZn1rjUqZxwYPL3D49w1jab3zXwq553xZ7fRL48ibgqrS6BD/1VnVrsb6vwCLnA7eGzOnwJOTtA
	ZI9S9K2OOrVLKJbYkuK2o/V9WGzWf6rIEfKbtBfqQ5rEV5tMTFoTSVQ/DtQRrjsFzzTkRvfac02
	cbDFWMe2X+gTv6TBfX1lEcp1no41o1zW/Xdqk1UN21ZQp6RXoHqGmEzzUw0FJgoz53oMR5nEdCn
	8/WO10kmM76w27jz0GRNZ6ESxCB9qiDSL2T2mvi4lWrd35mKIv2I/ymYCiBCExzachIpC4gIDIm
	ZoERbgrKHMqhubsySD/wtZ4r4OWweaUr49evttgknW4Q0KKs2B+TaXbM1StR11Uu4uk8ASML4SP
	0V+88xZqUb4+fqZGksz28
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr703514815e9.12.1795911595135;
        Sat, 28 Nov 2026 16:19:55 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN
Date: Sun, 29 Nov 2026 03:19:51 +0300
Message-ID: <20261129001951.991080-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

q6asm_dai_ack() tries to queue every available playback period to the
DSP in a single burst via q6asm_write_async(). Each period sends an APR
packet using rpmsg_trysend(), which can fill the small SMD FIFO on older
SoCs such as MSM8916 and return -EAGAIN. Currently q6asm_dai_ack()
treats -EAGAIN as a fatal error and aborts playback right at start.

Extract a locked helper q6asm_dai_queue_playback() (initializing
prtd->lock in q6asm_dai_open(), which was previously only initialized in
q6asm_dai_compr_open()) that stops cleanly on -EAGAIN without advancing
queue_ptr, and call it again from ASM_CLIENT_EVENT_DATA_WRITE_DONE once
the DSP hands a buffer back. Also wrap queue_ptr against
runtime->boundary so long-running playback does not underflow.

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Fixes: e386c2cf3df2 ("ASoC: qcom: q6asm-dai: schedule all available frames to avoid dsp under-runs")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb..a21b93c3e 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -179,6 +179,42 @@ static const struct snd_compr_codec_caps q6asm_compr_caps = {
 	.descriptor[0].formats = 0,
 };
 
+/*
+ * Queue the periods the application has written so far. Each period is one
+ * APR packet sent with rpmsg_trysend(), and a burst can fill the small SMD
+ * FIFO (-EAGAIN). That is not an error: stop and retry when the DSP hands a
+ * buffer back (DATA_WRITE_DONE).
+ */
+static int q6asm_dai_queue_playback(struct q6asm_dai_rtd *prtd)
+{
+	struct snd_pcm_runtime *runtime = prtd->substream->runtime;
+	int ret;
+
+	guard(spinlock_irqsave)(&prtd->lock);
+
+	while (prtd->state == Q6ASM_STREAM_RUNNING) {
+		snd_pcm_sframes_t avail = runtime->control->appl_ptr - prtd->queue_ptr;
+
+		if (avail < 0)
+			avail += runtime->boundary;
+		if (avail < runtime->period_size)
+			break;
+
+		ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
+					prtd->pcm_count, 0, 0, 0);
+		if (ret == -EAGAIN)
+			break;
+		if (ret < 0)
+			return ret;
+
+		prtd->queue_ptr += runtime->period_size;
+		if (prtd->queue_ptr >= runtime->boundary)
+			prtd->queue_ptr -= runtime->boundary;
+	}
+
+	return 0;
+}
+
 static void event_handler(uint32_t opcode, uint32_t token,
 			  void *payload, void *priv)
 {
@@ -192,6 +228,9 @@ static void event_handler(uint32_t opcode, uint32_t token,
 		break;
 	case ASM_CLIENT_EVENT_DATA_WRITE_DONE:
 		snd_pcm_period_elapsed(substream);
+		/* Push the periods left behind by a full SMD FIFO */
+		if (q6asm_dai_queue_playback(prtd) < 0)
+			pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
 		break;
 	case ASM_CLIENT_EVENT_DATA_READ_DONE:
 		snd_pcm_period_elapsed(substream);
@@ -321,19 +360,13 @@ static int q6asm_dai_ack(struct snd_soc_component *component, struct snd_pcm_sub
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct q6asm_dai_rtd *prtd = runtime->private_data;
-	int i, ret = 0, avail_periods;
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK && prtd->state == Q6ASM_STREAM_RUNNING) {
-		avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;
-		for (i = 0; i < avail_periods; i++) {
-			ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
-					   prtd->pcm_count, 0, 0, 0);
+	int ret = 0;
 
-			if (ret < 0) {
-				dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
-				return ret;
-			}
-			prtd->queue_ptr += runtime->period_size;
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+		ret = q6asm_dai_queue_playback(prtd);
+		if (ret < 0) {
+			dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
+			return ret;
 		}
 	}
 
@@ -395,6 +428,7 @@ static int q6asm_dai_open(struct snd_soc_component *component,
 	if (prtd == NULL)
 		return -ENOMEM;
 
+	spin_lock_init(&prtd->lock);
 	prtd->substream = substream;
 	prtd->audio_client = q6asm_audio_client_alloc(dev,
 				(q6asm_cb)event_handler, prtd, stream_id,
-- 
2.43.0

