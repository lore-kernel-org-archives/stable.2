Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304107;
	b=mJzEjfYDW5CiyjPvpQxIdTOyZz2mNzxtmvVVpUPz2RSC4F61cCYVGZbDLnJzQfoGh4eH
	 zl1vJBVPZmslx2Xchmvu6wyfiq3dsxZioxE9AqX0f3K+h8WhyrpNtckAci6IbV1De8ONf
	 vJ2BHfAWM85JDiCAwvkpexCGKOHgn3y4MGOzNK/kAMWbQfrJ1TVsbtPzFisoa5z/vtWat
	 JAJPI1zzQkIruByt/ETiXZtTqf9ctxaqNbWKSJVw5I7MukhgmOTMrgr964EVZz1Kdezkf
	 w4cVJ8M1oXm3Aj42ICiD7CQSIOtKU/9hxTnzbTDXrmuY7xr1fPdIW2a08cIKABQkicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304107;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0NkBLfocsEDBJ5NgoFMclBzkraE+vLHb1sq1T6twwGI=;
	b=ceAqFeF2gHX9/AJDg0EavdZuU0F+jldys2pPyeBSr7c8uayE/ojkjnztAVcDpEw5DPem
	 BmjB0z2oYkV+F39ZoBbajMR95pzx534YXM5qW08TtVfOUht2FE1XXotZdfzZWrqgCRcxA
	 LY9q+Kz5xaN9+6HBVVR8dBHkefQU/ny3R6l6na0PYXGrQqlBQzb8LV8OGJ5DtOWDYva/1
	 7EYYch8ggeofVprh99IuXecOuv+8lJvJF/6XCfBtSQyOtT/x+BDb3R20YOXq0K2t3uGUG
	 hIivNYtB20bO9VxPpaySEoQh3agslTVI/XRTZ6HyQgb6QqHx4KqYbl9KMcQf7AasgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BHoLkMpU;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DB5606A327;
	Tue, 15 Dec 2026 03:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DB5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BHoLkMpU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0N
	kBLfocsEDBJ5NgoFMclBzkraE+vLHb1sq1T6twwGI=; b=BHoLkMpUKcLSBAMNuF
	eW+SpotRHaIGgsAfna3wqRKMOAEAKAKUdAE8MynzmeCbroijh8+jU+0LE+DVxfa5
	VpgqshB2/L11qoolgD9Pd6hU6bqby6WNX7W9wihifBl69GgMhPFHv4jHwm/BGutp
	sNbXbx0VV4QkaRRTQNdTKhbM4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3X9gMryBr2kW5Pw--.26894S2;
	Tue, 15 Dec 2026 11:07:57 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on disconnect
Date: Tue, 15 Dec 2026 11:07:54 +0800
Message-ID: <20261215030755.276310-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3X9gMryBr2kW5Pw--.26894S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFW3KryxCryrWr4fXrWfuFg_yoW7XryUpF
	WxGa98trWDZF17X3WFv3WUZFnIkw4xXa4xG3WYv34Dua45Xr98Ar97Aw4jvF97GrZ7CF4I
	yrWDW3yDua12qaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKWlkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g7RImsgrw661QAA3W

Both xgpu_ai_mailbox_trans_msg() and xgpu_nv_mailbox_trans_msg() clear
TRN_MSG_VALID and spin in an unbounded while (trn) loop until
TRN_MSG_ACK deasserts. When the PCIe device is hot-unplugged, register
reads return 0xff so trn stays asserted, hanging teardown callers such
as amdgpu_virt_request_full_gpu(adev, false) and any bad-page work
synchronously canceled during device removal. xgpu_ai_mailbox_trans_msg()
has no early exit on disconnect or timeout at all, and
xgpu_nv_mailbox_trans_msg() only exits on 0xFFFFFFFF in RCV_DW0 or
IDH_RAS_ERROR_DETECTED, which fails if the PF leaves TRN_MSG_ACK
asserted while the device is still responsive or if RCV_DW0 differs.

Exit immediately with -ENODEV when pci_dev_is_disconnected(adev->pdev)
is true, bound the ACK-clear wait with the existing
AI/NV_MAILBOX_POLL_ACK_TIMEDOUT deadline returning -ETIMEDOUT, and abort
xgpu_{ai,nv}_send_access_requests*() early on -ENODEV or -ETIMEDOUT
without altering the normal poll_ack() -ETIME fallback or adev->shutdown
teardown handshakes.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 48527e5296ed ("drm/amdgpu: refactoring mailbox to fix TDR handshake bugs(v2)")
Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Split out bounding of xgpu_{ai,nv}_mailbox_trans_msg() ACK-clear polling
  on PCI disconnect / timeout as patch 1/2, per Sashiko review of v1.
- Rebased onto amd-staging-drm-next.

v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c | 16 ++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 12 ++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
index e9e3bf792..77c911965 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -129,6 +129,7 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 	      enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TIMEDOUT);
 	u32 reg;
 	int r;
 	uint8_t trn;
@@ -140,13 +141,22 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 	 * will return immediatly
 	 */
 	do {
+		if (pci_dev_is_disconnected(adev->pdev))
+			return -ENODEV;
+
 		xgpu_ai_mailbox_set_valid(adev, false);
 		trn = xgpu_ai_peek_ack(adev);
 		if (trn) {
+			if (time_after(jiffies, end)) {
+				dev_err(adev->dev,
+					"TRN_MSG_ACK did not clear in %d msec\n",
+					AI_MAILBOX_POLL_ACK_TIMEDOUT);
+				return -ETIMEDOUT;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
-	} while(trn);
+	} while (trn);
 
 	reg = RREG32_NO_KIQ(SOC15_REG_OFFSET(NBIO, 0,
 					     mmBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0));
@@ -178,7 +188,9 @@ static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
 {
 	int r;
 
-	xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
+	r = xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
+	if (r == -ENODEV || r == -ETIMEDOUT)
+		return r;
 
 	/* start to check msg if request is idh_req_gpu_init_access */
 	if (req == IDH_REQ_GPU_INIT_ACCESS ||
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c..f1db943db 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -154,6 +154,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	      enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(NV_MAILBOX_POLL_ACK_TIMEDOUT);
 	int r;
 	uint8_t trn;
 
@@ -164,12 +165,21 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	 * will return immediatly
 	 */
 	do {
+		if (pci_dev_is_disconnected(adev->pdev))
+			return -ENODEV;
+
 		if (xgpu_nv_rcvd_ras_intr(adev))
 			return -EBUSY;
 
 		xgpu_nv_mailbox_set_valid(adev, false);
 		trn = xgpu_nv_peek_ack(adev);
 		if (trn) {
+			if (time_after(jiffies, end)) {
+				dev_err(adev->dev,
+					"TRN_MSG_ACK did not clear in %d msec\n",
+					NV_MAILBOX_POLL_ACK_TIMEDOUT);
+				return -ETIMEDOUT;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
@@ -212,6 +222,8 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 		dev_warn(adev->dev, "Ras interrupt detected, dropping request 0x%x\n", req);
 		goto out;
 	}
+	if (r == -ENODEV || r == -ETIMEDOUT)
+		goto out;
 
 	switch (req) {
 	case IDH_REQ_GPU_INIT_ACCESS:

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.43.0

