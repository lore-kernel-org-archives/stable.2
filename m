Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130606;
	b=tAT+exQLshZTBCK1uPVGsNDCe1nR/O9hzbufxoWzhwLmYoP2jtTn0yepHoSj7BDeQ3MF
	 otlP3dFy7HV61Yrr4sMzOkYa8ZqQ13n0hjPqHNrvOu34U6lIsa3lvQhKC6mzGhvBx95vD
	 J8nsffnm9TOW+C7bGsRql57bCZHF4san/8CN5ijJvkkOazn8R3cg3L2pIIgeoaGHYSl2Z
	 GQMonbGOXTdQnrA+rrmzhqUH6283PQ7npPXeB5LFWcOm2A6469R1NKCLLZhFTGCjI9ypE
	 9PtsWVoiC5glUcwE3HjUJaBQuy2U4yNI6YvtZjxrcX1sUheOQb+X2aopM9sP3vm3R5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
	b=WhuRI3wr3z59JPG4GNElUu1NjZD8emFQy7gTAP4+NusMskq0xwYBWJmqpedm4m+BQxLM
	 rHeALwyI/mDC5HZkgrUEYjP5nMdPKSYB6HObIPVs7ZUF3rOs46J82VDqTGroLHL14h+zm
	 MEk3GS+syCIxlU225XijqsnD4NZG0RFBJBY/V1EI+Pr+PPDPDcGiHVOuwGOCjfmqqELxD
	 s4VlHw8OcMYGw86FtipQHA0f4OeM3iO698LpCS/SX5HRosXUootu+x7xylEPn2ityqFy3
	 a7IuF3BUXwBvU4NvqQlrRuWojYed7ctcEkdbLcjp27OiiaXEBfoC+SrHlrP7T+JLHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62B3606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGe+qGiv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso19679995e9.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130604; x=1798735404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=aGe+qGivcYvAi7iIyJeybupEid0ZZecBu1d1bBU7PDxQd9njD2eYsqBuq7n0Ekuv/G
         PsGQaa5YVf362JB+3oR/KVotfVlfk1aj8NDGIlbW6w5h5W/nv2t39cwu3stnz2nuj0VJ
         +3Mveh/a9+67K4kOznptNYaoBTWnwA1oB0n4KMr1QBT1RLGgvWS0rTSaQTOfkw/jtG+R
         yiEKxzZVa0Sq08F6v+zEiR/B5MiFRtBsdIlxfLfkG9pus+8t1LYIx25Wh63Y7jgZws/U
         7ro93JqnZcFH4CakgmpECO0xoal3/HE0FIC5F0oDNl/GLduCSDkQFSn0SqRm7KmPOKXk
         Z3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130604; x=1798735404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPukkjfI2bTiTUREzFKDT9rR/LZZQoXwoVEjOeSmqww=;
        b=XwSydGn+zJ+5ep/EkzZj2OBnmRcEQS+dUT0jAV5cF4xuXanoJaZCXeqUnMnye73joF
         MK+RcYujMndrBTGQr4j9mWwZ20AtvT7CTuJQS19mL6Px7P991brzaaLtPQA7vpuOciNt
         EZSy4FlTQNIuZIpiSiaNCVExycPI6MX8/J6DmavsjucBbssoqQgP1kSovn9pvhlWzYDW
         FnTURox2S9Wp2pYbZYj+2DNKDl5RIdWduNjWBv58/LoYy3ZVxGWrMUJBXm+U4t/RSnbR
         /3tNfoMJ8G6fvvG9DTKRQCL6/NyvROdc2qLEaLlzniqtlhMYrowLGrKOudUY8FldKiji
         Bi5w==
X-Forwarded-Encrypted: i=1; AL+hErF295VtbZD2849BD4a+lgkruGEoxpdEn/O1RRRh0iyrVjCKrFSPkYZREHlBilUTYlPVgRDwxgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRGbEpoPLiXTh2MiLqHXvzf0VGueeCpj8sH4xVNmrtemb69AvT
	EXhdABvoCkx0fBKu4qtEFGiQrBvMLb9TeUdNc7MS+GjM6sJKNItWb6Q=
X-Gm-Gg: AZFdTZf+GT1kTt/SadffFyfiSmlp5+iJZOrVzMnPAeGHvSMUTopyRGQ5mdFJ4y/D30o
	kX1rtFdPZtaKuZVOiZglDywMD9nHGhkXYijXyWLtglCU3401IJ2n1uUf/gB7/yd++ngA26eRcZZ
	RG4aOtRUvbiPQ0ZY23cmivZjlPlXVU/uyET+z4jrHqC7kQ1vRYebwzREUovhz2ow7MIhj5J+9c9
	Tof6tqx7LfdJ4ayQ1MDfNpzJP1okKT9dk1bOd1VX/RDW9Mz4DvrGEXL8dxg4Zy8LoS272ky5V1l
	4SKkLJ8F3CX7sAZPOXeoCILjB4TFBOTOXE95X5yFONQ1vNBNjmq0giStV1gDG4jxtiNqpP5ZxzZ
	TtZAP96y7M6WNgb9lTFiT9349MyY9SE9EEnTnICZsixxJ9Cv91iian/3v8EflDAWSv6aaIvtjOK
	UTziZednqtlRLOnjt9cCgR/lLocU1Zp1wt52wl+6bwiKPEyVQ/iVjQYYRVEvii0teMqhibmXIBd
	0PlLL6BP8wRYt6R+DaeYsFD66nxvx77EOF5/zBBU2Lk1qv/APE1yh6pFwPBXVEDlcFTf042WL+Q
	XZYV7ocXtjyVId54Y0fVzTGXNhKVY+2KIzSA
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr178621875e9.12.1798130604099;
        Thu, 24 Dec 2026 08:43:24 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm420531685e9.14.2026.12.24.08.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:43:23 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: penguin-kernel@I-love.SAKURA.ne.jp,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 16:43:15 +0000
Message-ID: <20261224164315.1910684-1-tristmd@gmail.com>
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
ECUs.  Additionally, ECUs that have started an address claim but whose
timer has not yet fired are only on the priv->ecus list, not yet in
priv->ents[], so they are missed entirely.

If a pending timer fires after the network device is unregistered,
j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
stale reference that leaks the ndev and priv structures when teardown
resumes.

Cancel the address-claim timers for all ECUs on the priv->ecus list
before unmapping.  Use list_for_each_entry_safe() because
j1939_ecu_timer_cancel() drops the timer's kref on the ECU, which may
free and unlink it from the list.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]
  - Clarify in commit message why _safe variant is needed

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..8140562eb9467 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
 	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

