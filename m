Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638701;
	b=XcWf0NZ6WAjTsu+wWFE1tu1exNEqsbbIzfQjatArdRLfZqM/moUZEA9Nv/j6XG0c5B7S
	 z3C1JZLHZBME1wnVhy6BpXEj+Myk825BE3yG6gbD6DNVsCsEndIpNVTqm1XNFWkCx8Yq3
	 SHak1C1myec6qcz3nTC8kY49mirtOu9OcDsNT7TZ2Rj5h3VvVTqeFacqdq12sR+bMOcKJ
	 Tdh+XsGzKSp7gaLgVXg9BAOknyHJLpPNQHLs1RscZlE46eY2X8rgqlJj/Mc1rmc/VmT/0
	 hvfBFHOcPP8vb8tQHWnzTCnPsgtxX3FblzNrnPUuqxyfuMNBtXELY6rBNHH6Q8SQcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638701;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=VDBEiwThs73AST0Gy/WskUHlh6C1+yLNr086X9HyelA=;
	b=u29UNoaYFGsn83zmp4fzww+b16blhGdjahbU/onJyUpx4eaPQaUCfr+yFW3QZomXiDSp
	 uAJt/kQd5JrRnZ+S6CpRjrXcIfMh1oIKKM0ISg/jQ/L65PNW1B+65W7GlJFncZDIW7D10
	 l4D7kBFn4bOLp8JQXfEn4lWV2MOUG3qx+4yfPTHt54YZDWML6WfzmIUXAicDtjFWeSb5/
	 sWo7CeW65NDjq7S/EOrY2M1AGKMgt8P3yureecfYyO21zNaVa+BoCFI0pbvg/+CLOcv4x
	 AhZS977r8XbbCfLm7WTKacMx12mIWayYvnB9S8NPM8DI3/XTd5FsIVkC+q5re6b5Zqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=c1o2kJ4K;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7542606A33E;
	Mon,  7 Dec 2026 10:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7542606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=c1o2kJ4K
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4CEB1497B7D;
	Mon, 07 Dec 2026 11:18:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796638705; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=VDBEiwThs73AST0Gy/WskUHlh6C1+yLNr086X9HyelA=;
	b=c1o2kJ4KUh199/JVLG3pDxAl0ItK6dL/OFUV3HBKyqTnZMKjVI1kTiN7+zRNZULZ7xArYZ
	fKtWhamKDpW+sKuLuxawpGjUmystcdmYeBjBOmYLJXsCS7g7f6syeM6ZoN5SyU146Z7oUS
	ZPYPBsjmahsAek3gsEDBxQxRt7YWrPoRavsuzUCK/IbJZDthmLqV8jhMvg+DaHhwBOXQBP
	RxYisHZfMnhxeFCnXjoKpIuDUSur6VaJneZ4nlj5t+0rR7wCmBFwnIhnVhKyk0f/uw/Jbl
	d5XgnDwN8J7Du6B0U1rinny7w9GvGos06pSCxUUU83/XwWWfZn/On486yj1NKA==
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
Subject: [PATCH v5 08/16] nvmem: microchip-otpc: Avoid reading a write-only register
Date: Mon,  7 Dec 2026 10:15:34 +0100
Message-ID: <20261207091603.37152-9-ada@thorsis.com>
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

The OTPC Control Register (OTPC_CR) has just write-only members.
Reading from that register leads to a warning in OTPC Write Protection
Status Register (OTPC_WPSR) in field Software Error Type (SWETYP) of
type READ_WO (A write-only register has been read (warning).)

Just create the register write content from scratch is sufficient here.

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
    - Remove temporary variable usage
    - Reword misleading subject (s/writing/reading/)

 drivers/nvmem/microchip-otpc.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/nvmem/microchip-otpc.c b/drivers/nvmem/microchip-otpc.c
index df979e8549fdb..e2851c63cc0b4 100644
--- a/drivers/nvmem/microchip-otpc.c
+++ b/drivers/nvmem/microchip-otpc.c
@@ -82,9 +82,7 @@ static int mchp_otpc_prepare_read(struct mchp_otpc *otpc,
 	writel_relaxed(tmp, otpc->base + MCHP_OTPC_MR);
 
 	/* Set read. */
-	tmp = readl_relaxed(otpc->base + MCHP_OTPC_CR);
-	tmp |= MCHP_OTPC_CR_READ;
-	writel_relaxed(tmp, otpc->base + MCHP_OTPC_CR);
+	writel_relaxed(MCHP_OTPC_CR_READ, otpc->base + MCHP_OTPC_CR);
 
 	/* Wait for packet to be transferred into temporary buffers. */
 	return read_poll_timeout(readl_relaxed, tmp, !(tmp & MCHP_OTPC_SR_READ),
-- 
2.47.3

