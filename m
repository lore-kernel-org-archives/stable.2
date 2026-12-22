Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928825;
	b=r5CsnvU0I9bSAzjYD/b0W3F+ADipHeWh3G68TpUIK16mymr2ayP/zDnj6zhnny4o6dZh
	 r5UZ+ky8RZqw3DKeNlDcWlMLFfhrTQlB8Tv/73WcRbw0GhNSMrUUb320qpQTRfvYOZQb9
	 xe32vwxYfwl3L3sqch5xGnUjNGVq1Zdwfs9Rw1WoirMvZv7YcqCetfSrojcoWNjF0EYNM
	 dOmmta/2NcALm0TWhbLeol6zB63dRTS+1V2SGP7eCbNnznw9i4Pp1Ceodl/tuZnOVZxCZ
	 FZh7n5Cguz2aBDWMheTkIhH3AIZ5wU5VWmy4KLr6lx2hrWeCNczVLlKYC9yqwJqU9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928825;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WuQ2CRgXNhXMDKYSii+GBouamtiBZ7xz9nPWMiXvC68=;
	b=woHRTo/Jhhq3k+GICMk77JLCHwzyU42B6QoYAZzNPmYmFnfA59VxUvgHckKukZOTo2LU
	 xqVJeaSU22eHkTcaH/bh7/hHRk+7WU22oGuT2uhvTK36Cnn00uqVKgrMIHnCfkUxvA79Z
	 HePu1Mj+6QuvAfLykZcC5et4waRA2L+y1dW0SG2PAddJRh0bxtjIfPP6bN4iy2jH0uFCF
	 Wi+madm7VGFUhMkA5Z62UiF+ZiipjsRHnq+9W3L1paqKxeeOIl+ArCTD2fOUoOxWM5mLe
	 9K1QoNqlPl8qFHolHqU99I+JsGLwxLn7JU/bIewRzommSS04rvWH2vFp+JjK0ZBFBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="WoeRqx/I";
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDF7606A680;
	Tue, 22 Dec 2026 08:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDF7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WoeRqx/I
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928817; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WuQ2CRgXNhXMDKYSii+GBouamtiBZ7xz9nPWMiXvC68=;
	b=WoeRqx/IA0Bgo/yqzNOyK2st5bI24H0W6dxXhGZJMNdEYhug1tn4TDYS+yIAvrCle6XtO++jJJyeXP73WYu6jFD97NhYfiHzkQH/VQ+W39t8vr6YXqS17plhI6TfnB2ATpY/lsB3BqjmyCE2qFsYvai832dbxXORV+NVE5O/ZGU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07865042|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0102611-0.001163-0.988576;FP=12668734697793285748|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kTX4f.g_1797928816;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTX4f.g_1797928816 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:16 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Michael Chan <michael.chan@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] net: b44: validate the RX frame length before using it
Date: Tue, 22 Dec 2026 16:40:15 +0800
Message-ID: <20261222084015.895975-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

b44_rx() checks the upper bound of the RX frame length but not the lower
bound. Lengths 1-3 pass the len == 0 retry loop, then len -= 4 wraps the
u16 to 0xfffd-0xffff. skb_put() is then asked to append ~64 KiB to an
skb sized for RX_PKT_BUF_SZ bytes, triggering skb_over_panic() in NAPI
context.

The retry loop also tests a re-read length only against zero, so a
device reporting zero and then an oversized length bypasses the upper
bound check.

Reject zero or oversized re-read lengths, and lengths without room for
the FCS.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/ethernet/broadcom/b44.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/b44.c b/drivers/net/ethernet/broadcom/b44.c
index f994636fbd5f..b40dc92e6d7d 100644
--- a/drivers/net/ethernet/broadcom/b44.c
+++ b/drivers/net/ethernet/broadcom/b44.c
@@ -790,12 +790,15 @@ static int b44_rx(struct b44 *bp, int budget)
 				barrier();
 				len = le16_to_cpu(rh->len);
 			} while (len == 0 && i++ < 5);
-			if (len == 0)
+			if (len == 0 ||
+			    len > (RX_PKT_BUF_SZ - RX_PKT_OFFSET))
 				goto drop_it;
 		}
 
 		/* Omit CRC. */
-		len -= 4;
+		if (len <= ETH_FCS_LEN)
+			goto drop_it;
+		len -= ETH_FCS_LEN;
 
 		if (!bp->force_copybreak && len > RX_COPY_THRESHOLD) {
 			int skb_size;
-- 
2.50.1

