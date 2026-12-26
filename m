Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308599;
	b=BiBqYpSlFGji5erdtKevyHrunLi4IQf2HaFLFB33yi7orRD7fWd9SJAVebslD01Q83gi
	 LBGy2OtFdCFSOh5c4My2cE/Z8V9W/Y0gwCB7OrPMnSZw12+rLf/dylhoQJSnY1kcJh4nl
	 wq0+xJsDSsWw1XdOFkbTvqLfNFG9ZHGL4MPuAF49A/BGP/AeimCP7pIOLFd8DI6ahtChR
	 Kkep+99jPGl6voiVFKPBbeoQjEcPVKDMwxvP5Xgb2WXfOLlxP86HqVRVKdIXuD/yR7AR8
	 AoaLVsP0A2T3rsZMjNk7zd1NnD5Oq2tZvl+Y85SRTe0Q8JgKKU0yjbzrYIvaJJh1WcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16xYHaxJxjV01X2rpZNS0jtSa5fJ8Y64+G+SRPApLjE=;
	b=TWNjh8MK1qJEm+HX/L92WTJgZKfrqWTFdnTE5haZhGOTs3/cGBRIac/RHtCWJL5xPECd
	 Y4lkuSDd9xt7+KdNivrHRzuVfNwiSuSJky3mQthIL5nT5y61lXa22SuwBzHZJ8smY7ppv
	 u15WZ5Tv4BXuLNrlWHzDOuJFwpxecfZ2Qdn6iSbZeEPgoI+gftD6TqEz623naPc/d2Fd+
	 MOCqfNNT12jzLZPPnguKVW9vxwXDX/P1F1lj6YoZJv6Q5r8zOao1mGWm/ymVDCJ25QfGa
	 JN8HNf18Ir8NzfBqMQD3Z+h1YlJz0qobkd/7bIb4YXXqvSmeCiqD+8Cd9MHPQInpoWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOBWC9XX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D209B606A32C;
	Sat, 26 Dec 2026 18:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOBWC9XX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308599;
	b=hDe3NiLeKNwpSkhA9AnbxFj7tp02931MSN2dFn57SoSp28Usa5k+73NvjlcYU/IrmVqE
	 buhCCPGHW01U4ki23J7JKJ7k0h0og8AkuTdhWfQ5RUs3b760eZGrnoQdQiOFLukbMqZZt
	 Y2OOwqT4f6wGF+P3UC7pd3FbQ3V/CRp1seGrIdOg2QJAX7lTtbUqJA5vZclL84hX24nys
	 JF9Kes5L/Ks3VZ1BQRy3Kcd7udeLuJ+FiqZVGtQVkrhAs6ilNIF7deob4VzHA1ZyieOrV
	 Oe9azeT4wIO7cXnyBjGHeoqmzg7Qj7FaoFkNcVtRNiG0+Cp5fpH80rg73PH/OZ5EtRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16xYHaxJxjV01X2rpZNS0jtSa5fJ8Y64+G+SRPApLjE=;
	b=HxW0FjgfPouvTJeBc2ATWxZTJErDzcMwFiqM7UwRqM66x0AJ9ox+ulO3glKqYdOBh/qu
	 84r3PLIQyhrztq7xT5ebK/yfMSPFCXo/euYis4flcTLXZ3rFUyELX2aa7b35G9gJ9PRor
	 17VOrVxhwO814SiXBHf09hjvyxwlO3A3MlAQvoN0/fbvDXpQnRV8M7/g6EQgkj3Vf7yFZ
	 slhU0c2T2aw15Vtp14QA623Q5QrBTeweG7asuC3i6RJ7FdpNmBTXnzwsnaZVnAQzLEckT
	 vOjLcnELUZ5mUkoNFVKnNDAlqd7C/aaeAg2cpQDX0Pu5NuI40yQTVQymsjYKjjEhaew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BAF311F000DB;
	Sat, 26 Dec 2026 18:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308599;
	bh=16xYHaxJxjV01X2rpZNS0jtSa5fJ8Y64+G+SRPApLjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VOBWC9XXxwJkv9KnCJL819BrdSERnODq30QVMFXioY0QbXkZv8St9hCWUw9SvlDNA
	 fq7kuNjmy5e8m+c6QHvO163yupI6tx0uAZUMgu1LLtfsQqPTAkt+YbOusgJOrNZ3Yx
	 AhHuTvuzuOcuM3hxYkwZaNA4nmoaBDd/P3uw9gFigV6sJrxepNN5+Nv8ClAn9uScPM
	 B4R5V2HnYzagQAUvJlNqXDL9ymtszb9Q495MyK+lUAap2Ka9VnPA4nksSAFzkhdYWT
	 GN6QR/K6z3HDJ9N5uRjp1wR4omGO9ozMWA/YGCYU/WDiV6TeqG/wYNRWGYX3GyIfC3
	 8Ty4qoqXX54ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47E9357DD5;
	Sat, 26 Dec 2026 18:09:58 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:09:55 +0800
Subject: [PATCH 2/2] wifi: wcn36xx: Initialize vif_list before opening SMD
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lumia-09-wcn36xx-smd-init-v1-2-f4c5d8bae3fc@gmail.com>
References: <20261227-lumia-09-wcn36xx-smd-init-v1-0-f4c5d8bae3fc@gmail.com>
In-Reply-To: <20261227-lumia-09-wcn36xx-smd-init-v1-0-f4c5d8bae3fc@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, wcn36xx@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308595; l=1448;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=rS3Xh9WOEQsugSs9Gy0UJqi+LMQ9FINTUx3KR/ii598=;
 b=9+NVH7p6hWvLAfqViGZ5AFzGZZa1VIBB3B7EPFls7RPaPw0s5XE/d4h77W1kpD1GPUH8qnKPU
 /wfhceuihOkDLkQuN5xJctas2558EQlNiY1dmDz6qiJVVAs0CrjsBKh
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

wcn36xx_start() initializes wcn->vif_list at the very end of the
function, after wcn36xx_smd_open() has already enabled the indication
workqueue. Several indication handlers (such as
wcn36xx_smd_missed_beacon_ind() and
wcn36xx_smd_delete_sta_context_ind()) iterate wcn->vif_list, so an
indication arriving during start can dereference an uninitialized list
head.

Initialize wcn->vif_list before calling wcn36xx_smd_open().

Tested on Nokia Lumia 1020 (MSM8960 / WCN3660).

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index 56afbd451..b3cfcb6ca 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -211,6 +211,8 @@ static int wcn36xx_start(struct ieee80211_hw *hw)
 
 	wcn36xx_dbg(WCN36XX_DBG_MAC, "mac start\n");
 
+	INIT_LIST_HEAD(&wcn->vif_list);
+
 	/* SMD initialization */
 	ret = wcn36xx_smd_open(wcn);
 	if (ret) {
@@ -260,7 +262,6 @@ static int wcn36xx_start(struct ieee80211_hw *hw)
 
 	wcn36xx_debugfs_init(wcn);
 
-	INIT_LIST_HEAD(&wcn->vif_list);
 	spin_lock_init(&wcn->dxe_lock);
 	spin_lock_init(&wcn->survey_lock);
 

-- 
2.52.1


