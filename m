Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035801;
	b=roZvc+F8JT2NzuWhASsycG4bgicDccEvuXT/FW4iBF2x59AhSJq6SS5l9RGaCQ3J8QHJ
	 uZG7j9yUYBERudpLAy/7AD0PT1nvnKxygynULafd8mtMBDjJrvW+2z6qG2mcowexLlJ7X
	 LNFlhzGLSKcteCvwL2hjpZseI6KcurM95kd6g6AebdAmv6vvfudVPMtwl3FLLRtvfMZj5
	 5tMa7EdVmX+jNBKnt97UXBNT0t9ZEeScMsFLAD7c2HI1++HIzi/R4d+I8GjZXjlitmmjO
	 vHEiDB4wqIwNxHCRNQCtWhIThKwJXXMKKTNZ8ztV+IlzsNbTOmz0bN1D8NBHbjWtt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
	b=uXqFTMczWcV3wxva3pJPaO9/mJrb4P9etNFgfzeNWqmGfYiBvrncJDaIeoXcrFF3kJlP
	 x4FqXTONNg9Ogpe1xboYj81VhrHTpzQ2eVKp8UcPZ/sAtOdTsTRIPBJ4CTocpgBpzLPXY
	 /wc3a6KShbMdGBBk1DdnkHGBZbtJemLSyVlPA1LKtQoxKmE6hrZs2CjovZXtWQC7odlz5
	 iYO1moIhICYA/7L6jhwfKlgYlyMW+LJBU5O+CkAJUAeotKs8BmP4GzKj0NmJ/qqvz0Ek5
	 edxM+HcAqijCIligRHz1TIzu4yu45j96ztZlr8H9gdATKHfRFc5w55iU2xqPjU9nRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvw4jvUf;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FA606A33C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925FA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvw4jvUf
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdb684859cbso5973734a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035801; x=1796640601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
        b=Vvw4jvUfAmq0VF/+cm7CfqN6AObwI45qJgL54CBO7/5ljZR0JnBJtp/IYzzEgEkdTW
         YARYUjwZONRu4MQaTavqfjO2wMeWwlLLHx/lrzsbDkA9A4zaKerYms12Jd5qJF2lH/DG
         6QV3H8C66II1ice54xEO0qy3QRNEBURW6v3rAmchIwLfXDBojzy7ovMvHTA3HCn/NmhN
         im0t65f8eQz9gM24L8XiQoaLYw9idLIhxR78oUptjnFNGsLkXBq+ig0bGmoQ+uBMbOMz
         Is0Enn9wSJzrvXTS0IKUcdbcy+s1hjAORU0+ZzMjOfdeIH15rhEZOBtVhl55FtScSalP
         UBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035801; x=1796640601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
        b=YKOzjnISPGfQZYT02VxenoG0IBySUUBDOyykhsEVMTif8IoFEN0zFuEnhcSUJA3I9Y
         /wpZivMczh6yhkFubyle081HUWNXFwx7dsXIdhzevc8D3ozzyAYfG7HP9eTg6Z8DwyMA
         78w4f3h3hOfQqhlwMYKipZ9dwSacsb/fFBdEQhxu7o6n47G2YG3n3AtqGEH461W2mU8u
         sQZ75Ajz6r7ew+s+k+NIQq65zAhu3EGv8MAT1FXD9K6O8+ADSziuwZYt9R9PL6KG8RZx
         a1VT/4+5NSvVMnShMECbZyhIac5uf8YUgusNDyPd/uzBrgmzPTdCPzzzYm+UWctmi0Sd
         uQ0g==
X-Forwarded-Encrypted: i=1; AL+hErFZPItbZq3x4zWLFyvoWQgNh7UZSVSzDFezueYdrHSSik7Y8nic2KvDiHfYvjynOiTucyaSq6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+es+mltywTJPDm9vrlssioMDK/KSX1uZc16OJyEyFNVfJxGT5t
	Jy4KukpGJ7hjCwX13QN/ayCSpEGnq4LCpvVrCto8YP4k6BZ7tNyXNdop
X-Gm-Gg: AZFdTZcr+IXm/MxDIO4pzFSMYbxEC0C1hr8HXgzs0nwBSeGj+5etZJeSn85Ww8dsHA6
	GQNztkg+TGpSHSDeVrpS9AbJrbvzlJiO/urGDEs1G+Gv08vJsz+w915LuRojKzLZb8f8CJaUazD
	wJILsUIG3lSHfKFM0w+U3VlnS1NLEw5BObULLmaQ1tsrQ83874OVDsyLPli83P2ujfQ6TC2Z13o
	LO+I6k3eN7Q74zXZjp+3cXRQtFaHn0F28h4ZIeERYRUy0gzrMtsy4Rl56Y2bRalM4Gz8GupToN4
	tD+5im9o2IZKDqAMCMvQ1jxfBOyvLjnw1SankpvKOlCUNZ6rzzxnuxYTP5/H2AIugwf/NnDxtmB
	CNNrX3JOqtCk0m1+BAjnTiJD+3+qm/JXR7qWUfDTkhzVVucUygb0zNTmNubaFMqJ/i3iOb2Edcv
	OmL8oAXdykeANZ3F8ZELxt2/LQkIGScT1M3uAhHll8B/Cvq+MIUcgRYprF5/Jyoze62TZ5+SM5O
	pqHV6Yrcp0yfhjmVhFkcGNLvdOqOuATygUAoyIuXYMNLUNkVJo4v6HgWomb4PewJY6+GI1ZBFpt
	raFpixTkQJgywoiRo4rlgsAPC2AOVVDWXXh5Sg6Has+6Shym3bzJ4Q==
X-Received: by 2002:a17:90a:e70c:b0:3ac:aa8d:19ee with SMTP id 98e67ed59e1d1-3b41cafd533mr32532388a91.38.1796035800944;
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad46ef5sm52391623a91.8.2026.11.30.02.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] ALSA: bebob: bound the stream format entries to the response length
Date: Mon, 30 Nov 2026 18:49:48 +0800
Message-Id: <20261130104949.2216908-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
References: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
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

parse_stream_formation() takes the number of two-byte entries of a
stream format from buf[4]. It ignores its len argument. A count of 62
or more can read past the 128-byte buffer. A smaller count can still
read bytes that are not part of the response.

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v2: No change.

 sound/firewire/bebob/bebob_stream.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..8eceafc70a44 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -730,6 +730,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 
-- 
2.34.1

