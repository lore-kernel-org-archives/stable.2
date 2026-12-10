Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901410;
	b=Bhj1pDtTAfXsjGrNIEqM89p3NMhd5J4mHFSvAE/LCCp8mfNnmBpq5xRHNR6JgWIz9uz/
	 Zdit37fZAjmnk9KdKFotXQhRBLH+zPS8ZhqPvIyw/zGXn7Lqr8QXZqgmNn2+mIL+PU/fn
	 icUFqvEKY2ozMiCBC5dJk5Jxu1tM1SaymsFNL4zMMGfg8dzOX5HSe8fO4NPwXuz8iwiJo
	 ab1QqQT5bQPD6Btl3QVZ7dQVslNMw6FqEPlNfLA0bQx0NmLyz4yRNYgw7bAxAwFdfjdyF
	 vE+7ZKcUY5ao/jkVEhlPIi2TRqmHw7HF6niJYikYVh6Cb3I3v1QLGsCOMUDQ0hs7gyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
	b=y4O6BpHppT6m0/VQweRpJ7k5NGgr4UMXqUl3g/0PQ+LjbiHleGdlCMy8l8rPRyK7uHez
	 ZZesvikWT5asnbv/CNtpC07g8OQzh9RR3k+9ROHJQtgBuSxZkr0/9nBaLmr/2Ku5XV0Ut
	 9ikGyg212zEy34f7ILCJb6f2iRwCENCq0lc0LJR2DyvcXe6fnpuJ2D+7wjklmGh0ZKDmK
	 AnQtgAvCLLn1Tx+FSQEodVG4TCSlBw4S8RdrreQQ6kv6uEJqTcyrv1vaszo8TK31spIYs
	 uiwpslUkHFWIvXwI9wG1m9O5mcJ0IIy+jQfnkguu1fhqyQt3YXfAdYbYvLBWigszlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wr9TABhn;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03F2606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wr9TABhn
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4a435d8cdaaso541718f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901408; x=1797506208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=wr9TABhnByIy38NHDtq/Pf5poXw4sEzvEltRoQ7WuW0lX57cf0c8xFraE2qmGPW6rN
         CBEwv+r9pjYiExy2gwEqmTQ77bzGvxO2nehxQOckKa7JWaT5irYvNCNYVAE7ZsfxO3Yc
         WItVa8As+m4MxvkUAEgQlTbIvLChzHyEgCaAjmhvOHR1H3c6J6G2rqw8hCeILarZdLS7
         1sk9zXM6oQ+jorW8+iOokLo1zNcGdAEXz3qRGaC56z6Ib/kMMCMlLvjLKQScpAa1E0A1
         XAq0O1I/jqjuZtkaxI+ZVTtJMwZA1wu2YcGb71EYHqhQjySxdgda3kGNiCJZeTmf8Ic3
         QVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901408; x=1797506208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=CB06f/G6BxGHoEoXPuHT3w/WuBgcYmda6bX8HlVUFulSOGC/CNh7pJqcJwuIXFE/pa
         BKujQn6OMA5V4rO6uH9M+ef/SuITwADl3meC5AoXVi31Uikmxv1a9hCdvg09R1lmCP7B
         GxOcu6s1E21O0xTVnQlmYtDNkga/c5SzRhUIK3fLFjRmj9pLtyhu+d2pOTHpA85TopYv
         gye88UBH53GSKa6rzfPL9SI+6b8bAANiC5nN13IoVDAKYUBU0tGVdQmCcR5OTxfWIyzT
         96uik58GgYqABEeWZOMn1CVaNfaN9rjWCgKXpwq1Zu/a+FSUeFybGGASSp8erLB80jqL
         VEaw==
X-Forwarded-Encrypted: i=1; AL+hErG3Qmd0e4ir4If1qeO1WZKVkNWRyfpIkAbGFubltd+IiI418OqFjCO01JKXhQ63vHlQctEOz2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+iy9T0fm6yUn/qu7ifWKcl8N+7kXlvG/be/SJZS7B2Vm4eIP9
	gRdOVJTpN5rkdupRKp5+8Cwwx8VbEsQADYtUq3+J4hc/zvIVPUxeE9E=
X-Gm-Gg: AZFdTZemwoHHXeLxHDbxWHJiALxyzAvttndmTUGNcnjp6tUUwgUhv1jtZdEtQBMl4nk
	yAmWaRFMpAwGH/De8/L5SOlwjyfhQrXNr+xScVIdoJZF6qgZMyMxNiEyW7Udz6/VhOqppcx01KL
	wq3PP8NYlBq23aZZ6JqIzYAFGKN+0kw4A5Zqjwd53QFYAlCwQM9ht7qXNbc+7WyCD5qsjuiasge
	iHzosNNU4RZit2LxAquENs8J+CoH+/qpHj37AQJ60dtIPEXUQjZE5yP6gggvA/f1pjt1aTzpU6F
	AhUjc49HjiM0v5FP7bui7ZRjAnRwyQO47lbhltEtaa2+ZjJ1tdEPKSffA+Y1PwXwK1EKDB6vZO8
	8cTVC5Ibedcq4/a906YXiJoxzo2pM6DLyGSrDsV86Ak6Y7eddzs/wl0vXN0gjobECNdYULZMqO0
	/vpJLfA1AueLYIxHzzv5fDp7UDEIgWDxRxbU8gh7mNHleEMbXV7VmiEHoqvAlNiKAhh/EfdJ702
	hhIEh7LXzFdGpeKSevG2hNbJDSODWKJ41HJabPIP7bEpyLHizAHr04XGgMkARV5kAx55IuTc01y
	C7LBHYKfA0gm5caX92gNP89+HiRbEYYeVkL3jEro2Ev8dxJkpYinDnMgdhapUeZJ9GzVlh7V1hc
	DLAVXK5lvM3KAdlwLNcR1CQ99GQ==
X-Received: by 2002:a05:6000:2b86:b0:4e0:876e:fa18 with SMTP id ffacd0b85a97d-4e0876efabamr5659867f8f.19.1796901407729;
        Thu, 10 Dec 2026 03:16:47 -0800 (PST)
Received: from llm-01.drunkbatya.int (ec2-52-57-49-181.eu-central-1.compute.amazonaws.com. [52.57.49.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm13610131f8f.6.2026.12.10.03.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:16:47 -0800 (PST)
From: Max Andreev <drunkbatya.js@gmail.com>
To: blackra1n5255@gmail.com
Cc: Max Andreev <drunkbatya.js@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
Date: Thu, 10 Dec 2026 11:16:14 +0000
Message-ID: <20261210111614.79591-1-drunkbatya.js@gmail.com>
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

On FRS TCPC stops sinking and starts sourcing VBUS by itself.
TCPM finds out about it through the TCPM_SOURCING_VBUS event
and sets vbus_source, but nobody sets vbus_charge back to false
and calls power_supply_changed().

This is another part of the same problem as commit 863c74a0a63c
("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
On FRS TCPC switches the power role on its own, and TCPM needs to
update its state to match. That commit lets the TCPC driver know about it,
while this one fixes TCPM's own sink flag.

The port's power supply still reports being online with the old
voltage and current, even though the port is now sourcing power.
On Pixel 11 Pro XL the charging session is not closed and the
battery defender state is not reset, this makes charging throttle
after the next attach.

Clear vbus_charge together with setting vbus_source.

Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role SWAP(FRS)")
Cc: stable@vger.kernel.org
Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>

---
I'm also not test theese changes on mainline, but tested on Pixel 11 Pro XL vendor
kernel 6.1 with the same vbus_source and charge handling flow as in mainline.
---
 drivers/usb/typec/tcpm/tcpm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index b95946d42162..c966138dedfa 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread_work *work)
 			    port->state == FR_SWAP_SNK_SRC_SOURCE_VBUS_APPLIED) {
 				tcpm_log(port, "sourcing vbus");
 				port->vbus_source = true;
+				if (port->vbus_charge) {
+					port->vbus_charge = false;
+					power_supply_changed(port->psy);
+				}
 				_tcpm_pd_vbus_on(port);
 			} else {
 				tcpm_log(port, "Discarding sourcing vbus! Invalid state %s",
-- 
2.47.3

