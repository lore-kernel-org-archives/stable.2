Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863785;
	b=F/w2+KLpnMRGMYbg0xTo1SdwB13r9vFDxwf40qgF+L1h7mI4MQ4N7EOkbacj/E35qszN
	 NRwdW2dp7TA6tWZc/yhd/wRVpgVCKP+VgkbQptJDuC60EgtoPsrH0noxlxFKkiyJl+ao6
	 4zJ6loyikesgmCQ/C2rG5UIpe+j5TbbKprgZ1LQdDXS6cMPA5vLAbDNIlVFKR4Is9RAEI
	 kBlB/HE9bmRZ0O3AsQHB1eG6OnDdfX5gUhB1dF6o5UIuX0QqliVKhdu5Uo7uAdDwnYzcU
	 lFt03t7xz2tu53ZqZiDaHgIv+FUKbN9Xw6ZK2W5ow3dtoD0J6SudLlNEOobUMEwELxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
	b=qX93S3LlSFqJuZOvKVtRulxEqYZnzdk9ToOeQ6bEVMEfAi9fhXxUI2L/dJi7h+2hfGik
	 THnE6FzUP+fkVN6GcSPTnPne9nG3RPeTzcVlQmAnSmWdtYXzey0iy8HxAcCKALFM+hD6Z
	 /pXH83LjM82UOWvHcBrjVQ5N24rc25KG8LTxKS6GPMIzCzC4SlfeTRKFnYN/hO065obW0
	 gRlSWA8zBWq2Sl03+F+TvedD3vRz6g4oAsWY0DJAA4nB70dpPO7PpTEcrK0qzTto9TrF7
	 LsnF9ZDpd7Yhysd9H6XA6+Zb3sBYND7wPGUhUNYElvGIHfBoiM14FgKUhXGOBH1q+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpC9ZwTn;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E4A606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E4A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpC9ZwTn
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so155904a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863784; x=1798468584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
        b=DpC9ZwTnvuUCmmudcPeBuJKkF0AAA7Ptji7U2OxaZp+UtCgefrtLR1YqRFU0Yl2A3K
         PLXnQHku+8X++dKnblbV8f+FIEu/XooXEYsQbBaYpLUbUMUtdFC7clDNVEcRzc+OELPU
         hY9CfTJ9qnckChoK4jtQP1/PDb3dHUD+9m5AhRgIvrEv+wth4MBSwEkGb/5l2rYg4jrt
         woPJdli45I5vubWNUrdgs1PAoXho+brK/WTSFu2fxxGzwpWZToGojLLLEZ/N18DGBA0d
         UnwdI7DmBsPZH3hxGOPw1sdq3K2zoYdTmh59Mhrmm4PhklU6vkpY/y19JNM4uQ6f6Zvf
         opCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863784; x=1798468584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
        b=nKjaZtPP0/U6bpeaLOPGPNVsYkTRj58FrTib66A6zBsnEy9uFYUUYL0/+T+EED6Z7b
         1nAXODQgd+26G049OyaBGXZeyx8ujOICwKx/TTDA/gDSYnispbC95NsA1F2WEH2znsO9
         mXfa9NXPgxb6urI2BWM+thSPyLuD4zfLe6IJpPl8Nb2NGPZMF70PAm3DfWEEO7lmVALP
         /dkmWMsSG0l2xhnkAjkvr3f/uoG4wQe41kxUbpj2jJqJtFO7DQ2i7y9VjUSyJiZJV2RV
         TAs1lFXzUb1j1a5YPmbShWX5kL9ZbormNDnihoarq4DMhVLNqkeV5S9Xzm77eSyQ8/rg
         biWw==
X-Forwarded-Encrypted: i=1; AL+hErGIOU187lVVjo0IsgL71k9FIkPX2owheGAXEL1aJvS80KmQL057KCMWKqtlDwZALmtp/LIYo4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbP01/kNR6NUwH6xbg2UG0iNjqEaT+KdBQ3FVstUk14G5dig6S
	beK2DUw3OJ+Vf3OaO4bI8YjeBAMdFBr9+AAXcAl9POYvcuB0CG8f7wIYyMGi9yZvaBk=
X-Gm-Gg: AZFdTZccf76lRPA5V8RC772J24Ah3BknWotEhegdmfv7Q0BBsHYPeomIlr1bAyPMt1M
	t9VtSsb+KlIvR7yI7ha5uqBBvwoSKIqyC9U5F9HKO7x+4+j6RiH/2ZQewn+YqYdhTRIwA52U6sU
	+0JTyIc5rclyFl7+qKdbH6knXfIFkPDG491w3ROLz5pObSKx5g+FItvhIKWTpPL5UlhyOB7GlZ7
	l88V3P8jluWn4eaCYu2b/CNfaos5YKEAdmFQnlg/5ZMU6fkkr0T21ZjTleDtGdk4/hgtmGuUWDP
	2QiG0LKDGFbkaC9Ll3QVOLjprihYzZxkVXXb+WFjH9llpo6UvEik+Fbts5yzyzvF0ZV+8sptIQA
	ch/b4vqq6qXNd/r9N+9EvnIpiciW3tRaMOzmaFQ8qAEM81OiO8dlTxSv7qrX7MzOwejBm2Q3D0F
	poL0bc+bagDAETek78fO7D3O361V5ZeUXJhuVC42yqRAmxR28xM0fiJw/mGG/RyN0gpoEFnBHZB
	BY5NTPBd0IHlTfpD8DzP8c46cW811uZiYUBN0a9rTtR4r5nNcCzOvkGwL6z8R6jUx6HhAy6UBDe
	ya66KKYR2ge86c9CtqoVARrWBmuJzB48aaXF5D2/pyUBsV+KyUGMMsI5sZeTjFEm8O5fb2p1nTS
	vpJdCvGaVF/y4nQ5E7trVrmh6JU3icL0bVhzTcOehz9fnU6QmyjafHF3YKos/0UvZPoEtWQNgut
	IL
X-Received: by 2002:a17:90a:d005:b0:3bb:7e99:a198 with SMTP id 98e67ed59e1d1-3bbada0db41mr124993a91.32.1797863783849;
        Mon, 21 Dec 2026 06:36:23 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm12831987a91.12.2026.12.21.06.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:36:23 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] lapb: orphan skbs in lapb_data_request to prevent UAF
Date: Mon, 21 Dec 2026 23:34:03 +0900
Message-ID: <20261221143411.1737-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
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

When X.25 sends data through LAPB, lapb_kick() places the original
skb (with sock_wfree destructor) in the ack_queue while transmitting
a copy.  If the sending socket is closed before the LAPB acknowledgment
arrives, lapb_frames_acked() frees the queued skb, triggering
sock_wfree() -> sock_def_write_space() on an already-freed socket,
causing a slab-use-after-free in sock_inode_cache.

Orphan the skb before queueing it in LAPB so that the protocol-agnostic
LAPB layer does not hold socket references through skb destructors.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/lapb/lapb_iface.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 670e0859a3e..6153219a551 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -378,6 +378,13 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
 	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
 		goto out_put;
 
+	/*
+	 * Orphan the skb so that its destructor (e.g., sock_wfree) is not
+	 * called when LAPB frees acknowledged frames in lapb_frames_acked().
+	 * Without this, the socket may be freed before the LAPB ack arrives,
+	 * leading to a use-after-free in sock_def_write_space().
+	 */
+	skb_orphan(skb);
 	skb_queue_tail(&lapb->write_queue, skb);
 	lapb_kick(lapb);
 	rc = LAPB_OK;
-- 
2.53.0

