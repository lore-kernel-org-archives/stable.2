Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589678;
	b=caaVD0byUVhIgNcs79ZyaBimZ02+3UPa5C8wGSuF1W+l3xvbWl4k3+QZbn6kc9rrUYnl
	 dplxwkdQ3xSYR1nHP5axt0PVe3WdlW/RKtzWTSGVGvaceEDG5SmtKzd4Y+rncU4LCvgqK
	 +jBMYZjDqnCW+NHNSOcQHaM0xLpcKqVGk+pQ/hSx61Cuu1XoxZl3XDCrp4hwFsgMG/tRo
	 NPsFX3DaB9Y4SEq9IShfDWBTIRWSyDJku7t7w1UQEdk7TA5PStIbtsgUjPUKdZfp55Qkj
	 mfwnaUmq5b7jSLNgQ/Zuf7lq1hMkQfvAU1xkdBia91cvECgoE8Jj5HW90Q+VeViSnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
	b=DJamIPVtcYuoLFPf9YZ3tkE7JG5T8Mn03zm5IvwEXBNR007p8tC0bLn3j+FnMkAhMSiB
	 G0ZriWF7vSj4rYrWpi53dE6ouniI//CbsEGwk+8x61nGZ9dpXhmG++dHiTqDx8F2WAqpR
	 4BaXYgd5a0Xh6p/Pk5DQjiSK9WMvVrV90ijL3qN46tay3QpnuG/BUQu0a8pz/6x70VN3O
	 vXmackIFq1kSfxDrSbcDm31N3za+wpk0KNq5ZnnlnFjIWSK0zDsI1KXUj+FdKz5aUgk2y
	 iWDPz+rJ9iA4rWJztcN8n9VHla/13TmqDlSTl4tibxv1Hiy6SpV/lBG0fbxffZRYkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gXYr+jDt;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF45606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF45606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gXYr+jDt
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5876ee16bb9so3494048b6e.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1798589677; x=1799194477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
        b=gXYr+jDthaQBVZwvg7l817pR727IHslsnxcF8w20YwkPuJGQQoXoxupk8R9oCFssAe
         UTxWYgPQAwLI+tWYip+5anVs85XV/RPxyu+nBeGO6yZt2GGndhB19VS3vSqkuR2xZfHd
         xfJxIj0YALd5lvMZQbvBhgxfth3yrv74lml7Vw47bimeAEzcckqnxg0wcuv4zvLEbKP5
         6jebPn0kYq8A8zCnXdRVNKXSSVFIDwWqWPV0GsMrBPKDM/YrZchgsO2uzcy6T64q4nlA
         h/HnHClqmpr49SMR7I6fy4vPxJe0SP3pOjp4LH+ltr9pqvSJcCAg7uSdkQu96/cXx8bU
         bE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589677; x=1799194477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
        b=Pkc/nznotgqq6SIkzlroCw5TEDy3BA1dgey06uF+F388O/tEpkL8f0OM6Sda+tTlcq
         Oeq/d38ekz6zHzBkR7KoD3bwmUPmogMnz1yuZ/zAnJ7qJdP89ta4UoNDgEsI7sP3Blgx
         7oj8nzc8esj6HGMmIqB1Py1ItaSrOCr51uNv1PKYQmwKWXSC2MNoEsJWpHqBQC+4qwFZ
         vQ9FjRltslZt+ufiJ8YwVpYXf7OdlqWSI6TM5ukHf8zOgZPnqL2fYi59x692X9epJGLV
         x4K4Zl+xBdeEk13tLfAeO3TsSrsa1m61X8M+mnzXPC9+rVNO737rJmHLoW7OyILPzHis
         hcRg==
X-Forwarded-Encrypted: i=1; AL+hErHl13JR7cUon/tDftfNGlQivFwfsOt3/qLBlgfZ3XwFXOWLJDND6WivGsLalvz+gcLwpBbhaPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTCTbs1suObFj1ANsojrO9Wllaos88Mj1rWnz22KsGT9S88bMd
	9VpJY4Yk5Dulq8wpqI6SywHUuBIQE5tdqwhC+6OWMXNQYGgKH00BHffvAfT/WwNsDio=
X-Gm-Gg: AZFdTZe1bwC4o+a3Xu0QWe4msvqSettmjTfc6GG+AAoxH/naQEmrQGOjFay2kTyX7JF
	9CC4a2phMwrobJdJy5W62Myf4hNTZ3vqLRtTO+34wQExZfFF1wYi//njc3axvGDfiTB2g7UUfrF
	gnPZkMKAbfA4vgSNsWZOp5vAaA1K1xHA3UQxDxnesPLh3sH+gGsAE2yn8QrMjWPtncGIR5FWdWT
	pAe97tSwsE1yWz+uedfh4VZ8oepjErfqG2j9yV7xVU/P0/Qgv5vQAuiDlRMPUfGRC+y2EnbDrOH
	O3Oa4umSNhVXFmHluxbvX3+k7Xly0JZ2VyQEnfS3Tf2eNcTJti6dE6ZB9d0yiv7cImXq5YFThPs
	hNvxnlYenGIHhwgRtPBcETarGgHSdBnVn2g84W0077gQJiBsneNo5SW4v5UiKHR/GOD88/VCmwc
	f8MqnXrAuVbo3jlN43IoNGm4BhpB5skB9i5nKaboRiRLL0BFYPURGiCww4chj9YOi2JyvxQt36y
	QotBwyj5O/DJqvASpgJRaVGnfF1rqy7J7ZyjdhtHEOKI2c1KcJ2exTWj0acetpV+Uu45noB7f2t
	gDp4Cmh3wWQaD0OZPViWA9jdyECS0KWjXsXozHaRZ8MkqmMsV0ID0eMHqJTMXYCdFBYHQ87pIUi
	LrUFGOAO5om/ar60Qsfmyt7E=
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id 5614622812f47-589a3ea4799mr17933637b6e.10.1798589676910;
        Tue, 29 Dec 2026 16:14:36 -0800 (PST)
Received: from irdv-jinli.dev.purestorage.com ([208.88.158.129])
        by smtp.googlemail.com with ESMTPSA id 5614622812f47-5855fce4002sm23552129b6e.0.2026.12.29.16.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:14:36 -0800 (PST)
From: Jingyi Li <jinli@everpuredata.com>
To: andrew@lunn.ch,
	olteanv@gmail.com
Cc: netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	klaus.kudielka@gmail.com,
	f.fainelli@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when unregistering
Date: Wed, 30 Dec 2026 00:14:34 +0000
Message-ID: <20261230001434.1608545-1-jinli@everpuredata.com>
X-Mailer: git-send-email 2.43.0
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

mv88e6xxx_mdios_unregister() frees each MDIO bus, and with it the
mv88e6xxx_mdio_bus that is its private data, but leaves its entry on
chip->mdios.

Since the buses are registered in mv88e6xxx_setup() and unregistered in
mv88e6xxx_teardown(), the stale entries matter for a DSA tree with more
than one mv88e6xxx switch. Unbinding one switch tears down every switch
in the tree, and the switches that stay bound are set up again when it
is bound again. A switch set up again that way adds its new bus to a
list that still holds the freed one, and its next teardown walks freed
memory:

  BUG: kernel NULL pointer dereference, address: 00000000000004f0
  RIP: 0010:mdiobus_unregister+0x5/0x80
  Call Trace:
   mv88e6xxx_mdios_unregister+0x36/0x70
   dsa_tree_teardown_switches+0x85/0xc0
   dsa_unregister_switch+0x74/0x180
   mv88e6xxx_remove+0x7a/0x190
   mdio_remove+0x1f/0x40
   device_release_driver_internal+0x162/0x210
   unbind_store+0x9c/0xb0

Seen on v6.18 with a board that has two 88E6190X switches in one DSA
tree, by unbinding switch A, binding it again, then unbinding switch B.
The code is unchanged in net.

Remove each bus from the list before freeing it, so that chip->mdios is
empty after teardown.

Fixes: 2cb0658d4f88 ("net: dsa: mv88e6xxx: move call to mv88e6xxx_mdios_register()")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Li <jinli@everpuredata.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 2af7ae7ecd46..e57a60e320ee 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -3928,6 +3928,7 @@ static void mv88e6xxx_mdios_unregister(struct mv88e6xxx_chip *chip)
 			mv88e6xxx_g2_irq_mdio_free(chip, bus);
 
 		mdiobus_unregister(bus);
+		list_del(&mdio_bus->list);
 		mdiobus_free(bus);
 	}
 }
-- 
2.43.0

