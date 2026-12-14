Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282166;
	b=wToGqEl5ZapFmsq53J0IrF7/KdizRyF2DV8GBWrEK3qOPDO5wjUbWAPDmnWrBoStujvT
	 fkA601/xj08KuM9C+pTvXkbbvecvKXHPrtu1rqBvoqzpAzQtbWxiz+h3+11v4NU1/7p9S
	 H89Ni0MQ1tTt7F1FFvlz39hHeyrD4IBUodQHUh/4RlsD1y5q4h8qLa+Eiwrcxyrd7ZFuw
	 tu/o3p2BPZ+wqOZpmQShTsSIgEFplh/pXGZk/5CW/NutftJRY4dfVHoMn+fib6Lm1koSe
	 L0oM+rUE/bWJex/c64hiKVak7mciKy162TJOc6N67oicqMV+LWmcJcK5WKUDgtcnRmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282166;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HjA7QuIMzngMc3OyHM3N+5TU8es7wojG3mSq/Hf1QE=;
	b=ofpGmvMxk+MllCm8MnPrAUZ5PaYNSk1WnOwmmHd5DmID/1Km1ij8fvjp9PnNqdrJt3cr
	 /rr5nEtUR2vOjAsIocMBZnCVaAV6UNdiwKBXGUbHUhBLBaPKo5YVwDwtRq5h5RWPRT7Dk
	 35e6dp/MeNbjye/tMshjkFmKeyYMEs1NtbXz2kftZQK4UD+aFWJbnzy1dDAUesxdmwJ0h
	 cEddmhnSLhZ2VKE/49KcAj+MmwFcaQlnay0QR0zcKV+3sAsYtUQ0ivrht3NRCULpo094A
	 sokVRID+PpCw3mU7FISSZMu9fu+OcpOftBKi68HAunHK9uJnn5aREafAtDlBV2aI79Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtqedDcq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA4E606A31F;
	Mon, 14 Dec 2026 21:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtqedDcq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282166;
	b=WZ4cgICtYCFQXrr/SgFT1cckzxBrPdw9TX5TMkv6Koj9rKRzBAGutXfId6GXZpKevVMu
	 Oyp7mHbYlVu0cLPGl4d6bMexMNlm5C+k1hWlCZuikEoKax/STCAAUP/9PBe54hQTFECzx
	 pNodAMPPkhAarOfI1bbCr6ojZ5hSPWWu7u0NhzogYHzsL05xnX8Ezv9aqyo3Dr/ZKDLBb
	 RmjMM2l/2Y8HY/bf+ncukTkURrHT8uWrocZHi0dSDSWtTbsMBXnvBUFsFDpJTxVjFeS+X
	 Errf6m+MhciBOi/RpJPRXz0spGB1/w6G/QLqCflol6Hx3qqQReKDmEhEbin88IFj03A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0HjA7QuIMzngMc3OyHM3N+5TU8es7wojG3mSq/Hf1QE=;
	b=fwogY9JwCiwDZaQZcH+JjjhwARQnhCILftaZ+8/TWYotQ2tnLEV8gBmp4sCAj5PvnyBH
	 mfpTuTAYsTJsZEuFwLzk3UZ6nujz5QuItPgGR6o26woA+rAVmbbHMuSmBAPVxCsMFYEJS
	 8MirkGfehIlo1GZg0BDGGCALgHDfQnfaQk5PJbvZGKUmeNSDpZ+GuEVt3YxffHNKYroHQ
	 YZRrIugH1RoJvffE4YeOOGBpVFZ8Ztl0FuBjnIYIyHEarcGoNE43rK1ZBS2JmlRjZEjIu
	 HiBRW0EkF20BnzFkqzGNWzCrMUPhxHCQMGFCI91BMU0NEMBP5VK3U6U6BGTKAFTeccg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE0071F00936;
	Mon, 14 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282166;
	bh=0HjA7QuIMzngMc3OyHM3N+5TU8es7wojG3mSq/Hf1QE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XtqedDcqt/Y8ONihocK57eZfBPQy5GrHsLHv8wyjV7AG2W/G8tE/C1PlAZtG9ccEQ
	 Pz3MFuyu3hCfn4uPGeT4jZxdAdZDySerhLtWWgE7/V8QR/jwPZVLAy45shOjHgSs+L
	 3c6DIjyBKy7+o4VMb1Ad8Pco+2zlOljHjGPkLG7/98fNcRaxphWTYaFJPuUxQSvW3B
	 nE/IzHPGSS84yKEDA2wQn9r4g0DtutxSbMWG/N4BYYJlqONsr8e8rmsdIn57buTCKL
	 ZAYrVlNnGKesC7uzOTCbASbh4/gfg9RXS8WsNR3Nbs4ej7Ukg48aSJt76CFV9RT7Jx
	 0fVo5/xO75aLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E5D553D1D;
	Mon, 14 Dec 2026 21:02:45 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 15:02:45 -0600
Subject: [PATCH] media: meson-ge2d: Limit bytesperline to avoid sizeimage
 overflow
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
Message-Id: <20261214-kbug-l2265-v1-1-0f12a5c627a2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHRZIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eyk0nTdHCMjM1PdlNRkQ2NzQwtLI6NEJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAAtwpaxuAAAA
X-Change-ID: 20261214-kbug-l2265-dec13718922a
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-media@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282165; l=3518;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=B1IqG7sCcuZZA7IueEe7054uNJEqlK+3R1+cR5pi90k=;
 b=r3WN+iUuXCT/QVmtpxSU7QBVCpzgCesFBrgeypia9vQeqhFdvUNnYOTpcsE/LXpFVn4u3DBqJ
 E/lu0LBYoDNB2V7OkXzu05DZ6ykEd5tvX2fjfgx2qQPA7g3BAm0HOxP
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

TRY_FMT/S_FMT accept any bytesperline from user space and compute
sizeimage as height * bytesperline in 32 bits. With a large stride the
product wraps, so the vb2 plane is allocated much smaller than the area
described by the stride and height programmed into the GE2D, which then
reads or writes past the end of the buffer.

Limit bytesperline on both queues to what the stride register can hold
and to the largest value whose product with the height fits sizeimage,
and round it up to the 8 byte unit the stride is programmed in.

Found by a static analysis tool.

Fixes: 59a635327ca7 ("media: meson: Add M2M driver for the Amlogic GE2D Accelerator Unit")
Cc: stable@vger.kernel.org
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/amlogic/meson-ge2d/ge2d.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/amlogic/meson-ge2d/ge2d.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
index c5dc03905ce0..efbfbf3d00f9 100644
--- a/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
+++ b/drivers/media/platform/amlogic/meson-ge2d/ge2d.c
@@ -35,6 +35,7 @@
 
 #define MAX_WIDTH	8191
 #define MAX_HEIGHT	8191
+#define MAX_STRIDE	(FIELD_MAX(GE2D_STRIDE_SIZE) * 8)
 
 /*
  * Missing features:
@@ -560,6 +561,20 @@ static int vidioc_s_selection(struct file *file, void *priv,
 	return ret;
 }
 
+/*
+ * The stride is programmed in units of 8 bytes and sizeimage must be able to
+ * hold height lines of it.
+ */
+static u32 ge2d_stride(u32 stride, const struct ge2d_fmt *fmt, u32 width,
+		       u32 height)
+{
+	u32 min_stride = ALIGN((width * fmt->depth) >> 3, 8);
+	u32 max_stride = round_down(min(MAX_STRIDE, U32_MAX / max(height, 1U)),
+				    8);
+
+	return ALIGN(clamp(stride, min_stride, max_stride), 8);
+}
+
 static void vidioc_setup_cap_fmt(struct ge2d_ctx *ctx, struct v4l2_pix_format *f)
 {
 	struct ge2d_frame *frm_out = get_frame(ctx, V4L2_BUF_TYPE_VIDEO_OUTPUT);
@@ -582,8 +597,8 @@ static int vidioc_try_fmt_cap(struct file *file, void *priv, struct v4l2_format
 
 	fmt_cap.pixelformat = fmt->fourcc;
 
-	fmt_cap.bytesperline = max(f->fmt.pix.bytesperline,
-				   ALIGN((fmt_cap.width * fmt->depth) >> 3, 8));
+	fmt_cap.bytesperline = ge2d_stride(f->fmt.pix.bytesperline, fmt,
+					   fmt_cap.width, fmt_cap.height);
 
 	fmt_cap.sizeimage = max(f->fmt.pix.sizeimage,
 				fmt_cap.height * fmt_cap.bytesperline);
@@ -654,8 +669,9 @@ static int vidioc_try_fmt_out(struct file *file, void *priv, struct v4l2_format
 	if (f->fmt.pix.height > MAX_HEIGHT)
 		f->fmt.pix.height = MAX_HEIGHT;
 
-	f->fmt.pix.bytesperline = max(f->fmt.pix.bytesperline,
-				      ALIGN((f->fmt.pix.width * fmt->depth) >> 3, 8));
+	f->fmt.pix.bytesperline = ge2d_stride(f->fmt.pix.bytesperline, fmt,
+					      f->fmt.pix.width,
+					      f->fmt.pix.height);
 
 	f->fmt.pix.sizeimage = max(f->fmt.pix.sizeimage,
 				   f->fmt.pix.height * f->fmt.pix.bytesperline);

---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261214-kbug-l2265-dec13718922a

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


