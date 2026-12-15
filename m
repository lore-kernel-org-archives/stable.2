Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360981;
	b=Uvsao+UQg2MPmeQ6jRQW1+1VneEkQVu1+FAH+pk/BXRrVbHTVt725XAz+i/r1I/nlXBQ
	 m8kEcz8UT1gRerJQaV/EDJNyg/eSaYsj7lkzjmf5PIrBGj9grIHxmxTomrGnNATfD4Fla
	 UT/q5bDglOXtzAkn1Yutwk2KabdrziZcslQayUibKWZQDQEeI7/HUv6loqEatEvjsuCTr
	 QTwMIyXIR8zqSh3pbuobkFMr1A2sEn79OYyuyKDQsH8IXtCPXRvJ/ORTMQVNigk1wzbxc
	 JwO3DYMiE1+v02iJ8OSC0piydngBP7HWeDkKKHybNe5FsYPFumbRG7ewoEc7NgG4zQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1nmXy8EalIpAjSoiKto7x8zaJhoS3ZgF5pxOWEAuAHI=;
	b=3oo8Xn5hkxozUFr47KaGhWDfKVrUb3JZIwdqdnLsDVHW6NxpdELR65R4f/TwQY1d1IL+
	 493BlFQ0s1QZJRzeu//ZtvYt3uWe+jN0cjmGBuCIcJN9TnScztms4t+/Dr9EWkGyiopVa
	 J3MxUlcCjM+kUfc+vJVUBjgt3gDJ0JgburwExBiNj5IorLIDwuFaHGAqdH4Ku5uqd1Db4
	 NOBh98IeDIR6Zak+40YjLrhutNLZ5SVuPxlJPtxM0sEVnZSB+6y4JC+MOoV8iE/6eU5Ed
	 rgYKCIrDrm4BWKCLRohii3IEvrWa55YlADWtXSnqxnZqcJNZ3Au9loJedPTQfQ3MjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9junzEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E936B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9junzEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A30B1F00936;
	Tue, 15 Dec 2026 18:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360980;
	bh=1nmXy8EalIpAjSoiKto7x8zaJhoS3ZgF5pxOWEAuAHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F9junzEwSBiVrNX11aAoAoftpIDkARD6gRGm925m35lKMLDn9D6ZriK5FEUJGHD5/
	 Ql2Qn+QusKv/qSYatDsCFvKDZw2KExffWVvHhtYPFlm76K20KTYn2JLOFYX4r+BYZB
	 /jHMImMfJPrRvj2AChRifXsU0IK252B/aMW/1c1WCUBUcVPsTbSYDajOK8ZZw0AdUA
	 5RQwVLPOJtEpg620Jk0ZS+J6sR/+MVr3t84gXnwnYP/OKqf6bhHT+4h0AHAhy86JzE
	 WivKInZhOrzXOgsaNbo5CTnBAdMhB9OAcrDikcUEARts6QRVg5CMcPGAxfFqABzKRi
	 PRztjDXDXX3fQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Brett Creeley <brett.creeley@amd.com>,
	Shannon Nelson <shannon.nelson@amd.com>,
	"David S. Miller" <davem@davemloft.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] ionic: Change default number of descriptors for Tx and Rx
Date: Tue, 15 Dec 2026 13:56:17 -0500
Message-ID: <20261215185600.1486459-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121543-devious-gestation-08b9@gregkh>
References: <2026121543-devious-gestation-08b9@gregkh>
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

From: Brett Creeley <brett.creeley@amd.com>

[ Upstream commit 4d140402c6e8b58c6ab76f716ae38c558bf5b080 ]

Cut down the number of default Tx and Rx descriptors to save
initial memory requirements.

Signed-off-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Shannon Nelson <shannon.nelson@amd.com>
Signed-off-by: David S. Miller <davem@davemloft.net>
Stable-dep-of: 0778833b9602 ("ionic: limit TSO segments to the minimum Tx ring size")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/pensando/ionic/ionic_dev.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_dev.h b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
index 23f9d3b8029a9..eef4e733b9547 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
@@ -14,7 +14,7 @@
 #define IONIC_MAX_TX_DESC		8192
 #define IONIC_MAX_RX_DESC		16384
 #define IONIC_MIN_TXRX_DESC		64
-#define IONIC_DEF_TXRX_DESC		4096
+#define IONIC_DEF_TXRX_DESC		1024
 #define IONIC_RX_FILL_THRESHOLD		16
 #define IONIC_RX_FILL_DIV		8
 #define IONIC_LIFS_MAX			1024
-- 
2.53.0

