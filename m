Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464706;
	b=nERd0CQHouhL0Gz3K6X+v/1K4mi2prEadDOnpCTGh/6sRQlchSyvjsmHcoXEoWEJc5IY
	 iLddQ4X3V14XCZD9JEPTBK0bOcNaADK/XXgaVOm82IIXGrma4hMx/3NMOcWxZ1mgnNHnX
	 SF32uR2JyXSTn2hCPq+y6KLV5QLY9rScfXAUPuGR6cuY2JiNS2vBAnOyZXqNffhdjxUQC
	 /1Z9gMoqwWL5hgb+3GRVWbzef1ywYb5LJRO4jNiFsgut6GPBvqv5/SrLffx/84+W7hq2g
	 bB+R7vSeQBnSzqf03nTBiuMZvuRy+BAwD37eDyQ/2lsQGTV7dSFVUxutgvTyenHeKEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464706;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RZbs5MQ3Qkc42p9oPaY7xE+Qt6G7PLBwQFxBbvkIh8k=;
	b=uj8XQXClOpOlIk1Nnq3kei1Qlyl/4KLO22O6cgIJR89ya8KnRF7QqG6XHQjwgGIHzMp8
	 qrH4eXCjrqRsH8+77+0KJ1iqWwmX7gWvLbuEIq1VUK4SMS26LUn1ftXQxWUvYztxRoseX
	 V2My+nV4JRZdOpj+yqXMHUwFg7qDg9aWX1qGA+H+vXO4xJQC5c6d8gv3U3+/oaa4nRkpe
	 lFJvhNBAE+DMWLADc8UV8IHUe/XvcNePSLLXSEXnf2blNAx50hnvuGXyDYFTNIrZyK+Wb
	 ds2ap1L6gYdYglrpKgn0uw8PUr2YTbHDKTsdo/ncojBfil1lvzFINctjGDo0+4fcRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AhAGUvl9;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84324606A333;
	Sat,  5 Dec 2026 09:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84324606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AhAGUvl9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796464693; bh=RZbs5MQ3Qkc42p9oPaY7xE+Qt6G7PLBwQFxBbvkIh8k=;
	h=From:Date:Subject:To:Cc;
	b=AhAGUvl9LF1humQf23iWweNhLjr+z18kRtKlq2IVTIPICLmyJKkQNgKYxjRpQVDAv
	 D+WPU1y9mrS2Yq3O7CL5m+DToou9YqUEyfE0tQtIwqvMWP0/XwNAWqdIktWGMpTJTR
	 7EHDzblNcj4nIGqiNmt22aQKnSRmnDDKnJ6J7uUk=
Received: from [198.18.0.12] ([113.200.136.244])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id E8B360E9; Sat, 05 Dec 2026 17:58:11 +0800
X-QQ-mid: xmsmtpt1796464691tiu93hn95
Message-ID: <tencent_4FBD978AB910B102E8FBA9CEAA49EFE25E09@qq.com>
X-QQ-XMAILINFO: MveqF3SLfv1iIfSamjLpNvpWnOi0icBAZNE6N7Mkt5ylVLcDa8uJjbVOW73W5a
	 M0OWeFFTah6wcjTx5Dj9DQ3qsu3joAt6JCRii9osEgtqCjVQKNSAnt2OJUL/d1Bv2BIQih1tA8le
	 ah3oWETk0ekbGQigHWZezhfDrV5XY4fTe5zjFria/N+ZB/WhRD/M3LoH3t8Gym2+BbFZHI7cMKcX
	 Q4gsb9jD5TNuwNBUuyGRiVYchMWX1FR3sPrxx41sEu1MLHcClmLi4GwRH+TcRtDTKkma5qel5sAw
	 9ZSgieANC2DpJtagns/QXU9qbc1qaGmS6j+GCroMLtSGunW1AKBJaZwYPg27XpaThCLAT580YsWo
	 kHIaCJlKibNczqB9/EhlwN4VbrwGLaJpioJUDEplJLerdGUdopA0ZI4m+3mJq8S0ju5vl2qGgUDT
	 LPhgwjLojeZfpp1EmcvmxZSXVfXGIT7EOVxKqJlwjYeO8tFsM8LqfWxHHLvAedZEfaZizJH158m3
	 VpNqM04lrAiI98WdnNN634KX35zhWR5Te3WEo+OfrXzKoGP/Yj5Nqg86SGgjVI02C4dMo1Iqiy6f
	 0/ded0Noc66bQfCZub8mO37MYPYF7p1p/d+IlubeZL8vER7qJGgs7WgP8UdZciZYotWyho++eaIS
	 PfLPCw+VsglfblwdZAxp+GfnmCUAkZhAyLA29J9tkANi0ZYhwwyTTMOov9JhT1kEQXLtx8hDx6d/
	 5i+tUDAnRGE1XsNV9ONdExIKS3c2mjr/nP9Tvg9RXFTyWIgKBuNm+bkip0Ny19z+Coqfskw20DJg
	 gks/IPxG/bOhpV6J3drphXywkgmKnzP8qIBytXPtKAWHd2c9mMBKBst57dF9S9OoaNqm+WtYdcsV
	 LG9XSm5lNmbY9qST2r7r7OA69T5tcgr+YwktjLFIRvqLJOzk/TIIlx4Au8LudadAs0XzJFR24DbF
	 8axhex9zXYGPR5IMltnoR0CMJTU60f745kt88aCYotL63C0xs87To7UnXTnDWF3OstsuSLGcnMh7
	 XGnLz5P4dVq5g/Qlg1Au8eD8n99IHY6rQsgtvwF5xoQD2cHSZ/cE0rwweo0X2XxzhoLOeXG+42bI
	 QK0BTOuIDFBMnUd0BeavnQZ/A+fOJQyTpKMIzcQxffrlszV98H4O1MhHFsRbChFXCFwQjC/dBp0k
	 4JHYXTznNflAhaXmm5B591Bn6K
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Gray David <3059305632@qq.com>
Date: Sat, 05 Dec 2026 17:58:10 +0800
Subject: [PATCH] misc: fastrpc: hold fastrpc_user reference for exported
 dma_buf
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
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261205-fastrpc-dmabuf-uaf-fix-v1-1-b0f2986f5f8e@qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBCE4auEXtuQTFCiVxEX86jWFoxhOiNCy
 N0dk+VXUP9ChqwwujQLZXzU9D1WdIeG4sOPd7CmanKtO3WuPbJ4m/MUOb18KMLFC4t+GWcJIQ1
 DD/RUz1NGnbfw9bbbSngizv8aresPFL4OSHoAAAA=
X-Change-ID: 20261205-fastrpc-dmabuf-uaf-fix-e9fbbd883ee3
To: Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Gray David <3059305632@qq.com>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796464692; l=2818;
 i=3059305632@qq.com; s=yubikey-piv; h=from:subject:message-id;
 bh=mJ9bPjdDuE6cyzfsXdm+BDB9IuKNeBxPiu9GXbVMXsk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgwj0is49AS8uCyYxwlHJOMauj4x7ip
 Val8tYKhMmU7dQAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMrKUm3mj37znreqwSpPmySWrolP+rcZ3hN+bkgnRB/eNrxz9E/SR7ljKIadz1x1v1ZJdpsVlKA
 Zh6tEcXRZ/wQ=
X-Developer-Key: i=3059305632@qq.com; a=openssh;
 fpr=SHA256:+Tn/zHKzxqliWCdnBFskX93wODPcBlm6OBnh5zKg7fw

Buffers exported via FASTRPC_IOCTL_ALLOC_DMA_BUFF (fastrpc_dmabuf_alloc())
keep a pointer to struct fastrpc_user in buf->fl. Both
fastrpc_dma_buf_attach() and fastrpc_release() -> fastrpc_buf_free()
dereference buf->fl->cctx when translating the buffer address via
fastrpc_ipa_to_dma_addr().

However, fastrpc_dmabuf_alloc() does not take a kref reference on fl.
Because the exported dma_buf has an independent lifetime from the FastRPC
device fd, closing /dev/fastrpc-* while the dma_buf fd is still open (or
exiting the process, which closes the lower-numbered device fd first)
causes fastrpc_device_release() to drop the last reference and free fl
via fastrpc_user_free(). Any subsequent fastrpc_dma_buf_attach() or
close(dmabuf_fd) -> fastrpc_release() -> fastrpc_buf_free() then
dereferences the freed fl, triggering a use-after-free / NULL pointer
dereference Oops. Even closing the dma_buf fd immediately before closing
the device fd hits the same bug because fput() defers fastrpc_release()
to the delayed_fput workqueue.

Take a reference with fastrpc_user_get(fl) once dma_buf_export() succeeds,
and release it with fastrpc_user_put(fl) in fastrpc_release() after
fastrpc_buf_free() returns. Error paths after dma_buf_export() call
dma_buf_put(), which invokes fastrpc_release() and drops the reference.
Internal buffers (fl->init_mem and fl->mmaps) are not exported as dma_bufs
and remain freed inside fastrpc_user_free(), avoiding reference cycles.

Analysis and patch drafting were assisted by AI; all changes were
reviewed by the author.

Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Cc: stable@vger.kernel.org
Signed-off-by: Gray David <3059305632@qq.com>
---
 drivers/misc/fastrpc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ca5af64f3..93a358fcc 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -865,8 +865,10 @@ static void fastrpc_unmap_dma_buf(struct dma_buf_attachment *attach,
 static void fastrpc_release(struct dma_buf *dmabuf)
 {
 	struct fastrpc_buf *buffer = dmabuf->priv;
+	struct fastrpc_user *fl = buffer->fl;
 
 	fastrpc_buf_free(buffer);
+	fastrpc_user_put(fl);
 }
 
 static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
@@ -1931,6 +1933,9 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 		return err;
 	}
 
+	/* Keep fl alive until fastrpc_release() finishes freeing buffer */
+	fastrpc_user_get(fl);
+
 	bp.fd = get_unused_fd_flags(O_ACCMODE);
 	if (bp.fd < 0) {
 		dma_buf_put(buf->dmabuf);

---
base-commit: 62225881dad6100844bd7ef1b89e30fac9b313c6
change-id: 20261205-fastrpc-dmabuf-uaf-fix-e9fbbd883ee3

Best regards,
--  
Gray David <3059305632@qq.com>

