Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121056;
	b=opOOdNucCj0DBBQFeSAy/LvZKRslpH0XpAMcU6LwxpCXPXXEI4xqof8uLFYYNfBMAzpX
	 5bzNC6vnNq2Hpn5d+cG6rhmdM6eCWHDFmQotEfbLHrZKORychfqAdu4a+B8Kkj6nQhGbo
	 Z2+IFasYCJCWF9j+3IdT5+a6ohaXeuDOnCjmswpAX/PyCE9Y+fTgWULxoNJ606GkuuZk6
	 dGtf7v79vYODJRfwBBJdcqPnSyILBKhfhYrEjJjle3Pw4l+Kz2Xp1MG4WSZDSSo5GJtSo
	 UdY4jGw3aRBUZBQ5KqVAdC7J9882reqzqY9ZX/u20YXV58opPyKmLLpDmzLjb9zTPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
	b=iKuvpQR12nFuym8e6JECzF9bXQsZB9MUlLT114OyuAtShlbxckFNzMBBHUFG3GpEm5b6
	 dVlYam2T2m/S0HetM1uw1IJVsm6gHFHhANX7yb3EmgkEc7eGYM4PL9NzAmvCAh/f6rh94
	 FhnWP/1Tadv8aQ0n45Ez2G+/FmkWCBqhdv742Fgx8eNQIzGfD//PhbDnLjQxYXzl9ZclN
	 heDaB7E+6rPArOhQxCMGw/qOZ5fYKIGIEaJFPapwFRnDuVlWm7rfC21UAkas52KG3Z9LY
	 mpLhtBhewzuG+n01YM2SvSXkWhypJC0vKi8oP1ps+yq+u1zD8vAvugAEZ12cVZ+RIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E24606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XzOKzlM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso24597435e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121054; x=1798725854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=0XzOKzlMES6jKIt4BzFQXl4tPbOH4Zm+4uDk9pxX9zV51tc5qz4ReR4yyAtAf3EMdK
         +pPmeDZZy938dvlz+pskgV7RI6DnXZ54oe/Mbavmz9yuK+kaZaUPlcRlfZR1VzKtONhy
         5qjcwcUB5UrG8FCHZHhSY/f96s4aXHG36AWltxJe1Msz4xBiezcHHvZSBdRTndUTBw7M
         v/QubxHNDyogzvQ57hZXparI35kPUB/MMkluE3M7T+xHjKUQQT3fH5xut93ZvMdwAX4U
         6smAEu5vDQnR884yoI0wnovHPlOTFZjdAgogwK3FKwi+gSKDCB+Sj36+nj1ix0lbaL8O
         tbSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121054; x=1798725854;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrJHCDPU7PJAU0Aqw2pFWiP1IdwLmzBsCGiXlD9P4Fo=;
        b=U4Re2r9Q2vEaBHfeC8yD72+vyfibo9+oTBtIDjOOmlw03gfAlKFSte8kY/rUODSQIE
         PXTr/JRvoCBDeaDWf5C3mzeBeze10Fog/A2hrTerhudvBUBqzV4OCMNHGrqIH/iVa+uK
         pvGh5kYM0CzSxhaZhConP9P8zgHvBmZGWRerD6fKadKPrkyhg3dVsyF69BcEKVcnJFt5
         on2QL3L+wLZShrWBwGm9Jv4RxDXrEDTbaI+5N2NZ8NcTEh3t+o8UrDX8TM2KNhH3Vf7L
         fMnquqdqKMrVKwzbqhM1a785E+PIG//L+u1Y/cXFFn/iuFqKTcdQEARaii5lCSP+K5gC
         GrZw==
X-Forwarded-Encrypted: i=1; AL+hErE5DxZLeDtl3rZiTfxDmwiil9QY69w9ROTPZGHBzLaMuAlcqkeDBI0tkiobLJfSYk2FxkRqPSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGyUZEffELhZWsvzAkpxOpsAp2mLKrcV9QgINCZUEFm9Si66+X
	ABZCJvTj4DGBZ4Xr/a7LczaZcbaJ3ff5qA45yGrDYCgbbxVQ0hnN0EM=
X-Gm-Gg: AZFdTZc7S8QlvHGGVFczZRTUY+0QFOEQIiir8Zmq7WROmaejIh2gFeyxfgtJl30Ofqu
	hQPjlMqA7sERbobbrdRNnZUoPJizdTDYeVywmG+gsIiryVAfUnCLvzLgHSR+pvK/uOUf+jhN9ZS
	hk7f4y1K8p/GsCJfUeTgpXDWKAb1JUpMC9QHRU8wSX3VmtxQ1TaFBKi3gRgGAgwrEhdQsPBUoCi
	MaiDe1dq3LIOAaw4hW6bRn5CrqDKwPE6cjGmQzIOC09cb74u7XwOV/lPlq+8ylRloyulyQHY1OH
	ZxNYyXNlpgA07UWIluZgZfsmV/IchWgeobYoRGojiP5ZwX4W3UkCuEKWi0Gaf0/FyzRHieX6euO
	0GZ2t0CnPW5TwKPGkOWjDwLTljE9t85E0X1zUw6Y8qosvnAX6NDVXUDLtG/+E9HGFNrqnu9pUTw
	9/IEGRCFNmfpUD5hqEyrRL7lAvPt6ArUJxX3KNaxeU3kmHn0lSVxjCjcMUVVWOee+IezRJq/7+Y
	QjOdU8pULVZ+lvFlFhH0p9wNM0qDL0Q5LIzsTyQXavb3CNkQYrRoF5CWr7XdkVS9tf04LCbx68w
	1CSpvBRtItMKfoSlT3Gxn9+apFvy6aEPNJBI
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr109933025e9.14.1798121054153;
        Thu, 24 Dec 2026 06:04:14 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm456994155e9.13.2026.12.24.06.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 14:04:05 +0000
Message-ID: <20261224140405.549609-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
ECUs. Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() calls j1939_ecu_map_locked() which re-maps
the ECU into priv->ents[]. This creates a stale reference to a freed
ndev, leading to a resource leak and potential further issues when
the priv structure is later torn down.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping. This covers both mapped ECUs (already in priv->ents[])
and unmapped ECUs with pending address claims.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Cancel timers for all ECUs via priv->ecus list instead of only the
  mapped entries in priv->ents[]. An ECU with a pending address claim
  has an armed timer but is not yet in priv->ents[] (sashiko-bot).

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..d857e93140c8e 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

