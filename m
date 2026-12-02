Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229291;
	b=0Ejrrk/kwdjwyfZlx4XHylYOLcyYTIFdlHqdV684r8TibIyn6wBgQH89MEflU7ZP6o0U
	 TSrLj1/S4Jaw+VmbXpFaqSl0IW4ZTRr6qVs26tVFXBTFJum9hFhKq5//PHmuHd0tw7dEr
	 WARzU8JRKTceZ4MReQNUeLwzmpnaxAMoi9uA4JrjGCInj/e7ZcVqRRng5yAH6IfL8Od5D
	 O/iqXCSVqMddPD88Xcgpbiv5TM+XoeQaSNFyK4FAqCYmmkeC6cEH5+DRSeE87sZ1eC4Pa
	 oX5sc+FajQ8FXjKmttFMuT/ZxRFc5uO7a3AXfxrHZwSupSHLA4lSc1StMfaLeO+FxFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229291;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kryLTpRiR3wWbVTjhRNVHHOnlsE/gYMRJUM1cwsQEqg=;
	b=eZ5czWbmzHHrP66bxCdwRbtKk3Vt3MTOmyichDtH9FvJigFZ0Q15/gs0G9GlvU8wto2I
	 2D865EmNE/fbhTDiWAFxp3I5iDxe47g4zHrsqUhXs0/pBcm5+JROKiFZ1rq0HZGi/EZuZ
	 SuHbtC7tSNegk5FqvyYrTl1V/+R4K4f3eCAkt1yA/rcL/4wNvSj+oqqnQspohoNOYLYbq
	 7RJHXOl5kK5YI1QNtxUa2ieobcutTv2ehy5G9cQKnUFSQjavao73hLpI+DlGm0RKB8O8P
	 0BtAnCFNbH5bAdCIh+PT8HkYZAapodrNzzfRMSlRFJfmZodncizmyEghad15zTMKrUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2F+ffmEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39352606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2F+ffmEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8321F0089C;
	Wed,  2 Dec 2026 16:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796229291;
	bh=kryLTpRiR3wWbVTjhRNVHHOnlsE/gYMRJUM1cwsQEqg=;
	h=Subject:To:Cc:From:Date;
	b=2F+ffmEC7JdRL0/8p750cYcBjcouL2v2hW6MznwmfOBwcAXCjiF/xRHgWj2w/kPlM
	 M0EHpAd5RXwzNux7AU9d4p3xYQY+CsgcLSbtV/sS9TlSHq+8/jpSPFaWIxadYcXWbp
	 +ycbkSHDA8kj3cs/t6IeX30Keqm/Z64DlwUHfNQ8=
Subject: FAILED: patch "[PATCH] net: stmmac: drop the rest of the frame when napi_build_skb()" failed to apply to 6.6-stable tree
To: aiyengar1990@gmail.com,kuba@kernel.org,maxime.chevallier@bootlin.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 17:07:13 +0100
Message-ID: <2026120213-mocha-handyman-a43d@gregkh>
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
git cherry-pick -x ece404eac250fc4be7aa4cec82e8c248cca83c28
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120213-mocha-handyman-a43d@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ece404eac250fc4be7aa4cec82e8c248cca83c28 Mon Sep 17 00:00:00 2001
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Fri, 13 Nov 2026 17:13:40 +0000
Subject: [PATCH] net: stmmac: drop the rest of the frame when napi_build_skb()
 fails

If napi_build_skb() fails on the first buffer of a frame that spans
several descriptors, stmmac_rx() drops that buffer but goes on with the
next descriptor of the same frame as if a new frame started there. The
rest of the frame is then passed up the stack as a frame of its own. A
frame spans several descriptors when it does not fit in the RX buffers
of one descriptor.

Mark the frame as errored instead, so that its remaining descriptors are
discarded like those of a frame with a receive error. The frame is
counted once in rx_dropped and once against the NAPI budget.

Found while working on the sun8i EMAC jumbo frame series, where frames
over 2032 bytes span several descriptors. Tested on an Orange Pi Zero2
(dwmac-sun8i, MTU 4070), w/ jumbo series and error injection.

Fixes: ec222003bd94 ("net: stmmac: Prepare to add Split Header support")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261113-stmmac-rx-skb-fail-v1-1-fcaae89f2d2c@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index ee63f5ecf570..9a9c44aab2e4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6045,7 +6045,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							 buf->page);
 				buf->page = NULL;
 				rx_dropped++;
-				count++;
+				error = 1;
 				goto drain_data;
 			}
 
@@ -6081,7 +6081,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (likely(status & rx_not_ls))
 			goto read_again;
 		if (!skb)
-			continue;
+			goto next;
 
 		/* Got entire packet into SKB. Finish it. */
 

