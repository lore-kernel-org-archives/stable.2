Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798201628;
	b=YaGiaywhbETuPIv+P3Cq69pJNIFD4OWvNV7N2eybBoSdEMbWzRS1v/URvmHgpV3IjuQv
	 s960u8ndOgdtDAO3EmvU1qAROa0eAX0Cd20kVOT74y0Ay32vFQBDKMMH0bfhN4/simWTb
	 1LeWZcbg+fQNaxMJmPJ9VB1h014NFbdXDUcrprJcczByr2NusTgHmowIe9bhAkja7R+15
	 eDJS0rOtymfzBb3tMSU+nZd/WorDyFzcILRM0wX7IHhQRk7btKV4xBLS3D/+Z3lOi+SZh
	 q4W+5q3zWZS1j4fMZEhoxCuu3SpEjPc9xkl47V1kItwV8azF8DC+6DiHU8fM3Gu05Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201628;
	h=Received:DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=YYAoPfdwEmrHdpjwCayGj0VTcDXQp+udrJlpHBZOUzo=;
	b=n0e9xbye7/OSGVYNQJzTlfPTWgWPpx5leI4GVlfDWrMC5ZSSrBEa9C8fe0qoxbcrO1wJ
	 SRwWoajh773wzIFZj3KPPkmCFwUuXFy4sX1i4JyOW8CWtczGzNLIwTQm+G+0+Oi99sqyA
	 q6Cnq3mPA0UndTQ3UB/9+OEd10QPJefTBMRnIflryY5rpOSuAd2jRx1CUTVagA1FNinP8
	 vKPN2Bkli6JZwdJeM/UCrV9btX1dBohtWKfcF3Dz3o+HySk5yI5Z2QBg7ga49hFRkGA2C
	 so1RJ9LbhK7DhuuSuTIuSOk0Wj0obxcfzRHH5w/+p8Kg/FkT/EMnAnYzhKYC6M+viKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkYZRefP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A85606A31F;
	Fri, 25 Dec 2026 12:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkYZRefP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798201628;
	b=BSJHHoa34+WKFP30gcxmV6arteTnD33bdZPEyuuuwVoT6ED07E0tENaB6G+X9nSwMvgj
	 3dthkBBU6JoWxCbIZ5JaZBfBTEOsT8LfKefatlzJ8YH2w5Gn4SEfCh6ACaqyKoJl0G1sV
	 HU321Rp+7HnBTd+hHDvmqKxGPp90J/74O9JyrzrI0WrE1GinALhTfrwoGHQrfWx5etMWP
	 q9OB/aisNhn8k+RtAf9LOClU6AlkOqf1as275Zc0jaw9V3cees+nxkuFJVJCLlwMTqJ3P
	 QiU3fvtohEtoGNDrXPuJR8j3cV3mSAYkkbjHOOhwg20frYnhehJ7emRQ/eUo5SNYFjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798201628;
	h=DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=YYAoPfdwEmrHdpjwCayGj0VTcDXQp+udrJlpHBZOUzo=;
	b=LXOVcDChMMPb90XoMhgoQy/frVJArAQnbSsNmXZNBKqmYZg1ERmHtycCBduEu1EK+AY3
	 sLg2kYMHChe1Dl6NQPC5Zhti//NBJW0IjAx6zP0TxCGp+8+SRKFfsc+GSon7cQCP7CPC/
	 NFzFWYa3/bIFcOO98hKoFMaPO9OlKmdRM1+QnpHdOXHs9lIkULQW8RSh13rOfvujZp0NJ
	 bhmqXMDmSZfXNJMna9HEQflltLcpBqaKvYo4admKREv4gsyiyDfy+57UoQr2jYAWymU13
	 swStARN9UySiDsRfYJEPtYYhPXHT5gv1gWN7AhQMw0HiD2syqBc1qFfZuTwwIOBIflA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFB421F000DA;
	Fri, 25 Dec 2026 12:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201628;
	bh=YYAoPfdwEmrHdpjwCayGj0VTcDXQp+udrJlpHBZOUzo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bkYZRefPenOTTboQ8zNMoGXb2JHW5lUTuYN/kk3oG1K/5Bz1cA1U0myMsaKYiH1np
	 A2fTKEyRg0w5JHct2Bv75dRI07rHz5SRwMbs5MsnOXj9tTjbLF5xGI03hCXD1vuF5f
	 ajDcSRSlmR5zBiQpA2lJvZEK0dP759N4y8lClyt/UaD9mMD+baoICsRaSBOwyasUYs
	 cfDNg7pClV45hbbg90ZdODgpKqoKbb5W9mTSu5hHaCpExMt1dxhXgQc+chaXGwGArI
	 e/a/RhTixLyMNC6uyklSJmrLmcc26w0Gf8NvSyUN6+scN1wik2xgzQo4Kyed0iaJpj
	 QWG5hZBVbjEhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4452757940;
	Fri, 25 Dec 2026 12:27:07 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Subject: [PATCH] media: visl: release m2m context before freeing resources
Date: Fri, 25 Dec 2026 20:27:06 +0800
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <20261225122706.352-1-luob87709@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798201626; l=1981;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=EGvlc4+WFbJpgoHivIVday3VeZbnyKozTtCXVqsMXNE=;
 b=sXGkW/iGlWPgGLlPOyzlji3RSJMyPHJaKYtm92pRYWMSPy//EUYSlL1loVEjsDbWhCn4wrUgy
 KtuhtiQGj//DabgtaZmUo5FG/RiilhTZ1d8E+n5q/f78M1BjJUue959
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

visl_release() frees ctx->tpg, removes and exits ctx->fh, and calls
v4l2_ctrl_handler_free(&ctx->hdl) before calling
v4l2_m2m_ctx_release(ctx->fh.m2m_ctx).

v4l2_m2m_ctx_release() waits for any running visl_device_run() job
(which uses ctx->tpg and ctx->hdl) and stops streaming via
visl_stop_streaming() -> visl_queue_cleanup() ->
v4l2_ctrl_request_complete(..., &ctx->hdl). Calling
v4l2_ctrl_handler_free(&ctx->hdl) beforehand destroys ctx->hdl._lock
and causes v4l2_ctrl_request_complete() to lock the destroyed mutex
and re-bind the request to &ctx->hdl right before kfree(ctx). Closing
the media request fd afterwards triggers a slab-use-after-free in
v4l2_ctrl_request_unbind().

Release ctx->fh.m2m_ctx first so all jobs and pending requests finish
while ctx->tpg and ctx->hdl are still valid, then tear down tpg, fh,
and the control handler, matching the unwind order used in visl_open()
and other stateless mem2mem decoders.

Fixes: 0c078e310b6d ("media: visl: add virtual stateless decoder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/media/test-drivers/visl/visl-core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/test-drivers/visl/visl-core.c b/drivers/media/test-drivers/visl/visl-core.c
index 5e9bdd425d4a..f05896a8a579 100644
--- a/drivers/media/test-drivers/visl/visl-core.c
+++ b/drivers/media/test-drivers/visl/visl-core.c
@@ -392,13 +392,13 @@ static int visl_release(struct file *file)
 
 	dprintk(dev, "Releasing instance %p\n", ctx);
 
+	mutex_lock(&dev->dev_mutex);
+	v4l2_m2m_ctx_release(ctx->fh.m2m_ctx);
+	mutex_unlock(&dev->dev_mutex);
 	tpg_free(&ctx->tpg);
 	v4l2_fh_del(&ctx->fh, file);
 	v4l2_fh_exit(&ctx->fh);
 	v4l2_ctrl_handler_free(&ctx->hdl);
-	mutex_lock(&dev->dev_mutex);
-	v4l2_m2m_ctx_release(ctx->fh.m2m_ctx);
-	mutex_unlock(&dev->dev_mutex);
 
 	kfree(ctx->tpg_str_buf);
 	kfree(ctx);
-- 
2.43.0


