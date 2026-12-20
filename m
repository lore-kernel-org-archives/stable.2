Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742586;
	b=EOOCgnvu+hjLpRzgvB9F4XClB5uw0m1AlyqNzfpTm27Ui9YuU8amitM0Hi+FIuk7gtrJ
	 ohP6DtS1WcY7mZ8W1Ll9+zqRdKz6I8cO/wENFJZjmwaSVqkNWQuz9if5Vufd4+uhyhuWT
	 oL3xmreTNUYwJAw3UvSOecTrWlHc0Hx9fCAsFWRjdy4SYrYpLApuSjs/eTkW56RzLqLCm
	 Ax4oIMGuLBJZ+7u/+p2b36tnx10qadVzrtJD4027a3JOTIAW6JIPbkTBW3MdwbLK1Wpg5
	 WLfwuO68rj5aV77ICzDrL+2nvS9s9Qr01zpZa2E8l2wuucEonIO1wkqLWNMyem02YiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
	b=TEdP12+tV/U17I7XJ68lVdd4hq0emMxXwQg8AlEPX4a7Jx0bnuKwpetoEXRJCyJQNwJ0
	 5N5pk9Ha6tVVYS1WAP8pdThOtoBuw1PUsHfVpZ9iovAZ0WG42BiIimnECy7NmgTtxTxSy
	 jarDrwPtA8CEuypRJknbdFSyk/o9mqOjyTPODt+vwTBnGCeIntvDT7eVdWGB3HXlOwXEN
	 ykWtkU8xWnR+wca+L3ff3qlhAEZsEuB61LqZPTGeztKxNQx85V94OzVr1ym/KQRU6OoS5
	 w6d/CQ9MjjRnUN9islGE+FDX1FZq/ztJi/s0UC0Kc4K/vTXg7vmUkUuYysjWM72eg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB81C606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 04:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB81C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnjvTZg+
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1433632a12.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742585; x=1798347385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=UnjvTZg+aPl2dUnrneRfUVowrM2q0Ub6zphwF6ARE0VvOHX2QJYIBPB1pXECA7tjP1
         /MiSPwWQwmlHZPfgF874g6O4oFbkwCDzSCMNJV+7hN1nh6tCVFm52tij+LRtlFK50AD8
         LeU1ewZYTjtiN51yGTPgoc/ODrruOAOF6ee9z+ZHxng9mYE8+a7+D9WKHTXD3GqPfR43
         FkeGmg8BKY53DkGypDG1rwzpGXSrS9Y2JRhbCJFuT3FeVkloK5fWIcgUGj5aTs5pVeXt
         sY5cSsA58GT5dOqzBLqwX8yaDswYGn8ciRrAYM4GYNIOH/Pj5lQA31kBKaPEW3e5EJtM
         kA7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742585; x=1798347385;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7oThq2gnE9ovcfCDQokgGomMbg/JaFlVUi05GuhIYQ=;
        b=EX1r202TdeNcqBhUbYfBSGBheidUvLDEARQ0aYdm+UsEx+6p20PPVPZppdpsY1iN+B
         smkhWsIpaX6j6l+yTXC7ZIdFy0v3ef05tyU+hhS5CFytoJWeaSaaQ3qLS5hJJcq1HL9S
         wAirtVhqQPr8Ccw+xk/pzxGdsUd5GeftdQYrPNo8Iun39UWoPj7qiVhWRjvBnbROc+CX
         yjXGyfHm42NaFjT3E5crdkY651ustNViqyinh3p7MCFDOhaF+8pWOt4zqKCfmAgfr3ol
         QMEgm4K59MAvJHLxVt98/DADXCRmY821puJNy+gCodrms2M7jD1QETWflsNkdRWTl41u
         upbw==
X-Forwarded-Encrypted: i=1; AL+hErEkjAZ7hE7iUKFcvvUmQMhFC+P8wXbICdqrqzxTrtFBVYo+q4sksEL9s/au8m66LaBL+nK/xqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf1zOlftydeVUfUtg0e2pWRHAwogdKP/z8nVOFhLl1P/4jzvUv
	q/U+KXf8nVQkr3XD77YcZYI1zgOawGMRlknVItqwtKuB7sz5qDk21PB3
X-Gm-Gg: AZFdTZd6W1lmJLVWOAEf3cGMiDsDm3cZ+s/ZhoAJOrMxkYULvLBZd2KdbkomFe0IF8G
	IRSajFN97uwLLLTNG0ZKN88svCQUhgR57Mpe2IrgoxstAVgQjKteMceK3VCvvfjTcEOIUcqoiqX
	vjOTmvRN3u3+9HzmrH9phNZxTmIaXQQqy+c1tkxPZK/RDvj3sbjxcUDkbVoTnObe4O39gpyX4SF
	SakPjgm42HYG9C1CmawBSDOWG2pMOtzgsftkhHYmbt0uWNtPGvgqZ00cvSVBpt0ClI5KWZBW1Rw
	/GV7tfUn8sMuyy2ev5DItpMDgYpuRJdzo6LItJpRtlC7oMYrDvpI2Iwi/ndA3M9qzc8ZH3RZwrp
	gebRKFgixX2lcGWy13oBgbrPfb0DveUoB3DZzzUnJchUZfnKxSSihjA3b8H4wqmSPWX8R2Eamc2
	eyY7VoejtR059cmrKYg/wHgmgVF/iaAk87Tw7PUqnAXKVsB6JCk8SI8wOlrC5f0qkOJt6Z6Nx0L
	Gfeqg2hJ/Oe5QHu8hxGTyhPto+tiHgnW/3Gjq4MmPaPQv4po//pVUW06a+zqKQHo42NPRItJuqV
	zeIyEHoNtknt8wGi8R3OIojbK6xL9VjSF6AAmaZuo9Ojduil876uS+QE13uSsLDDvdv0/vDi9HR
	ehQAeesa/gZ73aBiTkemHIqlcRTZmUiyEDfDBRWHgRojdC2/kkltizYi3tegWw30p1rX9fHRCuX
	tGNYsqXZunnTHVIVd6HpW0vFixcgwEa+3XfQRVgjA4z2l80aVE77edrxZ3jrPjXuplzIVlKmhcm
	Btnq89mKG+BXxPGOcXMRIYT9oVRjvNHNLAi5Z8=
X-Received: by 2002:a05:6a20:4311:b0:425:6231:4bab with SMTP id adf61e73a8af0-42cb3a97688mr3619485637.7.1797742585169;
        Sat, 19 Dec 2026 20:56:25 -0800 (PST)
Received: from localhost.localdomain ([101.251.7.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm2679803a12.9.2026.12.19.20.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:56:24 -0800 (PST)
From: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	rafael@kernel.org,
	bp@alien8.de,
	guohanjun@huawei.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ACPI: APEI: Skip ERST records that exceed the reader buffer
Date: Sun, 20 Dec 2026 10:40:58 +0545
Message-ID: <20261220045600.71331-1-acharyalaxman8848@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <1797489674.0b8c060af88ab8d0@kernel.org>
References: <1797489674.0b8c060af88ab8d0@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erst_read() returns the record length without copying the record when
the destination is too small. Checking the creator ID in that case
would inspect stale data.

Return -ENOENT before inspecting the destination and keep the record
ID cached. This lets apei_read_mce() continue past a larger pstore
record while leaving that record available to its reader.

Fixes: f6f828513290 ("pstore: pass allocated memory region back to caller")
Cc: stable@vger.kernel.org
Signed-off-by: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
---
Changes in v2 following Kees Cook’s review:
- Return -ENOENT without evicting the ID when the buffer is too small.

OpenAI Codex helped revise the code and commit message based on the
review. No kernel build or hardware test was performed.

 drivers/acpi/apei/erst.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/apei/erst.c b/drivers/acpi/apei/erst.c
index b186f9de75c6..5624ea31ada5 100644
--- a/drivers/acpi/apei/erst.c
+++ b/drivers/acpi/apei/erst.c
@@ -942,6 +942,10 @@ ssize_t erst_read_record(u64 record_id, struct cper_record_header *record,
 	if (len < 0)
 		goto out;
 
+	/* A larger record was not copied and may belong to another reader. */
+	if (len > buflen)
+		return -ENOENT;
+
 	/*
 	 * if erst_read return value is less than record head length,
 	 * consider it as -EIO, and clear the record_id cache.
-- 
2.51.2

