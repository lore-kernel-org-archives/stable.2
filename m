Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182599;
	b=jbmopg7VlvtXoGtt4jOiXvFhCsgJ43pBRKgNrzn8ucR/XwuDch0zsHSUgesdlLQL1IeV
	 fVoBlQ1MJXRx39A8Cr043KBndoc4+wl1DLwr13gKscQDd6l6hYBoFdG7V6wwr4YcJQ43A
	 yEzW8kXCItAulnBiruf6VHQKaRsEBNzCUqkh9+ePjxcfmzfkgSST7jLrK1OWYjDgDnFgC
	 fQsCkeN2Y9rEYH/Qr2iejt48yzT0rW0tP0Zz98rHi2cfVXcjNOvlhAIO2esG/eJWBNmIs
	 Wix/IyJ5aUlfqoLM3kAdbPPgQwLCH/KqrwMcaz9QPuZiZsYEWo9EHmsKRkdP1+k3kkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DaJShCZ/5lKFrHl+tGmHs1Ca7NdJIyVs4nBKr0vFlso=;
	b=pZ1tb/J5QbnoGuFy8whWicur1UbapN9vDk4iCJ9FrlEEgPZGsxfnLU7IxdE8uu860AQo
	 ppPgSOFXiOwKy0Z5lXE1vnmViyj9F6WTVhQ+DUMDtCew7yrRahJkSTEGtfPQ4AlXQwVns
	 oEAdDAJ2APgHxnrgrQVlQuPsiBLu8rah2vjIPxoCwKrXGZziA08xkJBeH6OQUpF6imyK9
	 1ThJYKpz58q5LSjUovXxrBeEAhl7XXcqBxuadQ4WmIkeivAKbHqJdJs5XTHgt/bo5Gir/
	 pcCUX5tos2Ozjhly9dgBTU5JrmCpYb+Motp5WBHEJIOTDq0JYli2Pwt9voWY6CdgTqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmFLqiw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33223606A327;
	Sun, 13 Dec 2026 17:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmFLqiw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665661F01562;
	Sun, 13 Dec 2026 17:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182598;
	bh=DaJShCZ/5lKFrHl+tGmHs1Ca7NdJIyVs4nBKr0vFlso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AmFLqiw6rMKTm7TMSulGsLtEi7ZyoVVACe47cDpVARsxAZBHywacsjIEl/PrpTDHB
	 L3BcgTAEdrpKOtOfT23GFf6/Iwafkz/q0CcsTQGM7VaJYF/GCqian/8i1WOaIdrEA+
	 71DbvwuvgwPIxpwGlI6W4xAf6GAVzi/IJrVIKbrRntLX0Fdcw1SzRrAQk9lBYRaVPp
	 mfiQiMqwlWMlAbPjnJNb+HxNHFamzCwsc+ZXCc9t7UlTqH/arTf7jDC9NJtvLqBamB
	 cy3I4ZVOhXbcUPHWBlUalzJNMKg3SqkzckRa7OBuXGis+y7Knti3lf/u+kRLweDaox
	 I48ffEdGs5kSw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 04/10] can: f81604: Anchor TX URBs to urbs_anchor
Date: Sun, 13 Dec 2026 17:21:21 +0000
Message-ID: <20261213172231.3533738-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

