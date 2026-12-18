Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598562;
	b=pYZCxOCSyBCUdhwTfJ2/QwcmvWmPiC5HeA1walvFcp876OFXeSqwCCI4PRCAMkvI2DwP
	 EsSC3I70wAxzLv2jZ020H8F+jlyxCMMwonZjFGrmyT0NximzvQ6nult902rtxkE4XAMqP
	 rvkswmkNN3eau2qCVz4iuuuFrXsCbaQTYUlQ5FTIT6DhV19vhHk72Zk+fqzRGwsQMACXP
	 BmATGMLMYOI0h0K/XDlfgFuwMPZsq9Ve6cG2APCbK+VR5PL0Tpdo9pFGPfrRba7TPU+yL
	 etEK86rARa4WaPPDsrVeCfj0c+ojhPWiPlWnVZSVySMnNdV3xeKkErSxPc4drJblTKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598562;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wFzOcnXEP3/1rQYKa0iQzptk6Xbc03f7rBaLfNuBwm0=;
	b=QJczIhAgh1uboRw5kYu/KdBsrXG7C/u/9qVnA4uL63OvUHdQPNuYUsEKXgomZjv43vxh
	 R8hUOLnwLMCRRWLsodirvT3sw3CHFJCjaQSWHKh80aV3ky1i/75Qke7vtOZzdvy81L6P9
	 eNqq7eSFUiGtvqDlMQyt6v+2CAEZYDP8krr0Q+1keLZ3Gg7bubjGhq6m7vrFcrI0PIpkR
	 5YKAK0dy9tv03rcoGNqDGPoIEVavyukZIPiSCbvQea2J4WVYzPnATu6JjeU4Q7lujZP9l
	 TU8bkZmLO5FQTeLvN7MoDqgfALfG9gZH6gIaU6ou/dNtPiwVjIlS1o3nrgUlmn8hhQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKNQf3+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8B7606A69B;
	Fri, 18 Dec 2026 12:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKNQf3+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797598561;
	b=paOebwsuhXFYt1WRr9KPeUWun1y2xFXFiF4tGKXbe1B177L8+wwMFMAFDs3PDwwkYcdm
	 g+UO9pwPXqPKDVmJ7gOXwnOuUH901gCWCVKsYVcQyLpczwBAAWDdSrNvEBErx6H0tIZs8
	 IY+EOSk6zyockOwevWDC72ZXAcfi0MbuYJRrlvb0zsNBgLoedsncztjWwsOlDxBVnTbbV
	 aJJzDkl4EUxZUS3+zGQczd/X4EDn1zB2bUrH46gMh1yJkjIZzYiSben7QlO2ypQHaUDaz
	 hiMIb6FswV58wtIVSxYxL0ghMHlbM6es2uT07KuBLmcvbClSEn0Q+DBvO8TgVDK3+0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797598561;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wFzOcnXEP3/1rQYKa0iQzptk6Xbc03f7rBaLfNuBwm0=;
	b=lOjItj6IaolX0ey7cBjB5RM7+qft9gUmWSfQPjl9e7uX1wheGCIjiMatl4GvXcEbeEoj
	 9DV6PijPAKN93SgK+tNEdH8gtTf3dN/a3HzV1X3IdqYNUdytfXjv2pav5Ug4HbL3G5W2Q
	 h2uro8WaSdjkgnpE355i7K5BAoV9oVGdlIPBJrFtWZT3PLnl44SgKS/E405TChFAPAxev
	 VYWC0e8FDPFTrDl8sP3hUP2ePJqKpgVNEr9LtEAgkVDGXVQzz8jRCZcrzzNioRMTUAD8y
	 0+ro8C5dN389IPwXkpktZJUKy5OyCv19DNKu7YX97qIa9Y59u29W02q47SE9VZSnssA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 713751F000D9;
	Fri, 18 Dec 2026 12:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598561;
	bh=wFzOcnXEP3/1rQYKa0iQzptk6Xbc03f7rBaLfNuBwm0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LKNQf3+Cpft88uwGmYvjQPxEV1j095MJnXy5x4KT7nFd8Sv+/pSVPwOMuGDNos0jf
	 EQYYQ+X5Td7azQL9eMmYFzwpM/C3rcvzlqSbhRe3nOHPIl9igusWnk4IgSZeSaaxTZ
	 Z9NeKNSEEXe0xJpygGlCDgdewL7nIJrSOZl1qaRziN8LB0xP5zOxMVhQXVUTnQzMY4
	 CWAooZ4XF7BHkUfs8tLX3FE2DmhTFJyrmrKdkowSfZq09x6z5ok1xVGd0bjHU13lnW
	 fYvFJqriyp1Hek2faKrDeBroKKaaX7DDFXy59dctrE2d1S4dBUmybzaYVXgola5aRG
	 RAJl9xsV3VdHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C09FE552D2;
	Fri, 18 Dec 2026 12:56:00 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 19:56:00 +0700
Subject: [PATCH] usb: chipidea: host: Do not bounce pre-mapped URBs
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
Message-Id: <20261218-chipidea-premapped-urb-v1-1-cfc615372085@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQqDMAwA0F8JORuwFUT6K2OHNo0zg7mQzjEQ/
 122Hd/l7djEVRom2NHlrU2fKyYIHSAveb0JacUEGPs4hhgm4kVNq2Qyl0c2k0qbFyojcx76oca
 ZsQM0l1k/v/hy/btt5S78+m54HCfGBn3yegAAAA==
X-Change-ID: 20261218-chipidea-premapped-urb-b6cca303d2fc
To: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>
Cc: linux-usb@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598559; l=1545;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=zRWxn6Bbjy7fNuSn0TRtfA1XF+ONbiWdeHe2PApifUg=;
 b=VRG4tE6wcoV3HidnUk67qMtqJTjQfBgcynyJwSZGE2rPJDbDD6NXWDGAZQAVOVkeO2u7G8z6O
 gdz/Og4tDRvBsmZzmmTv1RrrURRMcqE7XvKz2VrT1KgsPy33nlCG1oB
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

With URB_NO_TRANSFER_DMA_MAP the controller writes to urb->transfer_dma,
not to the bounce buffer, which is then copied over the received data.

This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
reports never change.

Pre-mapped buffers are aligned and at least 32 bytes long, so skip them.

Fixes: 7ab8716713c9 ("usb: chipidea: Fix DMA overwrite for Tegra")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Tested on the NVIDIA SHIELD Portable (Tegra114, roth) on v7.4-rc7:
the built-in gamepad reports stick and button state again.
---
 drivers/usb/chipidea/host.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
index 3862aebccb23..597ea1283a05 100644
--- a/drivers/usb/chipidea/host.c
+++ b/drivers/usb/chipidea/host.c
@@ -416,7 +416,8 @@ static int ci_hdrc_alloc_dma_aligned_buffer(struct urb *urb, gfp_t mem_flags)
 {
 	struct ci_hdrc_dma_aligned_buffer *temp;
 
-	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length == 0)
+	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length == 0
+	    || (urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP))
 		return 0;
 	if (IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4)
 	    && IS_ALIGNED(urb->transfer_buffer_length, 4))

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-chipidea-premapped-urb-b6cca303d2fc

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


