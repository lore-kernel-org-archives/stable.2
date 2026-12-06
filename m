Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526328;
	b=i+9iwYxzbFsdqhEl1HSn0DpNB2d2NPc8kJnLRMV9nuXAca8e7fAdYh1MOgs1uaqzG0VR
	 IWop/5nGRuaYkGBODTzcp1IuMF/JBK1FjzXh9OvfIil6+25daYC2b6cfGPj5e0zS6pibg
	 +yaEAaYVmrRhTZprlPi7H7CukI/csZpA7KFF7FTFofHuPEEODmTxXKcKXV08nTWMjHYKl
	 Syh0l88RghmU0AMmPyhGi4pO4cWPD8hI4tSyKsr4Y5vmYUJcJ/WWuUUTySzDDCd8HrGjT
	 HOR+E8dyDKkmwK5lLotbtTlo22HApJp1XY2owHHFwLG2Ezf43v8fV3pCISjF3DcrQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
	b=l1Z/IN48JBMcTp5mzcTl0z4luayEjWdsXcAA6wRghba91a1xTLsxuZY7GAO/BXnQ0lWO
	 MiiRJgkg5aoDbsen6iCUkVgmgmSZxC0qyJ+u2dHA2Mm8ZJPJwb716HWDVHtFqqlqQ8KKO
	 K1762qEPVIS+Aekjv8J4vx1h7N/BTe7cR0YPTK08ua57THY52W+yUTw6JLqO4ReEV18SF
	 V+KTf/jId/R2H1EaADYdEoMaSsq3t80K2eq5gmSE4D7HxrQhRozxKTDBesV2r7MJcPVku
	 mvWmlqUski2xiWaLeKQO00NL7Okn/SIQrG4tuXmzAp1IpFnCnqcBYco1Stl/LymDXeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsI3T18O;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC47606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 03:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsI3T18O
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so3621321eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 19:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526327; x=1797131127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
        b=ZsI3T18OLh4B5L1rpNjX3dPwxWxg28IYeK3IzxdUAWZhBDs9LeEV3nilexc3ZhHxBv
         fxyixlIwrMW3YyGLJqgTFIN9CgViW9sSXiPz5zV4w2Cj/hG9u87IdL2AjNorXf/Tndd0
         AeAF4B91JOwBwL4E8TuIgTcQNqiOm2WnHwT1wLPzVn61xss3aWmCuz0tB3niOipDiZQn
         NYAL+Ngs5Dr6okm9TNrUJKuWWEq/TBzn5kVmI7KWeFni+wFbFTvy8JOXRhTm+L5Yo2/O
         QrrbHdOogN2VmZk3Q1q0T8CbZVE80KbWnkbXW6rZlSAZeuSuScZJwz7dHI7Ku5/5NdU2
         +TLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526327; x=1797131127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX2Qp4Fx+LD8F9wdeoCTRCOFHECUmGDJnfI1XRJLKr0=;
        b=gPu2n+Wd4nrcclU8yw3tGtGNLWZ5GEGdQTuoe5V9J1rx0+4gG8Wtm+L9f5V5kf6TnO
         azHKq1rKtZNhblMYAvRofTdChL5qmAhNhosZS9BxN94EGl26ICzpkn4AVW0u//YN2dEb
         tqChjL6jncFgS8bPyPZL4NSMKQL/SOK1KZBtbn/P32b5n3FFF1fCbrmMrIEyvtXNfOAV
         RSMTgjTPRm81DsxPlabI16fElaVlg9f4pQY9y7kip84sjVDuT005r8CtPY1OaLx3HExU
         cAlQQPi04FiQik/2IzQhhELmnAxNEfXLBXJCzaW4y+AI5t9CoVMhZVXS2qa04DdLlOUq
         Y3sw==
X-Forwarded-Encrypted: i=1; AL+hErEZuapPL2cuBpXy8VphntGeD2Q//Hx/KyFNy/0QMO11o6MtMiM32Q2jP67QYYDPn6ugkSiAXIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwHIuyD53BFgzQurOHtaSEUDCe+Fg1OTtjle8QsP8srHAuVRp/
	hA29w5LKpN/joOHk6IErr2oq8Ecf3/KOagcf0B6Mm6ANlGpY7P7+/3yJ
X-Gm-Gg: AZFdTZeyyBRAdEeZW9Rmb/MIe19TgJC2CvLCH6I5KKcZ7haeklEQh2+eRDIZn3l7LAd
	F+UQ271QxuHcdibTTiCA6oXUJMPclQQYqDS0VRM13nHzmljtI9zRB4HRM2R5uNxWFoGICraAVL+
	5D8WarSmEFhEg0COr3+EUum33dxucpORS+BkIGboMl22sfbK2tFW6PhEfVLBwpoEGM57cYSo0CW
	YexAkYgNmWv2mjLEdzuUTfF6bkoqrvCYI4K8ADyiUVXcUXy++amDyqSaE9ocV/XrTk+aaBimq1p
	j4HPeu6GGdA0VaAbHPdpROPkGk+7gfNTp1jBESS6cyjJP6SIJ9gI4LlBobrOZg3xvNNWUluQAK1
	4DkjO/DIzJe/sXmqdFH29DRbBe0iSE3n6pNzyeRHqhGaekI6IpWUrnIZzlNL8a/9Ah4veC/kzvZ
	0AumQjI+P5FSdHT7alU0B23ZiCC7YGy2XoFPoM4pBp67oBIEwkHLj1s9d2Ny6mU8bv5r2S5okgv
	jiESIoxeDIKGwl3dHZJP7SjoeWcN4Uyy2FGVghm1QI/LPY5/sdZyFZwCClBYScsZtCe8xo5Xull
	/9xvjD4wvmuECycybyzcsO3xsiwwKUNdH8siuWy0GYYffFQ=
X-Received: by 2002:a05:693c:4153:10b0:389:147a:fc4d with SMTP id 5a478bee46e88-389147b0693mr859771eec.39.1796526327266;
        Sat, 05 Dec 2026 19:05:27 -0800 (PST)
Received: from dell (180-92-19-142.tlp.ne.jp. [180.92.19.142])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm27883658eec.14.2026.12.05.19.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:05:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: mvpp2: clear rxq->descs after dma_free_coherent() on init failure
Date: Sun,  6 Dec 2026 11:05:18 +0800
Message-ID: <20261206030518.2273300-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In mvpp2_rxq_init(), if xdp_rxq_info_reg() or
xdp_rxq_info_reg_mem_model() fails after dma_alloc_coherent() has
succeeded, the err_free_dma unwind path calls dma_free_coherent() for
rxq->descs without resetting rxq->descs to NULL or rxq->descs_dma to 0.

On error return from mvpp2_rxq_init(), mvpp2_setup_rxqs() jumps to
err_cleanup and calls mvpp2_cleanup_rxqs() -> mvpp2_rxq_deinit(). Because
rxq->descs is still non-NULL on the failing queue, mvpp2_rxq_deinit()
invokes dma_free_coherent() a second time on the already-freed DMA
allocation:

  DMA-API: platform mvpp2_repro: device driver tries to free DMA memory it has not allocated [size=512 bytes]
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   dma_free_attrs
   mvpp2_cleanup_rxqs
   mvpp2_setup_rxqs

Clear rxq->descs and rxq->descs_dma after freeing them on the error path
of mvpp2_rxq_init() so subsequent cleanup in mvpp2_rxq_deinit() skips the
already-freed descriptor ring.

Fixes: b27db2274ba8 ("mvpp2: use page_pool allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/marvell/mvpp2/mvpp2_main.o with W=1 on
x86_64 (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64
KASAN + DMA-API debug QEMU guest via mvpp2_setup_rxqs() failing XDP
memory model registration followed by mvpp2_cleanup_rxqs(): before this
fix, DMA-API reports freeing unallocated DMA memory in
mvpp2_cleanup_rxqs(); after this fix, 10/10 iterations unwind cleanly
with rxq->descs == NULL and 0 DMA-API, KASAN, BUG, or WARNING
diagnostics.

 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 35adcee9a..1dfefd355 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -3021,6 +3021,8 @@ static int mvpp2_rxq_init(struct mvpp2_port *port,
 	dma_free_coherent(port->dev->dev.parent,
 			  rxq->size * MVPP2_DESC_ALIGNED_SIZE,
 			  rxq->descs, rxq->descs_dma);
+	rxq->descs = NULL;
+	rxq->descs_dma = 0;
 	return err;
 }
 
-- 
2.53.0
