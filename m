Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195103;
	b=OUvBMD5ZCUC0H8Rn90+ZRfQriiPzXtrZphPg4vKMJuso2nBeYoMLHAlZQAyICpIldSwC
	 kL4daz5jqaJvSEvAjYzIUXn2r9/0UUOqGVsc55wOxtICqfr3WtIZGKQrPD79IhBWEiaHE
	 FbySh/+FvFMWKQ2D4v/x4UQSoJLjPf354kmsedDRxm7bnnPXiYoR4elA9c7GbG3lTPVLH
	 iLOv+z7m69eTI+xVoAKcRW0bSNyccmb9+nZr7slpIXQig99dKW9bZE16rSVnpyJifqs/1
	 gP5ucYJhSRCu+7SZ20mBm7UGUMxkYUYbGq293+EtyEcPxX303eUcURlt5BscHVsHwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
	b=KLuzx2LdJ7m/eluWHjsH3sOSnBnpWgeoodas1N/XDZ7z7n/cWagLBvWClYbcYxXqpAya
	 waqzqsn6CO7/Du6IXbXwJ6owCw6q6WZhTB0IhYPetSSPEmaqZI+naMT5HkgXIfwwb1AW8
	 ugWD7FOsweU7eYEv8GGWJoAdu33JE/vLFLiL2itT99dV8uj7wAHBp7RrmkWcgH7SWr1uN
	 xcTHcxY4IXHyzlCsA1MSMNGtZwMWlHZaIjDoltNyYihbuyF6jTOkB2XLZKHp6lgXBA/ja
	 2SHMCQC8R3aO1ks+S8tFxXz1l13DqzhVVUUYcLRWIxVGOU30Fk3yGkejVEeNlnFi5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjZfRGy+;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843C0606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjZfRGy+
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c336eab8so10259134eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195103; x=1796799903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
        b=sjZfRGy+zD0kuEJ5nWtC6B7MtgUPvo6B5dc7j52R2r3UVNrRo4OScCFA976sID7xKa
         sRfg97RbC7k5eldNafdjytG0c2GY4C9CkjhsT0KC/GzVEWOvvziM4nazmtmf4BpxKC7C
         pQmKVXVeExzZLAVwIBqXKbH4qhCyTP3HbsGcRtT2IdVkT03fOn0flUoD9mOXNOuFyMVo
         0MQKEVE4nTQMCa9pPqqiRlkBXV35jWWbPLGsgwX/ZXSUbI6gc2YSDSH4YfKzQT1mo2Wj
         DE2zqFwUniy9HErfh/EKLil8nKPBfJfZ8XJmKPuzdzyXB8AEitMu577S9AON58Z0NYae
         Ceyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195103; x=1796799903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz+LHJEjw8M7QV3YVtL76G7Vo9WsDoXsliFeqKp9L9c=;
        b=rOFfFE+uhY7JtuGaKTYnu+ankiuebYYIu0iXZqjHJEUXaSq2gND93l0oFym0NoXogU
         5HlJqQUKNm/6004qhe/EDEMC3d5/PcEiab45kJSo9pC18wGQI3jjWXVVTy0oDYy7W0L6
         hzrHQS95c4MRJmGnLmPKuq7A1rE6u0OwSSdiIhz8sQpro14X5mYA3welG/gj6B3WhfTn
         F7PSH6x7lYI+HcdSoVIpMmDl1oFjPGj1psm57alS/7uw9ok/TV+D3HYrztJW4rdaQOii
         6U4S3hetcs/UlzMh9oule85kb5ZByVFfacLEczcaC+/zcjx8DSS+JnJ12ObyBKDZwvQe
         N1rg==
X-Forwarded-Encrypted: i=1; AL+hErFx4+NjiIDST9JSj0bc1VNhcx3NZgnWD/RdY9Z9sl1m+QOTSMs6rI56Jv8/sfCgWyi5OJVi3i8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eWJ1f4gilU56/LLEJYFru4Os6Cnfre4urH8fTeZXssqHzKBG7
	TY/9TzbSY3ZKuGW9JuZ0L6IxBW+rZJxjQKQyZjTPYRcC8hH2HzAulQ10
X-Gm-Gg: AZFdTZdCoQd1TQs8WGvJsYHkC4V2/t+oropQm7hglpS9ECu0AZs7iBr4zsoZOahch/e
	vDipcD9kIdRsNRML6LT3Yx3PBDsw/drnvjDwDBCBDgZGw6h4xyl0eV3U8NWp17xLMw3IHMsgfC+
	Cpj6CTb5GizrsX9iUnFkizJyPab/L7DcnRrY72kf4mSWF+QyPHp0NHurwv0yz5+J6zZ0IrO9CfC
	orK6YvVGbobdzw4Eb9umwFaZfMk35WQifs10Or3rvaWpbB9ZfbxeElbeY6FbWverSZia6Vnb/ij
	xgabdIE8pHhJjuqeQSonQLdAY96meNQlcqGS+YIMD3HEW9z5FWN80JEftDBXvuEN3/CywI3s9vZ
	n31ypSfCs6HxVrCCY2TX2pGU5+Hjk6sWvLnRDkfZUMIizx5LtEFtBgsNCKMQR6N5OGEpKRoDh3h
	Q7B2VgXhlVtx1T+WXMukl9AnmIxAU1vHnUXaDoZH37MwL8cVGmP7aUtEIDNIwGGASXLvBvcAqKU
	fMK+G0fUQyKcsyweunWTnBFRinMgqsmUnQRM5cP5YqHJ1URYhorvXmWhQKQYnxiobCpvoFp67N7
	hsy04aRMvOzt9tUL0diax7oyVzYa12q8i19CXBaW5RcDTDPb729M6w==
X-Received: by 2002:a05:7022:e80a:b0:1b3:a8ee:a0e5 with SMTP id a92af1059eb24-1b5567e6419mr39867043c88.2.1796195102385;
        Tue, 01 Dec 2026 23:05:02 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:01 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] ALSA: bebob: bound the stream format entries to the response length
Date: Wed,  2 Dec 2026 15:04:50 +0800
Message-Id: <20261202070452.732525-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

v3: No change.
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

