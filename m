Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109530;
	b=zMEavt+1wSog76zOYZSXCli09+e2sphd4o1yuZ4TZH9kGQgp18Ms6Ms+QOvcOpVLtXFR
	 Z4Otnx2KPrROP5TO78SpTaUylFRfdDsNwm2FygvvIdHKmmI+N43vxQ99ItYKn3vfqsXDv
	 KBSpbd5sfn9ycYZ0Xc+zOLg/NmzE/DsO0KK25qDg1EciQfNvhw2DzNZnQ5yz+6IVA1rEO
	 zCt1Idi+9ZNFbJuXJRjqfIIXzpl6Ddrqt49sZCX0f/MlnFLZUkQYWEjb5u1iMblJaWemB
	 lb25uyDciRxsTEJo8060javhNgE/haFty13eOIQMzaVOpABI6eORx5QmLp11WMl19nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+oHlki4C8PEGj5FPAo04N0cRvHScc1dxoYzwSsqjjgA=;
	b=UGFZjUlL+GvLqNml3ntdgLGLzHhk+BRLC99uWzW56jVv1AF2dON1Etb2G1MGAz3fqm8x
	 lXwkpvqXwU2FZUKz+lDfvqR+83KQv1bcKe1+Qmm02s2TvJ0IOunCrASy2OoIsdhD80pCK
	 QizMPCFyzIiOmwxoXhPVDgxIbBaDGWlxlzO64qx/KDgEIo7otiXAjgNQggHTWiXYR9gUS
	 DS9fdLqZ4CoMtgYmy/FPAZZn8t3q8xSia+8Xq6gMCuWIfHZxV/qI24L9W44wd0px6hDeA
	 ORTr9/d0+YiThf6vb3HCf5u2KEaIQD0RVhvK7CnsqswPzzRRWBc2MPn1lnzb4UwDljg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQmnKjKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE506606A31F;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQmnKjKO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109530;
	b=Zpmp2fVsJu3b3ieUEjS4JT8MGqKNwVsxKFxMRi/11EGsqylwtR8BY4+uAItLWIqqm+QA
	 4YCPNMnzg7et9hh4H1zIx74aUkN9NrMh9jGJ4t5Y5sNAajvteP2nrVXlOlfvgMoPZXvK6
	 UlTd6LbLqJFOaGu0xaMcaykF8hodC8tsDkK92cAGP+MGN+vcBSxxzoxYQRYfxs1Xx2NNt
	 1Z3VVudR6cth6RPaVkMUXu3mdKLx6ezHzXUlN1Hz/Z8JgALvIKHqLvNBVhCUSC1D+FMD+
	 DJAHk0LysHdEKlw+pbD9chfsUOKAbZ35FJm3PLRm0fv1GRIvwovGOMYqs8CXsRRW0MQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109530;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+oHlki4C8PEGj5FPAo04N0cRvHScc1dxoYzwSsqjjgA=;
	b=RDWyhceRzg6qKe233WZcn7rnGKIOugo7JB45ZFr0GYw6M9orsmCwpx++eGpW7VYcAmFc
	 Du9BbTajD8MbqdQeg9u48+yh7Dju334Zs4IRue15CS8fwy3t/QWbBDsNJF18mWCWrpGoH
	 /D0x8GruVNq2NFAMEjH4QGc2+DCSwkH2DqZ/3pu1tP/78N3OdHn5sxPZNT15l3K691+o2
	 Ks1X0pKSJ3V8eRfysg2tMwXBRJPx7HTSa/vEcVfftfqO4xwByD2/SXkXEjyBVRDgjAYdP
	 sJrlW9k3rBC8TI8x+pgoAa/CvKy/cWsG9tQh65qKYRHHttojMePsFpbAt69z7GfcJUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F6551F000D9;
	Thu, 24 Dec 2026 10:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109530;
	bh=+oHlki4C8PEGj5FPAo04N0cRvHScc1dxoYzwSsqjjgA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bQmnKjKOks+saJEl+KchxTGeh2bVDdq0/P8lVQBzhb0ic+yvw6dVw1TO7lrut45JP
	 J5vGjKDcv8rhxgQMCOpqvpYAvr+BLbGlBgUhTHAFvD/oQyPcswDdSPv8BoUVgui2mZ
	 KjCVVGK8t9hVKLp7tRJq8gk/T64HPB2NpiTlOwpei+R/nVWDgsgXCXNgYI3XddlVl5
	 r4U3PudGrm0x4MBepxituIZtsi7rlQNDMY+Z0g7jvwgd2055E365cG6Jh+u+MHKMhw
	 f4/y43hg70ejaWaGBkaw3vHSUCIEAwnupZKtu0kjllvbLKPvuwXFu+THvX8LajdnlU
	 9E7CC5W4Jn4mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DC99574D5;
	Thu, 24 Dec 2026 10:52:09 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+alexandre.rapaille.org@kernel.org>
Date: Thu, 24 Dec 2026 11:52:10 +0100
Subject: [PATCH v2 1/4] media: iris: return a LAST buffer for every decoder
 drain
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
Message-Id: <20261224-iris-gen1-seq-unchanged-v2-1-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Alexandre Rapaille <alexandre@rapaille.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109530; l=1116;
 i=alexandre@rapaille.org; s=20261217; h=from:subject:message-id;
 bh=JOWdD3F/2V/9wTrceGRvdnX8vZ9StXwIRRFl7dbcgeA=;
 b=NqyBDDrrnvPiJMj71+qsEpRkF/uOvjEdxmEPSZkzrwmCZ5rt1rIs5/P0Y9opYcBec5qbzzfoU
 DnM/bz5TNF2Cna0CvTOSMA/reIfd0XA83Ys+vqAbSDz4seQVdMhe8yO
X-Developer-Key: i=alexandre@rapaille.org; a=ed25519;
 pk=SaLC/j5p+yNXMkrUy/JE8hQ/gRhbC7dbu+v3DWxafn8=
X-Endpoint-Received: by B4 Relay for alexandre@rapaille.org/20261217 with
 auth_id=1906
X-Original-From: Alexandre Rapaille <alexandre@rapaille.org>
Reply-To: alexandre@rapaille.org
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <alexandre@rapaille.org>

When a client resumes with V4L2_DEC_CMD_START and drains again, the Gen1
firmware reports that it is done, but the driver doesn't set
V4L2_BUF_FLAG_LAST on any buffer. The client never gets a LAST buffer
and waits for one forever.

The driver still remembers the LAST buffer of the first drain in
last_buffer_dequeued. Clear it in iris_vdec_start_cmd(), as the encoder
already does.

Fixes: f15cb8652b4f ("media: iris: Improve last flag handling")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb..cd8ed15dc3ca 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -534,6 +534,8 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 		return -EBUSY;
 	}
 
+	inst->last_buffer_dequeued = false;
+
 	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
 }
 

-- 
2.43.0


