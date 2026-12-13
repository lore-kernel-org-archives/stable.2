Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164227;
	b=jD8KT53Jvk1OnXvLmeSEjklqLVFH/hkJVxyKFrea+uQBEDFY4lW9mb+czv6Z2lLFDY+E
	 5JEsii0NnjY6KU9UVte0Zg4tv+UjTv1in/MTpDaktCZjZ/1D0huzgq1+o1+SMQZi2H8ZK
	 Iv4hUqAnwRPIUUZu9p/DRzJ/gY365YxQnzG7Fy3SyxU/j4Qemfmj/7aZqUGEA90mTrQiZ
	 Dg+WWTXPC5BOvQyhV+fAt7DQO6KRqjR2KbzOEjXH9BuS+kKudICnRZ3No5IANp/ox4TrD
	 SvpcCGczFP4Ip+OfuKNX/HIq/1se/BT5IeCmsY3q+bqh6zDqWH/NaYQbshvBhmvTv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
	b=APOuRFn7O6UcrSMo7/ZYWBoQf6lTiouBUNURZpZygx8/RAq/6GkOX7kZFNMcGCrFztNQ
	 XFlNHFmupc9sYwR4VeGpVJmDZJusZxHUMVVzDxOPQ4NtpdXZCTN+CdmdZuc7HVv4pkBn4
	 YkaF8qxftk/gqibUk114YRyDirDCfeBP8i0PzE7SAUNJgb6ApqYOwiC00dt+yotDpPfCB
	 B+4Qeh6yVaum2niBcIik7W4+4klSmMgi0fFleHhkri2vTpUi7VQTB5AYru7n1XCrbJvHv
	 e9rwsHotEUvVJXPPrt6ysMDIG+sTguEaZ4PGnSlCDM3VlFdBfX41UjYK0vnERnGf9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFTQJhaV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DC4606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DC4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFTQJhaV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso3552154eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164226; x=1797769026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
        b=DFTQJhaVk9xTSvyJ7SAmgU7iHhz067MXeiOcAlxZK3CY1mf4JsSdm/WlMJ7jslrd7Q
         6Vj9u8TZM3yMXuYm+LxM3O99Q69WN9gAv915YI6OCoytNxUakffx5Wo1kXcBMVNQFroA
         x9ABi1kcDCfByn/JsirnehmhJy4NIYc/1XEV8e+hYNgSqa9dwfzkVzHlpkoSBheSufZg
         kmCY63zSL3XBcQ4K8aJjYKSlAkWC6QCWs9+c5VbO7WCnn38zvpHXMFhjMfz+htjS43sC
         f+3ZB/efDF6Y/KCL0/K4jwQ4eQyDgWxjROrn62x5zZe/caIZ9ZCKXEDoCpyC5DxQT/jW
         11Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164226; x=1797769026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrYlOmIoepI/RXnCw6dY9S5gDMGiqAlDXpYmYUxnRSI=;
        b=jLU+bGfRcFX+BOleHgs1ENGE+CouwXhNCHhn4ABjL6gGdcF8I/nzzzlDdOtu3m8TZo
         adVhBG420Ev76GYvQ44ydcZEHJSlNYiH7E1iVOH1djfa4QcBtDMiahJLX9rYZkwqfVob
         Jsw8BTi/aS4f7wVCP3dhzDSLaeds4ccqMcNDE03irleA+5hdC40s457AMSltcW1UvW+a
         tO9GUsTLTAikzxkqJVVmdQi/CleWKwBUY5NcbrBcOAcRstH8CA3AiCIz+QQBvRwkrOmK
         pU55rc0hahDKzH8mK4G8gkQ+78j6dE2NR3wz97ki9aQIcIryYfzv3oc2Bg0NFERD2Dl1
         hyXw==
X-Forwarded-Encrypted: i=1; AL+hErHTBgP1Ge2sz3cQO3zgB6r5l2HSmrTG+6XWXsGVz9EquEz/D5zKcf+sbPSahnYOV3oVD4rQdUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7VgklaAmyyfUrQkpitMjEUZnqapxoJrL3hZfogJo6r4bbqJYX
	z2NVPu8YA3MRayHLkSDqHnMIvvJwVITRXI7/Za2kP0W3PogTZ1/aLStm
X-Gm-Gg: AZFdTZdl1atVoWvbjzZbqTewujJtCWq7MkeqIe0y7EGnaA+xgBnuTxaONew4/imISVt
	mpiVFayp4ldX/rB4oC167AbV/AtOyuuKRmFX9HuogWaB3yJztZ1KZhqo7pnPeqhybwI5CLFcCMZ
	guxZshdkjNmcjKSXkv5XwOEexzavqFLAU3A3sost7BxFBtECR43JQCU3bUfr+cmtpZQJJO7SqOX
	vJsjYx9Jocro/qWpor8I2bUx0LcGsDwRVh92k77cG+Wv8pe4HgKGlC1zlUB2eAeuvx8Vgeqes9B
	/Teo7LaepOhvIjT3qTHD3x6H1Pz/4EsTExetagX5JCLP92Wq/ZJgMOZytMrk9wkh7h07EgAiarr
	NY3571QclRzfKHcAv2G8kmX94jlhn5YujiNLZfyun+3JIpuemOYnkyr7PA+9xx+YAWn4NL2UbnF
	haEhJE88Yn2NJTzWdzATlm9OsDdbND8cOqgPf/LWOp3jEQ1VZhlGXTzAdRab1xeQBMCixpOS0gg
	1TXNQ1oSNu7ioThURtRSI1vW9I0xVxcsbV0xmmY1tC7gZ2q1RTESxXhsJwelOuRDhXeq4COBMRa
	wGVZ5ZEe28UD8rfHTworOokuuotx0aXeVRy65+oHyRs=
X-Received: by 2002:a05:7300:7b81:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389fc97a3c3mr3513011eec.30.1797164226564;
        Sun, 13 Dec 2026 04:17:06 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm17299630eec.9.2026.12.13.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:17:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] usb: misc: usbio: return the error of a failed control IN transfer
Date: Sun, 13 Dec 2026 12:16:28 +0000
Message-ID: <20261213121629.415179-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121629.415179-1-vineet789thakran@gmail.com>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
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

usbio_ctrl_msg() checks the result of the control IN transfer with
"ret < sizeof(*cpkt)". ret is an int and sizeof() a size_t, so a
negative error code is converted to a large unsigned value and passes
the check. The function then goes on to parse ctrlbuf: usually the
header check fails and the real error is reported as -EPROTO, but if
the failed transfer had already written a matching reply header to the
buffer, the stale payload is copied to the caller and returned as a
successful reply.

Cast sizeof() to int so that a failed transfer returns its error code.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
    stalls the control IN stage of every request: probe fails with -EPROTO
    before this patch and with the real error, -EPIPE, with it.

 drivers/usb/misc/usbio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee35..ca3ec1473253a 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -184,7 +184,7 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
 	dev_dbg(usbio->dev, "control in %d hdr %*phN data %*phN\n", ret,
 		(int)sizeof(*cpkt), cpkt, (int)cpkt->len, cpkt->data);
 
-	if (ret < sizeof(*cpkt)) {
+	if (ret < (int)sizeof(*cpkt)) {
 		dev_err(usbio->dev, "USB control in failed: %d\n", ret);
 		return (ret < 0) ? ret : -EPROTO;
 	}
-- 
2.43.0

