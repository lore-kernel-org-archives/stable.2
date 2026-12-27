Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336887;
	b=pW8/MB1KovrbHrpB4LC59CB2t/qrD8NSb1dGfM4D9OA6SlLyOGyB1R5P5HGaGaAD+ofi
	 l0hVLTyueF2CcApq+ePP2jCvra6o72sioxn+qgs5SMqF671WxeQMf3+BYhIGT4Q5lYNq4
	 uYjcocFRke0maqbBnvKfyGTiM4U/3Gq/N+4+Dn0C1U201p1WV4z2mGXUM++hi7zcXMjg9
	 vvlzh2eS7A3WfiWr+Kiuni7MaKQi4Rzse55GWYjGYU6mPs+zc2afWbXvrR/jBxq61wdcd
	 mDwYcqQFiz2q00YSlvx6mpKySG5/HtVq6FyJBTyG7Wz8AB+MxxA/MQ2UlwwHA7BXbaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
	b=QGMDeCe18S9prmMMi0TC2h9l17X+qUTrHZg6pdd+VMUHt9iqCqPzNOIPp3eErv8B1LJx
	 w4Mf4twF6tNNoSohLhcukimjP10tRXH92Yk6+vq6Fvub2jaAZJJzThgmjdUTM/FJieNsU
	 bZC7FnyLxAEUFNb/YiI/pOJ4yCMNFggPkmN0blL0yyNJta9l7vCopsd/B73qdz91k0xn0
	 v8gukTBfVqBH/tNtg4qc3caiq+V3lLhkjPP7nfjHTXBIFrVBqqOinu6h+6SgU324pOUZv
	 VcmM8BTmqGR4IiBPZ17Cc596bJ5e+XODNoithgGjnZAuQxL8Rl4MCl0QX6CViJCEr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+koFIKX;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691AA606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+koFIKX
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2847322eec.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336886; x=1798941686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
        b=c+koFIKXF4itzfc/d7RGdvYUl1ONrY07GvBOyDoX6Hd+s4gknpHxpQV8sb6wcd9Kit
         7dmGwT0zWCnZLH4NurQy8gL8Pfs/PSqK5rNh6x0u/4wDhE/50n9Z9whNkFdtjKhaBqkm
         9tzIbjHVjGee+hEBL3wLyAhA9E09x5NABvOGNdTg19J2WxFcGqcAI/XZMMZnFIClG0VB
         Fkl39IXYOiauzV3QBJCUM1qdp2Hp5hujOwHSpNuG36I8/0pveFpp9ChWOvDji7eRyWh0
         78q9wwCnmmzwVZ69ClTF6JwxsQUzotGSQ1YQyfSDn3tLzWXtr3alpyNshGi0RwaPBeSc
         59cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336886; x=1798941686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
        b=1x6KSXT0QI+Hef2QdKfcOe76xBXI+00wB+3N82DEI9ouo38N8JCwTtVKUKbZ0U7u7B
         cM+cDZAlBb3gH1uuwJMt5M7KOu/Ua9Hmq7bl2ZyROf/sN4gt2JdeY1iqL0lyezsStPUT
         9Uys53Qs1WHyj8zM4d3QmWZhFTiGZJ79ZI5QCVPQFIJhNPu3MY+PoVWBLPCHCaWbe4g/
         M+IVM5NSp538Srul1fdoEZ8ZFp9YYJKSXNvjG4K2ZRux1V3PY8isNx1RlPIzgPArN6kp
         rYVd8t25u0ubWNpyB38fJSwXYUBEKzrX6T3jguq+xwi3wX1Lcrn1Gken+rOUpN/upNLV
         rYjQ==
X-Forwarded-Encrypted: i=1; AL+hErEY905tHZvShazC23l3FFvoxf86bYTwVsWyh/DTFve2LCf/Dj3sLuROt6zVdwPmviEJPZBlZm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7iWHnAzZhC/ZM5NB2y3qhUocnTekMNqaHfsCvGJQBbrrIn12L
	C6ROqypSFdkVggf9l9ZUPhLBC8cktQ1kIl4nfzQwNPxq2+z9aBRldOhm
X-Gm-Gg: AZFdTZefMTEVi0Bk98GcZKnKH9Ts6qsDBeKORoU3ZfK7KyWfSOt8i1IlS2TymQi5cJq
	DLP+F6NFvInlhzw57F5AjbUs+vQbMabiG+kGlMJCHTlTel3nOA3DDerEn6DST2I0fDBQI6xZJa9
	/f6+wzxvgpi8gKv/TbR6LOvF+hMCozS6TYaISSA1qLShsVK2bXl2yQZ7O9bmgic9mV85Rvq97hf
	f3YQT5ukc2ZSatA6JM0x16eMJYF0QRDKeT0cZ1msoDkry40r4l5Cigy9PK+M42RUpFIHzBpr55C
	nwkYXwhnjhiEZikRVRBxpIvFymBHrSclJbuh+3CZLxcX8+tCUqNZ4hWpYakSCw69TmS+uxbJ2X2
	VDPXvEQb4T0zoAvlrt1OTz+ST2nhLs4PGGuQmP8FOiopGQPgzV9c5cmkrP73p/gWx1NvMOc0wLL
	BxQTmEyJz8hafgRYbtZb5rf/zpHWz1Qxwi2hfZV5XrkEXpbzOHWCqi2keo3VGWzNU9EZ8G/OWOx
	701Z5ZEwmSN1Cq9zmDTROXOc87P1/19pFeC4o50Pi6HUua7bjvYvGJUcZCSWEdDeIW8IgpYQDZW
	LE/PxQjOQq0ogenUGPfgJ/owCynHxTLEmHmUb+Kk308ZjRQILt/6XTaqYcAo09QLSqRD5yE/xso
	Mgxz6TfwEyADEDb+Fcw==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr23865699eec.0.1798336886233;
        Sat, 26 Dec 2026 18:01:26 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:25 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/5] ASoC: soc-card: clear component jacks before card cleanup
Date: Sun, 27 Dec 2026 10:01:00 +0800
Message-ID: <20261227020107.258375-2-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227020107.258375-1-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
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

Codecs can outlive the machine card and keep a pointer to a card-owned
snd_soc_jack. Card cleanup calls snd_card_disconnect_sync() before
component driver .remove() callbacks run, so delayed codec jack work can
still call snd_soc_jack_report() through an unregistered input device or
DAPM state freed while other components are removed.

Detach every component jack while the card, its snd_jack input devices
and DAPM widgets are still alive. This lets codec drivers clear their
jack pointer and drain delayed work from set_jack(NULL) before card
cleanup disconnects those resources.

Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/soc-card.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60c..b8dbfaadcb26 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -923,9 +923,21 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
+	struct snd_soc_component *component;
+
 	if (snd_soc_card_is_instantiated(card)) {
 		card->instantiated = false;
 
+		/*
+		 * Disable component jack detection while the card-owned jacks,
+		 * their input devices and the DAPM widgets are still alive.
+		 * Codec jack work must not report through those resources once
+		 * card cleanup starts disconnecting them.
+		 */
+		for_each_card_components(card, component)
+			if (component->driver->set_jack)
+				snd_soc_component_set_jack(component, NULL, NULL);
+
 		snd_soc_remove_device_links(card);
 
 		snd_soc_card_cleanup_resources(card);
-- 
2.98.0

