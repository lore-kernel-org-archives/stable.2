Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666570;
	b=DQm3tZ3lg1E/t/D8D7ekGPyk3KUe/F06KWuzYLRs29ulxefy/XU5AdaI8GcdJSjpzRPS
	 o6H6/1buCDe6K51Hf5UI+albUz4epq2dTJI8ZsCAwNqZpDYWDqJfhxn4gSfA6fgTNNKEo
	 Gaj6hJZ7bgF5pKI8h6C4Jn5rxYVUO2g7fdZnvYMZvp4C6m9Bah6QGpasSu1VbG1TV5MPI
	 YCA4bU4Tx2SjydT6OObS412YNPUW67ZOd1VCmXafGajJLKVOZNlPAjTLCLMlmmJOYNZt0
	 wG6eI+06e1XoHASeFNGiznvJe4MiDjT3E3SaOT8AZwcg5yOjpxCX3UWijQZAzdZcMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vLl7OIUuSudQcccII963X9wIVDjI1+o+u9tkNZ4gmYk=;
	b=wXg7Pi9+MmLXFGmTYtqDMgxbusyeEdn0e+E+CfJtZ+bSn1qPCeJdGGHZapcn8nAkRKCg
	 hisCmlM7Ko8i19XOmDOysaT7I4AL/G6dLR5M/RiEyQRzUauH4AnTmniuZtCCUcBvh6M+u
	 8VpYK+FKd377+ZnEoR8LZO0yb/cTyKzFuOighL3Wqj0O5qVTkpJPdZ6eEn6bHf3b0+IbD
	 LiwR+F2yAxUTMH/wkJeKJEsRfZKStB3lb0hrhQw/4X1Cu6RybXEEAO8dnR8mLWbp1mOzc
	 ZZy841Db4lAQPx0ysLRQR/FvJHlchB6V1Lo8zEig2G61SCJVd2M2umm3vaS24V/uf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6V8uchv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975B2606A31D;
	Mon,  7 Dec 2026 18:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6V8uchv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04181F00AC9;
	Mon,  7 Dec 2026 18:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666570;
	bh=vLl7OIUuSudQcccII963X9wIVDjI1+o+u9tkNZ4gmYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j6V8uchvyAyIyv+1r2xiv3nKYixjE+DLnCmYgh1fki8VUhMfKkS6X2j6mFwSCkWBo
	 s6kaynSsMyjWk66F71y1Jpvr7SVVDUhTOiLKpIp1XdcGBo3UcK0gIRP6irJDtDCMbe
	 bM4xI7JsJfL1/2k3oWyQMsWrwVnPasqgXDE2UHbjoTafCJpm0vRQT2NJTQL5Hqs+rK
	 jgevP+aanXudzGZbQcjyJSqanbwSDMx7P/0fXJ6ZAmXygZ9BPUYH6ZXPQ9oT/oHawQ
	 qNPyfBxQfUKOn5qHiq+Acx48jrDXzNTf6SgZF643YmWAUaHJeLfRWtPppco1ITIAgu
	 kYcIFu4JcYEmw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
Date: Mon,  7 Dec 2026 17:42:54 +0000
Message-ID: <20261207175250.1097664-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.915.g69d5ec7298-goog

