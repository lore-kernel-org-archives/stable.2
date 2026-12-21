Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816130;
	b=WyXh242Et0WsB0bByFWQtyX90gLZNxa9SUeDZl30LyeWBCVJVJ+NweV5H557x1H40BCQ
	 1Ryi+CI1pw4WsXC4T+Scryrn6RrsWjQOWjlGFKJD37HxD4OflxTfiYa1eX+uJobB2PMu9
	 XVKb6PvMaspf09/GjSe23SNj5aXic9KKZTJAuXykeUPYUtsRLl4siNYEsnEZjsvwcLCl7
	 gBs2o+YNONKCwiAYTTGIPo3GV5fgFnaZNKunHQ/QV6KoXURxzI0Mb/4ma4nt8HBATK9vT
	 GsmOng6Rp1Ij1AV/je6WbaO4dWL0LHUg4XnU5l/cEJRO84zkdZLs8Rnp9xlZOZl3Yfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
	b=qBtlLbezlzj2mxCGUKwCaWXB+JAPK4GgLw1WFGMfuIS+2Py3leDLkC0FNhQJcZjafFU9
	 07g0FwM5QPk+UfnIzXMSVKFdGf9QxLnMX3R9fCtz+BltoNJqEKMGy1ENhlCtPzyh6JeSW
	 c9zDt/wWSV0clwfr/6vfsJmpB3zr/csXm7zA08x+wo74WC9cwNgXFC4hlCo7phzbdF7xN
	 RJdMo/TS6EXghlKFdh5TdI9ofBzUUa5ZojJBmnXuCYI8IYguOkSUutabsyjGlXitKRV8k
	 hSgs1iwY/Ti5sTUWYVP7lHHLkBmTQUDm0GbVlwXZqWzrgUvGtZMzjshkALqdsIfqdJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhsyuWot;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF8E606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhsyuWot
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9543c361cb3so36113485a.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816129; x=1798420929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=XhsyuWotE3i2JFkCvdeatrouFW52iCjP5vJHjBbQ24CDes9zP7tCZUWGZvZYctioDn
         /8Ggg3XLX4p8LbAuWH9ESafy0hTFwL+7gnHpJVMIEk3hku+HEXq8MciBrSeI9h28dccO
         vv0DTVUV2hdiaBdycr/lZ0uxc2GvlvWmQfP3e1Fb4VTQubwIWq5XrDGm2l5yaO9U9shA
         oajf3rzayVx2IvCv3GTFST93v9s8oZt158BgoTmMkjpSdPttMJSbWduRs9FPN9ECJaJf
         1DLE8Lt0JQXQA7NOKQOKKDIwZXQoXs862mpcJE2JUW2m+usKChRUWhb8pltiuBBm0JAS
         O13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816129; x=1798420929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=lte3pnqTxrZalo8Bd+yYLYiYuoJgBWa1GkYhc7kIvUN4fWu9wFdkK3xhdgeu9vkmW4
         zhw+3Orm58pyBnX2CmkamX8niWcTZLn/FoEIZw9WJAht/AQxgI/GwBYkDPs2MNGFJE9W
         eipUaPg0DKllzrcGbxGrhL/2o8w2BBop4+ySLrZy9XiJsH8OqO9xDtsINVrjQiRKk3ow
         AUM2kt9wxBigm+/bWWRvi0T3P7w9jVpMTHTjokgt6tRpQrmm7OBCN5aYfKIMaSt+qi5e
         sLgV9EDvxkj0ncvnHFq2sNXqVKhhPah3K9gR9OSH9WhXvpSJ8QMwrWXJ6b3d3/I+0AMS
         MdWw==
X-Forwarded-Encrypted: i=1; AL+hErHRtXz+avU9Y6wdYu0JoX15MLEkG8TfZQ83ULeTcDsOPYPyFzpL31ZYVmgnTnXESsogGjtCd38=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKYUH/S+KyvUyBqrzADTve7db4ApKjKv+52ErpNSQndudrTMQ1
	v4TD2UkIY1oNXtu6LHPs3SdmFPvqV11GS1IidgnuMcHL+Ca+NwW1++ef
X-Gm-Gg: AZFdTZcfVMMBRCaU33+ONknaAOePZaQMiBF3TnU+QygtNn+P+NC1aju2wCwXod6L2Pz
	sv+J0vWAfG7u+wQSAeWxePlZhhGO+2p50VNxbgNCb9syQiNwg8uYsu6YQaRHRvgZBCxUJ1r+zXe
	WEhDS9o5g8/SWr58I9zjkiTTOq3A24EMUNGkgO3rS6V+66uMXj5pqNhQB03WWV2KTUXNuHuWUWU
	gQtlKLvsOpSeKuTg791zqqUG6sMZFDSpTU3v5IXn5FeZkv8lIIMY6dZlYSaGLcqm/fLWaZUf2XN
	8Se+z3EzzZAd3orpC2q+CtjZ4SMTnnyHaOKbyyQKSs7ou17434suz7Kn1oqFIsMyrGgkoT2mJar
	EvEY/LdmuWjN5G5AI1DHX18Oq1MLo9/XGnt0iWGwLEJuWE9XFDgIiNHRl2WqyHu5KMVHGxKKvKF
	3j29xNW/AuE8mCbOx/XBgYGFGBlG1zO+ta8H8DirFrmOyfD3vZfWiwOk8KmOQl+D+ZMsYbNsv9l
	Z0S0JNKOc0EI3JhY8vs7zuJyShKUne2J7fQZhvhLfgTMQRU2iMe641FeNLbwjnc2rwaI5gETC/5
	XaM4RwW5WKVGU8DZgU9EFUwXTFLs7l7y6N81K5o2bVjslNIMeXffA6IN2FUIuIsArh9XFuOnbC6
	22Nd7OqW/nfuCOJ2qaHcJyUq+ZnLVMxZ/BTVWkPCWY6jU8Yr+RTE=
X-Received: by 2002:a05:620a:4005:b0:94c:b159:dd2c with SMTP id af79cd13be357-951df239c05mr1110474585a.81.1797816129457;
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.08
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
Subject: [PATCH 1/2] media: stm32: dcmi: wait for the irq thread before returning buffers
Date: Mon, 21 Dec 2026 01:21:55 +0000
Message-ID: <20261221012201.22580-2-gyf161023@gmail.com>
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

dcmi_process_frame() drops dcmi->irqlock on the MDMA path while it
keeps a pointer to dcmi->active. dcmi_stop_streaming() does not wait
for the threaded handler, so it can return that buffer to vb2 while
the thread later completes it again with dcmi_buffer_done(). The
buffer is completed twice, and the thread may still use it after vb2
has given it back to userspace.

Set the state to STOPPED and call synchronize_irq() before returning
the buffers.

Found by static analysis.

Fixes: c1cde6574715 ("media: stm32: dcmi: perform all dma handling within irq_thread")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 53857f1aa..72a9170e9 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -934,6 +934,19 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	/* Disable DCMI */
 	reg_clear(dcmi->regs, DCMI_CR, CR_ENABLE);
 
+	dcmi->state = STOPPED;
+
+	spin_unlock_irq(&dcmi->irqlock);
+
+	/*
+	 * The threaded handler drops irqlock in dcmi_process_frame() while it
+	 * still holds a pointer to the active buffer. Wait for it to finish
+	 * before handing the buffers back to vb2.
+	 */
+	synchronize_irq(dcmi->irq);
+
+	spin_lock_irq(&dcmi->irqlock);
+
 	/* Return all queued buffers to vb2 in ERROR state */
 	list_for_each_entry_safe(buf, node, &dcmi->buffers, list) {
 		list_del_init(&buf->list);
@@ -941,7 +954,6 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	}
 
 	dcmi->active = NULL;
-	dcmi->state = STOPPED;
 
 	spin_unlock_irq(&dcmi->irqlock);
 
-- 
2.34.1

