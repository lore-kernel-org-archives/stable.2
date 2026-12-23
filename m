Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055023;
	b=TnIrJEyv4dEanDAvyRqJRBPqoKE+ZAd4owxrTevurqSPZOa0DvWgYMUzZQ36Zon7PF9T
	 FxwP0H7klfL/6E5ot5vg0nwvE+daSKVlZpctWnrtnlJNieC1AHl2aECNf8CFSUduEp+Wq
	 dLVBJIOoteqPTRRNfEIoCIxx7WcE34VTHSgqG9tgLF7QFfkOo2lEcKfPz6wRSoEmDwjk3
	 UXecpKBa1B+cWfozh64CbOy2tmUy00PsRDCn3opqtRwYk5jxz2xfBsd1O7Je3wOuSsfnD
	 YZ+K0+u8nWuGSsotPHAUezLdaerKNq2xsVxKkwo7SZNMvEsfQJkS89uC1rVsAAqJbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
	b=P7Kk/1xnOTHXya+LVLKIaUS3ylolN5WJpAVR5VILl6Tb36vvdPKXPwqj6VZ4EyJYiTQ5
	 Kirh7cDh+6lIy3/kp4Ht8yvY3avNxzdo0tt+iTIEuxhj8Rfm04X9xUtkzFyGp5aIopN1z
	 K7UAo98VFrWsDwQfhgRelmoOXkaGUGk6sAuOFUgbFEokwepa6F5yVy6qTjRxkt2jR4vne
	 1bRFzSjl4qICTkbDZa4ltOIEjtHQtQJT60sa9swWE06oZNlwT1OExX2koX9gV4EAZSZgm
	 t+cmuolNIaPoNunSVdoZXd7hjwlQeAOF1kQaax4iU/cBmXdwUQfSnw145cqpw1Ow8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30925606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30925606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCeHj5Bt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so1800391f8f.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055021; x=1798659821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=DCeHj5BtJ/OPr3zZfMSFhnjFl/W409BItv9F/TJWbYf+lvUGMolGU89dKlP2E+hd62
         HN6cq7h/J2LeLSZRAnFx/uiNLfA9ZjsE5Q1pqv6M+W+oMOEhOIaTga5SKWDl47PULX3F
         MYP1MrFTCems0Qp8+fNLt23GXCLA/qlvPrmMHup38skhDfhh++GyxfrB9UCs5XXWLOsp
         r5nYPdyL5pF+ZfwATMWt51wA980g+xR3HYRlI7DZbxgfVdb8MLq9eVw7y8UHPmSwxPXZ
         AHU+2ej1ZUTWKBjc87pOqNPyGiCZH3Xo2TC5oB7CYOlAArZcnpbVavlyiZs1f088BtiW
         bc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055021; x=1798659821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqZq1YYwQkYC7dkan7WwaLswBP2yR0jOEAji1qKkZaY=;
        b=vNmE4ByT3vGmUy40Syryrh6zxP2aieQkc5dFKJamoq23bN/1yLM65NqOtwidW1zPBt
         R5GYBkk09FFi5kU6790gEI8zt7Yd6OHCezIu35kH07O2wKNM4/MrGOe3zY1NAlKt07sj
         5kyQclkbUi0lNlY8qN6x0D0tSLljqp2qMhp7We7bEm+qRxz9u1wpFa3WkSOBMEaDPpHt
         7g6G4sdLqsfN1otqtSzDJrAp/hWu2DNa8eKYSkKvFxNOvs0/c2X2g2wBE8s3x9OOYyym
         g/Rr4XQyICEacNfq3hg8T7IXay9IlN2yiLOnU8Z1i16GWVVyrtq2nmTZq/Cabe/2S+Lz
         bYIg==
X-Forwarded-Encrypted: i=1; AL+hErF5RZHKugL6RJWHnr1mHlgfwBKBWe5hpuL+W1WbfOjzcotlkdxl5FXZ9pvkfgrXkifDVIUqNok=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/9XIm1KTtx1wn86ukick7J5Txo9MrbOHk1l1HJgr3VhIwDSvm
	XhTF4HzIOrm3byxHrZ9R69zseojJN0VPba3vhXCBxEjKwO6oJqzAxe00wW5k
X-Gm-Gg: AZFdTZfJVnXU50UP2tosQPJgP5CbBmgRI4+SU5dLw7cp8jVHS+y/jKIbTHm/KY8THwq
	RSD0bBJVLq01yIcud4drp7o8VhFztQjady7LTkl/1mXrdLzIj6J3bK+y9gb++x/XkpX5N9U04bj
	sywggbj3xiAD/iZeFlebnEbyxgNH7mZRhqfLH365wP83xauPeS0mNCXEWF9IvMbueOsCeie5exG
	pv4R+i/68V+fA3Ze4gec4tZJNczNqJv69ap3lccswBWVNYDt/wCJZWr0aeBKPmxaZ1r91eYYr5B
	wwusg/Fvwu6Etet8nT2S5qqEEr2xhv8bSUxZe1thF5asNT6eezAsvAnh4HzfUG8MoWKq2ovToGL
	994s5GIxSoPTRxAYoN5E19i6WX0PC4nqrWPsNUTQQvmadoub9bbcQILJAva7Y1+wUP7jZafdbUZ
	pOj8fPCr/JNAG4nY01B8NojZ0fTMxN8gGQgYtcxaFMMm9SY5ebWtxxvdUePJXoRZAmPVoQK04IA
	FQcyH/r8Sx1fjnvaG1p0qC3X2SI/8oDZMOEpWNAP73T57kiR0n0IMfEO9ddiinGuj/lcXC9zB2D
	j6uCIRCQ+YZOH6lYlv0ldL5Pb2GT2C06Cdiklb2ytlKWVrx4AQ==
X-Received: by 2002:a05:6000:454e:b0:4ef:f7c7:a408 with SMTP id ffacd0b85a97d-4f005f070edmr8199556f8f.11.1798055021337;
        Wed, 23 Dec 2026 11:43:41 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33030781f8f.57.2026.12.23.11.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:43:40 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Wed, 23 Dec 2026 19:43:32 +0000
Message-ID: <20261223194332.3608401-1-tristan@talencesecurity.com>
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

j1939_ecu_unmap_all() removes ECUs from the address table but does
not cancel their address claim timer. If the 250 ms timer fires after
unmapping, j1939_ecu_timer_handler() re-maps the ECU into priv->ents[],
creating a stale reference that keeps priv and ndev pinned.  Repeated
interface creation and removal leaks network namespaces.

Cancel each ECU timer before unmapping so the reference held by
j1939_ecu_timer_start() is released synchronously.

Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/can/j1939/bus.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f42..e66f82997b376 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -110,9 +110,12 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
 	int i;
 
 	write_lock_bh(&priv->lock);
-	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
-		if (priv->ents[i].ecu)
+	for (i = 0; i < ARRAY_SIZE(priv->ents); i++) {
+		if (priv->ents[i].ecu) {
+			j1939_ecu_timer_cancel(priv->ents[i].ecu);
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
+		}
+	}
 	write_unlock_bh(&priv->lock);
 }
 
-- 
2.47.3

