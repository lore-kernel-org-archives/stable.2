Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747595;
	b=o70RNGmdlyyds5x6WhlO2Igab89l9gxRsnrb2u/Mjvn+YrSNuwROScRTSKIwztIHdguy
	 HXKqr9AKpA6dgfKKZMa87Fq70IczMwLs1QIS3FGg5p7TSqzq2yAcvXDwGjlrKvClo58Ye
	 rCr19FW5fmRysKHcMrxITEnhiGxqGQsU82ULsN+uajyrMszWz8lqqP6gHn1M7mdqWrkDu
	 nr3ntxqXwdOIvf/IlTxyPG9X44RxyOpREUCWTgPquAzt9xwt7EHJX5E6u3r34ephNEeKP
	 dkfl5sJdiY/EZqT1Scc2NlHo5+IAv/Ek/QzNZ5tfTGU+SQwp2ghpRHTJRoBiD7uuaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RUMA/p5q4uUND/0Ajus8M/xrtDGxYR+Yrt2JSJyhhM4=;
	b=RIgiEjpI2rM0cJ4Py22mx3jPvWdRN9gDqNb6bXSRQaDZhZcgM2MVunho+Gw5GpZsksvv
	 9lC+NCJ+My4uJmJWzG0mq5OAGex5txGjKDaIh1wustyvV/FF3DRCs57Y5mv5N2oGn95Ut
	 dYKNMHrb9qJEeZqYSviT/Cvc3Fnb2JJkxwMmq0dQUqbg1GgvdhfFeEfULOPVYuBE5lRO/
	 +mU1v1mzOVPGCzgjKpnxcnVGD7nkuCoI4ItPKUcQuc7jI6VLzibeb3XzsrirqDV4Qc0W9
	 b/pmOOk1B4EHsZvD1o/uC/4zsPhfX/g7t7UNOtPJArzqd7T5HO2TVxpZ2zT5reU8jJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDk0P2ts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B524A606A31D;
	Tue,  8 Dec 2026 16:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDk0P2ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6101F00936;
	Tue,  8 Dec 2026 16:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747595;
	bh=RUMA/p5q4uUND/0Ajus8M/xrtDGxYR+Yrt2JSJyhhM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDk0P2tsWITQEVEpw2E3qvVIwR6XKC0ywfb+zC1gXtJ1MRcuNqt8nZJJBPKSwE5Yo
	 3b60cnDqAuyASRO4Xdw49sfLL/y8HJ4CA8eSS25OhXlXFzPEHOEmk4bRRkbi1qmhzP
	 j1XI9ovUKbao84tOl0eFJa/dusEI3xOFda7D6Oh44gDIwP5XACTno31XEhk1ci1Adn
	 Zx+YDmYmTeeWpM3cT7SS1TU0oHwkKp3lfzATct9PnwQxAyogjCDgByRzOHnSZ0A97e
	 AHbBjs07DGP+fTu0qewYIJWD/3FTMnRYS3vSHqPGjYX91gon5z/1WLMAgmRERHgCh4
	 IDdi8h/AKvwLA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Akash Asthana <akashast@codeaurora.org>,
	Roja Rani Yarubandi <rojay@codeaurora.org>,
	linux-i2c@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/9] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Tue,  8 Dec 2026 16:31:45 +0000
Message-ID: <20261208163248.1658285-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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

geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
gi2c->dma_buf without setting it back to NULL.  If a subsequent
transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
gi2c->dma_buf retains the stale pointer from the previous transfer,
causing the cleanup helper to unprepare and free the buffer a second
time.

Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.

Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/i2c/busses/i2c-qcom-geni.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 926bc484ead2..6779719bbefa 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -505,6 +505,7 @@ static void geni_i2c_rx_msg_cleanup(struct geni_i2c_dev *gi2c,
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -517,6 +518,7 @@ static void geni_i2c_tx_msg_cleanup(struct geni_i2c_dev *gi2c,
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

