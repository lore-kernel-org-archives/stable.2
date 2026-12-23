Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036555;
	b=rJHpEJTIFvt9Isu+xZBiFn/vofJ8r3JRtZbaO4zHGaXcZ3wGxczNKmCCQ7c66DdZJL6O
	 Wy+q1LJP0EW0YiXobMR9LmveynCeq7O9pJyfJwHlR6Gw+h8g+MMKkUS/nT2EHo4adbRuM
	 vpN3VnHacYv05NPSInLivvIfjg0dd5dQbb1gcNwDp/+SUzUcBcPwsmbj63JGI9wz+M68e
	 4fPfO0BfWBSlRQmfSLmOvr6urKu2o/HpgnsFQQmdzoxay0uE7Pufp2uwwPjGjlA1avbYO
	 uc5/e6cD86oNT80xGegJ5/Ybl6Gl7y8QLIkFcgHlY1J4MxCv+EtXMGE1uWh433vPq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XRZ9oo5mbiDjqYOfhQltChubYHfL1ziP+B3NpBIPX9Y=;
	b=rhx8FpeAlTz+SxE3dnysX+LWCl0JEvUcB8SJt15Rx7Qs3HIFMkjCPK8K9lwdv3sxJW/C
	 cTMa5VtIPXwPGdFv8mQMhpcx6Fy9IlksPA3xLtnHe3u65RlxP5gTz0lrGBH7L3Pi2Qrf4
	 FeY4Tm9whQ3/y6WlrJjaV4Ze+lVc5dGdZimh/to+pYO4bQ7Wtq8aD8vcLQGafZpttkhSy
	 rD85L0ZqvwXgTkIzYF+WFFhSg9D+Dse9KUCrqirwC3I+OkqRjeQX/5qMLaPr+0lFJh0Zo
	 rFLzkt+lklMhSwcHlRlDjFUbpZG4IwOayoBxo0TNn8zJBdeXk3kbEL4krl8br5k62mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inaj+2fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A7606A31A;
	Wed, 23 Dec 2026 14:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inaj+2fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A4F1F000DB;
	Wed, 23 Dec 2026 14:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036555;
	bh=XRZ9oo5mbiDjqYOfhQltChubYHfL1ziP+B3NpBIPX9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inaj+2fdnqDKdzYvPmd+KxNcbVjyb7SJ0f372ineU5V9AqDWJXY8dOr4kxm6XH6xh
	 vuUmQnHfqWOR/cCXrBAkRUuAaoiUr3uswwQDrS57avLoNk7HAvtl8TkBcqEQMOz4Zv
	 4wtPOPg+eEkgCdHCewBku+dB1uVQFK+GhQYWGRTtYvcdHFIPjOqN2eDoGQH2Psw9nR
	 KbaHuN5gNTs1HTCYINkqKYXROYl6pzFS7aHkjnR4H6E3R9zoeFwUnrZ2B0O4sWfMIB
	 UBmxOmiFPJyLnzMMSDzSw0prd9h1ui9A1SrlgmSOHArIfKv47WFVDenei6wORyt/By
	 WhFKuHGih84GA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 05/10] can: f81604: Register URBs only on open and cancel work on start error
Date: Wed, 23 Dec 2026 14:33:50 +0000
Message-ID: <20261223143500.2034586-6-lee@kernel.org>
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

f81604_start() is invoked from both f81604_open() and
f81604_set_mode(CAN_MODE_START) (bus-off recovery via
can_restart_work()).  Calling f81604_register_urbs() unconditionally
inside f81604_start() submits duplicate URBs on bus-off recovery and
allows a racing restart worker during close to submit live URBs after
f81604_unregister_urbs().  In addition, if f81604_set_normal_mode()
fails after f81604_register_urbs() submits the interrupt URB, an
incoming interrupt can leave priv->clear_reg_work pending after the
URBs are killed.

Pass a register_urbs flag to f81604_start() so URBs are registered only
when called from f81604_open() (after resetting and initialising the
controller), and cancel priv->clear_reg_work synchronously after
unregistering URBs on the f81604_set_normal_mode() error path.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-c36e5ca4-049f-4841-8a98-1c33c62e9cb4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Clear priv->clear_flags after cancelling clear_reg_work on the
   f81604_set_normal_mode() error path
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Pass register_urbs to f81604_start() so URBs are registered only on
   f81604_open() (preserving controller reset before URB submission and
   preventing duplicate URBs on bus-off recovery), and cancel
   clear_reg_work on f81604_set_normal_mode() error

 drivers/net/can/usb/f81604.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index fa14b6839e05..e59750c76b01 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -769,7 +769,7 @@ static int f81604_register_urbs(struct f81604_port_priv *priv)
 	return ret;
 }
 
-static int f81604_start(struct net_device *netdev)
+static int f81604_start(struct net_device *netdev, bool register_urbs)
 {
 	struct f81604_port_priv *priv = netdev_priv(netdev);
 	int ret;
@@ -819,13 +819,19 @@ static int f81604_start(struct net_device *netdev)
 	if (ret)
 		return ret;
 
-	ret = f81604_register_urbs(priv);
-	if (ret)
-		return ret;
+	if (register_urbs) {
+		ret = f81604_register_urbs(priv);
+		if (ret)
+			return ret;
+	}
 
 	ret = f81604_set_normal_mode(priv);
 	if (ret) {
-		f81604_unregister_urbs(priv);
+		if (register_urbs) {
+			f81604_unregister_urbs(priv);
+			cancel_work_sync(&priv->clear_reg_work);
+			priv->clear_flags = 0;
+		}
 		return ret;
 	}
 
@@ -872,7 +878,7 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
 
 	switch (mode) {
 	case CAN_MODE_START:
-		ret = f81604_start(netdev);
+		ret = f81604_start(netdev, false);
 		if (!ret && netif_queue_stopped(netdev))
 			netif_wake_queue(netdev);
 		break;
@@ -1056,7 +1062,7 @@ static int f81604_open(struct net_device *netdev)
 	if (ret)
 		return ret;
 
-	ret = f81604_start(netdev);
+	ret = f81604_start(netdev, true);
 	if (ret) {
 		if (ret == -ENODEV)
 			netif_device_detach(netdev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

