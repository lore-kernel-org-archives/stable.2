Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943386;
	b=SI1K0s6I2fcU2fR4ubcDt1nmTmotXaCAOf35VM0kM0p/9sO8V6HT0DaMn2w5qB0ywnXh
	 L2XBbS0rhYuiXhYf8uNTFeE6RuL/4cbYnWFQ6zqbNxxCs90YPCEe5vFa/IhRHuhel45iO
	 vIR49gNUNIvGi09rB6Br8+rzwaQEW+rc4B47+QNqL11TXM79JtnxFWBChRsCiKnA/CL3W
	 IHo09EQMazFuKyd9ecIHTOphOpHyhLZs29ionxO3ok9SYdfR1cJEMe/+/uMlGNMvGWIJu
	 ahfXM+7KgdoGGvhWTNzHAUVjQyCiDPiWvt6wFaFYkI941URID/JokkbKJEJm+WkwOQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7pvF58ID67h3niWwP2qgxE6hiP2WtUE/XyoHxhrIQmU=;
	b=0GY49SlkP5HdRVJ+g99q7VJVuFg0r4qxq9S1WauINMRaFhLxE5vKVyFD6/m47cU6xsBH
	 nt4ruBzOAiz3Q7ffknIWUfgJgPqNa+Y5w7aHmNjwwReGRdrEp6dBi/LhFHWFezFeOWg/E
	 /Ipx9/D/wram/DwasDQrHiQEy61YGr3deZkLgR4gEy4gXEtx+G6K02faD8M25Gxa7JdMK
	 K1I+H4Drnh6JtaA3Rv7uT13MSxIerXvq6MGNBjqhZp0G24hw+ZHTrR5puoNI9XcCUIVWv
	 6mW3KujmlDVGu0jHxCjM9Ezk5T61qxcG67DkIXsEZOpYTHtxjsg6esaKJ73u1Efk9og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKWaoalx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901EA606A33A;
	Tue, 22 Dec 2026 12:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKWaoalx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797943386;
	b=VjN1BrDggVWlraHoVTUzxJ2abWCzK3CuOUUyhM3tj9ORCMM1uO+KLgSRGEf+SPEjCNh8
	 etfQdQTlc1/gy1lwfx05rCc43sZZmjLHscxFf4S/+Qc5L1kvQoS1CDKlQfD+Nx09G/YB6
	 PnO7xd17nZ7MHurTaNdYnIzhVfrMMAM88vjjVWyo+V1iuBqTebX9qTlQEjKmGS8V0fU7x
	 /bqC7CXSzZkjSnfg29OyBLs9Ogee1r0Ak6NF3UTnZfKWeUsj+elQdJuiHfe2SLrN8Mlat
	 tnRlrOPmu7d5vnfuh+SrGjy0YBHisGsED1MLqfR0c07WL64oILkGuJcMkzOCDzvoVow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943386;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7pvF58ID67h3niWwP2qgxE6hiP2WtUE/XyoHxhrIQmU=;
	b=ckE3TEj+hPYRTerlZA+kdka3/vH3b1UeN0g8QuJlkPfyWbPHf4yWCAO2SYyN8lwTo/YX
	 WIK7ANucTj8Iut/N5/1IiDHEJOIar11VGv9cqwBhA3YxM2G5CC0w+lLdej+4nziPF1YE3
	 8hw/lfMyPo+5CxcLsYN7e2GsmgqFBXLRLqHI4NqyD0rxEYMlGBD+yeJSUxz+uKqlZs6gD
	 JTJjQ5vA3Z1rachN04XIdl9uEoHc/HnnOl8UyUw7pfKnYb2Jb/LpEqIbQd1qsBD6KrVRp
	 Rod7bHdS5OwbVXdLDQRxCLG+pyxYbTwq3yzRHaeOef/22QcmT/tTYqqIm7SoCyB7U/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6777F1F000DC;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943386;
	bh=7pvF58ID67h3niWwP2qgxE6hiP2WtUE/XyoHxhrIQmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=iKWaoalx25Z6qh2njpGmQifNlVA4tfJ78VO+Z06nq79/FrMl11J5LUcVL/g+kXsV/
	 KCXIUc1qzSyHfpGOeWVgq/GZR7y7Gf5OLzq7iM+4tAkabUJd9687Vo4hRy3LuUBe/w
	 R/aK017G/2Yy8CzkgsKZSjtXcuTxfvV5xFY6mO2qfd55BDNynZPtUgJ73BGqzaeqiv
	 NQNrq2+Sm0kyKC6T2Ee896Q0Y1RO0+3tmVsAoWysVr+k6XyRc8VceX8Dw2ooBEi8k9
	 P8GL27A6s+y1PjjcSnzoWI1k30CtbUaSPpY0V4efGf9Uha5YdV3vHdzwP9Gi0pF3yJ
	 4QjLZThvcWOCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5B8F567A5;
	Tue, 22 Dec 2026 12:43:04 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 1/3] gpio: sim: serialize configfs dependency locking and
 reject hog while live
Date: Tue, 22 Dec 2026 20:43:04 +0800
Message-ID: <20261222124303.496-2-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797943383; l=7569;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=sf6pEYitwno1oeea3FB5v36Qbg6Ytt/A2YGINeW0qHo=;
 b=UarGQQtVhQXLBnQfkkTx8GKjwc7blCt27w5fcirsHbOiJFzGGirvpWzZPaDc+ZyArRlkBO/vp
 iifaCNSBK10D0o2zyGVRyLdMVkBKEuSB6IyiXN6UhYyUtkWD1OtveG6
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

gpio_sim_device_lockup_configfs() traverses dev->bank_list,
bank->line_list, and line->hog outside dev->lock in
gpio_sim_device_config_live_store(), while all configfs make_group(),
make_item(), and release() callbacks mutate and free those entries under
dev->lock.

In addition, three related configfs dependency mismatches exist:

1. Concurrent live_store() writes racing with mkdir/rmdir of bank, line,
   or hog entries traverse unlinked or freed list entries without
   synchronization, causing KASAN slab-use-after-free, list-poison
   general protection faults, and configfs_depend_item_unlocked()
   warnings or NULL ci_group dereferences.
2. gpio_sim_line_config_make_hog_item() does not reject hog creation
   while the device is live. Creating a hog after setting live=1 causes
   the subsequent live=0 undepend pass to call
   configfs_undepend_item_unlocked() on the newly created hog item whose
   s_dependent_count is 0, triggering BUG_ON(sd->s_dependent_count < 1)
   in configfs_undepend_item() while holding configfs_dirent_lock.
3. Banks without any line subdirectories are skipped by
   gpio_sim_device_lockup_configfs(), allowing rmdir of an active bank
   while live=1.

Serialize configfs dependency locking under subsys->su_mutex followed by
dev->lock (matching configfs mkdir/rmdir lock order so target->ci_group
cannot race with link_obj()/unlink_obj()), release su_mutex before
calling gpio_sim_device_activate() while keeping dev->lock held, track
depended items per bank/line/hog so partial lockup failures and
activation failures roll back cleanly without undepending an undepended
item, depend on empty bank groups as leaf entries, and reject
gpio_sim_line_config_make_hog_item() with -EBUSY when the device is
live.

Fixes: 8bd76b3d3f3a ("gpio: sim: lock up configfs that an instantiated device depends on")
Fixes: 015b7dae084f ("gpio: sim: lock hog configfs items if present")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/gpio/gpio-sim.c | 126 ++++++++++++++++++++++++++++++++--------
 1 file changed, 101 insertions(+), 25 deletions(-)

diff --git a/drivers/gpio/gpio-sim.c b/drivers/gpio/gpio-sim.c
index 01ef8e2..8e10102 100644
--- a/drivers/gpio/gpio-sim.c
+++ b/drivers/gpio/gpio-sim.c
@@ -593,6 +593,7 @@ struct gpio_sim_bank {
 	struct list_head line_list;
 
 	struct fwnode_handle *swnode;
+	bool depended;
 };
 
 static struct gpio_sim_bank *to_gpio_sim_bank(struct config_item *item)
@@ -627,6 +628,7 @@ struct gpio_sim_line {
 
 	/* There can only be one hog per line. */
 	struct gpio_sim_hog *hog;
+	bool depended;
 };
 
 static struct gpio_sim_line *to_gpio_sim_line(struct config_item *item)
@@ -651,6 +653,7 @@ struct gpio_sim_hog {
 	char *name;
 	int dir;
 	bool active_low;
+	bool depended;
 };
 
 static struct gpio_sim_hog *to_gpio_sim_hog(struct config_item *item)
@@ -973,13 +976,58 @@ static void gpio_sim_device_deactivate(struct gpio_sim_device *dev)
 	gpio_sim_remove_swnode_recursive(swnode);
 }
 
-static void
-gpio_sim_device_lockup_configfs(struct gpio_sim_device *dev, bool lock)
+static void gpio_sim_device_unlock_configfs(struct gpio_sim_device *dev)
+{
+	struct gpio_sim_bank *bank;
+	struct gpio_sim_line *line;
+
+	lockdep_assert_held(&dev->lock);
+
+	list_for_each_entry(bank, &dev->bank_list, siblings) {
+		if (bank->depended) {
+			configfs_undepend_item_unlocked(&bank->group.cg_item);
+			bank->depended = false;
+		}
+		list_for_each_entry(line, &bank->line_list, siblings) {
+			if (line->hog && line->hog->depended) {
+				configfs_undepend_item_unlocked(&line->hog->item);
+				line->hog->depended = false;
+			}
+			if (line->depended) {
+				configfs_undepend_item_unlocked(&line->group.cg_item);
+				line->depended = false;
+			}
+		}
+	}
+}
+
+static int gpio_sim_depend_item(struct configfs_subsystem *subsys,
+				struct config_item *item, bool *depended)
+{
+	int ret;
+
+	lockdep_assert_held(&subsys->su_mutex);
+
+	if (!item->ci_group)
+		return -EBUSY;
+
+	ret = configfs_depend_item_unlocked(subsys, item);
+	if (ret)
+		return ret == -ENOENT ? -EBUSY : ret;
+
+	*depended = true;
+	return 0;
+}
+
+static int gpio_sim_device_lock_configfs(struct gpio_sim_device *dev)
 {
 	struct configfs_subsystem *subsys = dev->group.cg_subsys;
 	struct gpio_sim_bank *bank;
 	struct gpio_sim_line *line;
-	struct config_item *item;
+	int ret;
+
+	lockdep_assert_held(&subsys->su_mutex);
+	lockdep_assert_held(&dev->lock);
 
 	/*
 	 * The device only needs to depend on leaf entries. This is
@@ -987,17 +1035,33 @@ gpio_sim_device_lockup_configfs(struct gpio_sim_device *dev, bool lock)
 	 * instantiated, alive device depends on.
 	 */
 	list_for_each_entry(bank, &dev->bank_list, siblings) {
-		list_for_each_entry(line, &bank->line_list, siblings) {
-			item = line->hog ? &line->hog->item
-					 : &line->group.cg_item;
+		if (list_empty(&bank->line_list)) {
+			ret = gpio_sim_depend_item(subsys, &bank->group.cg_item,
+						   &bank->depended);
+			if (ret)
+				goto err_unlock;
+			continue;
+		}
 
-			if (lock)
-				WARN_ON(configfs_depend_item_unlocked(subsys,
-								      item));
+		list_for_each_entry(line, &bank->line_list, siblings) {
+			if (line->hog)
+				ret = gpio_sim_depend_item(subsys,
+							   &line->hog->item,
+							   &line->hog->depended);
 			else
-				configfs_undepend_item_unlocked(item);
+				ret = gpio_sim_depend_item(subsys,
+							   &line->group.cg_item,
+							   &line->depended);
+			if (ret)
+				goto err_unlock;
 		}
 	}
+
+	return 0;
+
+err_unlock:
+	gpio_sim_device_unlock_configfs(dev);
+	return ret;
 }
 
 static ssize_t
@@ -1005,6 +1069,7 @@ gpio_sim_device_config_live_store(struct config_item *item,
 				  const char *page, size_t count)
 {
 	struct gpio_sim_device *dev = to_gpio_sim_device(item);
+	struct configfs_subsystem *subsys = dev->group.cg_subsys;
 	bool live;
 	int ret;
 
@@ -1012,24 +1077,32 @@ gpio_sim_device_config_live_store(struct config_item *item,
 	if (ret)
 		return ret;
 
-	if (live)
-		gpio_sim_device_lockup_configfs(dev, true);
+	if (live) {
+		mutex_lock(&subsys->su_mutex);
+		mutex_lock(&dev->lock);
+		if (gpio_sim_device_is_live(dev)) {
+			mutex_unlock(&dev->lock);
+			mutex_unlock(&subsys->su_mutex);
+			return -EPERM;
+		}
 
-	scoped_guard(mutex, &dev->lock) {
-		if (live == gpio_sim_device_is_live(dev))
-			ret = -EPERM;
-		else if (live)
+		ret = gpio_sim_device_lock_configfs(dev);
+		mutex_unlock(&subsys->su_mutex);
+		if (!ret) {
 			ret = gpio_sim_device_activate(dev);
-		else
-			gpio_sim_device_deactivate(dev);
-	}
+			if (ret)
+				gpio_sim_device_unlock_configfs(dev);
+		}
+		mutex_unlock(&dev->lock);
+	} else {
+		guard(mutex)(&dev->lock);
 
-	/*
-	 * Undepend is required only if device disablement (live == 0)
-	 * succeeds or if device enablement (live == 1) fails.
-	 */
-	if (live == !!ret)
-		gpio_sim_device_lockup_configfs(dev, false);
+		if (!gpio_sim_device_is_live(dev))
+			return -EPERM;
+
+		gpio_sim_device_deactivate(dev);
+		gpio_sim_device_unlock_configfs(dev);
+	}
 
 	return ret ?: count;
 }
@@ -1405,6 +1478,9 @@ gpio_sim_line_config_make_hog_item(struct config_group *group, const char *name)
 
 	guard(mutex)(&dev->lock);
 
+	if (gpio_sim_device_is_live(dev))
+		return ERR_PTR(-EBUSY);
+
 	hog = kzalloc_obj(*hog);
 	if (!hog)
 		return ERR_PTR(-ENOMEM);
-- 
2.43.0



