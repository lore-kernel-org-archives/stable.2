Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517699;
	b=R1LjEU14Hh1q2iN6onI+nvEPAllmnbXngnGxALWVb4/FQAP3CYMfkzOIokAUzfD3P3uV
	 QgJLVnOf5UfI80OqJR1vbZFqKOsTk9ZnBE561v2DgHEfwUVgF6XnhbXCOSkUwILBaaSmo
	 kuC1wkDC+idQ2pw7lIkWtUe8WrpI/voOXpnka+EX64KiRdqp39H5Je0B4cNTEJHWtovUv
	 mDdqfovj6xyVu/CnxxdqSyqwtfSuzibjgWaRx+h7ssNGBl3C1HD9NSV0Vdotq1TgfYQra
	 ggQejiLZn2hqEo+Ofeb1jfk+CxjBx4ctJReZyDYzyvZcHQbOzVX1oFgFrvFbJpT3v7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X9F6PHNTCOqzB0xsKFxmC72yUE+fq/+5bVN75IJdpb4=;
	b=Ud8DtCZ0lasfHXvnLsP7R8j9aZJ4wAT0NO0S3ijBXIl7ufGWhDzyIpEnfBQqQGLxv2W2
	 V9WNaiWaRFwRco5Pv5pxDvisnsYAw8V3TnA9ozKx6TW8S9CXmglgaueqg1EDsViBLJopq
	 KSWmM6wv0n6rCFXnIkiQQxqVTVqWg3eUSZM3N9juWDzCL/m+9SJBYFmC0gbevqf44EBmE
	 1mULxFxauZN2TiXyE6d1K0szXfDUqJgCAl9n9NPQbbUt6QgNAmAgQOdcAqOwRWAnwKUuG
	 mEzo/WzBfBMA62F36QIc3i49PCiZPbxWhKQqM5G/1fPhsNBWab6R8+D74hI9bazTIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPEkrFvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96814606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPEkrFvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A021F01564;
	Thu, 17 Dec 2026 14:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517699;
	bh=X9F6PHNTCOqzB0xsKFxmC72yUE+fq/+5bVN75IJdpb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hPEkrFvqCz4s/DKG3gd1/QD8Rcp1pEIyLcQdQmilFADXo+6m5e78Z9t8e4Yhn2hVf
	 9AjzL7AOh4kyEnTbO15D5x3UpghW8Xsn+4tnkkwvBRhk0tSyBG9bqViLK9EfNKoqtE
	 EQudGQxS1F9gBazEWNBNK+icfPl5HRwPJCvgLqRbV+H9fBvYpJI1PyIuMjsfBf46z9
	 6WxD8mu9+TZCjjIe03kPJiGCaL8o+aiYulJdmh4OkMwEOf/iK49ILHu8ZZuuzvdH7H
	 C7l3U4kmz3cmwwPxz14kMpKyVgPMGbIL5s8d6agFi4wAzOvm13SbiNoKGE/72PjiGz
	 h4Df898F0UyeA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jisheng Zhang <jszhang@kernel.org>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] mmc: mmci: use modern PM macros
Date: Thu, 17 Dec 2026 09:28:16 -0500
Message-ID: <20261217142718.2921472-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217142718.2921472-1-sashal@kernel.org>
References: <2026121623-cricket-wifi-9655@gregkh>
 <20261217142718.2921472-1-sashal@kernel.org>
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

From: Jisheng Zhang <jszhang@kernel.org>

[ Upstream commit 773a98f84dbb837b1f9a96be01826c769dc176b4 ]

Use the modern PM macros for the suspend and resume functions to be
automatically dropped by the compiler when CONFIG_PM or
CONFIG_PM_SLEEP are disabled, without having to use #ifdef guards.

This has the advantage of always compiling these functions in,
independently of any Kconfig option. Thanks to that, bugs and other
regressions are subsequently easier to catch.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/20250815013413.28641-12-jszhang@kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@linaro.org>
Stable-dep-of: f552cd223c3f ("mmc: mmci: stm32: reset and restore SDMMC state on system resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/mmci.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 34a3e646d06b3..4bb765bd2cb5d 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -2464,7 +2464,6 @@ static void mmci_remove(struct amba_device *dev)
 	}
 }
 
-#ifdef CONFIG_PM
 static void mmci_save(struct mmci_host *host)
 {
 	unsigned long flags;
@@ -2529,12 +2528,10 @@ static int mmci_runtime_resume(struct device *dev)
 
 	return 0;
 }
-#endif
 
 static const struct dev_pm_ops mmci_dev_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
-	SET_RUNTIME_PM_OPS(mmci_runtime_suspend, mmci_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+	RUNTIME_PM_OPS(mmci_runtime_suspend, mmci_runtime_resume, NULL)
 };
 
 static const struct amba_id mmci_ids[] = {
@@ -2623,7 +2620,7 @@ MODULE_DEVICE_TABLE(amba, mmci_ids);
 static struct amba_driver mmci_driver = {
 	.drv		= {
 		.name	= DRIVER_NAME,
-		.pm	= &mmci_dev_pm_ops,
+		.pm	= pm_ptr(&mmci_dev_pm_ops),
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 	},
 	.probe		= mmci_probe,
-- 
2.53.0

