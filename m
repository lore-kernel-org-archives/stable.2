Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617920;
	b=Dd3BBiJKzTKjMyh+9Aqn+F5SrbvZWE1ala0675bq/eu8TUadSFOWi6rxACiNE3aUiU30
	 /XrsHpD/VyOoj/sMyXwkLSeSmtKq9MP627xcwyYQearUEznBvZwtOkRJ9yoaM7zkOYdjt
	 5W1l12V1SFYqW9BxcPxJmCQa4oiHVh71hI3MCDra4kLEoPrZNkqt+y4IeGymOunep9NJB
	 yz0nuqDbDNjIYERBmZRxLhZyIMEygLSCT66vC9Gq1p4rDP6pSDEeKFfyuaejPPqa8iwdb
	 rehYQ85HHiNEgGOu1vlPAjfsR5ooxPRcvHfYkzQNt+ONNndUBn6fBUUOpe3oZ1pg4WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mmKajLiYciDf4opvH5Ogy45zw8tUSeHWlHHnzFYhf18=;
	b=BxGNkE0T1732eG6hb/Hi57wk0BtTdN2AlyTvAQAmMWPYhqRE0egH/ulc/1Q46pvatS+X
	 JuVGkcdVx62CdX/Gi9itYtvXcJxeZ3lB4vz/shsd3w8QZCx4LIJnM/0jAfPqqGd/m4twS
	 C3yflXve2DPOuVKmAqcCnRt7pzeIgFZpEG0qtgevNar6tEBCcu1aWTcruceV3FtnguOFQ
	 RA6HpyU/00qKzNfFFV91JNKlafIA7f14so/dquVKS0v1fEOaTf+QZHDCNvsCe7H9m4nAq
	 b/JS4syWejvogC1PVmppaGub8+fz1NO7uC83JTDxHAe26b4pJ1jCtPdxPDnWSBM76Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCDGsf+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F14E606A32D;
	Fri, 18 Dec 2026 18:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCDGsf+r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797617920;
	b=GKLFkWDCt0F+kOyM1oy77ZwW595ACYlBMA7Ua62SA1hRnyOFNZVafRL3n2KyCoqedqWh
	 hEHgWGZNwynd0jPZAc3Ggm4FPemjCit8ZoiyRoPx5zci9lZ/NwnhkpHu+rPcZveiVOgP3
	 3o8iYAIRiSXxzXgodPgaetD4R0HAGpQNKG6r5DInd4+O442PTAVbIqSWV2dpfAZsrEaz9
	 Mm656Tbv2Q7KpfZvxorodomU1lT3rTg+3UoqnVQ+mDA9FXYQUmVGgxsYdxmYMXaiD4psp
	 G2L/5qCBehRKqpk49H0N7CygCSGH2EHH4sNGyINhDBmEfH5vudxjIFaHlREBfU0Emmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mmKajLiYciDf4opvH5Ogy45zw8tUSeHWlHHnzFYhf18=;
	b=I1vY4jsm2VvP9cvootoIRKyieCZg8UttEp+OkdycRaYr1fEl1loelilBriOHqBrNZone
	 2xq1M4Fi4eQX52eS3Iv5EpAi93OJu5Zyr3E4KeMLfd2EoAziHOAOQlaWsDuX5NjAknblC
	 JaUTQOvNTMSOl/PkTsNRqvPkQqKGSxUycGsm9cpdVMJqHNjNJBD8Ta0WVIxXTXSOul+uK
	 UNLCDXVSftdc2wJoVArREs1+exFkiCU6K/Img4/8fsbXn8S5nr2RKpQKGecRs05kNWrfd
	 oBdJmE9e6k8A8bJaioj3mEluHiyOnPi54a9ClQePbt4x5u9W0NcPK6MYA7nbhG65VCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82F2B1F000D9;
	Fri, 18 Dec 2026 18:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617920;
	bh=mmKajLiYciDf4opvH5Ogy45zw8tUSeHWlHHnzFYhf18=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GCDGsf+riUqqJP3P1UVr7BNZpahzedkd0z0JtFNdg6o8IA3qlq/GYmkLIfJybvaaP
	 TVBoL5pKeDQ9dg3gLEsJJn9LrXxXpkXJi6B6Vpdbv8TXBIAln2ifN5CZjAQhZYNXnk
	 447knL3bdAxmoUFAXpoRBL+vqV5FwiNhTpKQy57ovTlJJ8Ur4/jY0IueTFMH1Rp+8w
	 iO8w+kkSwA/A5H7kKmhpAThnX2dVjrsaA83/i7CZdl6H78M6IFOGb8FYoqZ15nRHbI
	 mRJ369hlNUtKlphq3rYnKsMLgDAM4Mx3pAzsrVAO8cj3DORpvSdQOwrbhc74KZ2ygc
	 fPJp2FWc73+Nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D39BC55446;
	Fri, 18 Dec 2026 18:18:38 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 01:18:38 +0700
Subject: [PATCH v2] usb: chipidea: host: Bounce pre-mapped URBs properly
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
Message-Id: <20261219-chipidea-premapped-urb-v2-1-c7b1aff636d2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WNQQqDMBAAvxL27BYT0Yqn/kM8xM2qW6qGRKVF/
 HvRPqDHgWFmh8hBOEKldgi8SZR5gkqZRAENduoZxUGlwKSm0EaXSIN4cWzRBx6t9+xwDS22BZH
 N0syZjiBR4AN38r7CdfPjuLZPpuWsncYgcZnD5zpv+vT+TjaNGqmjQufZ3aRl/uhHK68bzSM0x
 3F8AUPF6rPOAAAA
X-Change-ID: 20261218-chipidea-premapped-urb-b6cca303d2fc
To: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Dmitry Osipenko <digetx@gmail.com>, Thierry Reding <treding@nvidia.com>, 
 Peter Geis <pgwipeout@gmail.com>
Cc: =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 linux-usb@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797617918; l=3779;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=WWJSDnbUyIw6p+VXOiNEakzJDVR5uTt3v/BpTRtGEkY=;
 b=tdj2UMKA9leR8MfIuhqnt/JGjWsCogtfj0lsZrH/j+w5G/DCQ3qBXQEs/F0EpseOQSrYICzwz
 rjNunKbhr7LC/mf8O4g8guK0ET4W1Br5bumcLBhSX7B4aYqqajj30AX
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

With URB_NO_TRANSFER_DMA_MAP the controller uses urb->transfer_dma, so
replacing urb->transfer_buffer with a bounce buffer changes nothing: the
transfer still goes to the original buffer, and for IN the untouched
bounce buffer is then copied over the received data.

This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
reports never change.

Check the alignment of transfer_dma for these URBs and drop the flag
while the bounce buffer is in place, so the core maps it. transfer_dma
and the flag are restored afterwards. Pre-mapped URBs without a CPU
address or with an sg table are left alone.

Fixes: fc53d5279094 ("usb: chipidea: tegra: Support host mode")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Tested on the NVIDIA SHIELD Portable (Tegra114, roth) on v7.4-rc7:
the built-in gamepad reports stick and button state again.

I wrote v1. The v2 rework was written by the Claude AI assistant after
the Sashiko review; I reviewed it and tested it on the device.
---
Changes in v2:
- Bounce unaligned pre-mapped URBs instead of skipping all of them
- Fixes tag points at the commit that added the bounce code
- New subject, was "Do not bounce pre-mapped URBs"
- Link to v1: https://patch.msgid.link/20261218-chipidea-premapped-urb-v1-1-cfc615372085@gmail.com
---
 drivers/usb/chipidea/host.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
index 3862aebccb23..8c50c486b0e0 100644
--- a/drivers/usb/chipidea/host.c
+++ b/drivers/usb/chipidea/host.c
@@ -32,6 +32,8 @@ struct ehci_ci_priv {
 
 struct ci_hdrc_dma_aligned_buffer {
 	void *original_buffer;
+	dma_addr_t original_dma;
+	unsigned int original_flags;
 	u8 data[];
 };
 
@@ -397,6 +399,10 @@ static void ci_hdrc_free_dma_aligned_buffer(struct urb *urb, bool copy_back)
 	temp = container_of(urb->transfer_buffer,
 			    struct ci_hdrc_dma_aligned_buffer, data);
 	urb->transfer_buffer = temp->original_buffer;
+	if (temp->original_flags) {
+		urb->transfer_dma = temp->original_dma;
+		urb->transfer_flags |= temp->original_flags;
+	}
 
 	if (copy_back && usb_urb_dir_in(urb)) {
 		size_t length;
@@ -415,11 +421,20 @@ static void ci_hdrc_free_dma_aligned_buffer(struct urb *urb, bool copy_back)
 static int ci_hdrc_alloc_dma_aligned_buffer(struct urb *urb, gfp_t mem_flags)
 {
 	struct ci_hdrc_dma_aligned_buffer *temp;
+	bool aligned;
 
 	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length == 0)
 		return 0;
-	if (IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4)
-	    && IS_ALIGNED(urb->transfer_buffer_length, 4))
+
+	if (urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP) {
+		if (!urb->transfer_buffer || urb->sgt)
+			return 0;
+		aligned = IS_ALIGNED(urb->transfer_dma, 4);
+	} else {
+		aligned = IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4);
+	}
+
+	if (aligned && IS_ALIGNED(urb->transfer_buffer_length, 4))
 		return 0;
 
 	temp = kmalloc(sizeof(*temp) + ALIGN(urb->transfer_buffer_length, 4), mem_flags);
@@ -431,7 +446,10 @@ static int ci_hdrc_alloc_dma_aligned_buffer(struct urb *urb, gfp_t mem_flags)
 		       urb->transfer_buffer_length);
 
 	temp->original_buffer = urb->transfer_buffer;
+	temp->original_dma = urb->transfer_dma;
+	temp->original_flags = urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP;
 	urb->transfer_buffer = temp->data;
+	urb->transfer_flags &= ~URB_NO_TRANSFER_DMA_MAP;
 	urb->transfer_flags |= URB_ALIGNED_TEMP_BUFFER;
 
 	return 0;

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-chipidea-premapped-urb-b6cca303d2fc

Best regards,
--  
Azkali Manad <azkali.limited@gmail.com>


