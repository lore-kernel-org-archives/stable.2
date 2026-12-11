Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994548;
	b=wAx0+GXDq/Twx+W8Ezt4uzvQlJKYEaa/vKZ/UPFvKxvxQdMi2Mrxh1gqxTk6RQKe50LH
	 4OLRMN0BQkxreL3Kw03OqQupv4CD1KGV0UlswdY2VI1YDILsztJl547q6qnzzZipazB/0
	 eb3P7iHAujtekvhMzRUyLYrStAJUgUGEF/FYsxBVEyL6UNsBH40TpucPR8BwawFRvycyi
	 K0xpU/cub9vIG+X9ScV/5y7Sm0Za9TtxTnNoigGUWrQ1lVNAvyxvYyKWFpgRzgYezYTxp
	 kqmqHVsj47FioFskuujV/Pe9nBs6sX0HETPD9sok2gHjbbzW5XyAQiSz+wZkhARd6Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tyMGVjAGFjF3em+eiV0+rWsUX7o3GV1gum/JrGzDlH8=;
	b=n4iXj+QDpT+7/3ih4Xf5UvHUc0EFbuROEBoP3wttAYbSgDu6nHmNRVcuf3l0sWdhZcaI
	 YmhjjEmRkhkbOgaLpS3UzQSjfMItFp3lFRPzKNX3H2DSklSXhrWu803ryLS0J6VJPcoUO
	 JTs52G8SrmGmJM5x2zdT7Hkgg4mEos4dgvJQvDvDusGHp1A3sOzu/5BQATu2DjMVYHJv8
	 0/updsJGQPSdeqGCU29S/r7Se3T63IDLWOQ+XOu60u77SsSEW27jOuOaHsaOUjISJqL3H
	 I7zOsqiThuFu1BAXaZxwp4necF63EVuK1uNPBCtYGUHwbJmu3hNUfAUlcw/1npJBbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR8lcaka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4866C606A31A;
	Fri, 11 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR8lcaka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7291F0093B;
	Fri, 11 Dec 2026 13:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994547;
	bh=tyMGVjAGFjF3em+eiV0+rWsUX7o3GV1gum/JrGzDlH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WR8lcaka6NRf6FehyRs+154OLJiwu0sFXy3Guc8swLGvcvxxwBQcIMX6QBwThqFgP
	 L0RsRBpqAPQDuo3/AnSxwOIBOYI4lL1IJAoM81QcOuNXgaq6+dgw2UKRgTECB4YNVs
	 pacxgfYniy6gsDUwTMCldoGoczvS2IxPiScUjy5akF32+Q/3OQWfr/tJMAHMFxr+Cb
	 0MTdc35dOXzkhTAdhfQpKXwySL/exnaJlYDQkEVct7EHSpVISsV8gipTHBsc51ywmZ
	 XbKSxI+bm7+3T4ibusruI8zmn8RD88GJf3div6v+Nqco+RF5Vr9MQcfqId+/Ax8ywX
	 BgljWqiCOPIwg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Karsten Wiese <annabellesgarden@yahoo.de>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/11] ALSA: usx2y: Kill in04_urb before unlinking as04 sequence on disconnect
Date: Fri, 11 Dec 2026 13:07:12 +0000
Message-ID: <20261211130835.3757133-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

snd_usx2y_disconnect() calls usx2y_unlinkseq(&usx2y->as04) before
usb_kill_urb(usx2y->in04_urb).  If i_usx2y_in04_int() fires in between,
it accesses freed or NULL as04 URBs and transfer buffers.

Kill usx2y->in04_urb before calling usx2y_unlinkseq(&usx2y->as04).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-bab6e9d5-3ebd-4fbf-bc1a-c25879b18f59
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/usx2y/usbusx2y.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/usx2y/usbusx2y.c b/sound/usb/usx2y/usbusx2y.c
index 108f9bddf9aa..c33ee037557d 100644
--- a/sound/usb/usx2y/usbusx2y.c
+++ b/sound/usb/usx2y/usbusx2y.c
@@ -429,8 +429,8 @@ static void snd_usx2y_disconnect(struct usb_interface *intf)
 		return;
 	usx2y = usx2y(card);
 	usx2y->chip_status = USX2Y_STAT_CHIP_HUP;
-	usx2y_unlinkseq(&usx2y->as04);
 	usb_kill_urb(usx2y->in04_urb);
+	usx2y_unlinkseq(&usx2y->as04);
 	snd_card_disconnect(card);
 
 	/* release the midi resources */
-- 
2.56.1.987.g2ec0ab4260-goog

