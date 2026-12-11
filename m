Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996999;
	b=a78SiZcf5BjaiIKmZMJoSnA6y9iZRxAXj9akqqFNbhG6hTm3NK9k9SBs40fX/tjW/XQA
	 fcJBnZVXkz7ivANXNOg09e273ChQdS38/NO23lcuc9qEFAdQ6zPp9eC+qeRURWA3TWSlP
	 9za3NXLviQeX8izueHkRGfTZkFblV+sL45HlbH/ask8m0UXEDGTwD61ncHndMJRftmclL
	 HjvO6++TuxDBhcWdAOq0a3n3WGOTnd7BDdCtOgFxpzmTiwxqfSbINXhnF3buniwkkDRYl
	 JUZWXGDSWBz1vsduNGx/em3bXPmSokl7iw6yyFScSvmdgKJaiD31T2fSKGXJwIPAD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4ta3AM+4KVO19tI+XfZw3VESEDwfQSpft5vqaXlmzVM=;
	b=ctbA5Fk14tHqKlCWH6Wbndb1snGaIu8gJ1qXh1pbUZcLplK6IHsRB37L+AwCllzcDY4K
	 3vd+GXsJeVwYVot1dt1cwRCQQgFJv8gVeNzr+jAklz9JLePP9p1QKbYksa8lTPjJPlOC0
	 H1+ajoXk4BB82PEXeKvZ/urRPl9PY2+R/AXcfy4ASKDRnAyPpg2JdczECFq+3XQYANt+S
	 g/0gj0JFnHMdty6y27tQ1A6WbB2yM49cXfQR7DHd6Jjb15YCfzFddK5erx9q1nrH0m7kg
	 8TZIgld397gRtVOh+bE7/RqOEhdU2+8IACbtXxpY8FXZ+PCZHOMaJyKBt7fPMBu/nXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKeFz92d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED805606A325;
	Fri, 11 Dec 2026 13:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKeFz92d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707E21F0092B;
	Fri, 11 Dec 2026 13:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996998;
	bh=4ta3AM+4KVO19tI+XfZw3VESEDwfQSpft5vqaXlmzVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKeFz92dHSoqoxJThPtMCEqtLHFLU58ckWPGk82YDnOrWk+ebnHod+BVrKkAlMfck
	 /z6XteVvpE1K1r9oAr7OLgbRFOFzDqTJGKzm0ad+jIo5sKgKHPyk5jRDVJ58zuQ0a7
	 i9Ww7nwGdjSC9Dx6dOXMnTWDo+0JZI3EMNnAtmmn990gtnBEh7HzBD7Nprw3tHnv9V
	 AShn9cOhews3SKYgxy7FiyfL0qf5ePVcCDzQ0IixwYoFaPl8Lw4uEu3TjZZCt4+cjT
	 xCSL911CvgAJm18WxE5hugFE5hRvQiGWvxUkZQqhhfS43u9Rpn3GYA4fHw9kUR/Sz5
	 +EawM/5tNfrlQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] can: f81604: Cancel clear_reg_work after unregistering URBs on close
Date: Fri, 11 Dec 2026 13:47:49 +0000
Message-ID: <20261211134857.3855305-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

f81604_close() cancels priv->clear_reg_work before calling
f81604_unregister_urbs().  An interrupt URB completing in the window
between the two calls can re-schedule priv->clear_reg_work, leading to
a use-after-free when the device is disconnected and freed.

Move cancel_work_sync(&priv->clear_reg_work) after
f81604_unregister_urbs() so no URB completion can re-queue it.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/usb/f81604.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index 4c3e22110a19..f5b29752e353 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -1078,10 +1078,10 @@ static int f81604_close(struct net_device *netdev)
 	f81604_set_reset_mode(priv);
 
 	netif_stop_queue(netdev);
-	cancel_work_sync(&priv->clear_reg_work);
 	close_candev(netdev);
 
 	f81604_unregister_urbs(priv);
+	cancel_work_sync(&priv->clear_reg_work);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

