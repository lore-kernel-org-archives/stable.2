Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352269;
	b=zY1/5y91GXNopfAv6BYuJHS7n772Xrel+o2aPRFVQmFRQ8xdg+fhRyxEXGx4xfHeXyML
	 LVpPH7oOYC0XlMcrrcoFVgJipxxMKP1I1eN3S51h9dzDDUX8PcVcC/wzW5kev67QRUWOL
	 cu2gcRv+pEE/Ek3q/GmBdk4XlwYZ73UgrXuwam7UBYLOwY9OMvxAg5As+ySkaMOL09VhC
	 k7MopExJh82HVbxR3ABMR8SaZnkwDZQhZoThVBklgjT2pCagXu1+5gSyZXAelv3sRzQvV
	 ZJih97vaIaQKJnQ9scDpstoAHts4L4xggFlLrCFl2pCIq7YJ4kRU1f+Eer1gI9lpP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352269;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-JNJ;
	bh=ngYEvI0rPRjmD9ZwRDuymkvMBHQrSKfPHP8sW+C59Dk=;
	b=n9l3eM5ByQs8vNs3sG9c+FS3NKYThZ8R+fOI8PPmGc2a7YRymyjs5kRGzg1XoZAg9ukk
	 JF4eLzOXwVCcf6IILBkrcVNEwXEc+Mv6XnYCqOnveDpvs/pjI15vRBiY219phM6r33Sqo
	 hlcBrr0+I0KAr0Q/yRqn4WYTq2VMva62l1psHyxcZDRRpPV4XUcodh7I+nKpE34GLBuoQ
	 vG+6nH/KqaNDDWVfjw4lNdZeORskWTPuK5j9lWGonIoR5ryA5RelTdpL4NQ+YEOBHSEkA
	 Lo31yXlC9xEOPtS8Tztxe88YU5toQNCu5p0YEN96gFcg6WXc0cwBis72VOyga3VZ+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shuye.dev;
	spf=pass smtp.mailfrom=shuye.dev;
	dkim=pass header.d=shuye.dev header.i=@shuye.dev header.a=rsa-sha256 header.s=sig1 header.b=RwT7SC8w;
	arc=none smtp.remote-ip=57.103.72.23
Received: from outbound.ms.icloud.com (ms-2005h-snip4-11.eps.apple.com [57.103.72.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B814606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B814606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shuye.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shuye.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shuye.dev header.i=@shuye.dev header.a=rsa-sha256 header.s=sig1 header.b=RwT7SC8w
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-0 (Postfix) with ESMTPS id 7C7811800495;
	Fri, 04 Dec 2026 02:44:24 +0000 (UTC)
X-ICL-RepId: 01a23ef0-48d2-7249-9654-0cfbb4ec3a29
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shuye.dev; s=sig1; t=1796352267; x=1827888267; bh=ngYEvI0rPRjmD9ZwRDuymkvMBHQrSKfPHP8sW+C59Dk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=RwT7SC8wzaN/lYF6d8hM222z/Ax5qmM4W5ltL/t294JRqt+Ii2t/Ee9aBPBQWXlASyRUT5IKyGwOQacAwhfmbqMgZ14o1xJZo66ajuYWpt7ATaGVPGO3LVsmOWoWYV7KK3H5/Ozw9IrOSwOchgeX14nOm4DvzxJAK82CHeqg5HFsgTzI9Wx/FKo7Tg3mT5xDQIZAkU3HxD3gx2mKKK5hjZqWLh5PUZVh5CezjOT4YClqv8j4JIXgawqCxKP0GnqE8wRRIX1ICAZPIAHc7FXQJjVkdqwMq1IJP0gFase42a51W50JNoyefbayREG+A3Mo86GjnYi6SXHuOtq4L6inUw==
mail-alias-created-date: 1658105457252
Received: from shuye.dev (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-0 (Postfix) with ESMTPSA id 1359318002ED;
	Fri, 04 Dec 2026 02:44:23 +0000 (UTC)
From: Ye Shu <hello@shuye.dev>
Date: Thu, 03 Dec 2026 18:43:37 -0800
Subject: [PATCH v3] ASoC: tas2781: Skip calibration data for other SPI
 devices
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
Message-Id: <20261203-tas2781-spi-calibration-v3-1-9f7d706cf8b6@shuye.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQqDMAwA0F8JOVuwsTjpr4wdYo1bxqjS1DEQ/
 31sHt/l7WhSVAwj7FjkraZLxghdA5genO/idMIISC31ntrOVTa6DN7Zqi7xS8fCVZfspoFYAgc
 KvccGcC0y6+c/X2+nbRufkuqvw+P4AqQLPW17AAAA
X-Change-ID: 20261203-tas2781-spi-calibration-d82ae4a42461
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Andreas Axelsson <andreas.axelsson@androscientia.com>, 
 linux-sound@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2979; i=hello@shuye.dev;
 h=from:subject:message-id; bh=XEQKFg9rtVi7v40dsIHsxhlhW61JZ5E4uCDjyvoiHIA=;
 b=kA0DAAoBat1meLrw3uoByyZiAGsSKQSgjA2j2SkWjer1nwi+Fwp2FLnrUZ54vp1tVUbDMRa1m
 IkCMwQAAQoAHRYhBNqIBbM7ATtnu6r9k2rdZni68N7qBQJrEikEAAoJEGrdZni68N7q73YQANCS
 9vEp/jgtGuZDFblrkiPu+osMvuFsEsOZ+AwjpvRNEEADSX+w44ISH9TEj1eY+RTD2DuRGGwkp3L
 TyISW19yX/dTu673KQd31vaoiTbIpA+Kmmv+nUnnaoqF/KwI2aFzkO1n27wG5jQXNI+YefBaDNc
 qU7zSFRlp0ubFFzGP/krrwqFCNHnrIXiVOBDpnqeTdhnND7ciUVmR/EkZsPHclEM/4MVramhN4N
 5Wbq7vzJ8z7uIdK32/cI0/m9k2HMiFf6cf4Vfuhr54283iO9CsNQB/MxbDN45dVcTLjp6uFWNxG
 xsFJtYeQO9MTlSCZzmHOqO/SNbmmLjvooehgHux+twFeY1J+73pcqhIv1Dgb4HD8piODbUJhwU2
 rdjourSLiSLFwAFkwUxIY3kdAYaTeu6n4Sc9Ho/vu+qaYVD1wfJRWCFtzBCal8+cTp4fXJ1bXLE
 SQK+BdbQo0Sy8ouJISt78wIFZCXucqQGgydldLc6WPufryPGaGYRMpsnn2Rt8HCriC3W0zA5+pW
 dR5qNci0UOaP8GqJGITPgJ+YPXD8l1I39lljBJ/mHUCPj+oKet80UK46tDpsP3r9u0RTs8ZduNX
 JPcsmFWLAu9fxBG7cKljfaFfVG6z7xzaL2XmNjMMD5J1hAn8xjXKzEEqi/17lAXlKUXG42Ujzhd
 ArFv6
X-Developer-Key: i=hello@shuye.dev; a=openpgp;
 fpr=F021058172993F4D228EDB6972FF4E8B377057DE
X-Authority-Info-Out: v=2.4 cv=TvtzFzXh c=1 sm=1 tr=0 ts=6b122909
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=1-P0SRgB0hgiDeu8hSP7:22
 a=VwQbUJbxAAAA:8 a=nzxSejDHAAAA:8 a=KHfJX7LgIXZqhCf034kA:9 a=QEXdDO2ut3YA:10
 a=pN-CjAjtmPqYTH0hQLaT:22
X-Proofpoint-ORIG-GUID: YheM6zHREG-7Yj6Aprk-q-ZIxZSUK3do
X-Proofpoint-GUID: YheM6zHREG-7Yj6Aprk-q-ZIxZSUK3do
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxMCBTYWx0ZWRfXxxvyDKaNShvY
 vQ1U1tTPzvyazEfCitoav6RPrz7edigh88tEq8HYLwR7B9Dpt/KfTMcmhERBl3TsPC7hHQaF75u
 Lea/PyTyMCvLG3uJlaj89UxH54pDmqzFC69BYVjtL69JiVnJWvqNj/0c93R9AtNVYAYb4lfLfDe
 /xf0OlSyBAhtYw3/WugehzPv2v+tXoRZ+POc2P17dVOqBjjf1qAGvQ05wN08DDypFShAdJOlItX
 y82+1VrZroUTinmoPo471kPGeZ+zx7QA1UT8Wk1fXxzaGEqx98UznsGz2qVo711P9XviTCM03bM
 ETxkvI7mWCYjRD3xtSVnK+y2LxYaLubHyPScBz4IbWFbvPfeZQVVu0j0L0FKi8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxMCBTYWx0ZWRfX5TVxFFBleIrt
 HfYDln5wW2XSBTsr0rdtJdRe4mwUWSQW8QODjULys/S/fRQTFDtWxVf/F8+7bvc3h+/373YB2DG
 9NWFaqCIPHrH44NS74E4jj/9m64+mMs=
X-JNJ: AAAAAAAB15iKvQ4lEgh7YxKURP6AWVoa6HJjLIQnjiLEGARgk/BriIU6P2c1/qB+ki0jj/
 C2qQvF+OSNhkvIn1jShgoy9jpkRaYdQ/8ZEndSxNxiONrRiXxmevCvbIR5WZVa+SYTKYah
 tABl2CHvs9WJt6TTk0KIOddNTXPOVg4L97tQcmr2zbK2EgDg3BUjBesVM3J72KEKZkbD03
 rw8UJQQ1w4Pn9gnF2M39c8lLTUQZ7zFYpk7u+jhSl5nk+tXBjN29aAgq4Wcl5wmfUn1Jxx
 4yasbsa+ImNVHJ2oAas4LMfv9KKCcaBUSWRfR7hPY/JzvMijEB8e/1oEzw0dewckUwD9YG
 yaRlYwEoumyG/GC8F0xomH8SnRNQg5bdD5BsE5f5D+IFD2rzum4ujA1D00xwNrTgfODsJS
 BikTFAJH6RJ2lpLGPgBcruY/V66WpUjVgL3s1wZl3rzWZMbq0mD9buov+IkY5m/ta/KdDk
 GQWOHib3QqgVXiSl4T6FopQ9gvvBjIamKTNmWcxOoXcHy3+yL9MkK7Z8NRA837bsBwrzp2
 dN6asDieaE9y1133N8SruyCIxG5kK48+LculbXBjfJPbre5NlecxJtJTmk5EM4QcJFcNLq
 PVc+CnJIaCrXZyLwZUPqmLlJnMtxtnuqYtsd62hhslgSeLczLBFAr7FVxi2Sa7/r5fuLVg
 dUrXRUMreNdGh1XEl4A7Yiitwu7YwE0ckr9wa9y6EH570We1wpDDYIUwRHWcsL46ec+hob
 zuSJqC9aJ82ZHxUJXKNT/XSbniczDGRkxdg8hqXPfjWoMkIGs3GqmiEnX+jNK4K3gAWBQO
 mOWR7csK4mYOEYWSDkOzLblscsnOt9R4gvvE2Pu9YDgaiznV3DiHQd0qTpQYzli12S+zyn
 yeuoDB4ZaF+XgkMqjAZEVNk6Hu6V3le7p7xYBm12cIIZLUqeJ1yyoSg57G+25JovewXGjZ
 D4IwT5eK+XflWrT1hNsfJk5eYyzLhJrX8gAEkD4K0WGjJtTHFEcOnuP9DSS8FXa5+9kR9k
 P7FC0UK2ohU5zts+h1v0Kpl3bdwhDeREqbXdFB/aHQDnFS33VYyDeCYu4EeNHIfIi7BmZ8
 yZoyzlEaWixeaIIVAVoCcpJ1YogRg6TgMnX7sp0bWvXD+noMCuKzuRf0v4rUv+d5CHNs56
 mTIpb4ZlRiSJJ4wpuo8fqd4qajNELE5Auy0LWsR77ZmXRtbPjgSQ4BoXFKpfdyYGWcjVgU
 lyWZr7ozxwMFiyM0yzhODKNTszxd72NpzsVdKK+18eL+jc9vYcIFTOucyMeO+irmjZBnhh
 jbalbnCsBp3h5N4Z9knHDYNRJdPT/8NjdxMOrav8t6fjCD/w==

From: Andreas Axelsson <andreas.axelsson@androscientia.com>

On SPI-based TAS2781 HDA systems (e.g. HP laptops with two amplifiers on
separate SPI chip selects), each tasdevice_priv instance services a
single device, but attempts to process calibration data for all
amplifiers. SPI bus glue returns -EXDEV for register access addressed
to a channel the instance does not own (see
tasdevice_spi_change_chn_book()).

Commit 513480da5e9c ("ALSA: hda/tas2781: Fix device-0 reset issue and
handle -EXDEV in block data processing") taught
tasdevice_process_block() to ignore -EXDEV on SPI, but
tasdev_load_calibrated_data() still tries to write calibration data for
every channel. On each instance the write for the other amplifier fails
and is logged as an error on every boot, resume and profile switch:

   tas2781-hda spi1-TXNW2781:00-tas2781-hda.1: chn 0 r0_reg bulk_wr err = -18

Skip calibration for channels other than priv->index on SPI before
performing any calibration preprocessing or register accesses, so only
the owning instance loads that channel's calibration data. Calibration
handling on I2C devices remains unchanged.

Tested on an HP ZBook Fury G1i (subsystem 103C:8DE8) with two TAS2781
amps on SPI.

Also tested on an HP ZBook 8 G2i 14 (subsystem 103C:8ED9), confirming
that the errors disappear and both speakers remain functional.

Fixes: 9fa6a693ad8d ("ALSA: hda/tas2781: Remove tas2781_spi_fwlib.c and leverage SND_SOC_TAS2781_FMWLIB")
Cc: stable@vger.kernel.org
Signed-off-by: Andreas Axelsson <andreas.axelsson@androscientia.com>
Tested-by: Ye Shu <hello@shuye.dev>
Signed-off-by: Ye Shu <hello@shuye.dev>
---
Resubmitting Andreas's v2 patch with corrected formatting.

Changes in v3:
- Recreated the same patch with b4 to fix formatting.
- Minor edits to commit message
- Added CC stable since the similar fix 513480da5e9c was backported
- Tested on HP ZBook 8 G2i 14 (103C:8ED9) running Fedora 
  7.3.4-300.fc45.x86_64. Observed no more bulk_wr -18 errors.

v2: https://lore.kernel.org/r/47904337-8887-4623-83df-c370a26adf03@androscientia.com
---
 sound/soc/codecs/tas2781-fmwlib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index 527d5e0ab..df847c4f5 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -2633,6 +2633,10 @@ static void tasdev_load_calibrated_data(struct tasdevice_priv *priv, int i)
 	if (!data || !cali_data->total_sz)
 		return;
 
+	/* On SPI each instance owns a single device; skip the others. */
+	if (priv->isspi && i != priv->index)
+		return;
+
 	if (data[k] != i) {
 		dev_err(priv->dev, "%s: no cal-data for dev %d from usr-spc\n",
 			__func__, i);

---
base-commit: 390cdd61a94732e60f69b435306898baa17f156e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-linus
change-id: 20261203-tas2781-spi-calibration-d82ae4a42461

Best regards,
--  
Ye Shu <hello@shuye.dev>

