Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900161;
	b=0Mzs2NNKwAOT4VIIrcrF8D+S8B5Dqfbjf407X5/PHVVAwqTmUvincVq4aODx0KgdiBXS
	 mosj8TEuKPY3HKzbLH0LVAkQ2A1jSflZLHydCRgr6WU7YSRBL/0vz46nfanX2k7sljmuX
	 aut9GEwAhfn/aQYODfdIrFmnt/lr+ZGxupBCLQ4dFw8+p9aHygDyUmK3U8z6CLReO9Lzi
	 fC21l6qIKE0+nQ18Oa2DPX5yYrrAg5OCJl/ovKliePMftGo3ghMY4R0/geaYuZhYXFOYJ
	 WTdGBOCjoc1Ws1vyGPfSu9hNHrTTTe2DLNLHhOlWbwPn/UFn7DURQBrJhM3EWTdzgnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900161;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wMmihxjlqwJexkNbTSD44wCHaJ/cRqM23INt8iMhJng=;
	b=ZG9S38lPPlncXUoVlzvSWDf4bRG2Yu+jRaAfdjjvgf6iZEmS/vAAc/qUbGkH8qZ2wrmO
	 fFNhEfAHOWcIBB/jhAXw7AfV7iTLBajX7H0QvAhkzDxGJ/sQ+VGOQA+6zTkYNnMsiV77x
	 ZKHeMx8DnD08eG4Yk19pv9ArncNKI3foSZJ3jAikXynLVOL8qMwfZ8Lw4nChcYBignxpG
	 q6mQNoyfs0NqQJUr3HfBDFsGK91iqg5rp5Uv68w3d1Ad4YKszZD9KAyCsUI9qeLu+d1vX
	 TPCyZkjrXtHqzzw/RyTF/rjHzevq2oUNVXLa6Q8oTUMTf6YhOH2/61bKb3Msr5EF5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEPQnnQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F67606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEPQnnQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A76E1F000C4;
	Sat,  2 Jan 2027 14:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900161;
	bh=wMmihxjlqwJexkNbTSD44wCHaJ/cRqM23INt8iMhJng=;
	h=Subject:To:Cc:From:Date;
	b=bEPQnnQcsaWQUYo7OYWVRDo55I3Ef5it/mdbvqlyqrVHZr2sJm7u8d9mVED646HiN
	 K5TW/np9yBCNtrSi3xX1sHYTyXyHUxJQIOf1vdorxNGja2p9xIEaHWGA7cyuDD7vNa
	 VWDSbgGeNPXjjBO/JVCMUQNuMowKssXkxZ2421hI=
Subject: FAILED: patch "[PATCH] hwrng: virtio - fix copy_data() handling of partial reads" failed to apply to 6.12-stable tree
To: leixiang@kylinos.cn,herbert@gondor.apana.org.au,liuwei@kylinos.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:29:50 +0100
Message-ID: <2027010250-pantyhose-grip-7159@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 79d5fee2c3b6ee5f7c4fe8aa2d79b0f5eee83111
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010250-pantyhose-grip-7159@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

