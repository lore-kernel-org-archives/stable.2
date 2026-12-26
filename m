Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308679;
	b=zQZIDTXs+2x0CY4dE5AjHb2vpFYiZaiwS8f5qDVCPDkONph3Qot/K/gn9jbqG15Qx9y9
	 2xnN+igUucEjcK2tTyZJNh9q3AxBlI0GhGJ77VUjGy89ygObsnObSoC0xlE4VknFV21m/
	 oIsm+USBZz88cB41vbCYZF7Z0q2FIykaGZoUzXTayl3p6/MiywNPVoW2kzu2EFf9Miz5W
	 FVhaiLOXL6Urup20ldrAYK0NGhql0V82lCxS8T4P+BKYxl5AJ32lD02/2+Wp37PIAolBh
	 4VVEVCX+Qr6LoHuczy2bIyxnOXB7WfxiGD3MtHJgldUS4ApG9RrElfTWxs3efZYvV6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wzl37rpPKfDzs2IMypK8Mxx3tI7SsMs4LLpsHhuMXXg=;
	b=eaMRlkyntCA4KMD7HIIJIXOwzO6kDikYYyYI/TpP0ll5uwi0xK9XfF+KuuBMSqEv29Db
	 Yi0wFrIMETWYA2p6Q5Le5EIj2bv7WXEIunkWfp+AQovkQ7/xz5AloTFo30knO/L0Nz7k5
	 2OIszk1PBcffzJ4YRaBD9OoGYD9furSw6G75P6ZFoKw5UKmZpUVvzQe5io9cL4ukrrdsg
	 TiwOJMu6rLd0OQxqEAup0yM06vm+O83q232zweu9bn9GgxZ3vFOPm3MEha8XzKrpEEXUp
	 Jv8sj+nqjWeyfl+xi6cUCyvcXCbBLPNtgZSQ0EQFysHqKn1Hr0aWjJG8jYl6zoTzg9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZK8vNWi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D54606A31A;
	Sat, 26 Dec 2026 18:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZK8vNWi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308678;
	b=aLdgOFiNEAZ/K8tx/W0E0lTXAl4FKxPGKIgvECrwkQKRxXGPHgLipiQWsEAkyMYz/8UZ
	 SywzfPKwttRK76Wb3ssb4X5pvFdrWxJbOACoUdKUQv2p0rXZCpw8R6yHAqq1/Fi2y8yC8
	 EozU3kSoQMv08IvEpN35bOD2SpgDDlteEByMnqbrE+CMYQlqTVtwAZ0zOoHaWB/QUtfBA
	 buAO/BzAfZ+qlt7x3Vy3fZIxVKkHt2ZNmoQVsEZe1Ib/PCZ7J27FDd83q8VCoYINg3OEu
	 /7WIz4153ys+vvNZ81l8U3xFto4BdT4EODs4yg1EKbkKHmySMW5BWNUCiqRTOg2rnrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wzl37rpPKfDzs2IMypK8Mxx3tI7SsMs4LLpsHhuMXXg=;
	b=2XAgXYATIWTomCJQVvI06TVqpgkHK/R5kGRWJwou0pXOEXSwPtEg+9/ufzUjBKXQcjXS
	 ZT/tJx7SWtnB7bYiV9pzJ9Gp/AEl5R6Ag+L60u3+dhsopAX1IDAdzCWPGUimDLOwjUsEl
	 fBmJtSmLqWrpAiFOkwPs0iSYqqSYw8QeCJStwHSsgSfChTH3Cl3NlFXl1qJOe2ybr+0mR
	 t/LYHNm+BniI8edfEzwfPoGhWdLN10WLY2jphpPyi/Ls0xMuENFuAspXddN1HRW/gaNO0
	 dt/zvXY8Bd5Cr+uU4ZiertHzDBPcpjU7e6g0lwPg8MDrkdLomdG6ouVSRe4c4w80D0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11F161F000D9;
	Sat, 26 Dec 2026 18:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308678;
	bh=Wzl37rpPKfDzs2IMypK8Mxx3tI7SsMs4LLpsHhuMXXg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gZK8vNWis+isOGE0I9B2T9J0ZJSaT37YGB14k+zsN2dKDISu1oMpOqdZ+Oj2JTCsd
	 swzMO8UXiH83z6xbxDQSK3Zr0ruyPm6DCeOxrPq54k+HRojGQSySE4/OfV/tOpLIbo
	 GwZ18LrYKxpQLvzJcS3/tzUijkwN/IrGurTNDgIMVC0AYVZYjpKYNWQI7QnVI7b4MJ
	 MfhaTQNhdBatB3Yq4vPVJYl1OKxLc1RVATp+nChiysyqCAPsF7qf1q1SoOl69w5TaT
	 Hwa9ZVcvQ8sV7AalAOudr1jlAdWM7mBIm8ir7iezRID2tb6XKdfcUZSpq+QkInDEsE
	 sGpzupASyboJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95D3E57DAB;
	Sat, 26 Dec 2026 18:11:17 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:11:16 +0800
Subject: [PATCH] ASoC: qdsp6: q6routing: Serialize q6routing_stream_close()
 with routing lock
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
Message-Id: <20261227-lumia-11-q6routing-close-lock-v1-1-7f025e6dd1b6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEMDMGsC/yXMwQ7CIAwA0F9ZeraJEEXirxgPWOusIjg6liXL/
 l3U47u8BZSLsMKxW6DwJCo5NZhNB3QPqWeUazPYrXXG2gPG+pKAxuDgSq6jpB4pZmWMmZ7onQ+
 eye1p56Ad78I3mX//6fy31suDafymsK4fakYiVIEAAAA=
X-Change-ID: 20261227-lumia-11-q6routing-close-lock-868a8ec65c46
To: Srinivas Kandagatla <srini@kernel.org>, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, Mark Brown <broonie@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308676; l=2208;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=LO/jl8iNOS5oR+hjsnA8dLS+/LijbLDST/mJCWI6C7E=;
 b=K0FfuPCQTrafVR6HvmSGNMev1C+1A7N0elM5qrQ9ETrapZra7brquVcXe/27vRrW9cJ4gDKoe
 cRGpotqkH7bDpemu+Q21FMn8yFT3KSs22iXZ1DIKYdm841+s1LJR0vK
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

q6routing_stream_open() verifies that routing_data is non-NULL and holds
routing_data->lock while mutating session->fedai_id, session->copps[],
and session->copp_map. q6routing_stream_close() checks neither
routing_data nor routing_data->lock before traversing sessions, calling
q6adm_close(), and clearing session->copps[], session->copp_map, and
session->fedai_id, allowing concurrent open/close paths to race on the
same session entry.

Check routing_data and hold routing_data->lock across
q6routing_stream_close().

Tested on Nokia Lumia 1020 (MSM8960 QDSP6 audio).

Fixes: e3a33673e845 ("ASoC: qdsp6: q6routing: Add q6routing driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with auditing QDSP6
routing concurrency during audio playback/teardown and drafting this
patch; verified on real MSM8960 QDSP6 hardware (Nokia Lumia 1020 RM-875)
running Linux 6.12 and rebased onto linux-next (next-20261221).
---
 sound/soc/qcom/qdsp6/q6routing.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b833..a0632ef91 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -481,9 +481,15 @@ void q6routing_stream_close(int fedai_id, int stream_type)
 	struct session_data *session;
 	int idx;
 
+	if (!routing_data)
+		return;
+
+	mutex_lock(&routing_data->lock);
 	session = get_session_from_id(routing_data, fedai_id);
-	if (!session)
+	if (!session) {
+		mutex_unlock(&routing_data->lock);
 		return;
+	}
 
 	for_each_set_bit(idx, &session->copp_map, MAX_COPPS_PER_PORT) {
 		if (session->copps[idx]) {
@@ -494,6 +500,7 @@ void q6routing_stream_close(int fedai_id, int stream_type)
 
 	session->fedai_id = -1;
 	session->copp_map = 0;
+	mutex_unlock(&routing_data->lock);
 }
 EXPORT_SYMBOL_GPL(q6routing_stream_close);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-11-q6routing-close-lock-868a8ec65c46

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


