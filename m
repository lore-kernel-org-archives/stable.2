Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721192;
	b=wnbpw46t2qLUaUv4Iy0hL0gR/RM4YkvUJ/ZjRg7kv2ziXq5/L9/XNW4bNp0a/zT1Y565
	 qZbQClJC2C35Y9W5dwwiG1q13XFS7ce7mdyE472fNoJrkbZV5Qs2uyOWsf4GBkYbUmCAb
	 3YiL4w/W5DOu5YOzPyCcvUNogbP2mL9eQ3WcClO1QMyOkuhC2vniBY2iyDUbrztXsm1lz
	 UCgpoShnt77GVpdXuwP3Uguv/phivOWhaX9hjl73OmWPeR1eN1OYLS3CWt/kJ8movG97w
	 1hS+ZCy6u/RUdr0xfxrIcfddd4wxt1mlyjcmDLHlqBpE9303BoeM6XhcgeK1Ye8PjUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
	b=NBnisbsX6hjgGtZo02w/CVgWPjuxlzCj/I8XFa+yKoxzDOKNDkku1y/LwsBSJUcY7vF2
	 x+SmO8AbaXDkFJaXtZxDPOlgA8NyQnVt6fqMJpB2uJ0UNd4Zz9WPDx7iVc7zv/ZCv1zJq
	 LHmFdSf9pRyFK2DHwfH4rHe+G2yQkdQCm/BNnAMhSkMZPtVJkqd363cXFSHw3CatAJb5R
	 tyTo3RMss2SQucq40bSN8hqUBIeT6jGm1sdO8lNV5fhIwYFx6TVUQu9vh3ioViyz8Tme+
	 q6Ibm79DB+TxOEIfHLmk3slvjWbqQ5y8mereotfLt55bIno5XIIY0RoMO3T357Wq8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFDD606A6BF
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFDD606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a89895a31so216659566b.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721190; x=1799325990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=j1D8gUWB1lmwG4RAfIPf7Bz5xFjhob1cUt8mpTiK1MA6w5PN7vvkm0dBcfikaTVICk
         AxtVRQMsm4pknNfWdAdWxZJA9XKP3Xhn788xSPFCKxKKe3NcEVCGmagsZZnJtHYG3Vkk
         AjCB1JJgrQTDyD893ARRAr7DozGyrJ2VeDTZqeAyveOd5n+OPa4x1Vs+KYyhT2jDsiGK
         odOCLdC+boWtMFIwDP1i9ISLqcndasH20zTOW/AfmA60XG+8EZgrm3sLXdNC/YOY6g6g
         0QQzxKdyQ7xQDXSzr/EypWBXfETZtamen8niODbMIeUvK5Ij9OoSFRjxgzMIDkl1Fl55
         nrjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721190; x=1799325990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=zIcDWh1ilv+Zu4/GlEfzwj0uR0EffoMejynsm5N8HvCoQ+ecUz8NmDf8UYTVUQ1Ell
         8/seEIp7WV3OP7vu92vTadxLX4cmnA1hQ/rjIdjkdCuKEj4hNzlpbn1J2qZvrFfJSw8a
         QeZtBbefv3fM8Gknxtwt6p8+MtuI8ARrlsn35FQcbxP7Ljtrn2ybb7jHk5EPxZo386K6
         y72PN7dcb91vr9LlOmfKB+DmXCW76OAsKW+SFrRjxuCkLN4XJ2IR5p/yQh9g/yYqesWB
         om3uC4UlVrjezorCg+kBVIcoA9o1DqmT8ON5GYTCZY8YHBPoGv0IQugVX7yAvmyiMrzw
         3Psw==
X-Forwarded-Encrypted: i=1; AL+hErFLSgN43gY26o+3sMymChrhjPQTrCqv6qI/L/WmaJuhktlxpik39L+1HKjQS+grq8xTq/DNVU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD7HvgKX3lVL0tt8ZcwzYym0Ig5jePk0CHlmAjpZAFiYiAC5VG
	X9td+hfx0XNiHeQd5udoUwSEgdgpnlgpzhrHijtt/bEhx57YkghM2/E2cPXPtVbE
X-Gm-Gg: AZFdTZfRBACOH8NvUin5XooMYXK0Y9O6OTcj745pvGRP+xMPbFijOqOYnxNONuBeMH0
	JK+DsXF7RMkynf60beE0toybcDrx0MVvL/nsRQEumajjohD/2lf5Mj3prKw0Jpwoldst2xvnwbp
	LV5OvTwxXV8aZ4KaI7SFLi5X/EThLHq3XlrCw5Arx3neMP6wsKg8lR81eQi2gDjb8CnVNbI6Gvy
	PePljWgu7FSxJE1mX1PkGBilqCBOE5BlU4PpZ8Mn586z6VfMA7/QwCiDPF82Hrj0jVAzk+GI2EG
	zdyXL63ihNJG7tlMpmvH/I0kitbwfl4sky3Nv4QeHMHYNe9WH6qF5xq75gQP/Baho+K+lmQiv/T
	1/GeIczpIk51os4XVQH7Ta7JuyQbzse/kVepjRACYj5NhL1kWTQo9zIAHqjeqzKGjjeTCR2FkzM
	v6WV2Y/tq0DBafXoO682O/nD/Ksu+7xO2FXAON/7whIkvK7Xb1xx9vfJjV1ty/9ZuEI2e2SDYsy
	cn1PRFvOLM51mdoAiwTuE+KBX9sRgZKPH5XuRp3zlDlSfOH9qTh2MRN/iVfRy1TnVl1/Qr/u1mV
	QYU8HP2oJ472ZsJBPzaYhCqEPRNJE1rTjkzhkYsJj6BkJyMw9l4zYCOwWH1pRzTl2B1PfphzXFi
	L20jOVoNvCWYNrDO5
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id a640c23a62f3a-c59ea957a55mr1676531266b.48.1798721189980;
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/8] alpha: clear the trailing bytes in __clear_user()
Date: Thu, 31 Dec 2026 13:45:29 +0100
Message-ID: <20261231124614.1639465-8-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

The non-EV6 version of __clear_user() clears $0 before using it
as the byte count for mskqh. With a count of zero, mskqh leaves
the loaded quadword unchanged. Even a one-byte read from /dev/zero
into an aligned buffer can report success without clearing the byte.
inotify terminates names with clear_user(), so a reader whose buffer
is only 4-byte aligned can get a name without its NUL. GENERIC
kernels use this version on every CPU.

Move the clr past the final store. This gives mskqh the remaining
byte count and preserves it for the exception handler if the store
faults. The separate EV6 implementation is unaffected.

An AlphaServer 4000 (EV56) reproduced the failure with /dev/zero.
A user-space test of the assembly found 63,448 mismatches in 72,768
calls before the change and none afterwards.

OpenAI Codex found the problem and assisted with testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/clear_user.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/clear_user.S b/arch/alpha/lib/clear_user.S
index 848eb60a0010..c0edd86de244 100644
--- a/arch/alpha/lib/clear_user.S
+++ b/arch/alpha/lib/clear_user.S
@@ -60,10 +60,10 @@ $tail:
 	ret	$31, ($26), 1	# .. e1 :
 
 1:	EX( ldq_u $5, 0($16) )	# e0    :
-	clr	$0		# .. e1 :
 	nop			# e1    :
 	mskqh	$5, $0, $5	# e0    :
 	EX( stq_u $5, 0($16) )	# e0    :
+	clr	$0		# .. e1 :
 	ret	$31, ($26), 1	# .. e1 :
 
 __clear_user:
