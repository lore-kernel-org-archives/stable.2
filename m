Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187100;
	b=pcdsuSkrVy5dALGHlunuwGfC7+sAsbMhMvAi8xcnpKkKl1Dw4beXLUcii2+6vyEisA0G
	 +9BTwcCtQtxNb6c1tSZYU/clnkJiHzPabNuBJ9rj8Tzom5bNoMap4w2wSU8GWXx/rt0/L
	 esqi9mw1Vn9t8qtelC4Le61KepE6vSAAXh3ZEACpg/sKzT3O/AKGJw8fOUmQyMYHjQkHD
	 oAHfHVYF+KvhY66+s2zpV9GUe1oLDQFHe2PfZf7Hkyb0zKdFD5swMxuf4gp5dFfX6hX5w
	 0VrdKKx0pVT7Gcb4mZWV0Zh2oP98I1UHl63mARw3SeQNCtrEh2l+7JRxCyCGbe2OcGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187100;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SFLRjQLKaqCCNZNoQ07pXTogMIixqd6iYYvuFttd6AM=;
	b=e/xRcfd9yI5YfYXRx5D8tLAgru8mWsf9EA7x6BeU+w7AHUeM9YVjn9yb7ez7YCzRuusl
	 emd5VDvGTZmng0RHNkhxx2kDaGg/x4HRS/qhCdSi1pHa/BV6piZsTqRf/kONDSUGH41U0
	 1tlVgMp03qRw+fEC5KSmuqWVUGSODV0ATnYgBKbMOCaljU9YeGx1WMh3FQjkYUq5dWB4h
	 q+RI0r6GqzEkJGrXDeHD/XHV3PFnx69pUOba5/LmOgoXHevVEfxzAM3Rf8m9kXGDVlLHX
	 6r0H5C1Qeo0VYQQxkAlWCxSt13YnE9OYKq6ZEznshHRBKXokg0tr1O1a9UoDUqafmNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JluiyZ0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11141606A31D;
	Sun, 13 Dec 2026 18:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JluiyZ0h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797187099;
	b=kRC7RvOib/GjeBzLuEZA2uy5/sSQsWtIJs5D9dLp1RTzq53uIpkO2vNK7I14wNsczgjU
	 1IfsTWHGYzClNcPbiNFHv1GowComsXPpMgaGutgEvyvvMgqIVry54XK2Z0Wb+Livxixrb
	 OfkT7+urcwJVbXpakwMwFeGbeapydBouDEYi2C7zqQ771W4q18y9f1vurR54Z1euq91FY
	 pzROmc0hPOZO95bLW50c58sGXrDi6sZH4fVjPGm0jsxCrElm6aSlWOF9oQuxNypNlBOky
	 vVSg/SQPLt6n4m3BBNge1fddLUbSFNrzor9Ll+FLTdfZDDPWTKyG0l+ICQYvm2aP5uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797187099;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SFLRjQLKaqCCNZNoQ07pXTogMIixqd6iYYvuFttd6AM=;
	b=dsckd4HdY96efuXSRGM16yhOInfYpvk4pqAiN5+bgKQLBi4XX7JAdd+DBQQUtsbcC1QA
	 nMbbh8fBLTQClDTg0mmSU1EC0URZtGhybQ8r1YMcvSQL7QEG+7qQllq2jk6eJ5IcD1X5B
	 hcbbh/qzzeCy9mcGjQUaveKlfmvbWI+RdNEVkSd4df05bEO8BBw9qczvjkItEq/UbOkMC
	 PGVc3fBiOpcuFJi3PMeE0zSfRKRzsED0lFKMDZYKO4XsmrhUk6Vfp9tnBly7Hd/X2eEXc
	 OQVTwEnpi1mQO6DAlbzOTHN3FSr63k5mqfnhDAUCyi72TmfSA6ypY2AgAS9HG+bInDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 509131F01562;
	Sun, 13 Dec 2026 18:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187099;
	bh=SFLRjQLKaqCCNZNoQ07pXTogMIixqd6iYYvuFttd6AM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JluiyZ0h9He5qjyg2+mrZf1HGk32/smaRIl8stTlsdNYO11FyvtAIDO9D/4U4BkOa
	 NwYwyGPFpUo/w2ifzQWjTSa3w4+HqxYIyQMoBOj3TqW+qe65uTdKNqJtfiERxoqipR
	 cd9a5L1xihAWG3gZRaQW43geLJVBV2+YEHJmmV+ROSsUW0pxdK3cqOsj77ptddtb5l
	 wY+XqO3/aaf8pnJD14cCkYhuB0jg3rz3yeL2TRCrRw7J+VrG5o9XjI2hIRm/JaPBmi
	 +GYUtSHtjKxwyqJhtQWbPS2dEq2n0QeryEPTIavPRkoBPpa7yAnME3wIvxqbpGynlf
	 HqYPH1kxuBxxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAFB653654;
	Sun, 13 Dec 2026 18:38:18 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/4] ASoC: qcom: Fix WCD MBHC false jack detection on
 jackless boards
Date: Sun, 13 Dec 2026 19:38:11 +0100
Message-Id: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTuJHQymXsW4aIfRDsZCWhSTh
 rtbYfkW/xfIklQyXJoCST6adYwV5tAABxcfgtpXAx2pM2RaXLjHlw+MccTB8ROtPZE9szUsAjW
 bktz1uy2vt9357Qfh+f+Bdf0BprUN0XQAAAA=
X-Change-ID: 20261213-wcd-mbhc-no-jack-994297c91cee
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1783; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=eUM4EPfrUHGIesOlc3/+28Kmm4JutPaBU2WN23s7MoU=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHuYZP/p1yLwWtWiFl4XhItOnxTOw6DWiyS6ym
 TOYj65tk2aJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax7mGQAKCRBgAj/E00kg
 cuwZEACO0NNcvkTvRpHlzIMNHekHzcST/W7uzakw8eiM8hLylhdcW+EryMD8tM5t+QLdCnCMmFj
 gJ61YM4+K+OY/k2sj6r7Ypobgn5KJpXCjrY5SezQ1EPK0Lb9HDYpB2GIKQqEVD5KM8vKBYogcj1
 XLmAhPpBnSRYFLvZWK+q47IEUVD9mAB51FBsxRmZNAnULK3lNg0AViVn8WNEYrmlUy0P20DbIyU
 wVRyua+IrbTpssabtO3VCPz1QZKTJH9Q2STtU5UaZwt5ZGzHvdCXcFr0fJOcwWZO0SJu7ZM8fGL
 A6gfzWXrP4vkum30u0U8BQ/VjPDdsByQ3T4vLKtT8Fsud1LEvAvN3l8zBTKa7VUm1m2rEJbgpLz
 OoT/K2ODVpUdvkRXQvtv/Gv3T1cfXVZalHvZmHvmaFU9vBWhDenH+2xFxfZHBipdoICkw5nPnRJ
 YkpJKeLombhm/Uo7aSv6pzuQ8JafO3F163Y9ldeeJ+Fr9FehzO/w8Up2wvpD0MYlD58kD/+ILiG
 lHAWnpdVqTfYyy3g8g7chj19uNZHf4cxaYndKliczYgW9TKFMSajMONszU+49OpR7BQq38AyU0S
 K3423+y9An3TblNYVVPlhf64LXsxr+JjExF47jxbOiGMsRRxTkBy8lXQBGs/BhTKXpncsyEBtfF
 x9Wyd55jA3o7Npw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

On Qualcomm SDM845 boards without a 3.5mm headset jack that still use
WCD934x for DMIC capture (such as Google Pixel 3 using only
SLIMBUS_0_TX), sdm845_dai_init() unconditionally creates a "Headset Jack"
and attaches it on capture-only SLIMBUS TX links. This starts WCD934x
MBHC on unconnected headset detection pins, triggering impedance ramp
errors, false MONO plug detection, and spurious button press interrupts.

In addition, when qcom,mbhc-buttons-vthreshold-microvolt is absent from
DT, wcd_dt_parse_mbhc_data() falls back to 500000 (microvolts) in an
array expected in millivolts, causing the programmed hardware threshold
to truncate to 0 mV and fire continuous spurious button press IRQs.

In case of need (stable), I can drop the:
 - ASoC: qcom: sdm845: Extract sdm845_jack_init() helper
 - ASoC: qcom: sdm845: Extract sdm845_slim_port_setup() helper

but due to indentation changes and stuff it was hardly reviewable
before.

After this series, I plan to send non-stable targetted property
`qcom,no-headset-jack`, which should prevent jack path to be executed.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (4):
      ASoC: codecs: wcd-mbhc-v2: Fix default button threshold unit
      ASoC: qcom: sdm845: Extract sdm845_jack_init() helper
      ASoC: qcom: sdm845: Extract sdm845_slim_port_setup() helper
      ASoC: qcom: sdm845: Only attach headset jack on RX DAI links

 sound/soc/codecs/wcd-mbhc-v2.c |   2 +-
 sound/soc/qcom/sdm845.c        | 143 +++++++++++++++++++++++++++--------------
 2 files changed, 96 insertions(+), 49 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-wcd-mbhc-no-jack-994297c91cee

Best regards,
--  
David Heidelberg <david@ixit.cz>


