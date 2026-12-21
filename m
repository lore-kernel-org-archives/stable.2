Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816132;
	b=q2qbNpMXEWW1qxcwi2AxXBBAUQ9vzlvpZQbRE+1N1OFjHfANLldoDV3np7LE2X0yKj/9
	 SlxkgsS4NPOoCZhjRwYAWfITq8d9d2iCfCZGbfIuvkXMgzuNdMjXyKBE7HLUDSoy7bHjE
	 xQb05VRHQ76iL6FHt8eG1oWkoHr8jBTAgutrJLntOXFyvnVQoRrlPMM5TL+Tu7EoiKla7
	 g1pyyMsf2DvpKfdUT0Vou8WCEWCnAMbm/hmvB/umQu1h8C73zVF5vdyudPtxMQlkh71LC
	 Y38avqGQbsxg/+1PF3vqqGfOS3BVbBL6lCIB9MjinIKOA2rQ0TiSPXLzqoIV6SZgkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
	b=AxRA/g0TOnzEW0hiH8cxrMZaE9rBfF6z9X9O/6L97G70IR4TtWPsGoRMETAxtgVgUVhH
	 w98IWdWKxddHV7LVs+cdjSl9X9Gr5T3ZH0+dDRWn7zvdZsQeZo7v9uFgJJinKLvXrO7if
	 8/1o3OVERcVksUf+vJWYdLzngkiwOJl9c9+qreZnDD5zOlkb41n7v39Jdt/bTkktA0Kju
	 CWLDyfaFoO8Y03h9Jl/5LXmaCZ0SHrCcY620zVkgRMyuANdPCRZHK5Q4oaLDgLpWVN+39
	 fy/PVUfBORF8dSVEczF4JBEkA/KqMHnxJqKRoxU8l/b4R1v/iPY5j0PeCcQ4U01sCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqqSMbRJ;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466F1606A33D
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466F1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqqSMbRJ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952863b7614so178130185a.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816130; x=1798420930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=HqqSMbRJiwCr1ilEpF7GQAm7wTAmbksxGcLM06LhVYqAIM3ALnokX6G5TRykijq6+r
         RG1MaLfuG/Q5ePhU1EC9mdpGrvWUACLRrBygxhYzOEKlP4TXC4cG03vJ2FNAe7Q9cal/
         YmCD7gpIjFj5lkGY9HUvzzUDoJmKeb7ltGLNATzTGAP+xfcG4MsQuFQAROWqiZ8s91e9
         87uyQgKXjZQ3KFD6LoL8qZc7X2Tf8iMlo7M6RzOPHAcO47tebY7rMHGRAaeY/JRwwOyP
         f4sdOZ7q8krOQtx3QzY+axbQmFF7UvXHD5r48IP3n9IdiP0QjecN10SpUSfJdHppWz0b
         sYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816130; x=1798420930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=dpT+9NS4gXXsHKWMM/r+r518MkeG+Nh1weUVrZ7TNoF5mndzoFlu5kmG/LvKQbdnz+
         LMp5IRU4ZC1b3jDiYmFH5sIiYERwI/XOy4x+/iqmFDroM7XguieYBQxnm4H6o/XmAOPC
         L2bTdsEeQzbT8G7MEmfA01MRrSgtTdiSOnYEY+qD2KgHvlezCyCYKjc6oc/Xbl46qx5X
         c1HjuiOLmOsqmL9g/SnBTzkUWdMVvDFSODM7YLFcD6kv/dzn75ROEJJn+AKlOo2eqj6C
         D5pNOI6vyVYG542bS471J7Wv7h8qMv3rZ3jwZly6al11p6g08h54T8YzHzCo6r9EK/e6
         K7DA==
X-Forwarded-Encrypted: i=1; AL+hErHUg7wsxbQKkUhF76G+Hlm0w4wXwlNjTmoIqivdtnpraoRJx93FmJFyqRQgWmvHOBnmKZvgxDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH90STa5mzJjDvAhqpS970OaJxL8if/4t9Emst46uGhITX6Kn/0
	EFtNDExLDF2O2xpEXhEZk75LyCUbIH+CAZZcJAHcYOOazEGuiwewqycF
X-Gm-Gg: AZFdTZcwmkx4nvO2g2d/VCD3mgdQyIgXG/606B3qJHUTjc3nY+ivDIi/CNAY7WUecqZ
	UzJugmnj+/rJsbaOW1207Wy0fLbecUPdtL6/QDGsjahVP1xxaoQPEV6WQef3Ow+noSa4G7cOzE2
	Mw4SjM1l7eokiVnslukpq21eh57S/Z7k1J1vArV5fv4lrnEKmU3pa8NUDR0WehbArY1yvfef06u
	EkMTdlBamQz1jahQkiWs4JHTexMoOPBki5G+hI9neY+uF/3icXj17DCEG3yd33S2HplgbOEDDuw
	q3yqoi14i8ozoXVefpn/OhviTFws5UrBZgPa9vxPKOXqC235JIugS1VsoBk6B/aTarVHcrYi4Bx
	y11qkcGiEn9ZSi6YJ2CXoweH7ZzSofvG5EYarq7kQ5kGB+BMf218a/fO0HE8KqSwKJc6XSk77tD
	RA72III8zeB/oLHyCOa7Q4CKWITQQz29A0aMfKgDdgIbT3tHqzEX/TvQVVGvYcia3I1kOtnli8v
	wB7/kkZpHqc0xc5wSv7i79WEVa70aT1j51Va5swXwJ6rf2UrusIjvyBT7gF/qVSYEG9bNbfyo1T
	1c1cKbSH2Yi+Wm0qKnmQzJI6+WRNlcE6MKSOggugZtJdal+ojWYbljDCj8IJh3Vcf8t/O2LxXoS
	ta1fJbSl10SVFx5bWJT80cC7LcB4/zA==
X-Received: by 2002:a05:620a:40c6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-9520c326267mr1086407685a.79.1797816130108;
        Sun, 20 Dec 2026 17:22:10 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: stm32: dcmi: take dcmi->lock in dcmi_graph_notify_complete()
Date: Mon, 21 Dec 2026 01:21:56 +0000
Message-ID: <20261221012201.22580-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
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

The video node is registered in dcmi_probe(), but the source subdev and
the format state are set up later in dcmi_graph_notify_complete()
without dcmi->lock. An open() or ioctl that runs in between can
dereference a NULL dcmi->sd_formats, since dcmi_formats_init() sets
num_of_sd_formats first, and dcmi_set_default_fmt() can overwrite a
format that S_FMT has just applied.

Hold dcmi->lock while the source and format state are set up, and read
dcmi->source in dcmi_open() only after taking the lock.

Found by static analysis.

Fixes: 34f8d704a32a ("media: stm32-dcmi: add media controller support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 33 +++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 72a9170e9..2c7d30250 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -1527,12 +1527,14 @@ MODULE_DEVICE_TABLE(of, stm32_dcmi_of_match);
 static int dcmi_open(struct file *file)
 {
 	struct stm32_dcmi *dcmi = video_drvdata(file);
-	struct v4l2_subdev *sd = dcmi->source;
+	struct v4l2_subdev *sd;
 	int ret;
 
 	if (mutex_lock_interruptible(&dcmi->lock))
 		return -ERESTARTSYS;
 
+	sd = dcmi->source;
+
 	ret = v4l2_fh_open(file);
 	if (ret < 0)
 		goto unlock;
@@ -1845,6 +1847,7 @@ static int dcmi_framesizes_init(struct stm32_dcmi *dcmi)
 static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 {
 	struct stm32_dcmi *dcmi = notifier_to_dcmi(notifier);
+	struct v4l2_subdev *source;
 	int ret;
 
 	/*
@@ -1852,47 +1855,55 @@ static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	 * we search for the source subdevice
 	 * in order to expose it through V4L2 interface
 	 */
-	dcmi->source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
-	if (!dcmi->source) {
+	source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
+	if (!source) {
 		dev_err(dcmi->dev, "Source subdevice not found\n");
 		return -ENODEV;
 	}
 
+	/*
+	 * The video device is already registered, so serialize the format
+	 * setup below against open() and the ioctls.
+	 */
+	mutex_lock(&dcmi->lock);
+
+	dcmi->source = source;
+
 	dcmi->vdev->ctrl_handler = dcmi->source->ctrl_handler;
 
 	ret = dcmi_formats_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "No supported mediabus format found\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_framesizes_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not initialize framesizes\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_get_sensor_bounds(dcmi, &dcmi->sd_bounds);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not get sensor bounds\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_set_default_fmt(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not set default format\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = devm_request_threaded_irq(dcmi->dev, dcmi->irq, dcmi_irq_callback,
 					dcmi_irq_thread, IRQF_ONESHOT,
 					dev_name(dcmi->dev), dcmi);
-	if (ret) {
+	if (ret)
 		dev_err(dcmi->dev, "Unable to request irq %d\n", dcmi->irq);
-		return ret;
-	}
 
-	return 0;
+unlock:
+	mutex_unlock(&dcmi->lock);
+	return ret;
 }
 
 static void dcmi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
-- 
2.34.1

