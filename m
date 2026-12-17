Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516334;
	b=RVUx0glVqoZ6/vp0bbVpe/SQ1Xv4LccArreq7N3h+l9uAiWiaU627E4A5c83EySV+mFJ
	 V0Pz30cKFucNaZ0xfkBYSq6lKlALqt0/h/zOkqp1diNNWGWbL2s/KMgrkZFWznfc9K7k2
	 CSFkKL+fW9UmSIhiS4ISHAbfmGPEv1BMCTAEq1y7c+8y+mwmiBqja4v193tXXD5loxk/g
	 cUrysCxTeksDHekhZFCpWEV4Pk8Dl62U5njCQkQMf1cn3fIMnMDbSvsHO8v6Ey6rarlpE
	 0tNJj8uM9YWF2M1vfTMxTQ4186GYVpe3YjczbNFe3edYWxYXgRqlDsEcIzR4U9dcTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=08qUWX+Et5DoRMhPLQzDRtNX7LA1/zlXYSEbWkyQKBM=;
	b=ikILcrYKBRoXhZrerioeODWXB5igH9k2TQwQqrq+epXYovaEl2exN47VgKptYH7LxY2d
	 sgHHkgVwc/zhukGhVeZcsOrH3OwjE726eVeH9MJW51WpSSffATfAWKJiJePh+e4v1MtoF
	 vSj9wx6qa5jZauTiEdmAATqQK4e9lInH/A8fR4UUXhFUeMxzf8mjbX1f5fwGZV3NI2bow
	 ISwHCUF+xETrY9YheRVFhqQk8kiOYm/Ta0JGIqwV14GRD20FcqNHIaP2CTZmjS36Vj3kZ
	 8G0nKZboG2m0C1FuYR1iNTyS4nt1CU0mrR7a062zX+6NOZJNqitPtoOZtP9mZyhoB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrYloPNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97670606A31D;
	Thu, 17 Dec 2026 14:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrYloPNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D281F00936;
	Thu, 17 Dec 2026 14:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516334;
	bh=08qUWX+Et5DoRMhPLQzDRtNX7LA1/zlXYSEbWkyQKBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrYloPNILdznAtI6CfOLRKdDLmiwHuCZRj7sQfQU/okVGwX8wt3SfCEHsiM4vO4Oj
	 jCmtgAAswDfzE2WsQBQaKQcxRY19UyH5Jw3KRIc4d0uPs5EPryicKr/PgRMWnXlPiJ
	 68U5oZImCLrYYZS3eM4784JBWW1Updac+KsAbQZUXd3JsXGYyDDh3b34JoVuqY+Khg
	 XBzyfXhP6QL3m1bZWCS/ofbQC53RvMwQpUv7tNx5ttwJKF4tv3t212ETVRDyjkOFix
	 vzZGV6dFLuzu9LGx0k3TD8PuZ8H0K/4qXAh5M0y3Iy5lnLKk7u6eLj3LLx+5yFC3Ex
	 cdLZPvDcr9dsg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 05/10] can: f81604: Register URBs only on open and cancel work on start error
Date: Thu, 17 Dec 2026 14:03:29 +0000
Message-ID: <20261217140440.2825660-6-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc1.278.g4ba0cf19fe-goog

