Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=BERaYJblk4VNr5uJx/rc+azUpNKBUoDDcKQpE0ofVK29NLw5xVrTH0QvaYaVCR83nf1e
	 D1GYy89NznC7RKkKfkm8dWF8YRghjpfqSk7HL+1PS/OQ20Hmc0V1+wi76Kz5j+snDJKDF
	 7XBl/tA/9ee3ArlUPiwH/oJOl0mnEUjLHbn2sa+aLIouSqlPEyHKP2cq9/Oj0xQBJCjY3
	 cvvnv5IFvHNWajAThpqA4CffLpD/5dDIhOtti2FyKZaFPc2wZW4SKY0NoWz67DTCTcGLA
	 hLj01/Yw8jFf9ccqYf+cwZHJ2WIMfGQh1sg1dYpo2lc8KgDfMQqVYlmgdlAcDKiPlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
	b=krTC+rsh8D0nPLsdKcC9TX/egtDhtaFjfl2axIU/+NbPhUnDKaCs96VIvahPmssOL4mV
	 XGh6HrwkQpsq6RiGDkXDnrzeXdF4MyRLZqgG4Fv6Z/Ig3Zxqth2ISOrNzL68jfBWU1gEm
	 IXlU8renjfxTeN7CR/cowzqDwuqSCnRTGz0nyJ0QkdGJ1OEAeUZG2j67n1rsww7Obnxsr
	 8uknBVBr9IiuY2Oh1O44yREtUOkGBzzcqZgwMvcUjQ6n+I8+mSFK0ETX0vfImNN5Eo0Xk
	 ExB6o2OTWrTzIKKP41R3KF7IzBiaoU1a9EiiN6+56d4QEiwSMpjiA8KtMA2AbmmHL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF3606A686
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DF3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5503064f8f.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533745; x=1799138545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=aUJE42YFg4EFS8Kx2Ulwg408q/UIb81k7njF8nUTn4SJnDtWkY723IM+ZkEZ2gpLw9
         ZlkqbRuMX3k9FpKFR7pRycK1j9JtklrK/Vz+dN22rPiMlI738fmaAOX+eoEdM37CpEkz
         N+qldkGZr0JLkJFnP6cZqo6Wzirjvzwb8ulWRD1HBaEMDdYcqWwK3Je93OPQcFRjvsRh
         yduEiOfmJCUGe2pl4vlhedRwEgFjv9STIlI0EC3Nr0uvmiAX8oHhy3LlsuzsWdfmTT+B
         JQ2SrNeGxGgE+cyu03Nat2V51bED12CJIJKpADUwNgM0zI/19I3bErAaBjBFH2LCtV5s
         wdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533745; x=1799138545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=NmjKUpcifujQfIZYfnhdg2OLdgyhq0ndXi4Oza8aj2w15z2C8g82Nyl9/jiIFtEVHJ
         1Fv9wePq10XV6KyfvupKG52wjbD+pPwt3z7tnFTKv4jEmZE5xQPhckDgYLwuZWsQZmL+
         vZ7ZdKlB/40YEvNOql5IaBa2wJxbEnXxPSlxmzW9e6jQs6KmnwES8UqWFtDs7Ugaw8XF
         WaVXW+NsT9beovKPa+gCLYUrtfr3PX3bxvqXRdUc4hSE1afQA7Gl5u1NzsVJHeS7J3p3
         kJs95A53YBK776qyOuq/FV9Zvks21S6qf/aixlJ1G0D0oaf+7FKcHRESf1ZtNqclT5kJ
         EGGA==
X-Forwarded-Encrypted: i=1; AL+hErF73Y2KiWAM0W8DTkWhq5DTGQAm+SUnLiTr//qgkuvGXO3HfQHCpisipO+heQintJr8mT2O1rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJI9HIlbtSZwj5eryb/UPxdTKhB/wm8ehdIXcLJ14s+ykDc8F
	/YZiOj9v7u6nO//+tw54wkOTQT9dYvhYGvtDGXwU8CRJrwJF4ouptYTMw9cstSYFUWg=
X-Gm-Gg: AZFdTZcxgmWQmagFYRXjxha/8ufEi/v3Who2hvMpkXVE6pOMQ2fBTut2fG8wSYhpqg6
	P8pQMUsyazXJwAMyC2RufPw3khXvnaac9oab7BfhZBwRG6W+aKDP2mOHrYQnErmycHyOptiO/Io
	EzlsKkpDdlniD8eFNa3gARbIyXCaXkf6xmNPwLw7XA1Ct82Kx70lVpQVXMWgVRD4rDDd0eNCizt
	h+JMcRI/83NjwuH/20kcwXM4kiEP8PVJlpF6GhJBNTwkcMidbA4ibt/gr4b95WwAXN/axGinKrX
	5I57JYIhnh6lWP3yB17u7pjfRaH8Al2yTHMyX51uOZcSINJNvv+mqThCO3r+NJ+KnBc4s6bvYCp
	mmt2EQsgxr6mZ6etp71u9KKB9fi6d0lsSFKQT3TXOzvdidcVX6bopv9c5VDM6w2nBCn+57lqATr
	5JJjBRSIUHzEsGaY76XybpEUW6yNgtnH352/PznQJ/ULoXEMBwYi2FnPHx5fqwChV3gqam7dHB4
	xUPIy6ToCs1c2n54TVc42ayJme/JePeYkA9yYcx801u7TPR1WdKyU/e4DV4cf0yZ8TZkJxd9JUS
	ukqIfaz/BfCq00ZUXJm2MhG1tcfqQkQcGhvMKAYu5LeuOcN8Gh1qq2W38QSsqkropLkq
X-Received: by 2002:a05:6000:41d1:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4f00e1d7096mr34238839f8f.53.1798533744853;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] crypto: engine - finalize a request that do_one_request() failed
Date: Tue, 29 Dec 2026 09:42:25 +0100
Message-ID: <20261229084222.252318-7-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

When do_one_request() fails, the request is completed but not finalized.
Without retry support, cur_req still points at it and the engine never
starts another request.

Finalize it, with BH disabled as crypto_finalize_request() expects.

With amlogic-gxl failing one request in five, 10 of 20 requests never
completed. They all do with this patch.

Fixes: 6a89f492f8e5 ("crypto: engine - support for parallel requests based on retry mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index 3d07dd5de4fa..c644e20ef04c 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -152,7 +152,9 @@ static void crypto_pump_requests(struct crypto_engine *engine,
 	goto retry;
 
 req_err_1:
-	crypto_request_complete(async_req, ret);
+	local_bh_disable();
+	crypto_finalize_request(engine, async_req, ret);
+	local_bh_enable();
 
 retry:
 	if (backlog)
-- 
2.47.3

