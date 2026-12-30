Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655872;
	b=TSbP7tGLdiA7l+csZXkRZH8OQjlOyK5AfStEC0+a9t/UoAB7wtg2Ewkhip6b5hKphrf1
	 wckq0QGdgAtovxkiiJItPeyNkXpDxHE5mOr00l4TDVgI7zGYa77L87bJUJ/ubz92am4+y
	 JI95sWQdNTSZXajWG4/jWXz50W2t25breWSMjUCiA0cOYKcQJ8psy9mWtmt4F3VDET0At
	 zrvai59ImRxHjywN5ios34/O/h8R6dIjMlM/5Sfejn0SXUafkVsuVf3TGMWTKaiVUC82h
	 lbQ/shjMeG3KoadCCkGIRHwPh+i8N8YwMhWEI9ECtOMsyJF+PPqFjh3A+l7BmLruEIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	b=yia65/FTcdM8cWL8u3zjveu2hqGhRXUXMix9sxdZ4C4ViyajPmeO4DlknqxMs8hKDInc
	 Qc8EmoiKoKm102cWWCx/W+wB3K0fs7ll7G4g1vpalY3dGKkBHIePonpSGR7jnckIDR2fj
	 DET4mUqgGkI0o9+6jfbHXtAXBPcTbKuPmSZYoJNDtQ8O4oYEaSzoFByx9e0LO3Tp6AUKv
	 iYNoWvuZAjn2s7bVzxmZRf8+gbJHn46c9G46+4VTPw+l6mtTf1XZEbHvBMbDUVQBtpnA9
	 s2q1K8mhGxrRNU7g02KYX+hXHXgjBzBJirGJqrXwuOinnSuJnV+K9xI3S4uLn2C8rww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUHT4akU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2F2606A6A2;
	Wed, 30 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUHT4akU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798655872;
	b=lUNwlCAjuZvzaliCejRPw2vH2cleeROHsykyYy/MGP2E3kExy9TIbaeoPxqMjXQptBGW
	 8CHjlS5H15NCrFZ1CQYLDGnZF9FMLNSslHiYVALbconW/NgbUZ137fMtIUSUNc6+zRUlw
	 jhTRPj4MrbtQlf1LGJv+xrOweop1g494JWfHCpedV6MTjaH12rDfcgi9XiIymLoLqzdFH
	 Jn5/UKPkPvhNi7byKO39PDDxpD5lXPHhTQU2660YBg1LGLsQyQI4v+W4ZnDBDnfwUPK0e
	 5TCzZPJsUkv9m8M4Tpd+W+sEcyVvbNUsXVHgS/8Vo6vPwGK+0w07BrnNFo6GOkrq/8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	b=YAniVQokHaHWX7Yf9xvKviXPNh2wma3OreNjhXv4nbh0NdEkf/v3SqZy1QiXYc/LfbW2
	 BxWkVdOl90BBx2mDdZhfIkA6roIF+uouL5CbwQEDBRonIClZB3xTMsLAqyTntGEfM2FCh
	 FKqbwBV3xw+vsiNNtcASuixPsz0evWF/g0MKoeZ+p1h19gGwqDubEKdiStelxMh40rnto
	 nadOnyigIpLbcZuQPU/tXfvNmzbI9RZpdRjcYQRj7j16LjTbgsjsQYDeyVCDd/hgKERJk
	 NoMJpM2rWnfYzeDV7W3GhcYSMvc7CVSHz+4qzGS3JaFhgGwuGqCmpmV8RrSm2L3Z6og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42D7F1F00934;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655872;
	bh=DuFT5RPPcTJ19aJx0bwHd60iMC4XsZkg/2wjKImUzyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BUHT4akUEP1Dz+SEdjZzCB8TKj6FdcMxlLwHtnSR72frW2g1Vl2S5av/gQ4ai95+q
	 1WWtPAPhmuGzICBLM05n4Ud1CGQdhZiIN+Ts1VlC4YNCSmmTU1OKl6qA+7OK1dknVG
	 9s2oDIQSTYG+8jmwpIu3uo/lvs6M6r4tqxL8g/bDsJqracrXQXvYa10Soue4VyAg4H
	 8vBDTtR3sFNWqRBwNXqPh4HchLGmOe4meyd73/bd2dpaE20cbSdDhrw4WDr6hpZFSe
	 +hI1JitUHWdFXphrq6yrnd+XQbovBm/c3O4LNNZpurGwLpOdO0xeCNlCdmjAVL6P5w
	 bvENZwKuCWN4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BEAC658C15;
	Wed, 30 Dec 2026 18:37:50 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 12:37:51 -0600
Subject: [PATCH net v2 2/4] net: ipa: Clean up the right channels when
 gsi_channel_init() fails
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
Message-Id: <20261230-ipa-four-fixes-v2-2-b62d77b7ea6a@gmail.com>
References: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
In-Reply-To: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Philipp Weber <kernel@phwe.de>, 
 Amit Bashan <bsnmyt594@gmail.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655869; l=1774;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=lLhGpXNMf8Wnq3YNjYV3cARFYq/rSgXuSB+ytDnW8bc=;
 b=hP7cqETcvcCvMCnJJ8+1hlwfwCYS4nanAYreKBX7BzP+TdrltL0VqoZhElGw9xZzxK5dv7ADr
 eFDXel7SDlVBt8hWFKkPIUDmun0wTMW2sWMjNU83DTaRS+k1D2/YIaa
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

When the initialization of a channel fails, gsi_channel_init() walks
back over the entries of the endpoint data array to clean up those
before it. It indexes the array to look at an entry, but takes the
channel ID from data->channel_id, which is that of the first entry, the
AP command endpoint. So the command channel is cleaned up once for each
earlier entry, which frees its memory more than once, and the other
channels are never cleaned up.

Use the channel ID of the entry. Entries of the modem must then be
skipped for every version, not only when the AP allocates the channels
for the modem: the modem numbers its channels separately, so its channel
ID can be that of an AP channel, and nothing was set up for it here.

Found by reading the code.

Fixes: 650d1603825d ("soc: qcom: ipa: the generic software interface")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/gsi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
index 624649484..59388047a 100644
--- a/drivers/net/ipa/gsi.c
+++ b/drivers/net/ipa/gsi.c
@@ -2332,11 +2332,13 @@ static int gsi_channel_init(struct gsi *gsi, u32 count,
 	while (i--) {
 		if (ipa_gsi_endpoint_data_empty(&data[i]))
 			continue;
-		if (modem_alloc && data[i].ee_id == GSI_EE_MODEM) {
-			gsi->modem_channel_bitmap &= ~BIT(data[i].channel_id);
+		if (data[i].ee_id == GSI_EE_MODEM) {
+			if (modem_alloc)
+				gsi->modem_channel_bitmap &=
+						~BIT(data[i].channel_id);
 			continue;
 		}
-		gsi_channel_exit_one(&gsi->channel[data->channel_id]);
+		gsi_channel_exit_one(&gsi->channel[data[i].channel_id]);
 	}
 
 	return ret;

-- 
2.43.0


