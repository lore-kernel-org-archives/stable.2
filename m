Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914578;
	b=veOgwfiNtTx956wcMp//iIXVGRVe2U9p00/jrAO4q+CwFStVEC4jlh2Czd6sv3V08wIE
	 X6BM/zFGVjj8PfFy4qTt2C7bwdxKQg0gdkNg1XyofM9TUWL2PVtsoxZLKQXuJ538vxwa+
	 nitxwmYdjXH0SloLHgGIqhXpESJRzD5rQtPam/3Yb0tvM3EVDUQF/2I7cwyjnW+/I/Zj8
	 twS0zMnlAPtkXED2g3L9dDkBODDpNL22nCfIfGxTiflOGUeWw26UOCLAQkZrwTmwB/M2t
	 i8CZchpZnFhKhPDGbVV5yNX4UugIkSG81d/jdVQ+v4uMFA47KOt++AZLSGFCv0Aaa7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CrWZTTocE871JPWu9uQ8uP5WuZOgnh66xA5LsJ6pYNo=;
	b=TdDT9BVtYrIzOr0J8w9mYBDhP8r2/BZ+RgHNEngmIlX6n4u9TiELsutlCEy6CbBDHskN
	 SZFFdUIUv2q9F8o30u+wsC4wncoZjsEs7vvoTfkEglH5J6BKJ5gXMyoDAWYHk9Dagn/u0
	 2CoUMkzOpbeSEy7NAgDVq05CrcCyQRsevLvv7j+hTp+mkJSC8S8JdplqjirMDti2GfPsf
	 MWgA/oBHudDC8j6ZMHMaQZZgmXC+P8wGm/4AsUa4DF9phUuJ7OEBbnslTbKedqSOI4f1x
	 OynzTJ8iE4QjdwqblekHwAVc6EEZLCTxmLE9A93YMHHZr6UNDg07MJmYzukC0fQXzpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gN9pl54f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BF9606A325;
	Thu, 10 Dec 2026 14:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gN9pl54f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D231A1F00A07;
	Thu, 10 Dec 2026 14:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914578;
	bh=CrWZTTocE871JPWu9uQ8uP5WuZOgnh66xA5LsJ6pYNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gN9pl54fiB5FnARTpJxpAaqad2WfwdXsySfF1ngsYO5snzrDFQ33iOCLLp971XW2B
	 E8lS9QbfEjExSgZo0vnbJHbv87qhlkxbeSj07EuxtDqCkGg9MGzhP58HtGQ0pl7W2n
	 poDKZgoiiAyu3+1nATb6+y1aLtIfj5unVFHnGfWgSEvXzpctawJAWtSZpGO74dnp+G
	 7aH7feuvYiSYtH4ktUsKYF9Qg8An4KkwcaPE3IRs37Ls5NmVuJYeQctiOgihad9Wbg
	 adwMD5pOQ1zL18KIaVCjAxZ5JKzQy4/371NrrmDbctta/nhs8RCxOjlSybCD//D7Q8
	 iNxhI3OsHSLXw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Rajendra Nayak <rnayak@ti.com>,
	Corentin Labbe <clabbe@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 8/9] regulator: of: Guard against NULL device_node in of_regulator_bulk_get_all()
Date: Thu, 10 Dec 2026 14:54:23 +0000
Message-ID: <20261210145513.2606807-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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
therefore crash with a NULL pointer dereference.

Return 0 immediately when np is NULL, matching the !CONFIG_OF stub and
the empty-supply case.

Fixes: 27b9ecc7a9ba ("regulator: Add of_regulator_bulk_get_all")
Closes: https://sashiko.dev/#/bug/linux-626e95b1-6ae0-438b-95b4-b7a96b2fd27e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/regulator/of_regulator.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/regulator/of_regulator.c b/drivers/regulator/of_regulator.c
index 81d4f8b6458b..0a316ccefaa9 100644
--- a/drivers/regulator/of_regulator.c
+++ b/drivers/regulator/of_regulator.c
@@ -947,6 +947,9 @@ int of_regulator_bulk_get_all(struct device *dev, struct device_node *np,
 	char *names;
 	int i, n = 0, ret;
 
+	if (!np)
+		return 0;
+
 	/*
 	 * first pass: get numbers of xxx-supply and the room their names take
 	 * second pass: fill consumers
-- 
2.56.1.987.g2ec0ab4260-goog

