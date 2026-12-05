Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453467;
	b=rTSicgJOkOAdIcjZ14wblrNgJEmyunTUAB6AMgQHBMkc1nXcE9T0WTREEAyBFaYsLO/a
	 R/KpN9rrppXP+CzTmdyqf6VTlhRRNAP/DKhNN29YU8J2TMBg/IU8goDiGMb1VuPAy8Uk2
	 CLk2kUuWHWcEqdnY1xSod8A4/sk0OLdaZxaxtZo9qbrHHwDRXEikAZwEQIRU1N/NZ8+kc
	 Z51LK3pRl4yMn+/yl/HW4xSjxJWwu2lmxypT3+05gjO1Zi76ZMj8krR9YdE0pFUiXrIaN
	 hwFzJbIxCYlhC1PVsqZ6WMZ7GA7edHbnNBG/rWN7Y/5vWO5GKioeKeBArmsWS8m8Qiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453467;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
	b=tjByVV5SWOA5cNxTJfV/MyDSrBoCgmLm/WuUbuwjhQp2Kh48P8Zmxwl4wv35G9e/6EPZ
	 XCAQtp271NyV2vlFWntPkR201HJlJ47EQAi12XMZZhnxV1xATtONlYJW5lD2WC+E+XfyM
	 4x0bMwAQPON4E/pKF018kPfX+eoGwbSVXvAsHTtl2vW5iNDf/FvafGgiMqDbF9s7POUUt
	 t0050hokhoj1QV4pWkSBoaGqJvEfIr5rf+n1366KRceWCslPBuXxC10tFZs3ZT/TJtFXr
	 nLB4IPs29roE+ioZV0/bFrkdBbohNI0+XKua59GUtBBLQIpP6GFFAXw7vGKyfzi+zhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQ9tuSrK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CDF606A336;
	Sat,  5 Dec 2026 06:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQ9tuSrK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453467;
	b=cNFSXS1b9cYjT0Y2r3V5QecGoA7SgM6VLq+ofzZNynp8U8YjpgQ/uR7jzcc42c8Zf1/Z
	 WViVU6vr24f2dxMGnr3/Ea03Zn3T+bcZNs40zumlmJAe6rNK2GLLAKQQ8ESOoORwRy1Y1
	 NwKWCuGb2zsOclQVOps4KUKboaXOzOGpKwbtTEy6KAfj3GEH+TAG/khqu4D9vB6IC1W4z
	 D3ptujawRr/1x0In/WFbH9BMI8hcKR0rOLmordQh31RZzDRIHjZ9muBcdCtVF5UhtSnBV
	 Zcn30ghmlJ513eyZozC05BbwmEkyL9nwYvJtlPHCfo3cxjRbRq9ZPHiU7bh9/Cg2+Mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453467;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
	b=ACloylmmcbCLQjECzZ3KouvFwREU9faQBWHDcz5yJFz512pDsB1LISc/e5krv1dlANji
	 wuSjZ236Rger/LDPUmNgPGvNGG++pp5rz+ttUQUns8jUffbWGnNy5Z9udrQDrGE+J21Vu
	 4+tKbI76wvCSqXCT1kOBjEtQSQF5NDRFwC14C6QxTlfJPKhuP+Tiz/5+qkxE2jX44TAY8
	 2LtfVZXEhIemLGj7bKKd9o84pA7SGjDniioam5eobU3L7x9iDkYJccJUGwkd+vc5AO9VJ
	 ZihKo0AP4OAb67nnVlqhMLQNrYY16oPayMIgAhtFOmnGHaOzul19sH8eUWgJnmSkONA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF4DB1F00A11;
	Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453467;
	bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GQ9tuSrKlt19FVyeZuPRreRlNKhsVMsvRQW+FGAWma7y/BoAYvJFSzBl18I4l+pVS
	 HxILC9AT5uRZ5QOpd4ggehoTLvXg+rSXXtSrGyOSC8ogJIQhTu2pIrIt4n+i/d7v2i
	 0m3tT/LQiixSnxF4QbRTMJEZuMRm2AeEtTMM5+9j/Nz+b9vbGiLrK+Y2UNxgM2IX33
	 H52Kqk22TAq0ihY1kOHZrPFLqtjScKuYZkmAVYyBNNGlJPqIeYmYpZbYhoJFDrMmOK
	 jLrEjyK0KzUe683xTLeGlUa0qOZnoGqrGLvmxZPw82SUvxM2dHthqVJgvmvqDlCBXs
	 YFYFezh6Su5FQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D626501D5;
	Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:07 +0000
Subject: [PATCH v3 3/7] accel/rocket: Stop the scheduler before releasing
 the IOMMU group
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
Message-Id: <20261205-rocket-fixes-v3-3-e5032fa408a3@gmail.com>
References: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
In-Reply-To: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=1124;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=i7Xfg0zWal1dPfJL3gRqdysN3DcbX4kdYv4hnZpnvME=;
 b=mDtJ70t/R0AAkGpaMiopToYEzs589jChcm9fCNz95NUrrBG0K5fbwloTbYb1tIlF+YmiaEfa+
 rbmnQcSFQfKDdI2n17mAGn+oPX/RWBfeCBUCXFDOk2DjWRfYwHhf6hg
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

rocket_core_fini() disables runtime PM and drops the IOMMU group before
it stops the scheduler. A job that times out in between runs
rocket_reset(), which detaches a NULL group and drops a runtime PM
reference of a disabled device.

Stop the scheduler first.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4ba95..e51b64845a8b 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -100,11 +100,11 @@ int rocket_core_init(struct rocket_core *core)
 
 void rocket_core_fini(struct rocket_core *core)
 {
+	rocket_job_fini(core);
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)

-- 
2.55.0


