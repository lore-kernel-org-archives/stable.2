Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360982;
	b=zKj/dYEOoD7xLqbdMr6+dtFty6i0cCyHDpb2CeHcrwfQvbBxdgH4y42WpZU1FpPMFZ+U
	 Fc+9vGn02uTkR91C2BiwXh8al5ALjXb/q2oBAZi+rsQgmuaZH2KuwWjUc04tz1vQxG+U7
	 GKO8Gw/7nGwy8yQyMFTEui92YQH+Vsd/pRQW24HT6KmW6OQTKuznggpA6xowqXnynIFay
	 iquXNye4r6qRrPWLjgQMrh4vubDWD4CJA6ASxisClqRybGGuwCGjdkyTfC3e4F81F4X9W
	 DvUtTlwOgkKKHK8s+dGZ34eYTuIzrSipmksYU6PYGSam+b7SlwJ+x5eAAhkduu+vnYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=js5MocxleknkGG4WayYg5tQ4wnEyS3aDkoKBZGJRAKA=;
	b=vxmj95KRNe7I5kOUx8KnfElO7BqxH9C5X9DTzE/qVgIWVFu0O2hC8UnSVUNWsC0jnXdG
	 Si5F9J+P0pf8hVhMNDdKPOn8sOLXVfWzmaBukpKU8WTOOVBHhxg/zzgOIsnBG3ZkbU6PG
	 uuifyQufN3JuO9YCMsNEnavrOrX2DVvRNaolthoxupTDl4aavysmXyuFgrcTuygti5zFx
	 T6gXJ3cjm4VgZPEcTLSjxbqBrIaWwJC/Dj6+b0d/d8B9ELi7zQLCk1Lh/HZjKin6247JU
	 tJNwGj4IHe22sqJ170Z12oGkazRbtzo7CxhGV5jubpnaGzuGGXz8+eARimp1LTSrYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYWfh3EN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYWfh3EN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134B81F01564;
	Tue, 15 Dec 2026 18:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360981;
	bh=js5MocxleknkGG4WayYg5tQ4wnEyS3aDkoKBZGJRAKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nYWfh3ENnLqK4l0O0UZd2WPzBE3kc8rxbfX91q2Pq9nkU8wkoZydfJrfW2F8UfmuG
	 7nZbhaU6NnoYYNmzW9dMXU+RmdrgNsEYbIPyqiOHe+6UDbcgd35r6cRxI7gkQrMwdm
	 v8B2h26iM0uQWSYIPTFD/JgVct2xKddJfnmCjdhN7LQk5OW+Kyq0RanepN1JIKGUSK
	 gjkK/J6u+VqlkfaTUtU/n+b2cXpdo933pY8rX86e5C3wJIAjkpoYwiWI+d8RYaeinQ
	 pngSzdSPYiBif2KHRbGmsA52g65g30bCKtSn0WO4Er+rwD6Ys5zWCnAmZBIAoygVNO
	 M9r8LkqdH5CAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Nikhil P. Rao" <nikhil.rao@amd.com>,
	sashiko-bot@kernel.org,
	Brett Creeley <brett.creeley@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] ionic: reject Tx ring sizes below the minimum
Date: Tue, 15 Dec 2026 13:56:18 -0500
Message-ID: <20261215185600.1486459-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215185600.1486459-1-sashal@kernel.org>
References: <2026121543-devious-gestation-08b9@gregkh>
 <20261215185600.1486459-1-sashal@kernel.org>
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

From: "Nikhil P. Rao" <nikhil.rao@amd.com>

[ Upstream commit c5aabb4fcbec182ac6e27fb04430d56780d0935a ]

ionic_tx_cq_service() wakes a stopped Tx queue only once
IONIC_TSO_DESCS_NEEDED (44) descriptors are free. The threshold is
sized for a 64 KB TSO skb at a 1500 byte MSS and assumes the ring can
have that many free; a Tx ring of 32 or fewer descriptors cannot, so a
stopped queue is never woken and the netdev watchdog fires.
ionic_set_ringparam() only checks that the size is a power of 2, and
the ethtool core only checks the maximum, so such sizes are accepted.

Reject Tx ring sizes below IONIC_MIN_TXRX_DESC.

The stall was confirmed from the wake and stop thresholds, not
reproduced. Tested on an AMD Pensando NIC: "ethtool -G <dev> tx 32" is
rejected and leaves the ring unchanged, and "ethtool -G <dev> tx 64" is
accepted.

Fixes: 061b9bedbef1 ("ionic: Rework Tx start/stop flow")
Cc: stable@vger.kernel.org
Reported-by: sashiko-bot@kernel.org # Running on a local machine
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Link: https://patch.msgid.link/20261117-b4-ionic-tso-max-segs-v2-1-f9792566c5d5@amd.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0778833b9602 ("ionic: limit TSO segments to the minimum Tx ring size")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 38c2695bc529e..6bc9671382885 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -654,6 +654,13 @@ static int ionic_set_ringparam(struct net_device *netdev,
 		return -EINVAL;
 	}
 
+	if (ring->tx_pending < IONIC_MIN_TXRX_DESC) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "Tx descriptor count must be at least %d",
+				       IONIC_MIN_TXRX_DESC);
+		return -EINVAL;
+	}
+
 	/* if nothing to do return success */
 	if (ring->tx_pending == lif->ntxq_descs &&
 	    ring->rx_pending == lif->nrxq_descs &&
-- 
2.53.0

