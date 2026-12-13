Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184168;
	b=mtQ1bpyPWtXsbHripnb64+XrtuSsW/28WneIK67WJtLeHiWGQn0DvFyDGXFNic+zKF6h
	 Ty6gOsDM4BrFlvaqE5+wo0SITHfVsenXt20iC2gp9Gf7laLJmjvowhw9WHrfR+BycfvlV
	 WoFJA4NH5TH9mHqs5vGtJ6BJZXvd9sZQZ3PfQKjLEWsBtHtNIk0SZRe8lhc9G343hzp0P
	 ZZvNjWxkWznUuX9FdYhEV9KUO9w370y+bpVFGw/zb6hdO1DpgMrjCnYneKew3HIBxBw20
	 59YFXkMgstfUT0N0XvrSbHKS15QaU5qsr9qw1/5KbyLIiej+Onek0ezy1oc6Peeq/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lWZVV6HKo7WC1XTuPI/Kp2yZeamkqhJyNdq9KwZMwfs=;
	b=WsKFwpn5D+j0p42ih8gYlhWiVLIIeprWSUOiLcWuxVhJiwE8KY68pq7WqqNUXrAG2TYk
	 C7gSPipf5hY9ta6KjBQppEVL6PDEmsr1z1+Cej4wXWBHmdsxQlUpWt3+zxiMGr2orAC1y
	 v8xbFv0d0YggNZScV+klNie0pZP3THekG8QlTnyV10XbQLpz/uzP76fFJm47me5zwbTqD
	 GHn0fiZdp99JuH/pmOlr6x5U0K4ZVUBbJFFucKqxcElBuOlT6BOLBAifbhhRO+oKR2PZY
	 RugkecXt/vOAkkFgHpdjKShwsj1uz1ZWPY9iQmclTPOz1KH8ePXukZFNMVeTugACAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX3OKMN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABF7606A327;
	Sun, 13 Dec 2026 17:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX3OKMN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CACE71F00936;
	Sun, 13 Dec 2026 17:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184168;
	bh=lWZVV6HKo7WC1XTuPI/Kp2yZeamkqhJyNdq9KwZMwfs=;
	h=From:To:Cc:Subject:Date;
	b=OX3OKMN60owPkkOwOoZaXxghZ0tbB3PqV2NU018Q6F0tvZwkGinBaL1OKAJ/KRLBM
	 ulB5kKfvTRWdj1KVGh9JPZZcKn4IkSPxk+0xAlWaHwEeFvheDUtCgAN426v4EuXzBP
	 6AAWbHNfnP+GzBlPFt+Izy9KnqU03nFMjWllb083P/REuTUmQaRaylhKFlris0FaRv
	 FY9lv0pA5gxvDJTxoN/q2/tHtgHzZ35TpitvvKDNJ52Fzt8uW2NRxmA4UxLc8jCFwq
	 yOWyicnjLm/5LoSRDbIF7BaEMJ5hjfIADxNBa8xuYlzFh5YJPoBV87HHSr8YP6cywL
	 SRyb+TO9gHC6Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Rajendra Nayak <rnayak@ti.com>,
	Corentin Labbe <clabbe@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3] regulator: of: Guard against NULL device_node in of_regulator_bulk_get_all()
Date: Sun, 13 Dec 2026 17:49:03 +0000
Message-ID: <20261213174924.3599594-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

of_regulator_bulk_get_all() passes np straight into
for_each_property_of_node(), which dereferences np->properties without
checking for NULL.  Callers passing dev_of_node(dev) on non-DT devices
therefore crash with a NULL pointer dereference.  In addition, neither
the empty-supply path nor the !CONFIG_OF stub initialises *consumers to
NULL, leaving callers with an uninitialised pointer when 0 is returned.

Return 0 immediately when np is NULL and set *consumers to NULL on all
zero-regulator success paths (!np, num_consumers == 0, and the
!CONFIG_OF stub), leaving *consumers untouched on error as documented.

Fixes: 27b9ecc7a9ba ("regulator: Add of_regulator_bulk_get_all")
Closes: https://sashiko.dev/#/bug/linux-626e95b1-6ae0-438b-95b4-b7a96b2fd27e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Initialise *consumers to NULL on all zero-regulator return paths
   (!np, num_consumers == 0, and the !CONFIG_OF stub) while leaving
   *consumers untouched on error, per Mark Brown
 - Submit individually per Mark Brown

 drivers/regulator/of_regulator.c   | 9 ++++++++-
 include/linux/regulator/consumer.h | 2 ++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/of_regulator.c b/drivers/regulator/of_regulator.c
index 81d4f8b6458b..3425fba2868e 100644
--- a/drivers/regulator/of_regulator.c
+++ b/drivers/regulator/of_regulator.c
@@ -947,6 +947,11 @@ int of_regulator_bulk_get_all(struct device *dev, struct device_node *np,
 	char *names;
 	int i, n = 0, ret;
 
+	if (!np) {
+		*consumers = NULL;
+		return 0;
+	}
+
 	/*
 	 * first pass: get numbers of xxx-supply and the room their names take
 	 * second pass: fill consumers
@@ -979,8 +984,10 @@ int of_regulator_bulk_get_all(struct device *dev, struct device_node *np,
 		*consumers = _consumers;
 		return num_consumers;
 	}
-	if (num_consumers == 0)
+	if (num_consumers == 0) {
+		*consumers = NULL;
 		return 0;
+	}
 	/*
 	 * The supply names are kept in the same allocation as the array, so
 	 * that they share its lifetime and the caller has nothing extra to
diff --git a/include/linux/regulator/consumer.h b/include/linux/regulator/consumer.h
index 0b83acc015d4..e67c66a8070b 100644
--- a/include/linux/regulator/consumer.h
+++ b/include/linux/regulator/consumer.h
@@ -718,6 +718,8 @@ static inline struct regulator *__must_check devm_of_regulator_get_optional(stru
 static inline int of_regulator_bulk_get_all(struct device *dev, struct device_node *np,
 					    struct regulator_bulk_data **consumers)
 {
+	*consumers = NULL;
+
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

