Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386836;
	b=wehZHW0RDLPv5b6PF6TZeKF2cxIP2vWPd928EPeYqg9ZS9UmGVurAPKqtiqarHTI0R76
	 6zSpt1WzoLMxRv3LrUbQyoA9X0A87rcNH+imjj+e3ghsXRebguZHR7m5evgzNDR5Zlu7B
	 ws/eKwMVs1DuHrvG0ERgNQovXfvoTuVD025qvV42axgqPcdZnCsFgbbeO4wN1OUo0AVfk
	 JoC4UvCvfAp9UU9BSU/IcaBcliOxxZCxFYMZInC4HIh36Ea8i2TfEWOqpL3gPLkWT/NDH
	 evpzrPFRKkCVY8oVZjwc1CwNLf1m56axh9F+5yb4s0JxK7Ygx8qxyA3ulBTbT0J1vSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CZHbphYuNwBqcEUJBuOLmbFv7TiIMGN4ev4AGEsmH2c=;
	b=JNOjV0VxQLmZ09YaXKr7bjG2aSpbhR75k+BOj83EtJaGcN0NOQ6+kiOqNL39v5p0W790
	 dGZfOI/ujqh5v+DSk4n6AHNpvmQzo0FEJN+kYjZdBGOzmxjULAdWJBRDB0LXmlvMjo2C2
	 lJGnq2CBsyMPdOyAKOfpr3Awsa7i627W99Gh+L/mAR2o6KrSxgMSLM9xSkUTXEqCirKyw
	 V6IAm9uQm1rR1aA4n4QrSqCctzfTg1YSTOHe2iBFEtUJ4gXTkJ2HBHi9CxZV9yPSw+8Kn
	 sw25L1UanswQr1rxNPdL23p3p7j55d5+qyktoxw9cyMzed65NamflWn9dPUg4Cgf5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWyRJa+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AFE606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWyRJa+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB471F00936;
	Wed, 16 Dec 2026 02:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386836;
	bh=CZHbphYuNwBqcEUJBuOLmbFv7TiIMGN4ev4AGEsmH2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RWyRJa+m72YM0INdFXwvoq2kY2lpqXOUujUyX4MiodPjUfS7MtaeKA2fxwsSU5/o5
	 tA3sbGVIjJWPQey9tAjWZpALUUCroLwN4zwEHMMtVJwQKQY529MC8BgK9AlrnSYTfw
	 xOGUx4GoQnmkZCDtZucVVvgdr/AG6Da7O3HpmwAjRi1tHtKUrgJkqOPQ+3cImGRVqn
	 BKfxEACccQzWkmXInZfNgR4o1ilDhgGkyxRG5pjAA4JYVhaYufY3G+2YCvHlr9lZwr
	 UQ3lDIhCXTumrirR7wYTo7Q4MDqMzHnHYeYL3Flla5U7E/Dreb8tpJflCxUVRBVjhY
	 wHS8eq330wQtg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Markus Schneider-Pargmann (The Capable Hub)" <msp@baylibre.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] tracing: fprobe: Remove __packed from generic __fprobe_header
Date: Tue, 15 Dec 2026 21:07:12 -0500
Message-ID: <20261216020659.1505835-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121504-punctual-crock-95a5@gregkh>
References: <2026121504-punctual-crock-95a5@gregkh>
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

From: "Markus Schneider-Pargmann (The Capable Hub)" <msp@baylibre.com>

[ Upstream commit b20c8177092f3ff4804e0271e3fd338d34e09097 ]

fp pointer and unsigned long have the same size on all relevant
architectures that build Linux. Furthermore this struct is only used in
architectures that do not set ARCH_DEFINE_ENCODE_FPROBE_HEADER which is
set only for 64bit architectures (apart from LoongArch).

Both fields are aligned on these architectures so the struct with
__packed and without it are the same.

Remove the __packed as it is unnecessary.

[Masami: Removed Fixes tag because this is not fixing any problem.]

Link: https://lore.kernel.org/all/20260428-topic-fprobe-packed-v7-1-v1-1-9abc9b866b4c@baylibre.com/

Signed-off-by: Markus Schneider-Pargmann (The Capable Hub) <msp@baylibre.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fprobe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index a236baed157a4..6b1b832e488ef 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -185,7 +185,7 @@ static inline void read_fprobe_header(unsigned long *stack,
 struct __fprobe_header {
 	struct fprobe *fp;
 	unsigned long size_words;
-} __packed;
+};
 
 #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(struct __fprobe_header))
 
-- 
2.53.0

