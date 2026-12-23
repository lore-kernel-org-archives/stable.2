Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036592;
	b=pNFW3QGHO3U9dlP7//i69qXZ3eFGOZFvYJVX5e2dN+hmV1np2gDB7sM0Bm4Hai6g58uz
	 3qUWqEs9NSEL/C84afvzCmaj4szx/qCUXZJsUyzXbW4lW82HcsTZb7ZGA6aiJN9U/IgEQ
	 koj+hLT1ObhEVaUBztBkCZhnJKqDkrShcoA5lfW4xUoustN+NQzPkIOX7qxlP8AAd3dnO
	 HZ2NtVsFbYxrvpnKeFOyV/0hVfzY04/33EUqFLMixNGNP/2EgC40Zy56yjfjTvhRkf6cy
	 TQWUK6ApWl6DHLte5bryjvG1VzQ+Eq7gEcgF5LpXStjf6fGfWjY4BKH2GQac3zaomzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fRV6LJqEEXwcmsVprZiMzBHijMZIJjDPm8+pqqHa7JU=;
	b=LabXPO54rlOAEdsFIyNA8tHVGWF+PeNky6z06+9WwBiC/BNO3tKJqOMf4T+rWUFWaeoD
	 mjw2b6TUzx8QJBfanr6pGD6uOAoHeC7k2Mp6v1XnEUlBKAMuzvp90v1DCeGJwh3HgArg4
	 0WAYq/Tyed74G9vnGeUeRZI4noUZhaPs4gQ/oXEzlKPnCcRSZLVxj2Tee3A+BhGBxqB5f
	 oCO/sV3YsoohOykAYvzevNLbtW3GvA5tVuOGMLdMZTfUgVnpDC7yrqKyKMhKE3XlPfMFx
	 h/P0KkBcJZdEdoWNCKWreQkpM3VcKvnYStKTG34sXhxP+VbC4WgnCjZPgHQ+CYenPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZRl8kus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76DC606A333;
	Wed, 23 Dec 2026 14:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZRl8kus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3445C1F000DB;
	Wed, 23 Dec 2026 14:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036591;
	bh=fRV6LJqEEXwcmsVprZiMzBHijMZIJjDPm8+pqqHa7JU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZRl8kusAoAxScDjUuU1OWfVFPjZWdYL0Jdxw1Q0Sc8nxmpoAEvmXUqUF5O3WqazU
	 5Y0Qli5n5ox2qOujq4IJwSjFQIjNAwGNrt+Y+JK0jqrDldt1GaxSSZcn+oOceOn6Zi
	 /g4zMZ8iFDM10g1d44ph8NyHPVLdIQeBW9JnK4W7YmY9+lFc0MVCd+/upz3TS4KACR
	 4aMr0kIvyq8ymut3ZfjqLAIFKH+T7q/bHvQJ9cwuz0Y5Yspt8AETkZpQqCMszFSbHw
	 b8DnMeWUKsqQzCTKITXGsQlCN0xZ5JN7s6oghISY60oTEZSfrA11Z90aeGFoyrBXLp
	 ajI4qxWX64cdA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Sebastian Haas <haas@ems-wuensche.com>,
	"David S. Miller" <davem@davemloft.net>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 10/10] can: ems_usb: Call close_candev() before ems_usb_write_mode() on close
Date: Wed, 23 Dec 2026 14:33:55 +0000
Message-ID: <20261223143500.2034586-11-lee@kernel.org>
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

ems_usb_close() calls ems_usb_write_mode() before close_candev() cancels
the CAN restart work.  A concurrent bus-off restart can invoke
ems_usb_set_mode() -> ems_usb_write_mode() at the same time, racing on
dev->tx_msg_buffer while a synchronous bulk URB is in flight and
re-waking the netdev TX queue.

Move close_candev() before netif_stop_queue() and ems_usb_write_mode()
so restart work is cancelled synchronously first.

Fixes: 702171adeed3 ("ems_usb: Added support for EMS CPC-USB/ARM7 CAN/USB interface")
Closes: https://sashiko.dev/#/bug/linux-4a4b564c-5831-4ca4-ab7b-5bebfad960f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ems_usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index cd68d7e8e785..c0426720d576 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -928,14 +928,14 @@ static int ems_usb_close(struct net_device *netdev)
 	/* Stop polling */
 	unlink_all_urbs(dev);
 
+	close_candev(netdev);
+
 	netif_stop_queue(netdev);
 
 	/* Set CAN controller to reset mode */
 	if (ems_usb_write_mode(dev, SJA1000_MOD_RM))
 		netdev_warn(netdev, "couldn't stop device");
 
-	close_candev(netdev);
-
 	return 0;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

