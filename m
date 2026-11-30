Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077498;
	b=fBjrmHcvjZsItQ4zPEVBBkAQAqCouCfMGIL7OsOOY3NOi3KfZhluuk5EYxisIw9wLOqg
	 jYOdP+MMxG0EzAyZJDnpnoleFhjMAWiwV7oNFswS4wumEzNG/oVEcfek2pUFJ1MPkPVkV
	 YH3fHcEk0iqlmetaFI8Rj9ksBllQZ+KwFPyHwHZRdp7ZSpo67hbl+MqBBn/VWybPjjSiz
	 GG91WFUw1pyxykE9ousYnsSvIwZbP/ZOtalQEW7fNYGYrgXN5yeO04tpg84OMnGQLTryf
	 bPD6s/0uhBmqHSaK98jRGA4UGmCJhkANGChhexf3fnWB1BapLyin74aL/2TV4IxRgPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077498;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sc/uKbbln7ZlgVvy15oWfhFZJS7kmSX+ola2nF4HMVo=;
	b=TNjLBrA4gz+UkM1BtQ/u+Y62ONvnlIpJs4PSSMR8TfsiOBMcxuzmjdBW+oP3Uqc1UAV0
	 cEn3IRjtIt1LkB/3xjQlbAt/zLszJsHpfkgdSwlyQHtFukSqZ5K7xniu/cvpcltgY/iF9
	 k5kc0aKU3V+XvODJHSCkfTy0onIKZIlN1SwyvrSzyM4jc0mhdz8EH9plpZKUORv0w8Uge
	 imjcLu8wedK4tv3B4CBHA+3gIwYfeWveZ/lj58Pq2j7Yza4sM5lx+IJNqqpm05BCxptAI
	 f91kdKHEIAeB92vSlmULxAQLfdk8/2fHgw21rcpU5yItmuqXmC0s/WBmErksyili77A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnPFKw2x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0113606A320;
	Mon, 30 Nov 2026 22:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnPFKw2x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077497;
	b=uofXi0A4801KInaHCSde3VfJKC7p2CWhqaEQUrqQDMR9IuH1444uoRPNlBpu2ltcJ5Lz
	 ZVNmZXe9bjnLMy5Xcj8uGxlWVrAJMLqghhvUQNtOvZchS6qDhQJZDSwToOKa0mGdm/91u
	 114p+SLsowia2ZxJourDQ4nm7Zv2I4lR03JEg6aSe1m4d8uaFGFYSPHcL/w4YkDNhtCAq
	 OcUdGrXAPt6GHlm/+4JJ797hKCFix+tAxifoW9Zq32FGxyr+0Y7dSe+Ktjf/KFD9Gsaqy
	 i8YfVYhRuOXwDd/2JdCEM+M4EY5RRWyvxDGSUl1HQroj6MrH0t2SnIuTZHCXf8MKwTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sc/uKbbln7ZlgVvy15oWfhFZJS7kmSX+ola2nF4HMVo=;
	b=A8Z6MZShBnUw9tbncxOdshO4aFAVwKOm6WhSKgQfOVDJE7c9GNFqIImZXcJk0tvmDpWR
	 jbt8mtixUHYGgblZXxRJ4PgrXV6uHZFZOkTv1KDN7PHVXB30Zlm5SEzurnA5XHqIJ5KFY
	 Xt3CCthfZQ7gK/zrepiSSct64upF59FbLDnLcqGPqwP6YeNX/jI36/Hm8FuOGU37i1y3r
	 DLjD/leNh4ugFkEmzq+rnBoyDD4MFC+UvZolZjZ64Z0kcsFa3yb2ILjKJvS9jLg3hIavt
	 h8dJumdaKAqIY/oNin5gDy1OZTtLkou/QhGXBbYGpgXWO4gnvimXM29yxKbK/FvLekg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 827941F00919;
	Mon, 30 Nov 2026 22:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077497;
	bh=Sc/uKbbln7ZlgVvy15oWfhFZJS7kmSX+ola2nF4HMVo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QnPFKw2x70pYsO6u4JON+CBAbtKDrCl1Z1xmoZvDJuBKdKXwK5fwv/NOysftlHXZf
	 StbAMDG7sf0ijJUfVzGsBqW/lFRbiISGiIAqM/osW3qF3pE1iz4o+2nzJlmtz8MJZa
	 7v0aAIdZBfCza725780KPfTgTlgPRu+NFmjHTakHRKuwFXxfGUBS/DHzv4MWdKF1IJ
	 /osnGOkuNLFlPX5oiT66whaNvPVFFrGQCAVjJk4Wo9s3maYPOMhrwRp4R9jquDAf1P
	 YuMk/Op49MDok6e8pYc5YvXqOV/q+/q4zxjGXsT9DtaxYKkhuoTaLXA4vkeTjYDi5N
	 9LSc4OVc07+Ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 122574EA8E;
	Mon, 30 Nov 2026 22:24:42 +0000 (UTC)
From: Mateo Amado Ares via B4 Relay <devnull+mateoamadoares.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 23:24:30 +0100
Subject: [PATCH 2/2] media: amd: isp4: propagate the capture format to the
 subdev on stream start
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
Message-Id: <20261130-isp4-start-stream-deadlock-v1-2-9bf5a6647ef9@gmail.com>
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
In-Reply-To: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
To: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Mateo Amado Ares <mateoamadoares@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077480; l=1976;
 i=mateoamadoares@gmail.com; s=20261130; h=from:subject:message-id;
 bh=nOhmu+Wf9mQuzJ/oW2Gs1l4WsyqO5wkGHsyPnCho7vg=;
 b=l2dkW/sXMo7bxdO6VbBXRdW8/Si9FTv4mnY1xdZ5HzmUqrWkyoQ7PLzMD3sgy7tH3UAAwkc2G
 qo5Z+W2qSM5Ca77vZa6aT7LvGCFEnSwLecpcsz8999K/YeV7A8XjsYf
X-Developer-Key: i=mateoamadoares@gmail.com; a=ed25519;
 pk=H39pWupQ8AzWlWDq2wp73pvcRDIYI/xM7zPT3ovEvos=
X-Endpoint-Received: by B4 Relay for mateoamadoares@gmail.com/20261130 with
 auth_id=1706
X-Original-From: Mateo Amado Ares <mateoamadoares@gmail.com>
Reply-To: mateoamadoares@gmail.com
Content-Transfer-Encoding: 7bit

From: Mateo Amado Ares <mateoamadoares@gmail.com>

The subdev pad format is only set from VIDIOC_S_FMT on the video node,
there is no init_state, and isp4sd_uninit_stream() clears it whenever a
stream stops. Any STREAMON not directly preceded by S_FMT, either the
first one with the default format or a STREAMOFF/STREAMON cycle on the
same file handle, therefore reaches isp4sd_setup_output() with a 0x0
format and fails:

  amd_isp_capture amd_isp_capture: fail to get out prop
  amd_isp_capture amd_isp_capture: fail to setup output

Both sequences are valid V4L2 usage. This failure is what triggered the
isp4sd_start_stream() error path deadlock during a browser video call.

Set the video node's current format on the subdev in
isp4vid_qops_start_streaming() before powering up, so the subdev always
streams with the format the video node reports.

Fixes: 2ccf48af2270 ("media: platform: amd: isp4 video node and buffers handling added")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>
---
 drivers/media/platform/amd/isp4/isp4_video.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/amd/isp4/isp4_video.c b/drivers/media/platform/amd/isp4/isp4_video.c
index 856a2a0..85ee9d5 100644
--- a/drivers/media/platform/amd/isp4/isp4_video.c
+++ b/drivers/media/platform/amd/isp4/isp4_video.c
@@ -540,6 +540,16 @@ static int isp4vid_qops_start_streaming(struct vb2_queue *vq,
 
 	isp_vdev->sequence = 0;
 
+	/*
+	 * The subdev format is only set by VIDIOC_S_FMT and is cleared when a
+	 * stream stops, so propagate the current format on every start.
+	 */
+	ret = isp4vid_set_fmt_2_isp(isp_vdev->isp_sdev, &isp_vdev->format);
+	if (ret) {
+		dev_err(isp_vdev->dev, "fail to set isp format %d\n", ret);
+		goto release_buffers;
+	}
+
 	ret = isp4sd_pwron_and_init(isp_vdev->isp_sdev);
 	if (ret) {
 		dev_err(isp_vdev->dev, "power up isp fail %d\n", ret);

-- 
2.56.1


