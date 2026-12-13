Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147666;
	b=E9urqMSpmWtx29vYe26JzH2bp1yaul3ID5ntkzeZuly6UUN6r4WW6pN+GIWsCdIY/5PW
	 auztfobDn9q6FTIpPy44GDUytfMpd298mSb/kjlxAFAAw1U+8knoaVjPtv1qdM0beN/gp
	 E6zY7NDfezXBpQIFVqDT5DP3y0f1ybNp0NvkEXHtv8LH0OQAFxkfCfp28N8YYrV3IT7Xd
	 Tu13miTmG3k0mh1HYjnO5ukHktYC14X5v6PAlc/QhDxXwGQsTPXXt6y+pLbenijdTUq3Q
	 W+sQ/Vq0tye/aCRkeOGOVCPIREJAdBoTNYbKNVaCchUhW/LYqpIIsulQhZwqQxxYDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
	b=2+CXBnGwz4I6JLMeQMU7Ffn5Lenpv5b5SROwBtLnbJcVkic2NAo6CfJlfCoT3sX62GrJ
	 f1T8ANJ1fLEWW+0QS/ESWPwIFp29kNSEWt5XJUh2yWOEBp62jWe/9LjzM0ahWebtrp7z9
	 F5I1puOvCB1F7KWWUhj+VFEuff8VNI3oNgNaczUhLLM2PqSrxg3DZHHxR4BFCnI05hsCk
	 pAmBEJaxguO184NxyzvD8gUJvCFvmetq1wf+F9yQh5GGCo6UOwIfS3dD+m7LHwVkpVcqo
	 i1Jl2D+fjGXRsqDKMsCXaMa1YiWRBxqBP9qYYcR1FnRnYcNDb1q5224LjmPHNp+veeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIdQ4+aq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDE4606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIdQ4+aq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6214935e9.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147665; x=1797752465; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
        b=yIdQ4+aqEkdhqn0e91O1xLsGlxTVanQQf3bjt36SP/0n1Iqr0zWgc7/AvpjooEjMaR
         xI0q1hq/EtRj686pbDkcKrwuYynXgO/j+OA+WBHjzvB6a7G7s51Sqp4HLqIL/m1BbBii
         YnIxkvOomMInIs2pB1a+otkClXfaAyhHkd7S8LTFilMmyRo36SivHG7ZcuEEmZtAU6iJ
         bnQmdQC7QFUOyGcFnyG8T/WDSGcBfsLbsgVoEVOdWnLMcfcAfugfwiNY0hTnUXisdeut
         i2b/E3gqWxNReQiE1aIpg8iinW3VASA1MAanwFe7POTO//emjaL0r756cyvlYQ13vxIw
         cgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147665; x=1797752465;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
        b=HTYP3+WvEqAaXlTUizaOCMPlp4nlirYU64ZM1b9LlGbMHp/PEFJc+KrLo6VnA2V+Cy
         a7RLs+igij58RENXIQBmf16VFsoOqYrByIV/A2cAMxfzPXBCpSTJ34LwEF/MD7KGEbve
         84ayuGTEoPzm0VpO+ghoFsFzhRWqifq+29nFSFCRTAemJazIHyQlTxPs8xVa93lxX+lV
         WqvKizoUNIzI/LxmYXpV5FFZVb/0iSSr0AVbQkGInPSQ0QfISNJowbL+NGIhARqZwFYv
         JGsUXjsQtB4H6VDHUmbN8DELu2htgJxkuMWVUBPWu7Zm2vapRtBgVnc9jMwRygv6NFqJ
         cHmA==
X-Forwarded-Encrypted: i=1; AL+hErEg420Mt9Lkdhr71YLHrKUy7nNxR4vmheaduC/BCFBzT05xsQD34RtmclB1Wbz1a8lI+2qPWCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mtEK32rOnmR6YDzVvd/CMG8C4cNivn671u/mT5lLb7gnDUn6f
	HnAC9K72mqb6S11eJ/3a43vL3U/kp1Tnb38useHj6SPt6R/i7FLSTcij
X-Gm-Gg: AZFdTZcLbxp+JMg7gTb6IRQYZByuswp4MTwSDv1jtMQBtjepIXKfzEknH5cEMpERV3q
	RTCsUG58nEpCpafHAu4mdMCyMphsRMcuO1BV960FKjxLRWu3CJa0ZP6i9yXaEsET7+VwYuwHUhW
	brORedKqdsWgmd3/fSqfTdpd2Rz8o3IbkoRkNx4o70io4nlZnpwBl6qlFWa752xK+v7ONQk4sat
	/dm3AxjUw2RenSFLNDzehBtkR1j3PKXi7MWC2HKqEcNCREzetDD78+jwsy5x7avUDkQ9wyoGbCy
	/fMEYZBw/czy9jVLQ0KPx09HqRiDmMyP5PU/62o1R36POHGQhx8Ii8BJLKBhHcACawAfd/D5Ppx
	AbvXf5NM4A5N4Wq75SB944SOTZHCCx1l7/pEjCvYNSP7CxtfUwzHr73WOOG+3zI62RSIu0XRGwS
	evzd5qDLx5cVMjp1+veocJ1pdLkZNIKILyZvIXVJAYY+Exc9C2ljy453BHKOxAfdOtTY7d0vlEm
	yglcJJWcC0Rr/tst348c2s5/ny8W+ntHghp1GDn+H1BFhOtfVJkWoEaO4ClC9Da2W7CBJC0aWya
	Kui8qQVGOWpdAnxwfc1Sl2dRJeY7ojX7VloRdR54
X-Received: by 2002:a05:600c:83c7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bc368c4394mr46044065e9.25.1797147664750;
        Sat, 12 Dec 2026 23:41:04 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:02 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Date: Sun, 13 Dec 2026 10:40:32 +0300
Subject: [PATCH 1/2] media: vicodec: return the buffer before completing
 its request
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-vicodec-manual-complete-order-v1-1-42e8e1d5f328@gmail.com>
References: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
In-Reply-To: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2772; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=FUmhDFgFAIlrRP2NXIBKb2yTKiC7lOX72BCWcDfr8R8=;
 b=kA0DAAoW6fr45hRypT0ByyZiAGseTAShEIvU8Gw6n1K8VKgrFNN3KTH+ijtmE5ycx/g6dhZ27
 Ih1BAAWCgAdFiEErSFPQskRjMnj2LAy6fr45hRypT0FAmseTAQACgkQ6fr45hRypT2hZgEAniqp
 kFvKz7abEsx4FjlRR7jYFa8ZHykm5m4qsVg7Kg4BAP9CEA0sskuOo65mRifcHoB4e/GVCXctN/e
 voEM0ekkA
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

Since commit d14d93f94076 ("media: vicodec: add support for manual
completion") the stateless decoder marks its requests for manual
completion. vicodec_return_bufs() then calls
media_request_manual_complete() for each OUTPUT buffer it gives back,
but it does so before v4l2_m2m_buf_done(). At that point the buffer is
still an incomplete object of the request, so the request core warns:

  WARNING: drivers/media/mc/mc-request.c:528 at media_request_manual_complete
  Call trace:
   media_request_manual_complete
   vicodec_return_bufs
   vicodec_stop_streaming
   __vb2_queue_cancel
   vb2_core_queue_release
   vb2_queue_release
   v4l2_m2m_ctx_release
   vicodec_release
   v4l2_release

This happens whenever the OUTPUT queue stops streaming while a queued
request has not been processed by device_run() yet, for example when
the file is closed after STREAMON on the OUTPUT queue only. The
request still completes once the buffer is returned, so the only
effect is the warning, which is fatal with panic_on_warn.

Complete the request after v4l2_m2m_buf_done(), in the order
device_run() already uses.

Fixes: d14d93f94076 ("media: vicodec: add support for manual completion")
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Closes: https://lore.kernel.org/linux-media/CA+0ovCgZDiT-7gRM+VtvwRpjycqDMkB3J6Qp401NyqvVbjMaSw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Gokcay <mgokcay@gmail.com>
---
 drivers/media/test-drivers/vicodec/vicodec-core.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/media/test-drivers/vicodec/vicodec-core.c b/drivers/media/test-drivers/vicodec/vicodec-core.c
index a6d12ab66a0f..a910d69d7465 100644
--- a/drivers/media/test-drivers/vicodec/vicodec-core.c
+++ b/drivers/media/test-drivers/vicodec/vicodec-core.c
@@ -1524,21 +1524,23 @@ static void vicodec_return_bufs(struct vb2_queue *q, u32 state)
 	struct vb2_v4l2_buffer *vbuf;
 
 	for (;;) {
+		struct media_request *req = NULL;
+
 		if (V4L2_TYPE_IS_OUTPUT(q->type))
 			vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
 		else
 			vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
 		if (vbuf == NULL)
 			return;
-		if (ctx->is_stateless && V4L2_TYPE_IS_OUTPUT(q->type)) {
-			struct media_request *req = vbuf->vb2_buf.req_obj.req;
-
-			v4l2_ctrl_request_complete(req, &ctx->hdl);
-			media_request_manual_complete(req);
-		}
+		if (ctx->is_stateless && V4L2_TYPE_IS_OUTPUT(q->type))
+			req = vbuf->vb2_buf.req_obj.req;
 		spin_lock(ctx->lock);
 		v4l2_m2m_buf_done(vbuf, state);
 		spin_unlock(ctx->lock);
+		if (req) {
+			v4l2_ctrl_request_complete(req, &ctx->hdl);
+			media_request_manual_complete(req);
+		}
 	}
 }
 

-- 
2.43.0

