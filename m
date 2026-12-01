Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138427;
	b=yUA0sOHoMkDdr4Cnqx/CRfVCSpxzIX6Jzl8gBx3KJ2UVoIAra+Awl6kw4hOm7nc7gH4s
	 PYetkmOJVp+3bi4/TdHHo1oxGL6scwNz8bL4wLUVY8Vv1j7/7gehib/7kggA8i2JAxOJM
	 vaTDExT2XulPqPnKXsIKV3yj3JB3HfY6vvFzAhEwrzWMyo803p/EhIV7FN7jzg5vNaVFf
	 rRxAbrjsLw8DQME4r7TcBeih+8TTQ1DkAQveF+tWTHNxm6AtTZaauuN+xut5/Mgg+cfd6
	 rsYf6/MxRrEE20PSWCMzG4GIp3jS+OisjXjGZIo5ddsCp8aoC7MWBZgPg+HI+ggNpLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
	b=m3i+pzOuNjjtwICBANqv3OC3vhmqK7MruQjXE0n5QBFYsA5GhCswIObqhDpP+WozQA5Y
	 KbNgaRp6BnBpOAtf5OEaUSszb8ZmzUVvO6iYf4OALksrPk619hMUjQw6ud4JHUE4qiC1w
	 /fLz4Q+b+AwjgGOj6QTn3lATZvkgVpLiMcRdLlXo1cEbPMgavfX+j2HZJ8GZWDTBMHttW
	 uX6dkXa1uSabVE4Rz5EP1hnwGL/2cOB748zRe7acgFyijgznuKxQOH7SjAP2iZ2UwetSY
	 0BmwOIIfLUPgT73Nn05VLSemHLyndl2dq8M5budk5TuvNSeHna9dUInhB1vIgMi7TQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE45606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 15:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE45606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs1vSiO6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7660503f8f.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 07:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138425; x=1796743225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=Gs1vSiO6Jhh4Pvi33jHwyot17uyhVIIiGpr3il479LOuT/+UGI8bVOad8qCFqk3vS3
         ieGl06BbpNVx7ctYG5FSm1hTOMPwb8geIxaMA54DMQgWhv2L8MFy3NQcwT860rjmyL3p
         sG89EJcCG4cK3BzBt5NsoiO9rY69jq4fc1z2uXdNNAKjP0y7Y3AM5V5qRyVonPIt2OcX
         DF9NY+Sq8GtYtAvu6zOUF+gJdeq9d05tBad31XsxFq5D7st/OgAcpuXa7jFRl3iLqZq0
         Z5yEtPXUv7M/751kuitzqr/Lc3bkhGxeyJvERBPMlEZIPPB70rZOCfh+1hwtq7lwCEC5
         1vUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138425; x=1796743225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHNXaVUbsQhYO5XD8P25FAMLksXD7Ce/g6CYz4ugOYI=;
        b=XEPTUrXq5G+Yluo4PgSUmejuFAV85znKcBIfkNLkr+to8HyJbWyKOLrCktQjDErMbd
         fz5LLTrUJcFK6gEQEWzOkh7Ow+Feueya2GeHjoBEvqiaZGCpa7a/IB++E8XDSSUzlTze
         TeyTf86Ay7zkOjUbaZgS3vpM5UiGZ7/LkbeH1EYz4s6BDXUlz8vPZf+a3/8L2kJRiTj9
         8z72nTxYzs/YlJiAmc1F9Pdx/ID2wP6eWMs0qcFFeEvW2oCY+AhjIfDkJ1qJel4PnQce
         jmnw+0hNP6UZKhQ5CibDL0l+jmfpipbJnILnGpLEGw89OphM8/CoUc0iTFM+Nw0ghZjR
         +Jaw==
X-Gm-Message-State: APuU4Z+qIMe74RqLF4ncUFUAM/k1C8WLn9Zr637TvyEwC3T+nSTolRqR
	1dLLfiK9XUZL8aURcOUWWELPkUbALz2A1iwnaX46+ZdCBbcx4Gc19/xknUyPSit1
X-Gm-Gg: AZFdTZdLf2JjWpPuFIIaiXpM2vvDTAx3ys2q4+t46eexdcxl5xYMX1pHEzAzjz8qLVT
	+jT/hyWJcWpQ19t2MFtcC765jY8+5KfyYMt6UjsBjCWkQwTfaYEIQhEbTudiYmBF240axSbR7fZ
	9xnU4MhBrX4q8U3yOvmvfLLFiKgSxoTbvklXVUMDVKlpHqK0bF3sSSg/5ho0UBUmhI7wT3/vi82
	bf9qdxWhzIG+l3fn6wzfw2AXwi2z1tKzzQp/LRaQH4qKXoEHcaqYqh+z5GeY12Eb8dIVNiojXki
	76mIYBQigKyQgFxeBBAYGofawQYQdlgke5L3IX2GT5AFiTljQNU3RR5ZEzmGDIdcVmluLqZP4Nv
	ZynGAIgg759fyYVTi2gGOp7JgiOtESatv39IEmW/lOIzFqU9Om6zUDh3LCvu3PI1ufWrBNe5PyQ
	XwIM72RW9lRwi6YtYTLx817wNOdYWJo/Peb0zg/p7+sjMzo1R0zFL5xTTFTH3B4YduotMW5vrgs
	/dmUvE2aN8WozycN0i491/tvAun2vTvufmWC6fJtCe7BpcTEw74zPH8H5VLGnpxojMZgaTJD7bx
	yXggtmZWetGgkHx4+wHdz7jMZ94krgVeqp3sfmacxQGIH2142Gla3h3Kbu5I
X-Received: by 2002:a05:6000:460e:b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4abb3b42a90mr68944935f8f.20.1796138425029;
        Tue, 01 Dec 2026 07:20:25 -0800 (PST)
Received: from grower.termidesk.ru ([185.32.132.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm69361806f8f.0.2026.12.01.07.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:24 -0800 (PST)
From: Alexander Martyniuk <alexevgmart@gmail.com>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alexander Martyniuk <alexevgmart@gmail.com>,
	lvc-project@linuxtesting.org,
	QCA ath9k Development <ath9k-devel@qca.qualcomm.com>,
	Kalle Valo <kvalo@codeaurora.org>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sujith Manoharan <c_manoha@qca.qualcomm.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 5.10] wifi: ath9k: delete channel-context timers on deinit
Date: Tue,  1 Dec 2026 18:20:18 +0300
Message-ID: <20261201152020.521809-1-alexevgmart@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Rosen Penev <rosenp@gmail.com>

commit 81394dfb9a7905472957628b560ae894eae3a30f upstream.

ath9k_deinit_channel_context() cancels chanctx_work but does not delete
the offchannel and sched timers set up by ath9k_init_channel_context().
If either timer fires after deinit (e.g. during driver unload or
suspend), it accesses sc->sc_ah which may already be freed by
ath9k_hw_deinit(), causing a use-after-free.

Delete both timers with timer_shutdown_sync() before cancelling the work
item.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Cc: stable@vger.kernel.org # v6.2+
Fixes: 705d0bf83dbe ("ath9k: Add a routine for initializing channel contexts")
Link: https://patch.msgid.link/20260911213144.130192-1-rosenp@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
[Alexander: del_timer_sync() used instead of the timer_shutdown_sync()]
Signed-off-by: Alexander Martyniuk <alexevgmart@gmail.com>
---
Backport fix for COMMIT_81394dfb
 drivers/net/wireless/ath/ath9k/channel.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index 31b7921bf34f..d05565ac480d 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1368,6 +1368,8 @@ void ath9k_init_channel_context(struct ath_softc *sc)
 
 void ath9k_deinit_channel_context(struct ath_softc *sc)
 {
+	del_timer_sync(&sc->sched.timer);
+	del_timer_sync(&sc->offchannel.timer);
 	cancel_work_sync(&sc->chanctx_work);
 }
 
-- 
2.43.0
