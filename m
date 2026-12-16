Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425638;
	b=oAnCZxo5Lq2y4WCf4YcnCRWdGOKp6lvqEF8AzzxOz0IFuZiNOGVf7F7IhGIfv74K/ueK
	 RDmpGvxRxmRrtnNdAROEO3Fw1+TZMPWh4ebuQJSbQ8LwKZYlwZz6gczUhlxXqYV8Lchci
	 bZD6sM+B1vzjAAXxjLnS/ipFiMjvRlNYdwFpmZWDHq/ymxgXh9xHOebCt+OH5uoypXVNT
	 QkuughGu28ewTBW3Z6h5ggyahNTfUc3Om9NdvCD5OUHLKXk4XrcD8ls6GLF4hurswpzKv
	 dXGp6xtlVUmj47iS8MUreqkRpUK/8Lr0o1wKzewS0x6UQ8AlBt9jQ7XZmBuCr7oViMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425638;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MX7Z7XSSOq3c7qZKCC+UqS/Kd2YTzQxh8y2L8ccKJkE=;
	b=ujfJo0j3bvHMMHIV/Zm1Xgt/D/JJAneATkhvCTYxRTOwMtQH81gCfC3fhYw0UtYlxTlU
	 mnY0ageYl4BRBskN3eD91hnkV5alrk8l69GbH3VdAKR16PDJIuqMcFsCHkAqS+xJIYSGW
	 UBDqe966aKVVQ2M69Pg89RuBkeMKJXjkli15ehoAxqtrLwAfjaigoiks1tt16Ne0BR7fI
	 hqPgY1vUfE/XaKA7/MNRqlC8/BNTonGq2cfM4o0LKErfVrYSLpzmEhair7L0ID3yC8rtS
	 0P2exYrmBsIwxIYJnphoZbkpAjMmaQu/tjflAIHWlkgQotKIHsyqOq2e13lJK8pT11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YXS+h0Ud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17476606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YXS+h0Ud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686AB1F00936;
	Wed, 16 Dec 2026 12:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425637;
	bh=MX7Z7XSSOq3c7qZKCC+UqS/Kd2YTzQxh8y2L8ccKJkE=;
	h=Subject:To:Cc:From:Date;
	b=YXS+h0UdXL0+HjdWLoLPQMOM248PYvuQ1xku97Hd2ZOOaJeKJ69ECWzg7Ai61AFFR
	 /CcJvhL0S7Gv3sirdBhTujDq4cknJ7VjY8KGgKiE/unwVDsJnF6Sy/8ekwg5psq3Fn
	 w0qSYW04Sg+ncE6G5+KeyL4lziDegAsKkNseJwYU=
Subject: FAILED: patch "[PATCH] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()" failed to apply to 6.6-stable tree
To: metze@samba.org,dhowells@redhat.com,linkinjeon@kernel.org,pc@manguebit.org,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:10:11 +0100
Message-ID: <2026121611-stuffing-ashy-f3fb@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 212c013e74c4eb2406ff84149dba69b07df2c8eb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121611-stuffing-ashy-f3fb@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 212c013e74c4eb2406ff84149dba69b07df2c8eb Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:00 +0100
Subject: [PATCH] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()

smbdirect_connection_register_mr_io() ignored the return value of
smbdirect_iter_to_sgt(), so a failing extract_iter_to_sg() went on
with an incomplete or empty sg table. Fail the registration instead.

Fixes: d08089f649a0 ("cifs: Change the I/O paths to use an iterator rather than a page list")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: David Howells <dhowells@redhat.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index af613a7405e7..182bf64426ea 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -242,15 +242,24 @@ static int smbdirect_iter_to_sgt(struct iov_iter *iter,
 				 struct sg_table *sgt,
 				 unsigned int max_sg)
 {
-	int ret;
+	size_t len = iov_iter_count(iter);
+	ssize_t ret;
 
 	memset(sgt->sgl, 0, max_sg * sizeof(struct scatterlist));
 
-	ret = extract_iter_to_sg(iter, iov_iter_count(iter), sgt, max_sg, 0);
+	ret = extract_iter_to_sg(iter, len, sgt, max_sg, 0);
 	WARN_ON(ret < 0);
 	if (sgt->nents > 0)
 		sg_mark_end(&sgt->sgl[sgt->nents - 1]);
 
+	/*
+	 * Kernel iterators return the bytes extracted so far if the
+	 * extraction stopped early, an MR covering only a part of the
+	 * buffer must not be registered.
+	 */
+	if (ret >= 0 && ret != len)
+		return -EIO;
+
 	return ret;
 }
 
@@ -323,7 +332,13 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
 		"num_pages=%u count=%zu depth=%u\n",
 		num_pages, iov_iter_count(iter), sp->max_frmr_depth);
-	smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	ret = smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	if (ret < 0) {
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
+			"smbdirect_iter_to_sgt() num_pages=%u dir=%x ret=%d (%1pe)\n",
+			num_pages, mr->dir, ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
+		goto dma_map_error;
+	}
 
 	num_mapped = ib_dma_map_sg(sc->ib.dev, mr->sgt.sgl, mr->sgt.nents, mr->dir);
 	if (!num_mapped) {

