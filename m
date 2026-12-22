Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943386;
	b=zWyJRxcS6FL33nMI/HObAW0nNnVwclSiQ2N/IOK9tblCsP/pnC3TeT5TjMeJJgd/fta3
	 1FMsEiQIZQZtXSYGYc3B/rw7wJrGnVwPnfTQvccxCat2zjPY3ly60t2pKSJsKxluPJEhH
	 zBe4DPZyFpcY6FlB4y8rKJmJNgaIHnzA7WUcAa11vyWjk/4FyrTLCb6EnTMGmEMFg6cMO
	 oQUJMLfjANi73xJ3g1qbW3ZJcTKk0RMX4DtjHZW/ZbkwKPAj1OTXzvo2aYCdgRMgK6v4G
	 Oi25Ig4zlsDMFJXxcnjj2g2DNtr056fLVeFOmYf6ziv8gPzO3HYrajNG0nWvbDsKI0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QOXqaviyXiCikcq2HTijxzQHoVh4rn62jVkgyc4+LII=;
	b=WaWvIBny6YZGaPxt/KZp6ny2yLiv+rlKWrXWdIF+vhIjk7H9SQeJhqXmGEBxU5lJYvdR
	 81tIjUQgt0JFj5EWs3Gi1loEkt3PQalFz9m+tfQIPjwSnfZzzYMk6hWnFGjnoYQOLn9Wy
	 +ob0KoYARA4imuOtwXFU/69j335LOs+UCFxSOrZByjozOdpRtnfZp9QIdaqSMFLRrp3CV
	 8aoPoxedZiwraUMpgGAWiOZdij90qWQ/lmBZjzzjXrLXp5m+0hYJ8+xm6tjKMeV86Pprz
	 qr2i2TUr/1Isqd53P/UP6XQUr4hNgCbCHCpdu0Fc0+fFlNbFxR1qiWiodhhxU85hInw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw8gosbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A04606A680;
	Tue, 22 Dec 2026 12:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw8gosbJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797943386;
	b=JmRpqzSQEUdL3zJXz9/xPDJMr8RLOU3yYnstghNRNSFho5TAtL4LDmhBghUoOc2Vh5Mt
	 8zrVddzpxCEuHOro5A8XhCTZH86y4ZR8rqHGzhn6mWN3G1+0AH8jOIj1RoQ2oVztTxRCz
	 vVErrwuRaF69uYRT50fxBwMhLXP5TD4VweDRVFen3MgHF3EjSG6dF1y8wmUiBhPe3Lwo3
	 oLx+ibTAFM2jG+nnvk+j7bg93NIEHXplyrUdPmlZhJGBQeZKhqeUyekHZMtsvzM9smhsg
	 GqF+2jjyBFXeufaWA7EH1MLTLz+x1ODL9/sXFIxYzq6L4Xo+vgbfh61oVrgfeCF74pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943386;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QOXqaviyXiCikcq2HTijxzQHoVh4rn62jVkgyc4+LII=;
	b=FryM2tL8HGHGhyLuX2gkXvJz+v66I0eHl1iRG/57UzQvOySdlngP7e6NU72ajWWfuRV7
	 oOWyODIMllHF+ObwR2JDMSlmWc02ovakAF/aK/mCTv11NVMCfidDV9m+ZH26S5pd1094e
	 Z0WAvJN+f53sH8NZ9eFDJAH6AbcDDhpB/1MXcnjIrs72ddhx7eunwQO169E88oO7KDoFU
	 VGPpaIn8/SXhqPc/u92YaiKwHDjCmHxlu5sNe7ik7PNBXuUQJcTaRVHPRc15ZmiiIKzeD
	 roo5MzpsZ6JGq2VQ0EiX5Dggc5W157MiV0kKLDylDWBncU4nZ7iPBwpgj77AB1UOQRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF5AE1F000E8;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943386;
	bh=QOXqaviyXiCikcq2HTijxzQHoVh4rn62jVkgyc4+LII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=iw8gosbJb63o5u1sIY1T6V9Cv87lO/BYjIZsZtmdiM2LlE4pufo5l6ElXCOQ5O7Fe
	 EWmHaEtuLFLI9Rg2yQ/VW1tfyOOsOz4Js7bB8d/UgxuFT0J4hCGl4m93wx22ygu3dV
	 +q5sMzcuwHBFYqyQh6pSnuEjZ07ejXif4U43/Bqhadxv/jDI+0GnAmUr5/4P0pmXD4
	 lnpW+yMSUVyzkNaJSmNAiXCa4wV8XLFwvBB0QSPlPKiRQ3zOeKd2Or+ii4Cgs18Od0
	 5+oX5Frh+3ESfHoL437XjtfVAx4iYk4t8/xa4mz10qCdISuWhKu+3qBVXzkLOr49E4
	 GMOYyVcY+xk0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67462567AF;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 3/3] gpio: aggregator: serialize configfs dependency
 locking
Date: Tue, 22 Dec 2026 20:43:06 +0800
Message-ID: <20261222124303.496-4-luob87709@gmail.com>
In-Reply-To: <20261222124303.496-1-luob87709@gmail.com>
References: <20261222124303.496-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797943383; l=5421;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=4LnRdKyHg/cXXsKY892dsqou359mXkD45lerEw3ls6E=;
 b=12pLawy81ob3ILewpC3LXFZTPmETEJGy/JtXL5HrItufAhWV+9Vwp08Y8Q543WBKpDgEEiJBN
 pDmMDcePCd9CIupKX/UJ0/qZPBSu7DJhum1pKxOqTddKy9NedQq7y/A
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

gpio_aggregator_lockup_configfs() traverses aggr->list_head without
holding aggr->lock in gpio_aggregator_device_live_store(), and ignores
the return value of configfs_depend_item_unlocked(), while
gpio_aggregator_device_make_group() and gpio_aggregator_line_release()
mutate and free entries in aggr->list_head under aggr->lock.

Concurrent live_store() calls racing with mkdir/rmdir of line
directories can traverse unlinked or freed line entries or proceed after
configfs_depend_item_unlocked() returns -ENOENT, causing the subsequent
unlock pass to call configfs_undepend_item_unlocked() on an item whose
s_dependent_count is 0 and triggering BUG_ON(sd->s_dependent_count < 1)
in configfs_undepend_item() while holding configfs_dirent_lock.

Serialize configfs dependency locking under subsys->su_mutex followed by
aggr->lock (matching configfs mkdir/rmdir lock order), release su_mutex
before calling gpio_aggregator_activate() while keeping aggr->lock held,
check configfs_depend_item_unlocked() errors, and track depended lines
so partial lockup failures and activation failures roll back cleanly.

Fixes: 86f162e73d2d ("gpio: aggregator: introduce basic configfs interface")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/gpio/gpio-aggregator.c | 94 +++++++++++++++++++++++++---------
 1 file changed, 71 insertions(+), 23 deletions(-)

diff --git a/drivers/gpio/gpio-aggregator.c b/drivers/gpio/gpio-aggregator.c
index 01ee8ed..306384b 100644
--- a/drivers/gpio/gpio-aggregator.c
+++ b/drivers/gpio/gpio-aggregator.c
@@ -69,6 +69,7 @@ struct gpio_aggregator_line {
 	int offset;
 
 	enum gpio_lookup_flags flags;
+	bool depended;
 };
 
 struct gpio_aggregator_pdev_meta {
@@ -1003,11 +1004,28 @@ static void gpio_aggregator_deactivate(struct gpio_aggregator *aggr)
 	fwnode_remove_software_node(swnode);
 }
 
-static void gpio_aggregator_lockup_configfs(struct gpio_aggregator *aggr,
-					    bool lock)
+static void gpio_aggregator_unlock_configfs(struct gpio_aggregator *aggr)
+{
+	struct gpio_aggregator_line *line;
+
+	lockdep_assert_held(&aggr->lock);
+
+	list_for_each_entry(line, &aggr->list_head, entry) {
+		if (line->depended) {
+			configfs_undepend_item_unlocked(&line->group.cg_item);
+			line->depended = false;
+		}
+	}
+}
+
+static int gpio_aggregator_lock_configfs(struct gpio_aggregator *aggr)
 {
 	struct configfs_subsystem *subsys = aggr->group.cg_subsys;
 	struct gpio_aggregator_line *line;
+	int ret;
+
+	lockdep_assert_held(&subsys->su_mutex);
+	lockdep_assert_held(&aggr->lock);
 
 	/*
 	 * The device only needs to depend on leaf lines. This is
@@ -1015,13 +1033,27 @@ static void gpio_aggregator_lockup_configfs(struct gpio_aggregator *aggr,
 	 * instantiated, alive device depends on.
 	 */
 	list_for_each_entry(line, &aggr->list_head, entry) {
-		if (lock)
-			configfs_depend_item_unlocked(
-					subsys, &line->group.cg_item);
-		else
-			configfs_undepend_item_unlocked(
-					&line->group.cg_item);
+		if (!line->group.cg_item.ci_group) {
+			ret = -EBUSY;
+			goto err_unlock;
+		}
+
+		ret = configfs_depend_item_unlocked(subsys,
+						    &line->group.cg_item);
+		if (ret) {
+			if (ret == -ENOENT)
+				ret = -EBUSY;
+			goto err_unlock;
+		}
+
+		line->depended = true;
 	}
+
+	return 0;
+
+err_unlock:
+	gpio_aggregator_unlock_configfs(aggr);
+	return ret;
 }
 
 static ssize_t
@@ -1185,6 +1217,7 @@ gpio_aggregator_device_live_store(struct config_item *item, const char *page,
 				  size_t count)
 {
 	struct gpio_aggregator *aggr = to_gpio_aggregator(item);
+	struct configfs_subsystem *subsys = aggr->group.cg_subsys;
 	int ret = 0;
 	bool live;
 
@@ -1195,26 +1228,41 @@ gpio_aggregator_device_live_store(struct config_item *item, const char *page,
 	if (!try_module_get(THIS_MODULE))
 		return -ENOENT;
 
-	if (live && !aggr->init_via_sysfs)
-		gpio_aggregator_lockup_configfs(aggr, true);
-
-	scoped_guard(mutex, &aggr->lock) {
+	if (live && !aggr->init_via_sysfs) {
+		mutex_lock(&subsys->su_mutex);
+		mutex_lock(&aggr->lock);
 		if (gpio_aggregator_is_activating(aggr) ||
-		    (live == gpio_aggregator_is_active(aggr)))
+		    gpio_aggregator_is_active(aggr)) {
 			ret = -EPERM;
-		else if (live)
+			mutex_unlock(&aggr->lock);
+			mutex_unlock(&subsys->su_mutex);
+			goto out_put;
+		}
+
+		ret = gpio_aggregator_lock_configfs(aggr);
+		mutex_unlock(&subsys->su_mutex);
+		if (!ret) {
 			ret = gpio_aggregator_activate(aggr);
-		else
-			gpio_aggregator_deactivate(aggr);
+			if (ret)
+				gpio_aggregator_unlock_configfs(aggr);
+		}
+		mutex_unlock(&aggr->lock);
+	} else {
+		scoped_guard(mutex, &aggr->lock) {
+			if (gpio_aggregator_is_activating(aggr) ||
+			    live == gpio_aggregator_is_active(aggr)) {
+				ret = -EPERM;
+			} else if (live) {
+				ret = gpio_aggregator_activate(aggr);
+			} else {
+				gpio_aggregator_deactivate(aggr);
+				if (!aggr->init_via_sysfs)
+					gpio_aggregator_unlock_configfs(aggr);
+			}
+		}
 	}
 
-	/*
-	 * Undepend is required only if device disablement (live == 0)
-	 * succeeds or if device enablement (live == 1) fails.
-	 */
-	if (live == !!ret && !aggr->init_via_sysfs)
-		gpio_aggregator_lockup_configfs(aggr, false);
-
+out_put:
 	module_put(THIS_MODULE);
 
 	return ret ?: count;
-- 
2.43.0



