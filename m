Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380908;
	b=W+RBYayLlduIOceMGi0r68atU8YHyMcjoenLr4bfKuvL+U6SmacEU3UN85vYlIVrfxZ3
	 gH6ZPKEEnkzVM5+qsqMsq2aaUaZ1WkZL6SSe/ZrMoVyju8tAdTbpjikfq+kvi0f+cAGYM
	 IfWrgHFrqE7qYKzkwgC1MBPe52Az8CBS1PcCaThWZxwZ77T80ZlTu4NjMEqnaNJ395sHG
	 ZkzJcuCZ6mQPFY+aKW8yzHqdxnCknyEc3YffgLfXw49yrKyBa9W9iYASfqr4mU+TYvKV0
	 1RCynrojTvJ7dPxynex1YpSo1Nz9lWzCrR2iiiT7jptzlsEcXR4KfSWj55nn9azVl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zaoDyEqJBLaWFAeJpW7Bh1Qe9URYRgSRO2hHAmcW5rE=;
	b=OcIkYDxn7M7UO6diLiZ5oEyQ27pFfSTbpb7bK/qsscAnCUNEolfkotzhGiVmFHBYkcBL
	 gVdj9Y+JrheqGUcrbaTD5Y4e6sFCjah185bQWBf69XpZS1Cr6Bv1cZgnuSYX0t0mfxZQg
	 b5XKRBP6R8Irr6zE0HOWQGaZXI8iveKrvRFRVjD0s/DQkaPUPK8ygnVStV5xBFfTUIq23
	 rVkR6fKzzTM8driGMCYe2v1LZam9djOX+J+g0qxToWcSOLq7X4FN1tL3WLm6ddUAa2fJM
	 aPFlLKYt9SJlt1ta9VesrG0GI/vUrpGEsiyAfjP53b6jorLyDNcApRwEs2aU806Dimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q6A6A9R/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CB0606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6A6A9R/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8035E1F01562;
	Wed, 16 Dec 2026 00:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380908;
	bh=zaoDyEqJBLaWFAeJpW7Bh1Qe9URYRgSRO2hHAmcW5rE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6A6A9R/2UouGMTuOcRPUxIf8X7OfNPndzDCTB/2i4kfE1OVwTiE403Nx2VVtL/JC
	 KWBuk08YTRELv8Zb5bAzrWRcpuBbc9jFltn1YEmn2jsHhwiu6/0rNdaz56cXcRt09u
	 Q0pgEnW9ZB5auQ+yOn9UmMON/UX+4iMtz6TW1q3ZzIEm7LPot/oVNdpZKCRkCrhoum
	 OXwFgoSki1PsAduwi565HkuYQOHHOKHV3e91tTemOLaD1g8tBmtLHstEt5v9gWssrn
	 xciyJvZiXw/Qh3hyVk+/50CfkoZ5jTiHCu1EFvklkfCRRPn2T9VMfqCN6Ennr+w7xS
	 kuryfMhkn5M6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Priyanka Mani <priyankamani2100@gmail.com>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: gadget: uvc: fix dwFrameInterval array leak on frame removal
Date: Tue, 15 Dec 2026 19:28:26 -0500
Message-ID: <20261216002750.943086-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121531-boaster-poise-8c75@gregkh>
References: <2026121531-boaster-poise-8c75@gregkh>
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

From: Priyanka Mani <priyankamani2100@gmail.com>

[ Upstream commit 8709574b038995b47a473dd4073ee62baf02f87c ]

uvcg_frame_dw_frame_interval_store() allocates the frame interval array
and stores it in uvcg_frame::dw_frame_interval. The array is only freed
when it is replaced by a later write to the dwFrameInterval attribute.

Frame items use the generic uvcg_config_item_release(), which frees the
frame itself but not the interval array, so the array is leaked every
time a frame directory is removed after dwFrameInterval was written.
This happens on every normal teardown of a configfs UVC gadget, and
kmemleak reports it as:

  unreferenced object 0xffff8881027f5040 (size 8):
    comm "uvc-frame-inter", pid 281, jiffies 4294827366
    hex dump (first 8 bytes):
      15 16 05 00 00 00 00 00                          ........
    backtrace (crc 60980708):
      __kmalloc_noprof+0x4ca/0x7a0
      uvcg_frame_dw_frame_interval_store+0x299/0x440 [usb_f_uvc]
      configfs_write_iter+0x2ac/0x490
      vfs_write+0x60f/0x1100
      ksys_write+0xf9/0x1d0
      do_syscall_64+0xfa/0x5e0

Give frames their own release callback that frees the interval array
together with the frame.

The leak was found with kmemleak while exercising configfs gadget
functions in a VM.

Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
Cc: stable <stable@kernel.org>
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
Link: https://patch.msgid.link/7f7db2bcb2c5d248cf72a270bd18afc71cf01559.1793687064.git.priyankamani2100@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Attached the release callback to the shared uvcg_frame_type using a non-const operations table. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/uvc_configfs.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index ad4ebc0c128c4..9aa3fc8e1ea46 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2119,8 +2119,20 @@ static struct configfs_attribute *uvcg_frame_attrs[] = {
 	NULL,
 };
 
+static void uvcg_frame_release(struct config_item *item)
+{
+	struct uvcg_frame *frm = to_uvcg_frame(item);
+
+	kfree(frm->dw_frame_interval);
+	kfree(frm);
+}
+
+static struct configfs_item_operations uvcg_frame_item_ops = {
+	.release	= uvcg_frame_release,
+};
+
 static const struct config_item_type uvcg_frame_type = {
-	.ct_item_ops	= &uvcg_config_item_ops,
+	.ct_item_ops	= &uvcg_frame_item_ops,
 	.ct_attrs	= uvcg_frame_attrs,
 	.ct_owner	= THIS_MODULE,
 };
-- 
2.53.0

