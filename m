Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638702;
	b=VJVQuOASNd412Bh+s7ai2/2jz9MnM3IM4HWLtl7O+WR7+q/unY95Xg3tJbNGehjNorHP
	 ek4Nhfo5l+HLiVWOIn9VcDU2uyNj0gRBG1r9PQEBreYM1eB4oHGeA6BozVs+BD6wb/muw
	 9dObtRAFbSal/V9/tBqRRm4lX8kqIef65L9shsNoFm5uUoTd+qEYfMrWHpT7S8ugOk9C+
	 hFuAJK06WxD5guU5jlRj/P2ikwb8BsAqUKo3XzMWCFd54pfIF9k46V6gJ4ZiOtDsuPA+D
	 3aXkO1rq8kdzVHu/IwhDggRAPM+5oktGFmWOgCNad8QVqCsRxDgsKJjDh4OXRMmPozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638702;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xyu4c8Gpo6/J4E5COmxHBBv+nqZrpmoMl5dMQKcqh5c=;
	b=x4pLbm+7+ToXJaCMUjwtEB5lZplKqfSk+FD5GtyWYTCiFoZ1cXB87mKqy0LmH94Z0XrP
	 Gn6llpTz9u1DsuXDO5QQNTN86jvRAaL7vv+a946zGimRLKFHBUCHci6SNptMGQhO0VeOa
	 Wjl7QimQdX8Kng2GIa1pYPF9KFvLdhsaAP0xQ/cn3T5nRdkDs3q1XBSFY76GBaCmWcLke
	 RXBxLe9ASCpo/r3ugk+z8nxJ8GX/IGMRNQvZFEAZ1RKcV5ca0MRage2qtGb3dmig9FkAS
	 sZSzO73Zn/Hfz7+HUYtOzatdG8ip2rl/AUTdUCulD7p+UWPReCsJTJru6CnQQf7VCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=qX1yG0ua;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E64606A680;
	Mon,  7 Dec 2026 10:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E64606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=qX1yG0ua
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1BE0A1497B7F;
	Mon, 07 Dec 2026 11:18:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796638707; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=xyu4c8Gpo6/J4E5COmxHBBv+nqZrpmoMl5dMQKcqh5c=;
	b=qX1yG0uaODC6hRIej2W2wt+J8e3GM1RQeN0iWkSK7fEmo/tDsmx+2/exWyJl9QkbniR0+p
	6VLPo3/PwHCPcZwfrB9nc+4MscJiiGTKgnjM9ubUfHGBjDfOU9V0qPoRus7Kmg22hC+6TO
	chi7ZS/drtr6UYfwR9DW0o1sfZk3lmZurm15ZWBDpz0wIJx351Ka7NiOAry+X+uD8INZYR
	jrtmjvpddMBG04zXyRsKMq6Y3ae7FbDX9m7DW2KOUOUfEGHpbpfUdjJ/IvnaJ3LtSQ4KNb
	jjC5M1kAFyNoR/+g3XnBEuJ3gExXEBhZQjsZBwKF0bOFpaNsyOFeFccd9rspJA==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org (moderated list:MICROCHIP OTPC DRIVER),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 09/16] nvmem: microchip-otpc: Fix swapped 'sleep' and 'timeout' parameters
Date: Mon,  7 Dec 2026 10:15:35 +0100
Message-ID: <20261207091603.37152-10-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Makes no sense to have a timeout shorter than the sleep time, it would
run into timeout right after the first sleep already.
While at it, use a more specific macro instead of the generic one, which
does exactly the same, but needs less parameters.

Fixes: 98830350d3fc ("nvmem: microchip-otpc: add support")
Cc: stable@vger.kernel.org
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - no changes
    
    v4:
    - Add Reviewed-by tag (thanks Claudiu)
    
    v3:
    - Reorder tags
    - Add stable tag
    
    v2:
    - Add Fixes tag

 drivers/nvmem/microchip-otpc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/microchip-otpc.c b/drivers/nvmem/microchip-otpc.c
index e2851c63cc0b4..bf7e5167152cb 100644
--- a/drivers/nvmem/microchip-otpc.c
+++ b/drivers/nvmem/microchip-otpc.c
@@ -85,8 +85,8 @@ static int mchp_otpc_prepare_read(struct mchp_otpc *otpc,
 	writel_relaxed(MCHP_OTPC_CR_READ, otpc->base + MCHP_OTPC_CR);
 
 	/* Wait for packet to be transferred into temporary buffers. */
-	return read_poll_timeout(readl_relaxed, tmp, !(tmp & MCHP_OTPC_SR_READ),
-				 10000, 2000, false, otpc->base + MCHP_OTPC_SR);
+	return readl_relaxed_poll_timeout(otpc->base + MCHP_OTPC_SR, tmp,
+					  !(tmp & MCHP_OTPC_SR_READ), 2000, 10000);
 }
 
 /*
-- 
2.47.3

