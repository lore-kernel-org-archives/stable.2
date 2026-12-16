Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381351;
	b=PdMcon23hZ1unLHySahzsx49ftVtBKbnew0rcZT1oiF/RHhxLnvcmVXTw/WFf4K88zAX
	 PBCT3F6UnPEybTZfju6SUuS8RGiK7GI82ixVYf3H7gBAmMLLof6AMcktMoK3BSkND6paV
	 LpgAGDL8bAS0OLS3gzPB1t6/aBZ6KC9OEynHW5zmfgUnz+atLDwH/Jj/QqPkazN2WU2R9
	 YvYHXlq6j07TarwnCADxiNI/gMUvMZmY1EwyUa2nWwWESWIIjOFH/PjkD1oMw9Fsx7RM8
	 3DIiFmWDjdGBv30goSfaHyWTF5kjUe2igpiC+pljasfv6ThU3HDmzMS+ZA9JX4TyJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uDNg1xphT6AbtyFmcwEjKXDfC631/yLkXo6gVMh6cRc=;
	b=fZcsrO61dhR7RyDqGK+Rdw5vXdvMdevKDqhGVIVIXITPs2gTcnpEg9SgHDUu/ZgsH0p+
	 qvd/FJ2U57IEvaXX+qEuTP28FETYtPEF0cAYZhNpr3ANY7T0Me9coZ3FZazElPaXjm/jd
	 K6QDrEA7gcmKji3bC7cPuAvkBjtCLKRLQdZic2/IFR6OXN+fgG1RQzwYZuUT9zumD2FzX
	 yxw1HI1naaZ01KTaG+ML4lvj7lp0FothI7/fr/fedTI+lQ/jJz3ePT+eGKIn0pGjV/PmE
	 oe2gRwvLZhzykUUiaoS4sBEvuwuRSRqND6IB4j/GeahMCfHWTjEjAxw0sBHB/QALuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAPOApR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C37606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAPOApR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A491B1F01562;
	Wed, 16 Dec 2026 00:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381351;
	bh=uDNg1xphT6AbtyFmcwEjKXDfC631/yLkXo6gVMh6cRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAPOApR9c4vK7RykSKXu/Y2B/UOq2Sb8SOgby5bf3OR9ls4yv8xwbKVT8Z/xok8yb
	 sFHOIXj3rUkI489+ghaN+R5ebK9ATbIyodiJflSQnKIAphAhJxY0ANdmYuLddesMw7
	 WkWO3N2ZwHehkXMGrAqzz7wC7kcSbgdI7GxIL7cIw1ZE9oFK0JfHFrnNvQbhcPpRoh
	 ZexWnexGGHMG6+JIPqRS8sNHmuGmkUtJv5EepEHI1FoDvIbIXb2Eo/7BkKLmj8JpQ0
	 wIDq3JwgDBA5Xhwjzv4FHNB8Ygaay1mONQDrjkoaYsaArTAWqyXjd7H1KPyRmFHgNV
	 +M2JcDR97K6Ag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Priyanka Mani <priyankamani2100@gmail.com>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: gadget: uvc: fix dwFrameInterval array leak on frame removal
Date: Tue, 15 Dec 2026 19:35:49 -0500
Message-ID: <20261216003514.1167395-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121532-defendant-palpitate-b9e4@gregkh>
References: <2026121532-defendant-palpitate-b9e4@gregkh>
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
[ sashal: adapted non-const uvcg_frame_item_ops to a single uvcg_frame_type instead of two frame types ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/uvc_configfs.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 015a7bbd9bbfe..da9dbcaab772f 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1306,8 +1306,20 @@ static struct configfs_attribute *uvcg_frame_attrs[] = {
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

