Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077496;
	b=vdFodf9+46EOButOVixuCBHVoX/tNNtohxqIyp0eNcBD5LZjJGrcncobNcBh+DsP0yjs
	 f5WhtIItwzg7YLHd6fw9vDIkhHunNWVv5r8giA24NIiP28iXRdFp748ETwFH6Iv38NSFS
	 mJ6damgcJClKzWU87/L8YPpiy2436JIQ8cGBsFpFlIZ0tgpvCcHlXddhmtfPVRaSHJOJZ
	 omUN0Gyxhw3OHLQrVDzvDLAgQSAQiVI0qqUQvVZCgu4BfERG64E81pEdytH8BwU86Z7kJ
	 /Rw5t0G/j1rJb47lQcbBfs+jxWUzszM1HAhI/2cf6tZavCzzuABtxfMkzmvqwYuZjsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iQOmxqil+AjXdmJh5zzNYXy8qrDoLO44o4NqFC9CrGk=;
	b=q278WQUbZ01lMqGG+2sm5f48grwBen1obieHIArSrvdAkfBTK6rDEuPFwJG6xtymI/oT
	 tXjorGKmdemwBEQp9kVX/bGFjvMKTmlVxrgNljt/k9RbP7hdrGwKZI4mELZZiDrzfvjQS
	 hI/RFbxMfi6djwH8kFl+Byqb9WXQd9jwHnOykVwJ2EQTTDKkGFGHAihCBzpR0OMBqFqtA
	 o73EEDAfVAWB2xaA1tekMEX//8fbiBso2YzSstG/Vam8CQ8MMheSMt6CiDNR649DJsxdk
	 Mvs13oXc2qAMHhmyO6lBVBkMQ79uuossWbczVDwkvJu0gmkQajLj5jQTLI1Vvvjz/dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHbSPP5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F441606A320;
	Mon, 30 Nov 2026 22:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHbSPP5N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077495;
	b=D4Lxh88N9mFlxW8zQ98E3e8ebqx9hz297u+c5taAvEOx3dieEvJisemX2V9Q5U/B2nzJ
	 TSXqvOUF4wj1nzEYwThuLd/yn0VqrjPcwqMqhLUvybVKSy38052qIqJwEWTFuEW3OR139
	 tOGiVxGShhWWW0UgZ4EuINLQVuZ0bJzrmsW7r7yPRDddLkylQHBiS+W2rn7hXKJNPeCRF
	 vCnMl5s0VRUiTVaYLh7AFmWKiLWP/saN/HN+WS5NJdI4vBD+c44S6t8i+FSIBVOHo3XE9
	 rUyFsREWBR7GpO+I5rieFqgDiT67LJ+0oB6qN/yRJAU0zW/s5WQZRRIFHYV0i1DUf5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iQOmxqil+AjXdmJh5zzNYXy8qrDoLO44o4NqFC9CrGk=;
	b=RZ9rhxgM8PvDMsIR3e8dSdg9HRhzCO5e3zekWVL2OsNcl9x7V3AtOKq6FN3njKHytr8L
	 T/qCqHjTEuzzMQDbMtRkt0Bsws4rb6sKiWn9d60y2eZouta3jQLZ++gBOPq0dyfeONu+g
	 J3kHbVz7MuBKxdNAPBWFq4+wORvytCroqkHTkRb5hiiCOD/UQ5tBhBd17gODAp1twmnvK
	 69oYfE6ks+6Vr0KJ0svNgSR4K9KQYunp/5krPO9UpDcSA4R9csRidTnJzXZxs7GINq1iD
	 ZikznRC8+uEko/G72cyqLLHstlx5Hf2oi2dy0JdDoJx8pMRhZW+bNpIVD58vPj1JItQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EEE41F008A0;
	Mon, 30 Nov 2026 22:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077495;
	bh=iQOmxqil+AjXdmJh5zzNYXy8qrDoLO44o4NqFC9CrGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nHbSPP5N9v0DBFlwc76kHllYvM5cBYRVKK2xwbB04dgcrqFbsPYN1urRCvIc9Vd5y
	 gi/udbJdHkIWXwP+cIZePRCtjCDzipIds2JpsTq8PCekAP/gUHmbncwt/paLxBMkWL
	 wcbPVDj2z+XZrrj/auKJW8SDYt7lhTosO3bW4XLCHcQFIPhDV8ZE7sIgmQzILhY7Gb
	 cZPo9gjl8F8TZqtrqdzoobdBcic70SZJ+GmukqfCPjtjANsJT5zUBNifYAPwyQpXgn
	 xyltrf5Y+fAfshTiUwyecDGY5j6JMBsggqltji5TijGcP5g1Cg91K91W76lZ7ZOESi
	 jywfb+dQqrUwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3E404EA7A;
	Mon, 30 Nov 2026 22:24:41 +0000 (UTC)
From: Mateo Amado Ares via B4 Relay <devnull+mateoamadoares.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 23:24:29 +0100
Subject: [PATCH 1/2] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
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
Message-Id: <20261130-isp4-start-stream-deadlock-v1-1-9bf5a6647ef9@gmail.com>
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
In-Reply-To: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
To: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Mateo Amado Ares <mateoamadoares@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077480; l=3460;
 i=mateoamadoares@gmail.com; s=20261130; h=from:subject:message-id;
 bh=Ph/AkU3J9SG94cmuuwDhBNepXBDPZr2AfkH9RSKJ+ko=;
 b=j8gPYZHBxpDEy3F/AVZYUqkZti+CYiMT7RkIUiQlWbIBdoD1TRq8pyuMGwnYEzw8bzh29yMcM
 oi9bQoIDnJ3CZ+VWwCd85wA7WKxyIjxZYVXVcAd45o8fJVsdEFCBiB2
X-Developer-Key: i=mateoamadoares@gmail.com; a=ed25519;
 pk=H39pWupQ8AzWlWDq2wp73pvcRDIYI/xM7zPT3ovEvos=
X-Endpoint-Received: by B4 Relay for mateoamadoares@gmail.com/20261130 with
 auth_id=1706
X-Original-From: Mateo Amado Ares <mateoamadoares@gmail.com>
Reply-To: mateoamadoares@gmail.com
Content-Transfer-Encoding: 7bit

From: Mateo Amado Ares <mateoamadoares@gmail.com>

isp4sd_start_stream() holds ops_mutex via guard(mutex) and, when
isp4sd_init_stream() or isp4sd_setup_output() fails, jumps to
err_stop_stream and calls isp4sd_stop_stream(). That helper takes the
same ops_mutex, re-acquiring a non-recursive mutex already held by the
current thread, so any stream start failure deadlocks in VIDIOC_STREAMON:

  INFO: task ThreadPoolSingl:893936 blocked for more than 245 seconds.
  INFO: task ThreadPoolSingl:893936 is blocked on a mutex likely owned by task ThreadPoolSingl:893936.
   isp4sd_stop_stream.isra.0+0x52/0x200 [amd_isp4_capture]
   isp4sd_enable_streams.cold+0x60/0x2ad [amd_isp4_capture]
   v4l2_subdev_enable_streams+0x27f/0x400 [videodev]
   call_s_stream+0x48/0x110 [videodev]
   isp4vid_qops_start_streaming+0x114/0x190 [amd_isp4_capture]
   vb2_start_streaming+0x67/0x130 [videobuf2_common]
   vb2_core_streamon+0x98/0xf0 [videobuf2_common]

The task is unkillable, every later open of the video node blocks on the
same mutex, and the camera is unusable until reboot.

Move the body of isp4sd_stop_stream() into __isp4sd_stop_stream(), which
expects ops_mutex to be held, and call it from the error path.
isp4sd_stop_stream() keeps taking the lock for the disable_streams path.

This is the same bug as the one fixed in isp4sd_pwron_and_init() by
commit ef46d80a7015 ("media: amd: isp4: fix self-deadlock in
isp4sd_pwron_and_init() error path").

Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>
---
 drivers/media/platform/amd/isp4/isp4_subdev.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/amd/isp4/isp4_subdev.c b/drivers/media/platform/amd/isp4/isp4_subdev.c
index a108d90..08512f0 100644
--- a/drivers/media/platform/amd/isp4/isp4_subdev.c
+++ b/drivers/media/platform/amd/isp4/isp4_subdev.c
@@ -745,15 +745,15 @@ err_module_disable:
 	return -EINVAL;
 }
 
-static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
-			      struct v4l2_subdev_state *state, u32 pad)
+static void __isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
+				 struct v4l2_subdev_state *state, u32 pad)
 {
 	struct isp4sd_sensor_info *sensor_info = &isp_subdev->sensor_info;
 	struct isp4sd_output_info *output_info = &sensor_info->output_info;
 	struct isp4_interface *ispif = &isp_subdev->ispif;
 	struct device *dev = isp_subdev->dev;
 
-	guard(mutex)(&isp_subdev->ops_mutex);
+	lockdep_assert_held(&isp_subdev->ops_mutex);
 	dev_dbg(dev, "status %i\n", output_info->start_status);
 
 	if (output_info->start_status == ISP4SD_START_STATUS_STARTED) {
@@ -786,6 +786,13 @@ static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
 	}
 
 	isp4sd_uninit_stream(isp_subdev, state, pad);
+}
+
+static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
+			      struct v4l2_subdev_state *state, u32 pad)
+{
+	guard(mutex)(&isp_subdev->ops_mutex);
+	__isp4sd_stop_stream(isp_subdev, state, pad);
 
 	/*
 	 * Return success to ensure the stop process proceeds,
@@ -836,7 +843,7 @@ static int isp4sd_start_stream(struct isp4_subdev *isp_subdev,
 	return 0;
 
 err_stop_stream:
-	isp4sd_stop_stream(isp_subdev, state, pad);
+	__isp4sd_stop_stream(isp_subdev, state, pad);
 	return ret;
 }
 

-- 
2.56.1


