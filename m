Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531602;
	b=oY6esRLSILF+ERSVM4Y4XbpfgjNtzoIfcgwkeJInkjir2gEXWXgtzKX79p3urLfNqMzx
	 J808XCg0WV/DXPJkfIF7zNDk9OC53KaZspowka1vU+8U0SitmWOtLATWBCFB+ci0hCqOT
	 Th4S+CaOj8EwmVjSzvsB5im3OzaxFjx9ANWOa3Kw//yC8zY3z4tz/4E9opFcTbR20CCOP
	 8yTa80aK67ZU6s9X9JvJ8x1TAj5fPtP0N2EzRAvy+Of58yaAyKhLRlJpsFaoAV/otV7tw
	 GTWpUpX5hpen0QK7zKJFvUr2WCUyls6yq4QcqfsUdBNrT7g04sfmRe5meIYjTnGJK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C6zl/nAZsqs7etTU/jTsSVkvnNSDiKQtt7zF2h0TnTI=;
	b=c5w1Pi0zgwF4mi13q+GsdoJUqu3PlOdTl1F78bjRBhsr+GnDCbcF+5Lxnh2q6Co9cwHy
	 mta7rrII0062glL4V6Wkq59GQISXuqT3Aky2+div8EPe7VWIXteKgyG47rJ4cJ7v1r/PZ
	 SlC3WLyvSmNxhODzMcThyLg60xxbJ5Q8ZWVpeTxoGG1olBANAd0TZwel8Eon9s67J2cqb
	 OwM0ECgGdAqJjIEkwLVaU4Q3256Kbsje+kWVrDOW9rhTwDYA1wennZwm6zy5FTo0P61Y0
	 T5TeHnuBmLNzzeg9vrTjLzKBpmRt/p4dyz2vqgJ25rhALOXr06iy1TIc9dTD0k5xwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN3fobl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA301606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN3fobl3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D247C1F000DE;
	Thu, 17 Dec 2026 18:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531602;
	bh=C6zl/nAZsqs7etTU/jTsSVkvnNSDiKQtt7zF2h0TnTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WN3fobl3Dzdfn5ctOetaMpX72NJNRv/44EK9BcIBfPlZKKavBOS+pQdzDsOPoN5BO
	 y1o1quHuZcQV93sQB/MwKBlfz3wXChK2RZJvI+m+wn81vLn3v9TNmQ9W/K1SrHSdES
	 OW82edgH2rJI/7s5D4d6eRx3/hIhkRExBP9aanWpxOazj1ynrjmzWBQWJ32LQglB/N
	 f1mNnTbwIRb5za+NK+gbKsbsFaBZoVEU7dCrHpulOJ4yWAc9nDWWab6eyoVdorXI2a
	 QQheJkjYosAN2pyjajTB7EfWlmLzN4Cyg+qRaHequQWfCvZEcznowEQVjV8d83fJ4H
	 M9JXifUCXxEbw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] misc: fastrpc: fix NULL rpdev dereference when session alloc fails
Date: Thu, 17 Dec 2026 13:19:59 -0500
Message-ID: <20261217181940.3393483-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217181940.3393483-1-sashal@kernel.org>
References: <2026121642-emcee-upright-62c7@gregkh>
 <20261217181940.3393483-1-sashal@kernel.org>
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

From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

[ Upstream commit 85f055e32e9fdb2059a281d2898666c442f839b7 ]

When a fastrpc client process dies abnormally without closing its file
descriptor, fastrpc_device_release() is never called and the compute-cb
session slot is never freed. The abnormal client death on the DSP side
triggers a glink channel teardown which propagates up through the rpmsg
bus and calls fastrpc_rpmsg_remove().

fastrpc_rpmsg_remove() nulls cctx->rpdev before calling
misc_deregister(). If a concurrent open() enters fastrpc_device_open()
in this window and fastrpc_session_alloc() returns NULL (sessions
exhausted by the leaked slot), the error path dereferences
cctx->rpdev->dev causing a NULL pointer dereference:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : fastrpc_device_open+0x1b8/0x258 [fastrpc]
  Call trace:
   fastrpc_device_open+0x1b8/0x258 [fastrpc] (P)
   misc_open+0xd8/0x1a0

Fix by moving misc_deregister() before rpdev = NULL. misc_open() and
misc_deregister() both take misc_mtx, so misc_deregister() will either
block until fastrpc_device_open() completes or prevent new opens from
entering it entirely.

Fixes: 7c11df42d0c7 ("misc: fastrpc: Fix device_open when no session is available")
Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Fixes: 46248400d81e ("misc: fastrpc: reject new invocations during device removal")
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/fastrpc.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 69c96603a183c..55678177d1191 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2244,6 +2244,12 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
 	/* No invocations past this point */
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
@@ -2251,12 +2257,6 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	if (cctx->fdevice)
-		misc_deregister(&cctx->fdevice->miscdev);
-
-	if (cctx->secure_fdevice)
-		misc_deregister(&cctx->secure_fdevice->miscdev);
-
 	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
 		fastrpc_buf_free(buf);
 	INIT_LIST_HEAD(&cctx->invoke_interrupted_mmaps);
-- 
2.53.0

