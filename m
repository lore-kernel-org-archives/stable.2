Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419944;
	b=ooUBmWnuLC6Nfg9HvQtUK9u+9FsX5Ugc/ZAnyR2Ai62zNseGYIYC5WSVVTjKLgjtmOX/
	 OJo+TxAnbwvEPeS1mIoMYFOKJABluvfDwOJKqnudxqggIHua2QMxPPN8aHJSN88Vs2guP
	 00KpqDcaY/JO2lCv/01yuiHoXwbK0qjIjcvx/JBVbjVafacHd6A0DaGBsyVS+ieh976PC
	 8NBR90bbH4W/jUdFNaz0T2RtIw1fWblxLAPB/OGUc0Z7LRI5QyQzsPi7Dk8K4cGlUU7pI
	 s9iDDvzYpQoJV5LGwPxkNo9AUDtT61LNYMAi3IzmqW6IIdbdOB5lJCsiK7iuRDWbIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419944;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8CGIi9e2j63NCcYl0LZ7uwVgQvEb+Gc21JKhtYlhRRY=;
	b=XKS2KvS1ZgzpAcbaL9JJehuVRvpegr7nwmloFpkKhiWVFqOzjmxADq0E7WM5IHSLCbK+
	 FEal4FYvlYPCbiAyPrAI2VvMG7wI2kCFO4gX+BAmCwBxCaS6SYhCiXvyoHM0hSbpLfvj8
	 w92ZTrnMX3w68FK5nTzoz2JwpzO2zO+u16IZkDs86CN34+5jbC43a/MoKLr9nAGuWaFfH
	 HUxL8bakjN0hJ5RubKC2oEuM79xPOBETs82yKGQ6jqc2jHD0cpp0+tSbjoGkfW9F6LLDE
	 aezIvbpQeLrx6thCBiFodchaN4GMRiVHq3OgN7kyP4kT7D0ZnLCey3Q+adp6ZwT2SKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xSk/JTq0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA324606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xSk/JTq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F394C1F00936;
	Wed, 16 Dec 2026 11:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419944;
	bh=8CGIi9e2j63NCcYl0LZ7uwVgQvEb+Gc21JKhtYlhRRY=;
	h=Subject:To:Cc:From:Date;
	b=xSk/JTq0H4/Pl14IKjJx1rUJ5OCCya8egPryFP+3tEdz0M+Bx/tTCRDYYH1OveAHK
	 ilMx9lQWa48mVU00xT7V/r949LzsdrtIcaEr9i3ICc990JN9Y5vq4cE0zpuM6TM+nj
	 DgdkcROLagD3j/npt+Ti8HRLBLUYZeeVSdwm6nPo=
Subject: FAILED: patch "[PATCH] nvme: mask the status before checking for Host Identifier" failed to apply to 6.6-stable tree
To: kanie@linux.alibaba.com,hch@lst.de,kbusch@kernel.org,nilay@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:42:06 +0100
Message-ID: <2026121606-sporty-idiocy-f06e@gregkh>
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
git cherry-pick -x fa213b4b77bbe032fd6b0ae8dc5bcce5531ef206
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121606-sporty-idiocy-f06e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fa213b4b77bbe032fd6b0ae8dc5bcce5531ef206 Mon Sep 17 00:00:00 2001
From: Guixin Liu <kanie@linux.alibaba.com>
Date: Wed, 2 Dec 2026 19:58:52 +0800
Subject: [PATCH] nvme: mask the status before checking for Host Identifier
 Inconsistent

nvme_pr_resv_report() retries with the legacy data structure when the
controller returns Host Identifier Inconsistent, but compares the raw
status returned by nvme_execute_rq(). A controller that sets the DNR
bit on that status never matches, so the fallback never happens and
the reservation report fails against such controllers.

Mask the status with NVME_SCT_SC_MASK, like nvme_status_to_pr_err()
already does.

Fixes: 5fd96a4e15de8 ("nvme: Add pr_ops read_keys support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/host/pr.c b/drivers/nvme/host/pr.c
index f5711702b16a..f0aebf890e07 100644
--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -219,7 +219,7 @@ static int nvme_pr_resv_report(struct block_device *bdev, void *data,
 retry:
 	ret = __nvme_send_pr_command(bdev, cdw10, cdw11, nvme_cmd_resv_report,
 			data, data_len);
-	if (ret == NVME_SC_HOST_ID_INCONSIST &&
+	if ((ret & NVME_SCT_SC_MASK) == NVME_SC_HOST_ID_INCONSIST &&
 	    cdw11 == NVME_EXTENDED_DATA_STRUCT) {
 		cdw11 = 0;
 		*eds = false;

