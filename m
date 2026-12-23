Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036548;
	b=4R2JP57CmDKvjw4DeRA1u85rbuM7fWBULUowGvNRjlcE1Haq9og2qyyi6/ZC9hT4E/cM
	 C9zAcVaAt/2UYrQ3JNh3uqgY8i46/RByj81jPdtbodB96bvaXyHY7kipYrQCT97SZ83Po
	 yrEFOXSwPp4iji7ONy+U4948aj5r5iWCgu+Is87D8WDwqOS0GBiFhOqOhVokJOD6kZwMa
	 51VMPe0Rkz2CxxBb/wtqaEcY+b1qlvwBv4mW1Nzk04oglO1IaKYldMUaeRvcdyCxKRwW9
	 stNaOMsefZIB5U4XFL4jDbt7cE/cqEFWRcieh3Hgz1bAUsn6heaR0POEYturx77JwZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rYTg28I+qagRd0SeZW9M+XAxJT31fTnNqhfOeESiFvg=;
	b=b83wOgsXSHchLEVUn+QjFTQBJFpWGY4RWv5gmC7zRW+R41lYnuRCJvYjPhgueLOim9E3
	 IwMChX/iO5Gw2xuhBJmkqkUY38DCNc6UI1HIWXY0C7YFn5f+VjqWQiNr6IWSe0D7sYyhw
	 RWsuaAiVTUhpALTKfQP57UD8pUNxeSs5Ybf3/s8fKZodgbyp4gvtRJesfUpY3ayNYaHJl
	 0OR6a3xLAiQwGZ8WdrGalVGp9AhoaN3V3qe76dRTuTBlAwB9EiyWg2L2evqFyYepd7DLa
	 70WmHw+XTgDFREaQu2mg68ZZK5bet1yX/kG9P/cNAe8JF0w/bJ0t+FatSq8rEfIKxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lavuWqMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95736606A31F;
	Wed, 23 Dec 2026 14:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lavuWqMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D361F000DB;
	Wed, 23 Dec 2026 14:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036547;
	bh=rYTg28I+qagRd0SeZW9M+XAxJT31fTnNqhfOeESiFvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lavuWqMcSE1rUfuC5gRBfuQi6fF6dXBzTz25SjuCxV5R2lvd9k5MLC0Sp6Baa3YpQ
	 rQIJvkNODPVPCGVf+jX+gsMx1FZK+OhCgmbkOoxKR1ABHi5Unibrss03iP5sO3zfDR
	 iOiVdwq1yyasPgUh/NCvG5ikcv1j6THtQnLlU/BPF3HHe7ILCHgbm+/Q9cbeipqiH+
	 XufF70H1d5OG8UMe+zUQsH9wMNhNLxinf4inFED4WvfXJiEPqQFS9z+nQOoJLNUnGA
	 F6yKgp5+TBpqPnzsL8Cqjc6DxEaBhW9x8XAbImQN7C5XoEkmUxoADZXg6YqiERQ/tB
	 ibga6xeMp16KA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 04/10] can: f81604: Anchor TX URBs to urbs_anchor
Date: Wed, 23 Dec 2026 14:33:49 +0000
Message-ID: <20261223143500.2034586-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc2.307.g244b56dba8-goog

