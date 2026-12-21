Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897374;
	b=iNLKVxozNmWvVudCJ7IIOfkR1AR6f9j/H4zXjKP0DC/Kl0FdgCeoEsdfIH/L54HHUujS
	 m40bJI4vSTcXlNWGzI6HrKdzuVD9s50Z9tlyL4a4NpZBgfFebLFrMNuZPWTVzwCBxpvmC
	 qPTL3BY9qk2mVb4+s3a2J1ZxN80kNw8gxTKs+Z7xOOqtg42OXtHR/vXjBSS47itZAEu/5
	 IWeJgwi4WuQprlHH51UFLulqv054uU/nQsOfDqQHN9tAREC3D2yPYDWdyiCoNi8fGr+LC
	 Ek5nd7jO2afySoY7aRMuVoFW2aGADgRhrUGNlQFZL7SYobH6oxfNq9vDBQa/4t/F7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
	b=Sy3RpwYQdZ1xp4yTn2ZHohZjdqUR+4UIYYSKo7DzCwq7smkHcUfnTfZzzb9rcd8xqUuE
	 TVL0lNu0y7uZrkDG7hOf1M7izwJJJiomQbM/JVJCI+SlxhfuDQtwdLX0LjtrSGlSExldh
	 glf3LwBVFY1sisZ+RXQoNlDGVx7kPqVgdOintUcbugmMvHaH84DbZZVzOwhZNg7Vgcffx
	 Tbs/Go3chHBRMRBU9ZZ35XzTwIVDXJekxV8Z2yCWpx8llS5gGEHHey3V5ERwlqrFacyEa
	 ewY+wWvRlWJTbNruXmo3MpWTcrdmR1idmzAZLkiJVOhd64NCWvs02/tk0xhDeOz+JAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=F+9z9hhQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF011606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF011606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=F+9z9hhQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so611430eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797897373; x=1798502173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=F+9z9hhQqtj4dEm4qpXiVXYqr8RxBbAcbbYXs66KlUi/9qqWREYnuLzIJy2CtkJ0pP
         naEUGhUBSLCV1eZn8D5PCsgCN9KdScepLbHtHol2kkj7s4cJUfRDjIBecDY2+RBfIDG4
         9pBL/bH2eJwnz7T5mtT2lm8fmLGu07jd8E1XWdhjKkqtQJxjW8GztioRUUKmE8PCHmj1
         NVgDmmqy5yVXs6uHQtkozDXlF+z1hmYNE2Pb3K161mdfZmkTsnkiOEJMTO9917Kv/Nzt
         922eB4U9d8cSLBOCEhg/bdrbcow0Rz6jIzZi0d0wcMfNd6MC0RXnz9Lh+so5lFetx7sz
         dBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897373; x=1798502173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=QePrlvYPRjm4oNe5qe+R4APDeEDsuQK3ecyujgZOKz3aeYm5sruDaEKvpNy8f1QE1N
         w4AxDNEwg2PiiEFl4tw171BCV1hN6XhYq2dLd0AHDI4Wa+Xw/SqXbQzjc+QjsZRqj6ij
         IXRnSqT0yG5js3CCb0NLawAwTLL55WKsKX2O6RdZRhuLrzBW3FWGCoFFb/zpldbpzcq+
         JoyJSw79AFL4hxELaJVVgq6CxwRWs7wCaabnuTPEFmBH2bQI/LQTpxfOplSmcrEBfB/3
         jjIYh2XJV3RqC92GBSf2jEdRcmkpDiVZEVqBsFkotDTdNUXm97tSRUwGCzBCGDGRLlgk
         4Bww==
X-Forwarded-Encrypted: i=1; AL+hErFTPU1YeCUhbfTZWAtGptjAcuK9D5zBmR6JgwENyqtbWgCbvfoY6B5HtYRdci7jGGlogK1nYGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc6NdC3s9GtJIUzUiD5IE/N7DuP4sDA2a2ss8PheHqYPXsqVrS
	fPB1LFLMl35+9Xkgr0gtEOiMULkamyrupCghQmgxqlXAj01hvB7YaI7SELK7dIjj3Q==
X-Gm-Gg: AZFdTZdnnLE79R1DajdWnDqmDXibPeOokVtN1jDZ6i+dyvTpT08Y6oSeKDxZF8JhIGS
	4faOEUqWPmS8sCM66WJPvreTEMaCQRgNwbReYL3eFdFsLKWSoHLYT0TTC3FRg7rqGCd0hwjiCHk
	H3U9YZK+ZgMQLzaLOKVK5umR8RR9wTEplG1K7Gv1OW8S2Z894MIghtYHRYix9InQbm0XWcVLEM4
	HQH16SKAcX5cNvMjd+sQ6r8hGWO8nTCfZ5UiKnzuqdyVD8Gte5Zj/OrMqGjeRuDV+qlb3A1ckV8
	cjVtkGa2F3Lv4Sy7wpUVdTymed6DiaG9/0a29sftd3OgkZM3oUi25Sxy+/3wdOvmb5JrwKUND1Q
	VwCQkEZVLTBZZ6g7KTFSldYKqQx9+bwsdfJ4WVU5LsQA3SUtEtCVUXcncnnu/tkNXT0sGiiHEAr
	FUfc4D4ZreaPTNNPIHtCPaKCq4N7kN12023lm1exhiwyiYEYypt4lWtM2fv6Uh11GQjdU0aNQEG
	Ykg9dd7rd35nYbXn7y9hJ29xqYnUBnc3MBAmbiK9ELrJFcu4bD2Mtov7S7K/89GXkAZBTUKMH+R
	5Dw/zXSWGplUw4ipC5R8cprGPGs40zYyy1sQ3CP3C4BUggA6pUGbjl8AeneqA2X/zrStlhOZpWZ
	RIiRzMq8MkfI=
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr204875eec.10.1797897372439;
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm27757927eec.16.2026.12.21.15.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+d22c55f897d9ba35@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] staging: most: net: drop MEP frames shorter than an Ethernet header
Date: Mon, 21 Dec 2026 16:56:07 -0700
Message-ID: <20261221235607.2065251-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

The MEP arm of comp_rx_data() (aim_rx_data() when the driver was added)
assumes the received frame already carries an Ethernet header, but its only
guard, PMS_IS_MEP(), merely requires len > MEP_HDR_LEN. A peripheral
delivering a 9..21 byte frame makes the driver put 1..13 bytes into the skb
and then call eth_type_trans(), which reads a whole struct ethhdr
regardless of skb->len.

The reads stay inside the skbuff_small_head allocation, so KASAN does not
flag them, but they reach userspace: eth_header_parse() copies
eth->h_source into sockaddr_ll.sll_addr. Observed with an AF_PACKET
SOCK_DGRAM reader on an emulated MOST USB bridge - with a spray of fdtable
struct file * arrays, those bytes are a live kernel pointer in 232 of 640
triggers, against 1 of 240 with no spray:

  [poc] *** KERNEL POINTER BYTES  ff ff cc 31 f1 8b   sll_protocol=0xffff
  [poc]     obj+72..75  : low 32 bits of the kernel VA = 0x8bf131cc
  [poc]     =>  0xffffffff8bf131cc  [kernel image (.text/.data)]

With the check in place the same reproducer observes none, in all 940
triggers of a boot.

Require ETH_HLEN of payload, the minimum the MAMAC arm already guarantees
by construction and the transmit side enforces in skb_to_mamac().

Cc: stable@vger.kernel.org
Fixes: d4a8ce7f57fc ("Staging: most: add MOST driver's aim-network module")
Reported-by: co+d22c55f897d9ba35@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/staging/most/net/net.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/staging/most/net/net.c b/drivers/staging/most/net/net.c
index e6e4498d33ab..057eac97bde0 100644
--- a/drivers/staging/most/net/net.c
+++ b/drivers/staging/most/net/net.c
@@ -449,6 +449,12 @@ static int comp_rx_data(struct mbo *mbo)
 			goto put_nd;
 		}
 
+		if (len - MEP_HDR_LEN < ETH_HLEN) {
+			dev->stats.rx_length_errors++;
+			ret = -EIO;
+			goto put_nd;
+		}
+
 		skb = dev_alloc_skb(len - MEP_HDR_LEN);
 	}
 
-- 
2.43.0

