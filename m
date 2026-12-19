Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682917;
	b=xIRqblZFGn8sq3dzifIerTnQvCORUg4/0NG5T+ZCJTaiIAfxs6YU62qEP5Os8OZFh/fc
	 D4OkxZzMjvPk7tXfvs2n81qhGJuhp/2y7qFbAy2bF//ozDtIOwnHnMwX/e0GDQ/n1yU/q
	 V/V0r0GCo1yq2Z2E8IMlzyhYpqm35DEJgTGsMJf/UpOAMV19WWpFkuo73dcQU29tv+anE
	 FK7x8q+miKxOcx3LCT7w+foaMLVqf/e0KcSCMX/n3hJdIccUFpbPqDLygMwZGHMtsWvoA
	 LSLcj9zD0ihg7TVRJARarNfrFwEjTJvCa3Macv7dFTvFGocFn4V1ynI41/LfPGUp6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
	b=NC2OvO1c4dFSVCQQt4SDe4MT27NDj8W1BQWLFKSKbn/PNOTZmOa2zGC5xgxrOcwX1R92
	 dQRHACXf9MRKPl4aN5rfAzyhaPTnGuPxtMPD1W/8DDvc042jsMZW9wTcVdhpDwJlSRV25
	 sI+yDW0RtbkawEUi1/T8dUpWAFUjbRlhuQ630eORCEgKuouluoeUQqTLDmdFbKc92WNkL
	 bobXP/pTRYTkGedI5tDupTxa6b/HbOEx9RK0ZIut9fHGC2vEJwKOcrZ5dkIl1uOUG+slz
	 Admn6TE8W0xLz0X5YRTQbL6BvXZD1ei+9+F/afMORtIRaKM0ZLw7g9RzZr/IIV027gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154B6606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154B6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNsEdp8y
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so22600895e9.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682914; x=1798287714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=SNsEdp8yX8Zr1qcef2aWXWYK7h/WU4Da99mip77stn/Qz3uuC3NEsb1PgsAam3KHFL
         vaRU0us2iRJchEUOGhiM6DL12r8pKkxBHMLVig5RvLxXbxkMhrkxQK+11mXJXDZBbTuq
         Q8WFtALBoBu2qAvUdyLIDT8ZKObh53iHQGfxXzmBw9Td/exwDrks0J7hUO1rzglhCLQV
         3l7ySDCujX8P0wZLaAT0yv5kNUbJD5k6id7zS82snNOxmJWevdfEGW3OJNtGwmAbisM+
         v2RGShmTnL/cs28B8DnKNfh90cvEnRtK7Q3dysyJDKrg6GUva5z1qnY2kxSaOD9LhUTB
         oZ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682914; x=1798287714;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rORllWoOT9uuBMLenQqhXtz7K5TlYV1mpQMcOnkayEs=;
        b=Qt9rx04ESfqLecDuTCgEQuAiH6ua2piVW9iQFtEQ2LJTZ9bpiGzpiRQ683BAGso35n
         3aS4bEud8uXVNo3+KZjofYXWsYJThh7VsdEI5mXtKkRl+W65HErxifSICV3r7bb3NmAT
         g8/sp/zP4q8ZsxiBgxp/tyD6MGRqFBeOCyI1o82YyUqNhKYPfBWhE0fTrOPDfYojYlJn
         U2bPgMqyyw01nvfqmtN2qcD+nXdCC9Sk7F+bOo74nNB5OXFSFtviBeyulvKNE4HYx0X4
         2+LL86+q+S3vn5Q2XhYWwT/5BQlqOFH/XPRVqnGW//11H8EyJF26bhNGYpDAigFGJ5zI
         bR1w==
X-Forwarded-Encrypted: i=1; AL+hErGoq9SkTmKk4vuxbufKAgdeUW3qtVi7amqTgCN7aom+dW3B/HnD0BMZjiqgI5v5Qc3mQ+4S67s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8hYJC1j5FGmFhfG+ADY5nmnYnYG6tXlhmC88jLMt/OK+Ht4VJ
	akx1jAdikGH9QQWIXObkX3MZSRvTuroIIi83Wqyg+S6xwbee7mDJ4Ps=
X-Gm-Gg: AZFdTZfbq1JOpWA0trr/UW0fm1ff+S575xm7T0I0P3flA62uzQSk8iuL34beHg8o5CW
	7MliSiLIvdnzXJqr4INgEDNEJBRkFszbezMxaOHBklfyQnopgflToaC45HTYOhNDfMzGqFb7XWi
	oc8Uk6nEWw5h9mxd7CkISGEWIo6lhiF4I1227bY5eGrqwOtJtEvP5/qWx4dYHinI7JPe5wb1rYS
	A0lgCm1AILgcJIhi8w9fJKAsq/exlcdY89eb/snXpQg1wXlATx9n/Q9wCUrsq24BjQdZXIe07bR
	gXjFRp2amoNIqhf9jFN1sDulb88ktjmFbJwmzG02ZPEQHnEVyzhQ+gsWVO72HAzB52XX4ysIUcD
	VJ3IUCTQa0+uOpavrBwRzbFAlH8VfG4dbtdjIKdsO2pJ1giS53pXaF7bJuY+GItqHfcaIn/bj3+
	y6Kn6SdZUR9ySL6qPBmraY5D5zwiP/yL6BtzKVYlFMDff01HZoazh1tE1QV0PQYV0WJnUGq/nTT
	Y7dj8DWOuFb98NaUivuWydg1J+OXp7pmp4JEIcZ2s1YxY5Nxh+kTo8r0Lh8uJEsrusI845TeWy7
	NfiurUgfT1Uwhcd2IoBv0Z5agrleEea9c6rS6xhdGs+T59F9sCBEWhjWtXUhruSPmoLTqmX0cSX
	m6YEyh2FjkD9nZHXPTuQgmz3XyppIi1ly3wu/tt/1A5fOx/UXW/cEwv16mFqLHdqYrQ==
X-Received: by 2002:a05:600c:c173:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bdb257a0e0mr21992515e9.33.1797682914292;
        Sat, 19 Dec 2026 04:21:54 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:53 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 0/7] wifi: ath9k_htc: fix a timer use-after-free and cut WMI round trips
Date: Sat, 19 Dec 2026 14:21:38 +0200
Message-ID: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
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

One fix, two debugfs counters and four patches that remove register
round trips from a channel change on the USB devices. This is the
follow-up named in the cover of the previous series. The three groups
do not depend on each other.

Patch 1 is a fix and stands alone. A fatal work that waits for
priv->mutex while ath9k_htc_stop() runs arms the tx cleanup timer again
after stop has deleted it, and the device is later freed with the timer
pending. It is a second way to the report fixed by commit 176a947f3d98
("wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed
start") and is still there with that commit applied. The fatal work can
also be queued after stop has returned, so the timer is shut down at
teardown instead of reordering stop.

Patches 2 and 3 add counters: WMI commands issued and timed out, and
frames dropped for their length.

Patches 4 to 7 cut WMI round trips on a channel change. 5 needs 4. 7 is
limited to AR9271, where the skipped reading cannot change the reported
noise; on the AR7010 devices it can, so they keep it.

Testing, all on AR9271; ath9k (PCI) is build-tested only. The
measurements ran on the series backported to 7.3, the debug objects
test on this base.

  1: with the fatal work queued inside stop by a test-only debugfs
     flag, the timer keeps firing on the stopped interface. On a
     kernel with CONFIG_DEBUG_OBJECTS_TIMERS, unbinding the device
     then gives the report quoted in the patch; with the patch, or
     without the flag, there is no report.
  2: the numbers below are read from this counter.
  3: with wrong-length frames injected by a test-only flag the counter
     rose by the injected count (same patch on an earlier base).
  4-7, patches 1-3 against all seven, two alternated runs each:
     110 monitor retunes: 187 -> 182 WMI commands per retune, time
     unchanged. 10 passive scans: 1473 -> 1119 WMI commands per scan
     (-24 %), 2.16 -> 2.05 s per scan.
     171,243 WMI commands across the four runs, none timed out.
  All seven: 20 interface up/down cycles per run and 10 minutes of
     continuous spectral scanning, 199,680 samples, no kernel message.

The patches were written with the help of an LLM coding assistant
(Claude).

Nerijus Bendžiūnas (7):
  wifi: ath9k_htc: shut the tx cleanup timer down before the device is
    freed
  wifi: ath9k_htc: count WMI commands and timeouts in debugfs
  wifi: ath9k_htc: count length-discarded frames in the RX stats
  wifi: ath9k: name the register multi-read limit
  wifi: ath9k: check all tx queues with two multi-reads
  wifi: ath9k: batch the read-modify-writes of a channel change
  wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes

 drivers/net/wireless/ath/ath9k/ar5008_phy.c   |  2 +
 drivers/net/wireless/ath/ath9k/calib.c        |  2 +
 drivers/net/wireless/ath/ath9k/eeprom.c       |  6 +--
 drivers/net/wireless/ath/ath9k/htc.h          |  2 +
 .../net/wireless/ath/ath9k/htc_drv_debug.c    | 25 +++++++++++
 drivers/net/wireless/ath/ath9k/htc_drv_init.c |  7 +++-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c |  5 ++-
 drivers/net/wireless/ath/ath9k/hw.c           | 41 +++++++++++++++----
 drivers/net/wireless/ath/ath9k/hw.h           |  2 +
 drivers/net/wireless/ath/ath9k/wmi.c          |  2 +
 drivers/net/wireless/ath/ath9k/wmi.h          |  2 +
 11 files changed, 82 insertions(+), 14 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

