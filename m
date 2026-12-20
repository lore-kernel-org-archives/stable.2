Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797760906;
	b=ku5j5DhHkVQxHy6mSfFS9TqM2/T4bz4k+Ahvh941nLCMO+Gr2YziJtIVc7GKfZypg3FL
	 ZE4Wz8jVgZco++tCs35V0TIXg/4mvuchf1ouL29gA0oJW+FVFQDQdBMuUB+sUb4i6hw9G
	 5vRCBNr6VTu3QBNOCpwlfwmKMgOGj8oL1S1/Zk+1NZvt8Pdp+vwdDAs27oKebQsILsZWh
	 b9Ahq01xhFKPPSr/9vAUGV2Mike03qmGj+MTOmFSpEki3ftdnFjQvM/ZUGeL2Sx9uknR1
	 LiH0c/30C3fl41/n5kQ8QmQZCqdtpyPm1MbdS9W5VwLuwQeEDT6vGTSe8F6wU1jAOeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760906;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdGsqgIhCPh1Kc0+5aNbdc6Omt2B4SM+gWEDuSe7nbE=;
	b=2ynTE/GzA6o+nIe66EcQCP/X5Ea535t9TlXezhLAfdtavOUjGNEvkjn3VSM8fPmAZVbW
	 YI8YhEUMDXmFj8699qJVG6fnNDBnpSkRq+gjzmr0w99OjQcIbv8rVPJQuQR8eanj0eHJE
	 wK+TvCdcVC1AGoAPC2Fmdp7I9gezMuetHuiTnG6jski2NAEZNl1pLqJ/00ZAieKzfvFoK
	 JUFEJaAuHEqpKed7AuLMTxDi2F93TAzn65loajfstc+qbA4ke8MZNgYHs+SVoS6r5IcvU
	 Otlc7XZX5cjJf4OYMOm6EbO0NJJA5pWN+Hy3+aT7pcHdvA0OKiskGd7X0XoF6CeGzwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2aZWzQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333A606A6B4;
	Sun, 20 Dec 2026 10:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2aZWzQE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797760905;
	b=1hW3uM02OUbmR3fB7m/L4dwmUcf0bwqjcOhS1UdJKB7CQL44YKjawPUjjbqLfhuuxMYr
	 UOwFwG9OOKWPQMo/TBwOHetTm+BHi6KXIfWbYcaUNbbyyOfpVIXCHc/h5Ozssj+onIPst
	 r9Vzrjbf/OfBrbAXWE+WvqNUqTzdT/fWYe67tQIAmdMHMCgDD08jz9F/QJCl6xJI2BVCO
	 euMRmBTvwFhDIyCXFZ9fFNwsHA+S+D3Hcvb2oVGnZtSjl2J8ChNxDZoPqvWI292X/U3Bp
	 IZN1muDETvGPDz/FC5DlAExP1/+M5IROSKHw6ePoKEy2wwAafpOUGc6FwRH82m84rbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797760905;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdGsqgIhCPh1Kc0+5aNbdc6Omt2B4SM+gWEDuSe7nbE=;
	b=1q9Sj124kZaWUhxNdg2lh+SmLs0KtP95l/Nlj7ie5uIBhmTb7WRXrZFlr9zNk5y4t3Ya
	 oaG7CB3CUFrpjOrxWaW/DetzNzH+6AaFotacLv/kxIT41iX277KSt+8I/VJCHY+FtLSOi
	 SMJS0GQChy++RRn4djE64g4rpONe/K/SzAlHdf9x6itEL11+tPugEUdOdhgZCixBoSoa2
	 47FKGEGBWubi1uuxdi+ymwt/4YgGXNRKyCpxOJb+PY4rgeYxAIyX/SXPTD5KbrQ5AzYla
	 1X04IrtTnjGY7VeAndKLtqxF8E6ZatZD2g9PzFD/xw5IW6EWgzfrZWHnpoMJD86Pa2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E38A1F00ACA;
	Sun, 20 Dec 2026 10:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760905;
	bh=MdGsqgIhCPh1Kc0+5aNbdc6Omt2B4SM+gWEDuSe7nbE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=j2aZWzQEi8fwey9FhT+gXSKVUqoFgHsnhfoVn7CS2ZeaCdBUOkEsgUtXHslEibOBp
	 n2xEyB6zhFydyEXhSIe3zBzNWMF30UvEvcrgiHREj7kfwNONVewQGvrYyAZ9Kf1D3s
	 6WKe84BaXXpRUtefrMoFoiceSxIxRSIGPwrY7/Y7ubbhA18v0GXYT7sOtsuYIXKZE8
	 wlBlXKt44ULHVRJ3/GTxiHUCCqrcUcbVT03MgDPOOwl2IUV+e335pmNsQ8sb28hULf
	 m9I8F30XkNBCsEE6X76ocCQWb+AiguClyW8OPOSdtcMF2G/CQJgqQT/bWtc6O/66UT
	 Y6wcCg3qSsowQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9A6C55C47;
	Sun, 20 Dec 2026 10:01:44 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 19:01:45 +0900
Subject: [PATCH v2] ASoC: simple-card: Remove additional devices on driver
 unbind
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
Message-Id: <20261220-simple-card-aux-remove-v2-1-ab937099b31a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQqDMBBFryJZd4qJJUpXvYe4iOOoU4yRRINFv
 HvVHqDLB++/v4lAnimIZ7IJT5EDu/EAdUsE9mbsCLg5WKhUaalkAYHtNBCg8Q2YZQVP1kWCVmd
 aN1hkuURxjCdPLa9XuKx+HJb6TTiftdPoOczOf67nKE/v70mUIEE/aqwpp5S0fnXW8HBHZ0W17
 /sXsldqaM4AAAA=
X-Change-ID: 20261218-simple-card-aux-remove-f6366dc8371c
To: Mark Brown <broonie@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797760904; l=2944;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=a39MGP3XXXB/NqhGXsB+J+QlCs2FQ+p7J6BCsyEMai8=;
 b=pvwQ3+I4VKWtBX6ka2KwsDjgmNLeynog437GruVW0mmVVVteVmI8gFyTdnkqSmOuuqK/gM8un
 eLdjp2tM/UiAll8MLPZ0OzcfIXsKnxpkdgJ9aQpqhgQjdQ24GnNeL7+
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The additional devices are created from the additional-devs subnode,
with the card as their parent. of_platform_depopulate() only removes the
children if the parent's own node is marked as a populated bus. Here the
subnode is marked instead, so the call does nothing and the devices stay
registered after the card driver is unbound.

Remove the children directly, and then clear the mark of the subnode as
of_platform_depopulate() would. Otherwise a node that an overlay adds
under the subnode while the card is unbound still gets a device, which
has no parent and is not removed by a later unbind.

Do not backport this without commit 42d99857d6f0 ("ASoC: core: Move all
users to deferrable card binding"). Before it, the card probe can return
-EPROBE_DEFER after it has created the devices, and would then remove
and create them again on every retry.

Found by code inspection.

Tested in User Mode Linux with the audio-iio-aux driver and an emulated
I/O channel: its device is now removed on unbind and created again on
bind, and a node added under the subnode while the card is unbound no
longer gets a device. Not tested on hardware.

Fixes: 6d8ad35d119c ("ASoC: simple-card: Handle additional devices")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Changes in v2:
- Also clear OF_POPULATED_BUS of the additional-devs subnode after
  removing the devices, as of_platform_depopulate() does for its own
  node. Otherwise a node that an overlay adds under the subnode while the
  card is unbound still gets a device without a parent (Sashiko).
- Link to v1: https://patch.msgid.link/20261218-simple-card-aux-remove-v1-1-64bcbe7e0e66@gmail.com
---
 sound/soc/generic/simple-card.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-card.c
index a033ab6e2..555d66203 100644
--- a/sound/soc/generic/simple-card.c
+++ b/sound/soc/generic/simple-card.c
@@ -495,8 +495,17 @@ static int simple_for_each_link(struct simple_util_priv *priv,
 static void simple_depopulate_aux(void *data)
 {
 	struct simple_util_priv *priv = data;
+	struct device *dev = simple_priv_to_dev(priv);
+	struct device_node *node __free(device_node) =
+		of_get_child_by_name(dev->of_node, PREFIX "additional-devs");
 
-	of_platform_depopulate(simple_priv_to_dev(priv));
+	/*
+	 * The devices were created from the additional-devs subnode, so
+	 * of_platform_depopulate() would not find them.
+	 */
+	device_for_each_child_reverse(dev, NULL, of_platform_device_destroy);
+	if (node)
+		of_node_clear_flag(node, OF_POPULATED_BUS);
 }
 
 static int simple_populate_aux(struct simple_util_priv *priv)

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-simple-card-aux-remove-f6366dc8371c

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


