Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433084;
	b=HQyIrdVSTgwsH7EKzX6YdGpS+TQw6a2tvXodI6nanS5xo2/kFF1117YKRms+gCQDiXs8
	 JTaWvkhbQC8HcnRVkpqXA3PJuDzI0/xjcAmfyRrlRW8U9KCHFQvC9w28t6+xOkknSuLRN
	 7F85CnPnMVPK767qN6qK30Gvz6NlPwU54dYJKNLplQdAP/oN3Dca18+iItoe0/NBWxFlM
	 RBdLx1nBPH2QHP3fDFrQ7VOMK696oklmmJ28h7lAIPp7lxzGa/9QPtcYAjFtnqGoV2Qa0
	 25LRljfNYipCROgdWJs1WhrZ4zwlJlNoRkPOq3Eu1MKvsvG4/Bj4jsAFw6zrqRdYrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rcYq0ik28gOEmoxzqrW9joZIP99sbf9QBVMQWLrMgHo=;
	b=qbmFnizZUAa0YsWdYPxcJb3r+oSNx7/6g0LsmEy8wf9cvj+3jGPsb0McBhArubFAf3ia
	 AYCtjUtHC+ITq6N6xbSJuw4p+vKfla5ib2x6YzHJ1pwGtR2TxP8C+3m0MtZBUr/zVnvJ+
	 t6XSkLDkmPcGORIaRL9e0B7Ev5WWPv5g4zqqP87BAeThJdZjzJakWQEoS5ASnLSCLScCc
	 SFPJjJt/m+VNsC/Tsomsb4RIqkGNtfcIYzCV/DwKNIzRcKz8xtGCwDy6FK/QuVFlh+n0g
	 hN5ZPw3XEGLIPQi1WFt7lNybq5pl8fWa1BAiJjVFqhVga+LXUmPSiecgoA9KOS04AVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd1+L4jn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26554606A33C;
	Wed, 16 Dec 2026 14:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd1+L4jn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04CD71F01562;
	Wed, 16 Dec 2026 14:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433083;
	bh=rcYq0ik28gOEmoxzqrW9joZIP99sbf9QBVMQWLrMgHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nd1+L4jnkYBuwkWe3fJIhXDzHmTOUwXGyOsiZfYHjUjT5jCypGnmmCmdqWOMEDtDv
	 tiuOLBKeWKUpst82ocS4hTKJYRqZO4UM0Q4NyMojlkml4aKWRox5xuFNtgEyZLrtwR
	 cdaRmFnbV4vrR5R/i22RLT0oD3GG7uB66eM3U+JALGe4UBH+O1668S9pQnUZBUEfR1
	 dVnXH5H/VZIYgKaRaYOHaQmJTrhpTBeSyoVFb4MG/aEiAJitJZDTpB00U2cf/hwuoZ
	 /RV6dpaucDr0Ry2+dxkfbKlA0t+JJBY/0RySk9KauCa0AZ6y4lxD4k6iSGTAMC3n++
	 DuMpS+e7ldtNw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Muhammad Bilal <meatuni001@gmail.com>
Subject: [PATCH v3 07/10] platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
Date: Wed, 16 Dec 2026 14:55:49 +0000
Message-ID: <20261216145656.2305738-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

yogabook_pdev_remove() calls yogabook_remove(data) before
free_irq(data->pen_touch_irq, data).  Because pen_touch_irq remains
enabled while yogabook_remove() cancels data->work and calls
device_reprobe() on kbd_dev and dig_dev, a pen-touch interrupt firing in
that window can re-schedule data->work concurrently with teardown and
unbind kbd_dev or dig_dev again after reprobing.

Free data->pen_touch_irq before calling yogabook_remove(data) so
teardown runs in reverse initialisation order and yogabook_remove()'s
cancel_work_sync(&data->work) drains the work item once and for all.

Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
Closes: https://sashiko.dev/#/bug/linux-5a6b0327-79af-4117-975f-cd362aa3feca
Cc: stable@vger.kernel.org
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Hans de Goede, Mark Pearson, Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/lenovo/yogabook.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
index ea8173200ed2..102f078f168d 100644
--- a/drivers/platform/x86/lenovo/yogabook.c
+++ b/drivers/platform/x86/lenovo/yogabook.c
@@ -524,9 +524,8 @@ static void yogabook_pdev_remove(struct platform_device *pdev)
 {
 	struct yogabook_data *data = platform_get_drvdata(pdev);
 
-	yogabook_remove(data);
 	free_irq(data->pen_touch_irq, data);
-	cancel_work_sync(&data->work);
+	yogabook_remove(data);
 	put_device(data->dig_dev);
 	put_device(data->kbd_dev);
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

