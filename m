Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147668;
	b=aDO4hLDu9l5khQhrznG7WHQPBaeu7ExN+D8WoYGvqiMNqPKiKGjddxhf0GaoJscHXd8j
	 /Scmy+IQQ3WVXMbCfeu2nD8XJINr+kF6P67rlKyITnUg4xsFiwXAXGqUEFhrMDyipzhGl
	 SlQEup2n+bARJqOZPwtkfvQVXECYPnUkUOJOT7uMCgDBbmvR/qLBbGO5YCaJmkNLl8/O8
	 1LpWpslP1DVkYZZKs11piYdamqmrfYRCO+7TJyAht2/u6you01LyfRPPYGYjrvA7bRqxO
	 v8kBigu8O9Lz6KG4NO9fQBWcyajRCItzu8V9Nhx+CSyQ46UTqiePPotfCmTkPmNcAcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
	b=Aud4+OZ15dYsHuAWTEdlxf6FVuhq+GeKyC1iI94HMJyAW1BenMtZS516d6Nw4Idoy278
	 rgVf8nT5g/52cDQ08HFxd/SLLBkMYeihybK+oWsG6vYsdcNpZmezPVNGAIfEEG3wbW+AW
	 9BLLJrKhgzitEpy9COc3oBdz/GB+x1nEIl5YuX7nq+0EhbJgfVyIiTw0dHJ+0bON+zHCv
	 MPi+JXcQVInndkNkBNp1b8YqkPotFX2VlGW11Rlzb0m8Y/vAZ96nblAHNkr8FM6YLCo9Z
	 YMwDmGzv2z/fzfUlUDfI9AdRYElfMQm9roU6t6sSQUgWKWfKW6WBp5HnHpdKGHU4XFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5uklQKH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB5E606A331
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB5E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5uklQKH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1249635e9.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147666; x=1797752466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
        b=k5uklQKH0izc3RvD3qYXgt+2IJ8GFPCbMVku69X1Q++cyHVvCYjINuYGsRtag8WkyI
         gfMg/A18sGp1fr3VK5QhcqUT2i7thJSNJs+y3AlO6NT4PidREvP6w6hArSoeZzqK0W9p
         kKciZR19rhHZi6xAdqM5BrdpAbDIKZq+Myg0sI7mwsjz72PJ94ZsPt6FwHiw/f8RHpd8
         jy5Cso8L2Z2twc6JgiJaCKC9LAlTX4bwy7lSaS09SwUAQxNWfgWh/AXznp8ynULojV/T
         jPOZzyxmHY9MEFbfE+qYUhxd7xXAGhLnHpco3wVTVmKjfkwYow+1rrgRpJzfZupXqSBP
         7/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147666; x=1797752466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
        b=qoRDvZOAwAWi2mI79EiQbcHagbCkQoNdgn6aVtRZQhr1FhkeNnQ/d2NxVGhStC+nUe
         EBJNodTxwZ6UMgT/ws4RTSFV9kQ3WiWgHxhUthmVTShUKAwBR0ZHZ4nUwn+ZAlyUAC65
         yt5Nd4htsiEGpFTBkw7mOKD+9iKlK/Wqh3xklXPvrMn1mfr+ePJtBo3KiT5rIDnMLvE2
         ATf/PGExpZV9F114X6bcIRgzLtX1HdYc/Rt3NYtP6Yp7tPlKUluJ96pjIe6aifUn5PCK
         ko6PqKP2rKIR2JQanUnRjiSi6/fnT4g95fg3Euna1qeVR12xwQgy59vS5nRz7CTTccTt
         gYXg==
X-Forwarded-Encrypted: i=1; AL+hErHlx+PP1HwbBefZtIp+ZojZgVb3zoke6t9r8JbYYN76WwQsOU/J4iShr9YWPZ84t6zbeJeJXK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XYu1pF1xt9M0tpymUcjJ/AERbqq8VC642gB+SCEodmTg9IKSZ
	b4vQQ9ZNcKLo5SsiWDooldP3YqCDQX1NwdYUhXtiGU7C10XaEWE1Cylu
X-Gm-Gg: AZFdTZcUnNXcGFkQq39KdoW+p8d+4BhbHEM41jcsUxhWv2HbZaKyezy9zkhwTEqLEl/
	e7dfHDjJln47oBaGbUevqtqwkWbRtvYzJYmeJ/AnZdWi5uaMT0EEUsIeaoPQc7ghJRxzeuLrIsE
	FzMb609YrwpZfeo6LX00jWtRHEbievpMNTsRisgaJd3TrrMaW1Ay0tQi2rzWnBvTMhJMO04qoNH
	17KdLPn8wzxjkbF1gurc3U+Bux0m/kwhmEO2LmsfB1HZIXDpXf843YK48uI4BEiG2CO130Gmy/U
	bUKB8aGNlmjvFo6Q+0Qq2hf7dUdCAvmCIxiqqgu4jz1Ym4d8SR3msqpyQexJNcUY9IE+hj5CTS6
	mShpTtp7LLZ6R5n+LrYcnJoEXHm+3Gi2ij8SnkCMzYTo7iq4xY0vWnFZUfYA+z5itJBLk7vIj4Q
	PBkXY6vh6s/1NllM6H/2IkEHzywhOfI9IjWhHMWN3X1KqBWBuK2BsjSAzXCRa6rjW8HhcnAi9Xe
	vYLPlIb/48g//zdTLhhcrwpiBPlrouFJaTpclfkq3E+LQwf8aUDGMFD/5B+1mlKTP71fzpFts3n
	DtrNF1Zdls/5Wq0Y8TFByeDbrcYdDCW0KUp9HaU=
X-Received: by 2002:a05:600c:548e:b0:4bc:28aa:96bf with SMTP id 5b1f17b1804b1-4bc34d43fdfmr64659455e9.23.1797147666267;
        Sat, 12 Dec 2026 23:41:06 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:05 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Date: Sun, 13 Dec 2026 10:40:33 +0300
Subject: [PATCH 2/2] media: vicodec: complete the buffer object in
 buf_request_complete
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
Message-Id: <20261213-vicodec-manual-complete-order-v1-2-42e8e1d5f328@gmail.com>
References: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
In-Reply-To: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2413; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=PTJwsBqGB1DGBbnE0D/ivpAvTqKP2Eg4iGFDKVq2HJE=;
 b=owGbwMvMwCX28tePZyJFS20ZT6slMWTL+XCsYvH7fqbx4c5yrROyt49/3x1/d2LZ1tMr1AMn2
 26T+xV+sqOUhUGMi0FWTJFlraK/00nBnpOPb2wwgpnDygQyhIGLUwAmYuvOyNCi3d61nvuFZPey
 n83+v5KLnD5N6VRovsNXeMJDZKmtdhwjw+JTpusVdvnI1Nxcx/Nv5ktvjci2sGCtvxoBBu+DGzS
 KuAA=
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

vb2 calls buf_request_complete() for a buffer that belongs to a queued
request but was never queued to the driver, for example when the file
is closed with a request queued while the OUTPUT queue is not
streaming. vb2 unbinds the buffer from the request only after this
callback returns, so when vicodec_buf_request_complete() calls
media_request_manual_complete() the buffer is still an incomplete
object of the request and the request core warns:

  WARNING: drivers/media/mc/mc-request.c:528 at media_request_manual_complete
  Call trace:
   media_request_manual_complete
   vicodec_buf_request_complete
   __vb2_queue_cancel
   vb2_core_queue_release
   vb2_queue_release
   v4l2_m2m_ctx_release
   vicodec_release
   v4l2_release

Leaving out media_request_manual_complete() is not an option: the
request would then never complete, because unbinding the last object
of a request marked for manual completion does not complete it.

Mark the buffer's request object as complete before completing the
request manually. The unbind that vb2 does next then finds the request
already complete.

Fixes: d14d93f94076 ("media: vicodec: add support for manual completion")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Gokcay <mgokcay@gmail.com>
---
 drivers/media/test-drivers/vicodec/vicodec-core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/test-drivers/vicodec/vicodec-core.c b/drivers/media/test-drivers/vicodec/vicodec-core.c
index a910d69d7465..a94814b60ff8 100644
--- a/drivers/media/test-drivers/vicodec/vicodec-core.c
+++ b/drivers/media/test-drivers/vicodec/vicodec-core.c
@@ -1688,9 +1688,16 @@ static void vicodec_stop_streaming(struct vb2_queue *q)
 static void vicodec_buf_request_complete(struct vb2_buffer *vb)
 {
 	struct vicodec_ctx *ctx = vb2_get_drv_priv(vb->vb2_queue);
+	struct media_request *req = vb->req_obj.req;
 
-	v4l2_ctrl_request_complete(vb->req_obj.req, &ctx->hdl);
-	media_request_manual_complete(vb->req_obj.req);
+	v4l2_ctrl_request_complete(req, &ctx->hdl);
+	/*
+	 * The buffer was never queued to the driver, and vb2 unbinds it
+	 * from the request only after this callback. Complete its request
+	 * object now, so the request can be completed manually.
+	 */
+	media_request_object_complete(&vb->req_obj);
+	media_request_manual_complete(req);
 }
 
 

-- 
2.43.0

