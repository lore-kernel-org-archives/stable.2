Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187101;
	b=ooCQVl5y7AzhEs0T+dll2i3mDV9U5bOQkws/wEONJw9Nsz9XO0+KkXY0lyhx8YaOGQa4
	 pN1g45EkBh0Qopg7ReARDc3dh1CAJ+w9Xw2tBA04KkBlvOTMob/A7fyT5iPmA+g2PW7yF
	 e7lcQkLNxmu2D5XHxeZ2yZZz+0l3LGuboHoz91dUhpHZKnN4q7EU/ZIBGdrbk/KrwNED3
	 7T/aSaiQ+lrkIORdsYkBuRd7TE+DkNYFH4MF9bXB17/b+HWcruZq4WcztDj2WZ9BnW2OG
	 82LD4CyDQYxZ/+wUJgPM4dgpLafNy+ksJ3+lk1xcWIF/uB6DLMnsC7O5rSKInR99LWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ikbHr5xesvxDhr8R9DIxjdrZDam7XP8P7ZeesZBLPI0=;
	b=ZW3t+HIViGIhBP22Uho3ZBPsLn2e+mw9omHTgDIfrrG2wYAnX5BZRA0cJjGvkNRkOToe
	 iZuYDraCHUQJuOMJp1uzDm3wlDvOhXqG/dnTQtGM0RMMKrS+SjHxrXStV7xPYsdbxrWds
	 PR4k+scWN+XK10L1z5d0OIjmdT3aCCg3Jwul7bKynEH0jDmEWo2f/rV3CvVc2/VCLcVM+
	 gIldW9eDhEnfr3o3BPSR5+ysNPkDCa5T3BeoAFC1ZDAvrtxT+KODNhrnxzTOQePmMNZE+
	 Uhit62oo7Fkb+zwdNRUzlq6+aXiR7xUaSMlLKdUfOyUTD+58cH5hq7VwpZUrd59QUIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsWFkJAY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEF0606A336;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsWFkJAY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797187100;
	b=VgWLROClgH7RMC0oEUq3ud7FU39zZM7z22GS7W2e6vmwuwsA2UYp3RLv43lR0LLwmf3r
	 yts9un838cMq9nYfQ37Y9K+cntqPPkd5qv9AA+6JWbfUlQY5VhITzjZu0rHz8mSpdWtSP
	 +dgPEFqYvAJXQcE1IzQ2rm9ZOXY0yvn3hLCKrc66cc9msS/9HDlrW/UgfT4c/NysVQLLR
	 eGsNooDjZFB/R5np6pJ/ZO2drmafvXFqlqQQj5k5Ft6x+l8z4NRmtKjGFLCU3M20K0TFm
	 /3zVoQdpB4rwEfPhYipQ1heHatsxax2bX52TVmIzbk6BA99zLrbRinuz8Yvk08OJdeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ikbHr5xesvxDhr8R9DIxjdrZDam7XP8P7ZeesZBLPI0=;
	b=tL/Y6PPwyvsBSgrCobBi1mGj67phlQ49Obn46zPVrjwRQy3N8mwEXwoFHravkSo04DnK
	 jhi2MvrxMjKtoH1Py6vYmEXx7SWTkMEGS23xq0KmML5IB6Y+37LQLifaOT+L85w5aRehl
	 KoG27zRbm+rS/kCn7dsegAFFtzBRCKvb0dv1nMH2S8L1bnBZrV2j+Eu1QPn/MN6iMTn1y
	 zANrFK3ilTwQ1hD9eFyGY33SHMjQhJJ+wecwVXsZ2Lf2Uhb/qH7ef5pmdyW6ghuraBP0e
	 oCRuwBZcE3x9gQt3y14+NRValuoi9idWyeidI/iQuol+Jwfa2qX7DXZXmeZeV36A37A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 190C81F01566;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187100;
	bh=ikbHr5xesvxDhr8R9DIxjdrZDam7XP8P7ZeesZBLPI0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dsWFkJAY+71oSAkjmq4CKyZq6gk2FYXs+ZRMZG+tB0dIT+er5T/uEwKjpnbJ3CpDE
	 pdrsUAAUUPctxPokMdn2EpquLqbsku+uLH/3nSa6n8EJk8Ktt8UASQFk2aJmRGx/cp
	 +T3AmzjlgYIBsNlMCaCxNfUxD8xtsTvuqEtOXgRgoF/Dthm16AvAPqSNfXQ119MHXv
	 saXX9vFlXA1wUe+S7Jo0Ff/gOvdrH0+2ZlrHl9woZIj7wOqOGUYM5OfHbrjf1Gjtmn
	 2Vzpv4C6ytJ3CIvGNQSC1SIR+wsC3k1jqpecZnCz4E5/DBIOfW+KM/+Cf8k7zJ691J
	 XsE8IHP/ieIIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F53153658;
	Sun, 13 Dec 2026 18:38:19 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 19:38:13 +0100
Subject: [PATCH 2/4] ASoC: qcom: sdm845: Extract sdm845_jack_init() helper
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
Message-Id: <20261213-wcd-mbhc-no-jack-v1-2-40a3cda068d0@ixit.cz>
References: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
In-Reply-To: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3638; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=TkJdEh7OVuGYj2TO1Q0nb+ymoSpx/n6ZQja297xdfgk=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHuYZ7oNE5NhYmKvg8xlaoCT8PB26QmJRW9SFz
 FnGOvjopTyJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax7mGQAKCRBgAj/E00kg
 cpulD/0ZQLC1vh7LSWrzpiptP9vMTIcOlyJm2RlZ/LmGCtBhT3eOXmyxVO/ir1grVhAxKc4MdB9
 llrxNvK98BjePiyNAaAPLuLsEq9k3t4ffXomjAYgTsoQZiD1DIMrEyGZ5b99CqAIUYFVz6KZewy
 13u1ecODLZELAWRdduye7dljOL9LAachjgDha9cKrhZbWUGvHxW2pQR+Ex8egjSt1KAdO834U1M
 Vl0LrNa7hs5HCCM3nUkOvpIn95lQdGH2sFAPlnhM2pycVAcaltHX6xzuY/Q1VDoLESAKaVjSn5m
 Q4X0c6EBqtt5tLla2cPDIlpgyV45xwJ4m1S1wCFJEjRn27wfwNXi1CUQsX5e5x2CXbEQk+s2s5l
 oK4EKF3XrFZT+c2i8oYqIcf6kbUKKskXzRhGqKyuoa7A6E2wcUMk8aXjXLPAIl4q6WjY+EOfTkp
 XbFR6krL4FUpbILer+DM3jt3UJmEY4n7l2ercVOafmuEYrZU54y0VxXet4lwixA/V/dme8r13rA
 +2wm45tBVTycLJq9wdjlH+9yHzHLbYA+6GzI1pnsCFijVUjkAB1qrebvnLPrw10H8KhKKKVt0QU
 roaIXJG2pe3a3LagJVDhCC2pnazwfltMJ4Ddp+da2SW7PuW/0PQcMcblsbZVnFsvc/OWHoFGYON
 C4TeJEwC50PwQhg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Extract the one-time "Headset Jack" creation and key setup from
sdm845_dai_init() into a dedicated sdm845_jack_init() helper in
preparation for initializing the headset jack only on RX DAI links.

No functional change, thou this is a prerequisite for a follow-up fix.

Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 sound/soc/qcom/sdm845.c | 60 +++++++++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/sound/soc/qcom/sdm845.c b/sound/soc/qcom/sdm845.c
index 0fa2fa6201e2b..d5f417566f68f 100644
--- a/sound/soc/qcom/sdm845.c
+++ b/sound/soc/qcom/sdm845.c
@@ -229,16 +229,49 @@ static int sdm845_snd_hw_params(struct snd_pcm_substream *substream,
 
 static void sdm845_jack_free(struct snd_jack *jack)
 {
 	struct snd_soc_component *component = jack->private_data;
 
 	snd_soc_component_set_jack(component, NULL, NULL);
 }
 
+static int sdm845_jack_init(struct snd_soc_card *card,
+			    struct sdm845_snd_data *pdata)
+{
+	struct snd_jack *jack;
+	int rval;
+
+	if (pdata->jack_setup)
+		return 0;
+
+	rval = snd_soc_card_jack_new_pins(card, "Headset Jack",
+					  SND_JACK_HEADSET |
+					  SND_JACK_HEADPHONE |
+					  SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+					  SND_JACK_BTN_2 | SND_JACK_BTN_3,
+					  &pdata->jack,
+					  sdm845_jack_pins,
+					  ARRAY_SIZE(sdm845_jack_pins));
+	if (rval < 0) {
+		dev_err(card->dev, "Unable to add Headphone Jack\n");
+		return rval;
+	}
+
+	jack = pdata->jack.jack;
+
+	snd_jack_set_key(jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
+	snd_jack_set_key(jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
+	snd_jack_set_key(jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
+	snd_jack_set_key(jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
+	pdata->jack_setup = true;
+
+	return 0;
+}
+
 static int sdm845_dai_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_component *component;
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct sdm845_snd_data *pdata = snd_soc_card_get_drvdata(card);
 	struct snd_soc_dai_link *link = rtd->dai_link;
@@ -251,40 +284,19 @@ static int sdm845_dai_init(struct snd_soc_pcm_runtime *rtd)
 	 */
 	unsigned int rx_ch[SLIM_MAX_RX_PORTS] = {144, 145, 146, 147, 148, 149,
 					150, 151, 152, 153, 154, 155, 156};
 	unsigned int tx_ch[SLIM_MAX_TX_PORTS] = {128, 129, 130, 131, 132, 133,
 					    134, 135, 136, 137, 138, 139,
 					    140, 141, 142, 143};
 	int rval, i;
 
-
-	if (!pdata->jack_setup) {
-		rval = snd_soc_card_jack_new_pins(card, "Headset Jack",
-						  SND_JACK_HEADSET |
-						  SND_JACK_HEADPHONE |
-						  SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-						  SND_JACK_BTN_2 | SND_JACK_BTN_3,
-						  &pdata->jack,
-						  sdm845_jack_pins,
-						  ARRAY_SIZE(sdm845_jack_pins));
-
-		if (rval < 0) {
-			dev_err(card->dev, "Unable to add Headphone Jack\n");
-			return rval;
-		}
-
-		jack = pdata->jack.jack;
-
-		snd_jack_set_key(jack, SND_JACK_BTN_0, KEY_PLAYPAUSE);
-		snd_jack_set_key(jack, SND_JACK_BTN_1, KEY_VOICECOMMAND);
-		snd_jack_set_key(jack, SND_JACK_BTN_2, KEY_VOLUMEUP);
-		snd_jack_set_key(jack, SND_JACK_BTN_3, KEY_VOLUMEDOWN);
-		pdata->jack_setup = true;
-	}
+	rval = sdm845_jack_init(card, pdata);
+	if (rval)
+		return rval;
 
 	switch (cpu_dai->id) {
 	case PRIMARY_MI2S_RX:
 		jack  = pdata->jack.jack;
 		component = codec_dai->component;
 
 		jack->private_data = component;
 		jack->private_free = sdm845_jack_free;

-- 
2.55.0


