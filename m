Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381146;
	b=PcWQCBmxrLXbW4HQbx6PdvEGCH07k10F8Og34BaMGb6BElDESV7OezORNa90V9H/O2Hy
	 oSBDQ5veIVAbmxKM3ythXwJfSN+OyQcfMNZ38kTwKZWHR8FA8eRtUlIA+Dyt8p7bvrM/M
	 +Gy7hCN+WSNItG9+i5Xkkg95jCWexiFVnGxLnWSKhEqCQZpWrxGk8sKmFAG0TNnqPjTFf
	 Vvm6HRcBMctSTi0aDszxZXz22GqaAE0W63u7uTrDNoXzqHtse9mmcUAoTk7ynSZ17lZ22
	 bNeM1TjpTNGZZT55tF4jsgsW4GtNWpS0Q5weF8qE68zPufE26IQ5cyvas1WmaLKR6Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nOlnAvSb1d94m6XQLSm0Nljv2bAzHa6p2DJ5144jkkw=;
	b=X+r9MT9dM2TzSUcT84AAtOVbTvmRdhfZtT9Aj1nvMytOyLTSa2quvHBk7qeZquiJmZrw
	 Kf+xCDQaZ5SCzx5VmXNXsIJZF4+yjqNpe4v1Clb0I44OaCteUnZInrdzA54ua1F2C3x2X
	 4VAT5r5YMIq8GeQ0goej7gum30FkS31WdqQ8mP9xrv86i4SHrzFBP13NMHanZG1lt3L9A
	 nX2POJqZtZM773epI6jrdWV5iCvod/giosMfNhKjQRsZz0ttY/ZwREOK0dqz67//e9PhH
	 ikTZg5gycckfStMPPcn6t7nPKfD7ZRTPYc3jd7X6VVI3d+VC0mWI6urpKU+ulbayaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJYxyT7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DB5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJYxyT7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D211F00936;
	Wed, 16 Dec 2026 00:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381146;
	bh=nOlnAvSb1d94m6XQLSm0Nljv2bAzHa6p2DJ5144jkkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gJYxyT7JhIOcKugIwXh92ZKyGc/EsvuB4hkY0NBeoqnaxJrE5FYrtiN2QvlF69lHa
	 Svpey8yauX09SPobjcO8gkq4sRwv0mTPch+O7isUiYfMpwdzloGY83OCU7GPpwxOco
	 8K9i4JfGtaAxXUAmRqI0aZO0Zibe0DMwsEaarax8f2JAnlDtDaK500sQ1ZObpLobAy
	 3y7fY8ctSr4CiMp8ZBRK5KPODVyiJe8pfxSxx2MgRVkt/qcSWhQChaqz6WxeH02ZJi
	 JKsD5mwYE6hbecGUGnkp3OYAAHHEDCl7bvSL6xa0t3k+/jc4bxgtj/L8K4QBC/tzQ2
	 0dDMZi5mNId9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Priyanka Mani <priyankamani2100@gmail.com>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] usb: gadget: uvc: fix dwFrameInterval array leak on frame removal
Date: Tue, 15 Dec 2026 19:32:24 -0500
Message-ID: <20261216003115.1066625-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121532-troubling-tipping-cb7c@gregkh>
References: <2026121532-troubling-tipping-cb7c@gregkh>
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
[ sashal: Used non-const uvcg_frame_item_ops for the single uvcg_frame_type instead of two frame types. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/uvc_configfs.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index a670bd54db995..89a935493e810 100644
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

