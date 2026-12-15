Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340913;
	b=RORwtCFhh/EpzNsRZr0R670GlIW+Am1D+Ht1T9enfsd4OCBtmq0OI34JE8BX34NDn/ij
	 l7pXVXiHzfwXOpa8jcz2imNM2VHAWdjBm85ORh/3o2hZ71o2aDtNQbGnwbS5JJ21XVhWn
	 LLNEfFeYbaHVjNnBf+Wtxt9d7elkEcSlMI1Fd9VDYEiAg3fMTxwkFRsUP2kSo7hgt6dsP
	 CYFi/YtiZdraxpERVTKJQ8HuEpZ3/4HYQPiXSX9HaxuRJZUNmtly1gIb+OwWwJt3aLII/
	 2urIvhuphQcdxmAjVUnrH4p0Mn9ORxb3tqCRo15v7PpsKSBaGd1NnvYZCshc8EUvA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340913;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a7j0Ox6QfTL6MLN+tSIFkNxWiwW6wrv+6WFrHPfLYV4=;
	b=vjjFHs+f3OwEw5MuJ1jnVxYuqAu2bfghyzJZCamEpVg0qwy7DWAqVvr3H4OBlWZXXfFy
	 zodIBlJJSeV3K+ABHbL/6m3kS3DRPDYpyirZUbLAPBbjTZUOAFhhx9+xix1DXXR8lwHXs
	 CdMw/I9cOHgh5v0qafduuFwzrJbCA+wUlqp4vQ67j4MmJAv6vW0+EFIOHtGqQkoB9hKW3
	 +iD1VJKb5qCu9UAj4uxZZyvnkXzgbRsh7NL34M2d9xTzT1x77pN6psg1clYap3LA6w4dW
	 NSHjZVph47CtczPK4stcQs5J6RK36xW95zFNJqSSsEPsObWrBOfx2dIHH1ckXMqMRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k1AwAWAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259BC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k1AwAWAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A211F00936;
	Tue, 15 Dec 2026 13:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340912;
	bh=a7j0Ox6QfTL6MLN+tSIFkNxWiwW6wrv+6WFrHPfLYV4=;
	h=Subject:To:Cc:From:Date;
	b=k1AwAWAeNxPfUmnbhitkczdIA/TNZRS1OC1BQnEsrsXJn4TVrzL7ab6Fv/yM01fzh
	 +fKSqrXSP4Bo1CMa3lcKxrmzP8cDwIF25DAoJ7EFAcyKqhtyWn4u+YBsky3d3zB0zd
	 p9S3W+er9+7fUVqRRj5+qDzY9npi2x3Da8FbCenw=
Subject: FAILED: patch "[PATCH] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing" failed to apply to 6.1-stable tree
To: zhuling0805@qq.com,mkl@pengutronix.de,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:14:29 +0100
Message-ID: <2026121529-reflex-parking-fe09@gregkh>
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
git cherry-pick -x 0bfb76b7c9274566cbcfe264e376dc18ad405059
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121529-reflex-parking-fe09@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0bfb76b7c9274566cbcfe264e376dc18ad405059 Mon Sep 17 00:00:00 2001
From: Zhu Ling <zhuling0805@qq.com>
Date: Sat, 5 Sep 2026 00:20:58 +0800
Subject: [PATCH] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing

can_fill_info() emits IFLA_CAN_BITRATE_MAX with nla_put(), which consumes
space for both the attribute header and its aligned payload. However,
can_get_size() accounts for the payload only. The resulting underestimate
can make filling the netlink response fail with -EMSGSIZE when the skb has
no remaining slack.

Use nla_total_size() to account for the complete attribute.

Fixes: 2290aefa2e90 ("can: dev: Add support for limiting configured bitrate")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/tencent_D1C873B86B0E92011A264B0E196B911D5308@qq.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3924d490-baed-49dc-880a-6fd1163cf08d
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index 521e2496e2cc..10e7ccaf40fb 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -833,7 +833,7 @@ static size_t can_get_size(const struct net_device *dev)
 	if (priv->bitrate_const)				/* IFLA_CAN_BITRATE_CONST */
 		size += nla_total_size(sizeof(*priv->bitrate_const) *
 				       priv->bitrate_const_cnt);
-	size += sizeof(priv->bitrate_max);			/* IFLA_CAN_BITRATE_MAX */
+	size += nla_total_size(sizeof(priv->bitrate_max));	/* IFLA_CAN_BITRATE_MAX */
 	size += can_ctrlmode_ext_get_size();			/* IFLA_CAN_CTRLMODE_EXT */
 
 	size += can_data_bittiming_get_size(dev, &priv->fd,

