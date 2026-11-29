Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915090;
	b=2w8TrXkwzSC0PbBMuw2M0Z6WM8h7FiBPfB0ZO/RZjkLvFYilYW9zMSPqsRbufDF8YVmH
	 YvGNW+cV2JSE+o4Hi81R1vwlCboP+gG30N3iaht/In5GXgrZ9Gf7MMOKH9wQq2K7QIhUa
	 +7xS7KIYc4qxH8CuAqV/8gD9HE9TpTKVr4ZwjEv8UjGey6EckfrIEu38knrNTEyHY75T6
	 03oh6y5BtkkyObY/zvxiBIXFmG9XHZVCnbSOz1+eRvidaqskDvVTlh5M7o/+Vo7ojhJHp
	 nYkI54iFbjS1vKvKNbsBzIPsDcf2bdOQYdWHUC3Kb6V88/bJB6n7ykO0FOY+vFJQEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qv9m2Wt1kSJ8SQxsGrpGwooM6l6fynAW+ew1dfTUykw=;
	b=dsVGhsTsPMHAxuZorntnp3onKrFSO512BxMrjKq7RJvWz1Ebt8GKiai0WDjO6SBaIbmh
	 lVnQ//WOk/J5i/Hx5BudpT9tME/MsZZyaz23hluoqEhovv0uIsUsLN2jstVwI0lQB4v/6
	 Ks5qlom1kQc+HJoaFxm+aoi75iNOfW1fnNHrYWrOHEzizVnxR5Aur8QsdioWOBpoBmIT/
	 cuzQQQluVZXJw1UNckGAVmbqCEB4dAI6KU2/g2g2oj++3hxore8K4KHKgtDGS/bph0CMI
	 UJJpwgOG/Hm46XtU+i6VEp5nxEKPtk6WfnQcxOEAuxSv0o61SFqZVAH4XTWqghtWcJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXS8ukFJ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82685606A334
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82685606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXS8ukFJ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso8142639f8f.3
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 17:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915089; x=1796519889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qv9m2Wt1kSJ8SQxsGrpGwooM6l6fynAW+ew1dfTUykw=;
        b=OXS8ukFJMy8mhXnfSwyG34ML3TYUQQ/8dWIPfz1CFHQDXpPmkARwYUFKKE4Wnl+MPh
         udrN0eUAGUvbpDxykSTRVEetmDWKa6IyLuEc60DdeIId3wwrWZZMviheLPvqPkAJxb4/
         4JK3PSMf2tu5LcewDc3TBLdXpraEpbq0lnMuEjt3MQeKSxiw/2OAju/YNojedmh13dNa
         J6MQ909B8ypX3fjRVakbGTZD8TymANyqb+/UA8doG301OFHzG6+JytV7BtQ3+Cgl1vD5
         caNeLfY0Mx4I+P32UR55k+jkeSO35EGTcpuYG/3HvVKwf8UFOrOLISHPyjQC4TJMKMQn
         tCXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915089; x=1796519889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qv9m2Wt1kSJ8SQxsGrpGwooM6l6fynAW+ew1dfTUykw=;
        b=g0/txVkEM+WcfSUZ5H+1Y3SpVpzQRf0ur1Iw3P7zxwJbDpLBSC4GLukdwYmo5HJA5e
         yJCkRuZ47Gy3vkw4XUWwVHzCJMW+xthk/4NQLvC/hwkkaXMK89j6mhxzinnRKhMWrSbX
         3z0F2yjKt/SihV93iXbt6RRgSZA2K0vgEzrmhOPxgBuJYxx/GguZIb4TwJNSTIue2GqI
         QqbvzndYcg5jMYlp2mI2AXL3l3AOJ0z+bkkBNnUV11FayzybsyiKDrE7oEVdg3gpZ9QT
         EbfqOrS1mIDuZDXQ4+oUUSgVFnOv85wNAh4uKUlInhF66wB6DkzLWpNE021oIh1faMdl
         8wdQ==
X-Forwarded-Encrypted: i=1; AL+hErET5hodQpl+2gXcDc1x/voEEWaYGmShBAra0d2PFYZxQhaxa5EO4LE267JyvtAdR1xGgfKZccM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jKyR1eKe7q04LGoP0ms/1sNo60F6tKQgw/Z25GlzanvCFAblZ
	A/mww0yoCyjpCFGefzBa7Hm8NZhZ+Z1GrI/6nSNHcwHXlwW4RFBxMUhW
X-Gm-Gg: AZFdTZeK/TVK68ejgnA3kGNXqN6EPqIUrtk8fUeMtdqp0rnR50OV+EpirrGzrLxLl/7
	gy1KjcCjBSL4VGqsRLnUwIk9plLshmRgkDRj22jqtliqoU7T6B1MuQZ+H00GGJo/JqB2yDm5g2D
	B4YbX0+F/qa7By6NDI3HRVqW9M0NRNFHexQT5fOKemB9JsrnvFWiw3cIhRSb0RdTMz5fqWo1rjQ
	yHjCa9Z4EjUML6RZtTtLWII/ZJgjtZGVxjpvCG8ywVmX7OAFt3RyUkQWAf/jggMHhoehiLZg0Re
	0To8WMzsDVCIDrRG6CHUTTyNhrc7RPYjabxTa8ARVyb1kj0jczf2htmqROq7mIJXeZBpdzEO7hE
	6Oj6T7MfeW7bwIeANFnB6N7pi+erGuJzL3k73G51gWDuUFg4DiDT1tiX2HHaUyhDorujoZnysA8
	gxMERzQzBK+DCZ/ygfkrZcO4/TjUZDYz4jcPLGn4+nwV8cNMlGpOrdk2fKVlXGQwhhI/Gmyvw0F
	7AQ6sHb417u20IL5b91/HGhiwgwxXx54R+3E9X5o3hnfF8PlrxwlNLoMqhCBIITYXP/iVetjtAz
	Qz5QyMdi8f2YGhsimB3YQrAV6OLXRUD7Ra/Q1T7rQpnXeE4vLsh4BBvTrj1UJJ4PL2Nhk/G1df4
	=
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr53415983f8f.6.1795915088779;
        Sat, 28 Nov 2026 17:18:08 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:07 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN
Date: Sun, 29 Nov 2026 04:18:02 +0300
Message-ID: <20261129011802.1025539-3-vlwwwwww@gmail.com>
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

q6asm_dai_ack() sends one ASM_DATA_CMD_WRITE_V2 APR packet per available
period in a tight loop.  On SoCs with a small SMD FIFO (such as MSM8916),
an initial playback write burst or a buffer with many periods can fill the
FIFO, making rpmsg_trysend() return -EAGAIN.  q6asm_dai_ack() currently
aborts and propagates -EAGAIN to ALSA, causing userspace writes to fail
and playback to stall.

Move playback period queuing into a helper q6asm_dai_queue_playback()
called with the PCM stream lock held.  Handle appl_ptr wrap around
runtime->boundary, guard against appl_ptr moving behind queue_ptr (e.g.
on SNDRV_PCM_IOCTL_RESET or appl_ptr rollback) by requiring
avail <= runtime->buffer_size, and stop cleanly on -EAGAIN without
returning an error.  Retry from event_handler() on
ASM_CLIENT_EVENT_DATA_WRITE_DONE under pcm_stream_lock_irqsave only when
snd_pcm_running(substream) is true, so queuing stays serialized with ack,
stop, XRUN, prepare, and close.

Fixes: e386c2cf3df2 ("ASoC: qdsp6: q6asm: Add q6asm dai driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Bound avail <= runtime->buffer_size to avoid wrapping to
  ~runtime->boundary if appl_ptr moves behind queue_ptr on reset or
  appl_ptr rollback (reported by Sashiko AI review).
- Take pcm_stream_lock_irqsave in event_handler() and check
  substream->runtime && snd_pcm_running(substream) instead of using
  prtd->lock, serializing with ack, stop, XRUN, prepare, and close
  (reported by Sashiko AI review).

 sound/soc/qcom/qdsp6/q6asm-dai.c | 61 +++++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 13 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb..b2856e7a2 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -179,6 +179,40 @@ static const struct snd_compr_codec_caps q6asm_compr_caps = {
 	.descriptor[0].formats = 0,
 };
 
+/*
+ * Queue the periods the application has written so far. Each period is one
+ * APR packet sent with rpmsg_trysend(), and a burst can fill the small SMD
+ * FIFO (-EAGAIN). That is not an error: stop and retry when the DSP hands a
+ * buffer back (DATA_WRITE_DONE). Caller must hold the PCM stream lock.
+ */
+static int q6asm_dai_queue_playback(struct q6asm_dai_rtd *prtd)
+{
+	struct snd_pcm_runtime *runtime = prtd->substream->runtime;
+	int ret;
+
+	while (prtd->state == Q6ASM_STREAM_RUNNING) {
+		snd_pcm_sframes_t avail = runtime->control->appl_ptr - prtd->queue_ptr;
+
+		if (avail < 0)
+			avail += runtime->boundary;
+		if (avail < runtime->period_size || avail > runtime->buffer_size)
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
@@ -192,6 +226,15 @@ static void event_handler(uint32_t opcode, uint32_t token,
 		break;
 	case ASM_CLIENT_EVENT_DATA_WRITE_DONE:
 		snd_pcm_period_elapsed(substream);
+		/* Push any periods left behind by a full SMD FIFO */
+		if (substream) {
+			scoped_guard(pcm_stream_lock_irqsave, substream) {
+				if (substream->runtime &&
+				    snd_pcm_running(substream) &&
+				    q6asm_dai_queue_playback(prtd) < 0)
+					pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
+			}
+		}
 		break;
 	case ASM_CLIENT_EVENT_DATA_READ_DONE:
 		snd_pcm_period_elapsed(substream);
@@ -321,20 +364,12 @@ static int q6asm_dai_ack(struct snd_soc_component *component, struct snd_pcm_sub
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
-		}
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+		ret = q6asm_dai_queue_playback(prtd);
+		if (ret < 0)
+			dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
 	}
 
 	return ret;
-- 
2.43.0

