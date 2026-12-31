Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.49.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712788;
	b=wxZx8/wr6QI6848kHYC05YZAeQQYhvtzwEXexDETg9ZTU6infKpAsVoEExPgpbi3+CKN
	 9AkbsEvGZwo5ebqvlT+xpapWUvRUL2wzf0gNImOEhBvpHtmjjgz71vGhzkrtsxZn1rdKR
	 u6blFYEejW1Gjk4ozKH0tsOFp9KW68CDv4SHDadN/eD80qb8kbqXEg3aPbIjSHxq3yIaD
	 xotHBce691eLhlRNTwZS5i1mxa5bOnwVJdDaJqX47fiFsai1khthlpK/LM8WQglq6s4c6
	 TZ0Ta2AeYIPiFDgXzA5hHZoJLJhC0GkTR+/NyMC+kakwiVTRmJtKu88kmRt1Guq4BkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712788;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=GPOPzhO2JkZK+SH181TYus66oIMkpXEI1eP+Xx+csbA=;
	b=0TW+6hWpru68M6wYSAAJwlbAnTGyVaXW0Mxvi1+lWaWVBZ4BaXkYLOOoo1kQQUREBMLm
	 0AozXKT/UUANK2kfTV+IWxfXE4S4yJH70sdUCBc/le5eOOEZDrhoXGl+Gxc2QAjgRDryC
	 ijPQofZfx13Ut70LvrPQJ52BP4E/TtLCxcVbMh9/N9ip23mAPdOCrhPjeA7E1RraYW0W1
	 t+vmY8gwpQ/7epkpV8PU9GiKBtyQUoHQ4NYwC6Fq2V5BnUz/cZBTyXC3YTRTsMtBVuzpU
	 m4VK5CKLVGN5pakcFZ094SHxL8RttW6AcSdh+BgYHkx3KYPQZqdRjFboKQf2B/iWpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ditigal.xyz;
	spf=pass smtp.mailfrom=ditigal.xyz;
	dkim=pass header.d=ditigal.xyz header.i=@ditigal.xyz header.a=rsa-sha256 header.s=20240917 header.b=CTAEqzuo;
	arc=none smtp.remote-ip=159.195.49.157
Received: from mail.ditigal.xyz (ditigal.xyz [159.195.49.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285BB606A31F;
	Thu, 31 Dec 2026 10:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ditigal.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ditigal.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ditigal.xyz header.i=@ditigal.xyz header.a=rsa-sha256 header.s=20240917 header.b=CTAEqzuo
Received: by spookie.ditigal.xyz (OpenSMTPD) with ESMTPSA id 33941b9b (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 31 Dec 2026 10:26:19 +0000 (UTC)
From: Rutherther <rutherther@ditigal.xyz>
To: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
	Ondrej Ille <ondrej.ille@gmail.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	linux-can@vger.kernel.org,
	Rutherther <rutherther@ditigal.xyz>,
	stable@vger.kernel.org
Subject: [PATCH] can: ctucanfd: disable the secondary sample point up to 1 Mbit/s
Date: Thu, 31 Dec 2026 11:26:15 +0100
Message-ID: <20261231102615.19916-1-rutherther@ditigal.xyz>
X-Mailer: git-send-email 2.52.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ditigal.xyz;
 i=@ditigal.xyz; q=dns/txt; s=20240917; t=1798712779; h=from : to : cc
 : subject : date : message-id : mime-version :
 content-transfer-encoding : from;
 bh=odFuwdDKu6mxzkpNjVYmKv9TLMSo/zG6IPkaaQDFs88=;
 b=CTAEqzuoJLvCsd/BKL+h7/ZyHspx5NiUxXIY3nGfXmMmrVF+DP+OaJjoOB/ak7WrQlNJv
 VEA4QmulsRGg7y1fbHZZe3v3bN24LeL0yPF6QqW2snyW1KkZ16NE2Z3cNMMt5NdXuLvKQ2G
 7OUZ+n58NqfU/0CVLnDVCsAIkgdsO6M=

The driver writes all zeros for NO_SSP, but NO_SSP is actually 0b01 in
the SSP_SRC field of the register. This leads to data bit rates
of <= 1 Mbit/s sampling too early after the clock edge.


I had tried using this driver with rates up to 1 Mbit/s on an
unterminated bus with no device on the other end. I had presume-ack
on. The test was just supposed to be an easy test before handing it to
a colleague for an actual test with device at the other end. I had
faced issues with sending the frames, because a bit error has been
detected for all of the frames with BRS. The controller went bus-off.
After this change, there were no more errors. The hardware this was
tested on was a ZynqMP (K26) with 6.12 kernel.

This was already discussed on the mailing list.[1]

Fixes: 2dcb8e8782d8 ("can: ctucanfd: add support for CTU CAN FD open-source IP core - bus independent part.")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/202601060153.21682.pisa@fel.cvut.cz/ [1]
Signed-off-by: Rutherther <rutherther@ditigal.xyz>
---

 drivers/net/can/ctucanfd/ctucanfd_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/ctucanfd/ctucanfd_base.c b/drivers/net/can/ctucanfd/ctucanfd_base.c
index 82bf6c6454b..2295f513ab9 100644
--- a/drivers/net/can/ctucanfd/ctucanfd_base.c
+++ b/drivers/net/can/ctucanfd/ctucanfd_base.c
@@ -292,7 +292,7 @@ static int ctucan_set_secondary_sample_point(struct net_device *ndev)
 	struct ctucan_priv *priv = netdev_priv(ndev);
 	struct can_bittiming *dbt = &priv->can.fd.data_bittiming;
 	int ssp_offset = 0;
-	u32 ssp_cfg = 0; /* No SSP by default */
+	u32 ssp_cfg = FIELD_PREP(REG_TRV_DELAY_SSP_SRC, 0x1); /* No SSP by default */

 	if (CTU_CAN_FD_ENABLED(priv)) {
 		netdev_err(ndev, "BUG! Cannot set SSP - CAN is enabled\n");
--
2.56.1
