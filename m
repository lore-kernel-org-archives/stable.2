Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182606;
	b=3RxrwAzeqnC8rPAa+8DqWF6szsVEU6xhfp4r1hbRDYBc6OzSasjJKO3cywWVKQlPB3um
	 nhwnFRKaIc0oSXUvxpNA6C6kND4cHRL+O23Zy5jqBdGyYcHNjMYkQLMpMXwjCKugZ6uET
	 sSST+t86rDAWWVcBVNlCaTKLFrEiLNljXt6efrmvDCMgKv5v8Nf/FGPQulU22Rd4euhy4
	 tLMaaIPnwi1y76cB3SQ0ynZzzonCI4Q2skqr8akNthQ0kj+P/J4PpwqbswY+TuVO4f6cO
	 9SY0jhSZlU1KyQMJlNmg1+NHlhlKSqSxKXq/9gcTh8dG87TyzUbfqyy5dxo1Seb2gbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DK0CkxM7QXDAkrFiyDxeoExGCILmxuzJOqBpRbv0Zt0=;
	b=lgZFAI/TxH9ydSQM2LRjqJoWvLiYctRVcbLQrXA8/0/FLU8BSAr1xzpjU4Bgvd1AyFdL
	 aWgvQ3mjc+R9vui1vX+EYYAI6e1PoRqngY7STdwxfdoMr/k6YISg1I6DbK//ghNTdRc6e
	 novlP03ZuS3oAyxgYWFZpjbprN1aQjROQtG4EJnPZoHoTbhGYNzRKflFejgP9tawfCxl/
	 Hto2+DPnBqVvIInvlJdEryQAaWtpPnMKE93IDbNGTAD+AfXziDPNIG5YAamJvBxeCDuSc
	 A2AFmDSuMoA3ALx4oA/50P//clSu1Opa8/Rj5LM+tUxoRTGwEz2+h8o1hp2CvW5dV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUD49mT0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54509606A32D;
	Sun, 13 Dec 2026 17:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUD49mT0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782BC1F00936;
	Sun, 13 Dec 2026 17:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182605;
	bh=DK0CkxM7QXDAkrFiyDxeoExGCILmxuzJOqBpRbv0Zt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dUD49mT0Vo/KLCW7IGii5EgCypxsOfeHWSNaleCtTfBuTTN4KWUXgkNGBI8S5kJYv
	 2Ela9u2r7FlpztJRIsBov5keGOjZjxgCLLrPuD6TGGim3oIWscU3sAT6pvZN7vx9tX
	 0wG2RunL8U6iOsvc7O1JAVrHVFkK6lTv0d1dGSswN/owIw9kh1ja11E207Y6yzCrwb
	 qpnyCTa+aJTnXFl8FtojgB6AXupxuLp391NCh4XjTWKKY5v69lZlHGFe5iV7ZG4IwU
	 gBuIt43aZ8A09dzVyv1yFM5mjGsqERMVNC1ZEkiAFCo0ALamcxGh8KJxKWx1i87qYX
	 bXJ6bHx2lht8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 05/10] can: f81604: Register URBs only on open and cancel work on start error
Date: Sun, 13 Dec 2026 17:21:22 +0000
Message-ID: <20261213172231.3533738-6-lee@kernel.org>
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

v1 => v2:
 - Pass register_urbs to f81604_start() so URBs are registered only on
   f81604_open() (preserving controller reset before URB submission and
   preventing duplicate URBs on bus-off recovery), and cancel
   clear_reg_work on f81604_set_normal_mode() error

 drivers/net/can/usb/f81604.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index fa14b6839e05..14f39c582ca8 100644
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
@@ -819,13 +819,18 @@ static int f81604_start(struct net_device *netdev)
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
+		}
 		return ret;
 	}
 
@@ -872,7 +877,7 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
 
 	switch (mode) {
 	case CAN_MODE_START:
-		ret = f81604_start(netdev);
+		ret = f81604_start(netdev, false);
 		if (!ret && netif_queue_stopped(netdev))
 			netif_wake_queue(netdev);
 		break;
@@ -1056,7 +1061,7 @@ static int f81604_open(struct net_device *netdev)
 	if (ret)
 		return ret;
 
-	ret = f81604_start(netdev);
+	ret = f81604_start(netdev, true);
 	if (ret) {
 		if (ret == -ENODEV)
 			netif_device_detach(netdev);
-- 
2.56.1.987.g2ec0ab4260-goog

