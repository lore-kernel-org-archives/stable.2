Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810592;
	b=0554cBkvmQbR1eVYyrwZiuzpndP4jKNB86pJ0sX1lJTTeHBeuaMGgtBmCjaLem2kD2X3
	 3LRd/flsfwDNWP07raKev8cZiz20ucC5+Bg1WdV2CjLtSh6H3wAzjcwdxHLcdLEznXxDx
	 eQHiZuHmP2w/il2J9/Q2KV9NjY9TuaQtbi7fubDUoNbjyjkYGJFL/Fd2+fjpZ3vzuN5W6
	 hir9iKX5XwPiVuVeSf37QcFP6PO9qiFL+0PzL1QRwdKIC999tgcNPDxMU4ZMecBL52vau
	 NhVMn3DYn7LxtXaJ/GYEXnvCVJj28V6LdTHxW+Yd2uQkPjo6ilKhdn5430BQ01kIWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k7RxFTWFTZzZybbHSK9+PA241jYaEtjUWZVOVtLknTM=;
	b=MNUI9agTrK6LVaQZ/5bHgacUyYBiBdG4qZ1VsK+fl4ojNiAf2JNUZFravdu2uFQcvT0c
	 lJYwJUWuv39T1Dtx60ew0E4SghfK1Pv57bpCV4ZagF/w9bCo0Jen80Y3HXm90hOUvpTKi
	 4dJukUf0vEsQJTdRQA7h/fOR1avzaGx1eK08846tbcPIwNBsrfaDmn6YneoVQ+V5bzAGv
	 Kd5D8BaQpLDlpL1pMg5hCqFAsONcWv4IcAwi1jlrviVgA/XccYVHmZCneQSl04myZx60w
	 Pzr9LEHTSrxa1G2Tsh7M0nmKSPUSVHMvjc2g6MS+tR3+v1S6npgYLRI4y4vVss7AJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=M+MiXv3t;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B79606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B79606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=M+MiXv3t
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 4CD75240027
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:36:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798810585;
	bh=k7RxFTWFTZzZybbHSK9+PA241jYaEtjUWZVOVtLknTM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=M+MiXv3tdF5G6MLD03SoIYvYSUwi9mRoNqoIZawABkWmV7GVGglOt2QL/ABdX7eo8
	 ZHkp8qbNq/e57VwjzL67tY39RCZ4PBHgSIGJF4a4E0669UekcHQKSYMrjjxiB6ZOX+
	 jyFCjilwA3nhpeEmOL4KGf/xM8GhE84cKwqtSHXhzQ7CszVix0DHMks1hgsCLCh+WL
	 TKUfpRiOtkhZXqROd7Dj0QoupMLDkWci0m54NSTkRJdmGv/J1VrI+1LuTAX8q8MmKa
	 4cLuLEMDj4GURPDLiHpF5NgME9OcZj9o/ZbR2iNq91j0w0BjSlN13etdqBJsEDHucX
	 nO8xmszUEOcXg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14bB1ktkz6v56;
	Fri,  1 Jan 2027 14:36:22 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/2] wifi: ath9k: set the reset flag again when the reset starts
Date: Fri, 01 Jan 2027 13:36:22 +0000
Message-ID: <20270101133615.242289-2-nick.hainke@posteo.de>
In-Reply-To: <20270101133615.242289-1-nick.hainke@posteo.de>
References: <20270101133615.242289-1-nick.hainke@posteo.de>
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

ath9k_queue_reset() and ath_reset() set ATH_OP_HW_RESET to keep the TX
path away from the hardware queues, and ath_complete_reset() clears it.
When a second reset is queued while one runs, or waits for sc_pcu_lock
behind it, the first one clears the flag for both. During the second
reset ath_txq_schedule() can then put frames from a TID's retry queue
on a hardware queue of a chip that is being reset.

On an AR9280 AP on ath-next with UDP traffic to one station I wrote the
debugfs reset file twice, 1 ms apart. Over 37 such pairs a test counter
saw 37 resets with the flag clear at the end of ath_prepare_reset(). In
four of the five runs buffers were queued to the hardware during a
reset, and these runs logged "DMA failed to stop" and stuck beacons
afterwards. In one of them the TX packet counter of the AP did not move
for the remaining 56 s, until hostapd was restarted. With the patch the
counter saw no such reset over 64 pairs and neither message appeared.

Set the flag in ath_reset_internal() as well, under sc_pcu_lock, which
ath_complete_reset() holds when it clears it.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 124b979baeb2 ("ath9k: Fix race in reset-work usage")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: UDP downlink from the AP to one station, the AP's debugfs reset
file written twice 1 ms apart, 3 to 40 times per run. Two counters
were added for the test: resets with the flag clear at the end of
ath_prepare_reset(), and calls of ath_tx_txqaddbuf() during a reset.
They are sums per run: they do not tell which reset of a pair was
counted or which frame upset the chip.

Without the patch, five runs with 37 pairs: the first counter stood
at 37. The four runs at 20 Mbit/s had 6, 5, 1 and 2
queueing calls during a reset and 28 to 304 stuck beacons; the run at
100 Mbit/s had no such call and no stuck beacon. In one run the
interface's TX packet counter was read every 4 s: it did not move from
second 4 to second 60, while the stuck beacons went from 19 to 304.

With the patch, four runs with 64 pairs: both counters stayed at
zero, no stuck beacon. In one
of these runs (8 pairs) the traffic did not come up as planned; 56
pairs ran under the full 20 Mbit/s.

 drivers/net/wireless/ath/ath9k/main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 07797cc89ee0..4204971a4fd5 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -295,6 +295,9 @@ static int ath_reset_internal(struct ath_softc *sc, struct ath9k_channel *hchan)
 	tasklet_disable(&sc->bcon_tasklet);
 	spin_lock_bh(&sc->sc_pcu_lock);
 
+	/* A reset that ran since the caller set the flag has cleared it. */
+	set_bit(ATH_OP_HW_RESET, &common->op_flags);
+
 	if (!sc->cur_chan->offchannel) {
 		fastcc = false;
 		caldata = &sc->cur_chan->caldata;
-- 
2.98.0

