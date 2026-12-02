Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204097;
	b=SMSLcKN05QlEym5CDInH97umsFvC9KEjJyAxdt5sxrT1mgVfyYNHSi0SK4NygLNjgSt/
	 OkScMCtpgmj2F0XvA2l82iKJ2RuXdnD/IooIr7/bBgY6yOuD7qNi1RFTLbbW/VQdEXMAG
	 xmifOr6/tJ7LqCf4ZLRi4zbegcISv0si+PnRb4ZcFKY0DiBDRntNFQdfvkgFBMbVNFj/h
	 LabgjxOE6pgpe5PgVJ38mG2Y58y8ktxnSv/HTRnAZ7CSkyWllRwwmyeiyNC/sQwEUb/3o
	 yU+h48s9sZ/j4kYZRXMevWSGMlv2eEdZjmmnS9rhWLbN1BlF+FeHb8mKHVwG1rdGXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F2TSXm1b+dsGzeNv/1Nx6G9qAqqwXQHRL8iylBnpavs=;
	b=R6cbNH9BpeKhD/RKtd3lrFChhoTNHOk+8qvwwXfuTDX+Dd1Gwd3yCNk08MP2skTPouhr
	 mGfSS8YcUGHZC+SD93TCerlaBv8HuPhz4mBWayhizAz4+o/lrvIAckOcsic+RVukhdDyv
	 ZiX7AlFU8i0LAQm7g1aXK4c89vfHzFf/QkrWgtwlSiyZsT/012wEWX6mh+hlZ4/LSxxun
	 RuXm9UXprMXxkb07VaV73Xb7KhNU9TmEkFGsZLaTYJFRKfT8l2V46oYupAggAO58/2eF0
	 ytbNjOC3BEfHLAq4yeCXfIEN+2k6P0d0PEHjoU8ZjfyaxWW19vTNYYS9CQSM6JNcX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DScSg3Lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D685606A322;
	Wed,  2 Dec 2026 09:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DScSg3Lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2491F0092B;
	Wed,  2 Dec 2026 09:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204096;
	bh=F2TSXm1b+dsGzeNv/1Nx6G9qAqqwXQHRL8iylBnpavs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DScSg3LjBkleP7L8rXZfrqpkrPrU6hur33kcduKLMow5O1WMJaWve17Xt/QtLeZ9B
	 RGXTGkvnQrnBVDBkNTNLcOyhn/qORV9cyoBrW/dK3QopFTOe3fuPgPE0e5uVJm5OqZ
	 3oqaIqtpoWpmqqtzChKj/07tEQeALv5OBEoy8lFjKlq6kR5i/COXSTn6CO8lPFo40R
	 wZztEy4GHW024nwfbmOX2KG0z31vpDTnH9ehssGHybqmI8EnvXnk4fRCgwsGJYc7YG
	 qFCEMrpQAfVMRG4CGa3TnLIjzch7EbGTQpX2XkkShJLGk1PD3D7AUn0nVBl6AUblom
	 /f1TRJPJRTWVQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Joseph Lo <josephl@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 2/8] memory: tegra210-emc: Stop timers on suspend and prevent training re-arm
Date: Wed,  2 Dec 2026 09:33:49 +0000
Message-ID: <9fc4cf5403104b05b056574c2b2a60808f462312.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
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

tegra210_emc_train() unconditionally calls mod_timer(&emc->training, ...)
after releasing emc->lock.  When tegra210_emc_training_stop() deletes
the timer under emc->lock while tegra210_emc_train() is already running
on another CPU, the callback can race with the stop, execute
periodic_compensation() on an untrained rate, and re-arm itself.

In addition, tegra210_emc_suspend() detaches the EMC clock without
synchronously stopping the refresh polling timer or the periodic
training timer, allowing timer callbacks to touch EMC hardware or
re-enable training after suspend.

Track whether periodic training is enabled under emc->lock so
tegra210_emc_train() only runs and re-arms while training is active.
Synchronously stop refresh polling and periodic training in
tegra210_emc_suspend() before detaching the EMC clock, and restart
periodic training (if required by the resumed timing and not already
restarted by clk_set_rate()) and refresh polling in
tegra210_emc_resume().

Fixes: 10de21148f7d ("memory: tegra: Add EMC scaling support code for Tegra210")
Closes: https://sashiko.dev/#/bug/linux-47538f77-fb50-4a06-b49b-92dbee8b538b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/tegra/tegra210-emc-core.c | 37 +++++++++++++++++++-----
 drivers/memory/tegra/tegra210-emc.h      |  2 ++
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/memory/tegra/tegra210-emc-core.c b/drivers/memory/tegra/tegra210-emc-core.c
index 044ec6f1bc32..06aba71d8fb6 100644
--- a/drivers/memory/tegra/tegra210-emc-core.c
+++ b/drivers/memory/tegra/tegra210-emc-core.c
@@ -560,28 +560,29 @@ static void tegra210_emc_train(struct timer_list *timer)
 	struct tegra210_emc *emc = timer_container_of(emc, timer, training);
 	unsigned long flags;
 
-	if (!emc->last)
-		return;
-
 	spin_lock_irqsave(&emc->lock, flags);
 
-	if (emc->sequence->periodic_compensation)
-		emc->sequence->periodic_compensation(emc);
+	if (emc->training_enabled && emc->last) {
+		if (emc->sequence->periodic_compensation)
+			emc->sequence->periodic_compensation(emc);
+
+		mod_timer(&emc->training,
+			  jiffies + msecs_to_jiffies(emc->training_interval));
+	}
 
 	spin_unlock_irqrestore(&emc->lock, flags);
-
-	mod_timer(&emc->training,
-		  jiffies + msecs_to_jiffies(emc->training_interval));
 }
 
 static void tegra210_emc_training_start(struct tegra210_emc *emc)
 {
+	emc->training_enabled = true;
 	mod_timer(&emc->training,
 		  jiffies + msecs_to_jiffies(emc->training_interval));
 }
 
 static void tegra210_emc_training_stop(struct tegra210_emc *emc)
 {
+	emc->training_enabled = false;
 	timer_delete(&emc->training);
 }
 
@@ -2001,6 +2002,7 @@ static void tegra210_emc_remove(struct platform_device *pdev)
 static int __maybe_unused tegra210_emc_suspend(struct device *dev)
 {
 	struct tegra210_emc *emc = dev_get_drvdata(dev);
+	unsigned long flags;
 	int err;
 
 	err = clk_rate_exclusive_get(emc->clk);
@@ -2009,9 +2011,19 @@ static int __maybe_unused tegra210_emc_suspend(struct device *dev)
 		return err;
 	}
 
+	emc->resume_refresh_poll = atomic_read(&emc->refresh_poll) > 0;
+	if (emc->resume_refresh_poll)
+		tegra210_emc_poll_refresh_stop(emc);
+
 	emc->resume_rate = clk_get_rate(emc->clk);
 
 	clk_set_rate(emc->clk, 204000000);
+
+	spin_lock_irqsave(&emc->lock, flags);
+	tegra210_emc_training_stop(emc);
+	spin_unlock_irqrestore(&emc->lock, flags);
+	timer_delete_sync(&emc->training);
+
 	tegra210_clk_emc_detach(emc->clk);
 
 	dev_dbg(dev, "suspending at %lu Hz\n", clk_get_rate(emc->clk));
@@ -2022,6 +2034,7 @@ static int __maybe_unused tegra210_emc_suspend(struct device *dev)
 static int __maybe_unused tegra210_emc_resume(struct device *dev)
 {
 	struct tegra210_emc *emc = dev_get_drvdata(dev);
+	unsigned long flags;
 	int err;
 
 	err = tegra210_clk_emc_attach(emc->clk, &emc->provider);
@@ -2033,6 +2046,14 @@ static int __maybe_unused tegra210_emc_resume(struct device *dev)
 	clk_set_rate(emc->clk, emc->resume_rate);
 	clk_rate_exclusive_put(emc->clk);
 
+	spin_lock_irqsave(&emc->lock, flags);
+	if (emc->last && emc->last->periodic_training && !emc->training_enabled)
+		tegra210_emc_training_start(emc);
+	spin_unlock_irqrestore(&emc->lock, flags);
+
+	if (emc->resume_refresh_poll)
+		tegra210_emc_poll_refresh_start(emc);
+
 	dev_dbg(dev, "resuming at %lu Hz\n", clk_get_rate(emc->clk));
 
 	return 0;
diff --git a/drivers/memory/tegra/tegra210-emc.h b/drivers/memory/tegra/tegra210-emc.h
index 8988bcf15290..44379034da8b 100644
--- a/drivers/memory/tegra/tegra210-emc.h
+++ b/drivers/memory/tegra/tegra210-emc.h
@@ -912,6 +912,7 @@ struct tegra210_emc {
 
 	unsigned int training_interval;
 	struct timer_list training;
+	bool training_enabled;
 
 	enum tegra210_emc_refresh refresh;
 	unsigned int refresh_poll_interval;
@@ -923,6 +924,7 @@ struct tegra210_emc {
 	int clkchange_delay;
 
 	unsigned long resume_rate;
+	bool resume_refresh_poll;
 
 	struct {
 		struct dentry *root;
-- 
2.56.1.911.g883d8bcb20-goog

