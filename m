Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355657;
	b=2RFVnLxOQCbwvnSOC8wQzrUHAi6UTN0wzxUdSrldEPFPfYkYKiTL0SrxmI5KUGH8inOq
	 OnThCpGrymV1v2ZU4d2olwTOL1MCLV9MO5yMH7gcgWh2qA9/jkUPU0+UHVTg5vEZmUmcW
	 udDP0tAXECvd1Xcy+GvBZtRZ3Rn1PdLlhbO7SODdVGIfTEoD9k0h6q4ogjSpVBIlAntWv
	 yW3Vt4BgsTGFO59G+dmIWtCQ2RICGmVcLWvoh7bxsbhRQjfXHFtSFnTiJB8dySjlgwkRI
	 7ABnzUa98uPX+bdbqTjpZki/W/jzhYIX/1J7NR/Cvxjw1gFlba38PGttNLhKffHraJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355657;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=njRtvjEqEihVYdE1YVaTU7VffSYEzCtIxB1pPkWVtP8=;
	b=GCHNo9Z1i2jPJ5BMGsRdnq288g7v2svuvAQiVjVovmudgdqokz5VYlUB+49FpoGu6W2l
	 P/b6b3Q4WGPZ3SU4blNPBoTf/zNyrpmtUrag62s5AMDHXOOd74LC/QsOyRp6JSZJVHgfc
	 M8mF4wtDT6gB5Q5Fdev2mm7auX1Qx5UsyRmpvXNZ6mpZCoaClbX1NMj9m1lQnZKTM26se
	 6GSmxuR7XT+/zksKmP+Y7bd0bnKbQKVPRE1VtcjckoIN/1e38DK3ekDEmuXkbUfI3Ed8m
	 ws6G/Vj/Nn7yfy1/4aym+eJcCBkimXMTvMfNTKkYg5CT8rbnpYAeQztUPh7/zypJUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wufegwjg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379D7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wufegwjg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC841F01564;
	Tue, 15 Dec 2026 17:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355657;
	bh=njRtvjEqEihVYdE1YVaTU7VffSYEzCtIxB1pPkWVtP8=;
	h=Subject:To:Cc:From:Date;
	b=WufegwjgZH+yzc50RTL4LxSjiNrvzgqnXBujvUaaIvC+4LnEN9wDQE3bG4lSSNHLz
	 MbWqJAKekCBb9rlHdFqPCItNsbN1o1zonH5ZO6BQc9UFfiji5Dwz6SwN90BeBPCPYj
	 F3eUeE9mVwkl97FK80h6h4xmoLwVIXETHnzLjw+A=
Subject: FAILED: patch "[PATCH] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in" failed to apply to 6.1-stable tree
To: pierpaoloiannelli18@gmail.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:19:52 +0100
Message-ID: <2026121552-stadium-vanity-0d21@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121552-stadium-vanity-0d21@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f Mon Sep 17 00:00:00 2001
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Date: Thu, 26 Nov 2026 16:18:16 +0100
Subject: [PATCH] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in
 zero-copy

dpaa2_xsk_rx() copies the frame into an skb and hands it to the networking
stack, but never returns the UMEM frame to the hardware buffer pool. The
frame is neither redirected nor recycled, and ch->buf_count is left
untouched, so dpaa2_eth_refill_pool() never runs: after
DPAA2_ETH_NUM_BUFS (1280) XDP_PASS packets per channel the pool is empty
and the queue stops receiving.

The non-zero-copy path does the same copy through dpaa2_eth_copybreak()
and calls dpaa2_eth_recycle_buf() after dpaa2_eth_receive_skb(); the
error path of dpaa2_xsk_rx() recycles the buffer as well. Do the same on
the XDP_PASS success path.

Not tested on DPAA2 hardware: the defect was found by reading the code
and reproduced with a userspace harness that extracts the real function
from the tree, compiles it against mocks and simulates the pool
accounting.

Fixes: beb1930f966d ("dpaa2-eth: recycle the RX buffer only after all processing done")
Cc: stable@vger.kernel.org
Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Link: https://patch.msgid.link/20261126151816.173729-1-pierpaoloiannelli18@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
index 4b0ae7d9af92..ce9094ccafc1 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
@@ -142,6 +142,9 @@ static void dpaa2_xsk_rx(struct dpaa2_eth_priv *priv,
 	/* Send the skb to the Linux networking stack */
 	dpaa2_eth_receive_skb(priv, ch, fd, vaddr, fq, percpu_stats, skb);
 
+	/* The packet was copied into the skb, return the frame to the pool. */
+	dpaa2_eth_recycle_buf(priv, ch, addr);
+
 	return;
 
 err_alloc_skb:

