Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.23.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464399;
	b=J5nyeOwRWPjQCYqTF4ZgHlG1JN9ZG01H0XMrOZ0iEMXiuIgEv3mFNjbs5i5qYQbOTPO0
	 bLIouFg7TjVP6WqK5IyjC9vw/gWOF3inzEZjOugaNpfxi4cBuw59xJ7rbpM4/CwvJi0V4
	 tBOvS4Fa4pPr0Ppci9fFUhJ+UiN9sVlvV0uXpoQKwsE5qdsF5jiZndkHZMIKFMe1LkOvB
	 p7GWwGMclPkMsTNHUIdjcXlfhin/3lOOHwmnK/wiKKlHYQUISb1JCSRnRHORmpQXqJp5m
	 Ztc1JfYUEgE2/hHS5MqXJO1sqmy4Y4hns5q8D/sdmYX8wIWhw0nEoQc4DB6pfxuyzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status;
	bh=Og/RqLtpixVE8bmVIT6KkkzxXIeS/9zfobasqfJzTQs=;
	b=hwa8a49wYKrpYWU7hf5HoZsJLC77L+j9lyZ9mt9KncgBhO8KvXBQCjNatLJUcN/bDbls
	 MWfXHDbOscmbGsCC2JKDimg8rZtHFuXSTiCLcZfYomFyvJp2WDvpi0z7pQuVUCbiZHWCH
	 qevIWXZf4nYZ8+mo6LJAwa4qxyV7QJBvlnyu57ltCU9lRhfGnMLXtysmSXz/PWAKAvOiY
	 yYFxZoP8SkQbTM08XY4CmWzCWn+qml711GB+FGsNhMe/VB5w7fkrW2v/y8sDki0nAhtBa
	 N0T66s9/ASbgcGB9K9UbalYK0bE59pctfA1DE8nZUdDaKWfayeSR+sk4i4w6i7k55WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benjamin.gaillard.name;
	spf=pass smtp.mailfrom=benjamin.gaillard.name;
	arc=none smtp.remote-ip=51.159.23.171
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19476606A69B
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19476606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=benjamin.gaillard.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benjamin.gaillard.name
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=benjamin.gaillard.name; s=2017-08-15; t=1798464391;
	bh=0DRU8rVewY45YDaT26a8zvZoVv6MmAUyUtnDIkHzAj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QctU4vciaw/BupszfiKr9pto3gYA1z21Vq03oC/Rnc8h5YTJIaXD2knJUnAXqBizp
	 /Mh22JoxF1Vf7VN5XC4NB3/SFACRMedstLCiUY2Gbp6BGuIeLRo0zi+140Oxyf9969
	 hy3C9tcTeYj3233VOXXh+xpuVFPN1AGMVbP6XvGg+s3aYqYJ5AJw/f5bvpA6rx4g0i
	 vat+rvQ7JtGyqWA3+HQLhwjS/qhhWxvG18KmhKIToPNPkHoWAjt9vfSq29zwgprjpI
	 hQrHKE6a4XNBelA9sQZ0x3SHyMsMe/UiHbMxhdVNkrbWf49CV4QJacLWfnDHtV7G64
	 XVITBU5uOzefQ==
Received: by avoton.xop.fr (Postfix) id AA0B18D84C;
	Mon, 28 Dec 2026 14:26:31 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dparravicini@gmail.com,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Benjamin Gaillard <git@benjamin.gaillard.name>
Subject: [PATCH v2 2/2] drm/nouveau: probe the DP output first on DisplayPort connectors
Date: Mon, 28 Dec 2026 14:25:42 +0100
Message-ID: <20261228132542.13871-3-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228132542.13871-1-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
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
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean

From: Daniele Parravicini <dparravicini@gmail.com>

nouveau_connector_ddc_detect() walks the encoders attached to a connector
in list order. Dual-mode DisplayPort connectors have both a TMDS and a DP
output, which share the same HPD line, and the TMDS one can come first.

Since commit a69eeb37f90d ("drm/nouveau/disp: add output detect method"),
an asserted HPD is enough for the TMDS output to be selected. A native
DisplayPort sink is then taken for a DVI/HDMI one, its EDID can't be read
over DDC, and the connector is reported as disconnected.

Only the DP output can tell whether the sink really speaks DisplayPort, so
ask it first, and fall back to the other outputs if there's no response
over AUX, eg. with a passive DVI or HDMI adapter.

Fixes: a69eeb37f90d ("drm/nouveau/disp: add output detect method")
Cc: stable@vger.kernel.org
Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/
Signed-off-by: Daniele Parravicini <dparravicini@gmail.com>
[Benjamin Gaillard: probe the DP output only once, drop the connector type
 checks, reword comment and commit message]
Signed-off-by: Benjamin Gaillard <git@benjamin.gaillard.name>
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 22 ++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29f..b85238b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -418,6 +418,19 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 	int ret;
 	bool switcheroo_ddc = false;
 
+	/* Dual-mode DP connectors share HPD between their TMDS and DP outputs,
+	 * so HPD alone can't tell them apart.  Try DP first, and fall back to
+	 * the others if there's no response over AUX.
+	 */
+	nv_encoder = find_encoder(connector, DCB_OUTPUT_DP);
+	if (nv_encoder && nvif_object_constructed(&nv_encoder->outp.object)) {
+		ret = nouveau_dp_detect(conn, nv_encoder);
+		if (ret == NOUVEAU_DP_MST)
+			return NULL;
+		if (ret == NOUVEAU_DP_SST)
+			return nv_encoder;
+	}
+
 	drm_connector_for_each_possible_encoder(connector, encoder) {
 		nv_encoder = nouveau_encoder(encoder);
 
@@ -425,13 +438,8 @@ nouveau_connector_ddc_detect(struct drm_connector *connector)
 			enum nvif_outp_detect_status status;
 
 			if (nv_encoder->dcb->type == DCB_OUTPUT_DP) {
-				ret = nouveau_dp_detect(conn, nv_encoder);
-				if (ret == NOUVEAU_DP_MST)
-					return NULL;
-				if (ret != NOUVEAU_DP_SST)
-					continue;
-
-				return nv_encoder;
+				/* Already handled above. */
+				continue;
 			} else {
 				status = nvif_outp_detect(&nv_encoder->outp);
 				switch (status) {
-- 
2.47.3

