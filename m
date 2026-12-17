Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516327;
	b=FZNXe7IV/cw5z/5rVTaiTkBOJdl1xXUcBtXByVo7EjW1lmO0nHEd8ex7YH/Xbrc0rNqL
	 YzeUW/F5ZzpyuxIo9iPACswvSnoQ97BNABxRugfwzAqM/0M+UHt8EXi9lfC8Qt3nt3Iqc
	 DQDpQpN5fQGMdHnRzldpD7W2OVQXI4Yo1gcv6HJyNgPZiQ07JSkmQIVtHv3hWiMofTth2
	 qii93+7w4FShK6jRVMGjyzmreH12ddeaxeBhvfJfF21QPUnYv+m1HJ0T/N4Q1+sR82GF6
	 jllhYxGgBXGnKHVPOWOnjXt+OcdThbpGK0ZZeSMfS/7AP8vjmZ0qrks091QR3pPnFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ELGKcy1EJadZ7cGomO6ja4pzTa4PdesR14awhsnPkfY=;
	b=yTvou7pv2+Te2uGLNKX6ym9VkXRuuybyGgupqkocnd0QdOARHS2Gp9Prm5vSAlgmWidd
	 ZoV4YMNf/mmw4lMHef76dt/diySSr0okuw2ZnNBvDxRCE4F+GQeWE7eWK62FqpTenHGGs
	 3m3VQeJYPA4TfNQzZQ2W4cU0oCxMXP+FlEPNy0jDvmonxbURXElSaA6PY2aM8D6clBr1l
	 3tI2AU5I433ARFqBFt7dSwjoAy90JeiLyiC+13U2lxzLd49SY+PBYN+BlGe4QiCzsJVOz
	 bQsP+LOX/yPLG10o7HeMpisVqs4YVyKDrnzIZMGZ42XeHVjMzycrQGTtp/hhDYVGkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh4sSfl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EEC606A31D;
	Thu, 17 Dec 2026 14:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh4sSfl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D848E1F01568;
	Thu, 17 Dec 2026 14:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516327;
	bh=ELGKcy1EJadZ7cGomO6ja4pzTa4PdesR14awhsnPkfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh4sSfl9ZEuvwHF0UYiDGR0IA1gEQtlUZ2JBseT2LJbW5MVzupDfe0DpYXqKMAFL8
	 uU8m0XwAZFdmBuoadh/CBYa6Fc9T0ONGYZ7ZyRkg9UWT43SIR2QfNGGuSHbdzF76Cc
	 f0WrpFDutZIG65kvY8Z2UTEZPagvi60tcqnXN6tkLN0oZv3sreAyKDp5PtmgfpDoSC
	 FYLBtx6GGUHQ+XQntLRkFxYUjOocYauRz5eS2aCRG1gPHO15Qjcm4A8L4YTqo9KkZa
	 eKj1AsFDw33Y0Y6/BrFRpH/3hAxdJurR8FUWrCgriKZBszSP/KvooulPTrVxAQ5Ai4
	 kUwrejBUYObcQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 04/10] can: f81604: Anchor TX URBs to urbs_anchor
Date: Thu, 17 Dec 2026 14:03:28 +0000
Message-ID: <20261217140440.2825660-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217140440.2825660-1-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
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

f81604_start_xmit() submits write_urb without anchoring it to
priv->urbs_anchor.  As a result, f81604_unregister_urbs() does not kill
in-flight TX URBs on close or disconnect, allowing
f81604_write_bulk_callback() to dereference the freed net_device after
free_candev().

Anchor write_urb to priv->urbs_anchor before submission and unanchor it
if usb_submit_urb() fails.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-60993383-cd44-4ca8-994c-7a7aac385ff6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/f81604.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index 22a6cfa5de9a..fa14b6839e05 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -992,8 +992,10 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
 
 	can_put_echo_skb(skb, netdev, 0, 0);
 
+	usb_anchor_urb(write_urb, &priv->urbs_anchor);
 	ret = usb_submit_urb(write_urb, GFP_ATOMIC);
 	if (ret) {
+		usb_unanchor_urb(write_urb);
 		netdev_err(netdev, "%s: failed to resubmit tx bulk urb: %pe\n",
 			   __func__, ERR_PTR(ret));
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

