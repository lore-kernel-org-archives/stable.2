Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900159;
	b=MZpirTTTDwFiEWp53+KhkO4o568iBwr48EFdlXvej+99m33YR0gawGUChHe3EPiEx+hW
	 FF8peIsOsAX7E7ZpCmU9i2fOVGokIGko0JUSI9QM3w8c/OH8U3I1lZhd44J45np40dBJh
	 N+jlZDUI2QPfKOkhKOtutLSa4z+nipCkChu8X6l5+MwEg3Ko6wsADRZ5+q8V45ABAvDC9
	 zjy0Y7QhUWVd/KQO4XYsVz686/pHSQmAMRH/wfhWHNPwzW3pnJq90TDIy6u4WEy2cCHhO
	 1r3Krn/QIfTE1GgIsv/NO/HQd2cXVid2n7sVlFeiPyw8Ssp1XP79KuhUXDlSTkVELPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900159;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zxq5A/T654UosTldk9EeZnKzEzD6051g8AMNejok+P4=;
	b=RP57/lXAE1zA+ZP1YnO8yI7egTy3L36tH33N/ib61TKl8EbU2A1D1eE7cxddcKtl0/wF
	 IhoavUxqF80vf2aIoWM7FV2RVcVtzXyXu7ZqmcL+aF+jnJapUwRRTNOCqO0K+kADtnzSw
	 DAuElfGETLxZ1dpHjNHN8L/hCMiKzJf2MIrPh+zsyBmF0t9kLNSOWrDzdOvQsv2NqO8+8
	 wtCSVQKoxhm3dDGuemKtSN/MXNi37PV9eh/oObCH1f0dVeh/DOZbYqIPbg0/xA23j22zf
	 gCFaMouq5eCfSspMm6Fn6zoMMZCCjGW1RSfXut7EFv81kZufQAXe9+FdPdWfCDtUEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RFpB/Iso";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A35E606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RFpB/Iso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30D71F000C4;
	Sat,  2 Jan 2027 14:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900159;
	bh=Zxq5A/T654UosTldk9EeZnKzEzD6051g8AMNejok+P4=;
	h=Subject:To:Cc:From:Date;
	b=RFpB/Isofq67DhmrAt4il1tx6OvCjsyOgBWDDHK70+Md7VJBLLOl2yb2MBc7gTHAl
	 BvZCGwerjPg4ymHzD0Ajcya5BJe5BZlvOEc9IJA8jwylHLrhDELYPDBSl4cpTKvtLC
	 CwUlVN7j1ALQWkO/BafB954nIHVI6NIk35YgiSzI=
Subject: FAILED: patch "[PATCH] hwrng: virtio - fix copy_data() handling of partial reads" failed to apply to 6.18-stable tree
To: leixiang@kylinos.cn,herbert@gondor.apana.org.au,liuwei@kylinos.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:50 +0100
Message-ID: <2027010250-resigned-uneasily-1792@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 79d5fee2c3b6ee5f7c4fe8aa2d79b0f5eee83111
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010250-resigned-uneasily-1792@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 79d5fee2c3b6ee5f7c4fe8aa2d79b0f5eee83111 Mon Sep 17 00:00:00 2001
From: Xiang Lei <leixiang@kylinos.cn>
Date: Thu, 5 Nov 2026 15:17:33 +0800
Subject: [PATCH] hwrng: virtio - fix copy_data() handling of partial reads

vi->data_avail is decremented on each read, so it holds the remaining
bytes rather than the total length. Subtracting vi->data_idx from it
again in commit e3046eeada29 ("hwrng: virtio: clamp device-reported
used.len at copy_data()") undercounts the bytes left after a partial
read. This can leave vi->data_avail nonzero without queuing a new
request, causing virtio_read() to hang on have_data.

Clamp vi->data_avail to sizeof(vi->data) - vi->data_idx instead.

Fixes: e3046eeada29 ("hwrng: virtio: clamp device-reported used.len at copy_data()")
Tested-by: Wei Liu <liuwei@kylinos.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Lei <leixiang@kylinos.cn>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index de1d0113ce6c..892720b1ac6f 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -70,7 +70,7 @@ static void request_entropy(struct virtrng_info *vi)
 static unsigned int copy_data(struct virtrng_info *vi, void *buf,
 			      unsigned int size)
 {
-	unsigned int idx, avail;
+	unsigned int idx;
 
 	/*
 	 * vi->data_avail was set from the device-reported used.len and
@@ -81,13 +81,13 @@ static unsigned int copy_data(struct virtrng_info *vi, void *buf,
 	 * steered into adjacent slab memory, including under
 	 * speculation.
 	 */
-	avail = min(vi->data_avail, sizeof(vi->data));
-	if (vi->data_idx >= avail) {
+	if (vi->data_idx >= sizeof(vi->data)) {
 		vi->data_avail = 0;
 		request_entropy(vi);
 		return 0;
 	}
-	size = min(size, avail - vi->data_idx);
+	vi->data_avail = min(vi->data_avail, sizeof(vi->data) - vi->data_idx);
+	size = min(size, vi->data_avail);
 	idx = array_index_nospec(vi->data_idx, sizeof(vi->data));
 	memcpy(buf, vi->data + idx, size);
 	vi->data_idx += size;

