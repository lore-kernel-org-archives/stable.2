Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943386;
	b=DIdAnQ6gJW6pcdeLORAubR/Vt6IH3o1uUcwGJ0RJ4GE6XeZ0Xrhr1yOhXxkrRFyl3xXB
	 pgVl9fz2WCqcMh+M/FMxNS/kz+pq2FW5RXV2V3u3gFddtsuSuoloaYyceMz7fogY1Ro9M
	 qm0laN7gU9Gzpa5CdBkEHXFRembR/JdeiJnumGkCGJMf7QpXhdif+xSaMLlHgh7i0FYnY
	 sRVH7azEFczBn3P3WDXliLBWwfdDgRvCTTPSuUOO8SIwA7U/Bg8Ld8Gu7mxUjRzVK5gxY
	 tE2xqj7H0wbPqoank5mK6RHuVY9saDWT+xTLUl25WKgsNx5kv9GAGw2lvdoAZIMlSsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GTBZoka+cx3W0vRMYeDSyE9mgXoWt19o3XWiiN8WMqA=;
	b=fidY9TAgRlP9Zl01a9LjFF64suAKwHNlaIUOAgmYcg0l/stMRu7iU8ukzn30VjG2Lqen
	 HhhHu7QJ3qkdv9mHTk7KqvhB0QiAkRASA3fFM95XBf18woqPh+Z+uExsZmYH6g9vfeJFz
	 syAe1ox8f2IBBpYlHSrl1f2a6bFj08/DKy+uA83a9DJDJ2Pbpjeq/epe0bB9ebhK0gmQM
	 VR0dRGqRl3AA76dRmW6lpiBS9TF0zqYLPWzjYmP+GmQOOv92Z1PYmCpuRurnCBtUq7Mnw
	 tVC59ijPpzSCe/pchyItXasJti/91xW8lVDczkdDEm33WJdEXCT0k6pOdjBSKf9YrNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLuqhxNy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809C5606A339;
	Tue, 22 Dec 2026 12:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLuqhxNy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797943386;
	b=GankZ+M1pIY8mMpgtJxri6aXMR4NW9ndAp4G3CQz89RKMlKEcDUuwGag/Q9eY5eS/hpN
	 gDQpK6E50pGHdfALA/Cgx4Yc7E0MT/qMN3qMsCXiyFWmfpYS86hvgydCAGbp6DT6A4AKR
	 aahVMGll2bqBiZgTHF0ENY38wWP/oxo1SiJ5Dl8aiS619/2kXUukqtJ3UTbriPGI3U/6R
	 Pfv6LzD0MSv+D0IPb7f65J1lEk/YxekkLeYW/AVu1PB4n/agmaqzcc0Xuf7NIZrTYMGvi
	 XVkV7KyDHweu0KqHGZNi+LrwTfIqyLA0gym1MkEDFQgTWp1Prmvi0THDt58fGCOwd6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943386;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GTBZoka+cx3W0vRMYeDSyE9mgXoWt19o3XWiiN8WMqA=;
	b=quDiTROIRDXC1YVYpYz+vFh0y1teTicrugzKBmS0ZK/XhsE+3fUwFcaHpxycWVZXNsVf
	 0rnmzi69iVEzwUnoNLnbRoszHPwKATtrKtWi/79kr0ZO0ATz4vLeeqLPWESN8GGpZYYVC
	 4AMWDsmqaN9Y4GD7OAUNS4gXYRJXL9xPHsR8tpPl33sG2ncxbDEp7fwMBKyQjFQiE9UUv
	 4VRsPMQANj6FV2OMzMCGqqY6Ggk8e8H9xc2mlTUFOtO+d67EMzjKWyBhb/XXF0HdY09OS
	 52dPNA5/reKiJluHMB8o0Vl0yQq4T7nNG6DOtza9dhiHSqsNVKe6Hhq4b0IV+0MKFlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2D3E1F000DE;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943386;
	bh=GTBZoka+cx3W0vRMYeDSyE9mgXoWt19o3XWiiN8WMqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=jLuqhxNylbAUwJDt+fiHIbM4UOY6F/4jOkBu0GSuttMvPj2uK+fppcIyCADwMGuQV
	 rNufx1aZufKNi7T+IQOQS+MIQCA256/HzGAGtjEGfuBtvVlGR9z5au8iREhEU5pwui
	 nj8+dElDAtPWfPdsSgiV9InLqPXx7ywyMQ/2mFbvB3KlV4T3ICRS2CLItX7YIMn+jq
	 zMl3+HBH8mpA7G33WkHPWDYjcOVsIdtyonqZgtNDwcFIKNfQ5t8UU9ptzBW0HR4jYR
	 fH3WiS5+yrmSxGKkhfoJlwso0pvrDjjqBLmRpfYw0YSd2cevb1t7dZwzazmng4gVzY
	 Y1V0deb/ku4IQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D03C567AB;
	Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 2/3] gpio: virtuser: serialize configfs dependency locking
Date: Tue, 22 Dec 2026 20:43:05 +0800
Message-ID: <20261222124303.496-3-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797943383; l=6130;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=nZ89w6KxRS9q17MBdbewgfM1WsfIg1iXPKkF9JLflrM=;
 b=tu4kDxs09mNqvfmqWj5P85Qvco/gzT5FZHHRojDqWV73QPKzP9Lq3b2J2owblusbRr3tefCdG
 N239e5HkWTVAL2AlbRJrmSUsdLwIQ/f2mIYiFibUFCtP7J7V3uCnUVg
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

gpio_virtuser_device_lockup_configfs() traverses dev->lookup_list and
lookup->entry_list without holding dev->lock in
gpio_virtuser_device_config_live_store(), while all configfs make_group()
and release() callbacks mutate and free those entries under dev->lock.

Concurrent live_store() calls racing with mkdir/rmdir of lookup or
lookup_entry directories traverse unlinked or freed list entries,
causing KASAN slab-use-after-free, list-poison general protection faults
in configfs_depend_item_unlocked(), and unbalanced
configfs_undepend_item_unlocked() calls. In addition, lookup groups with
an empty entry_list are skipped instead of being depended as leaf
entries.

Serialize configfs dependency locking under subsys->su_mutex followed by
dev->lock (matching configfs mkdir/rmdir lock order), release su_mutex
before calling gpio_virtuser_device_activate() while keeping dev->lock
held, track depended items per lookup and lookup entry so partial lockup
failures and activation failures roll back cleanly, and depend on empty
lookup groups as leaf entries.

Fixes: c7c434c1dba9 ("gpio: virtuser: lock up configfs that an instantiated device depends on")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/gpio/gpio-virtuser.c | 115 ++++++++++++++++++++++++++++-------
 1 file changed, 92 insertions(+), 23 deletions(-)

diff --git a/drivers/gpio/gpio-virtuser.c b/drivers/gpio/gpio-virtuser.c
index 2c50300..3ce9f5b 100644
--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1076,6 +1076,7 @@ struct gpio_virtuser_lookup {
 	char *con_id;
 
 	struct list_head entry_list;
+	bool depended;
 };
 
 static struct gpio_virtuser_lookup *
@@ -1096,6 +1097,7 @@ struct gpio_virtuser_lookup_entry {
 	/* Can be negative to indicate lookup by name. */
 	int offset;
 	enum gpio_lookup_flags flags;
+	bool depended;
 };
 
 static struct gpio_virtuser_lookup_entry *
@@ -1576,27 +1578,85 @@ gpio_virtuser_device_deactivate(struct gpio_virtuser_device *dev)
 }
 
 static void
-gpio_virtuser_device_lockup_configfs(struct gpio_virtuser_device *dev, bool lock)
+gpio_virtuser_device_unlock_configfs(struct gpio_virtuser_device *dev)
+{
+	struct gpio_virtuser_lookup_entry *entry;
+	struct gpio_virtuser_lookup *lookup;
+
+	lockdep_assert_held(&dev->lock);
+
+	list_for_each_entry(lookup, &dev->lookup_list, siblings) {
+		if (lookup->depended) {
+			configfs_undepend_item_unlocked(&lookup->group.cg_item);
+			lookup->depended = false;
+		}
+		list_for_each_entry(entry, &lookup->entry_list, siblings) {
+			if (entry->depended) {
+				configfs_undepend_item_unlocked(&entry->group.cg_item);
+				entry->depended = false;
+			}
+		}
+	}
+}
+
+static int gpio_virtuser_depend_item(struct configfs_subsystem *subsys,
+				     struct config_item *item, bool *depended)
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
+static int
+gpio_virtuser_device_lock_configfs(struct gpio_virtuser_device *dev)
 {
 	struct configfs_subsystem *subsys = dev->group.cg_subsys;
 	struct gpio_virtuser_lookup_entry *entry;
 	struct gpio_virtuser_lookup *lookup;
+	int ret;
+
+	lockdep_assert_held(&subsys->su_mutex);
+	lockdep_assert_held(&dev->lock);
 
 	/*
-	 * The device only needs to depend on leaf lookup entries. This is
+	 * The device only needs to depend on leaf entries. This is
 	 * sufficient to lock up all the configfs entries that the
 	 * instantiated, alive device depends on.
 	 */
 	list_for_each_entry(lookup, &dev->lookup_list, siblings) {
+		if (list_empty(&lookup->entry_list)) {
+			ret = gpio_virtuser_depend_item(subsys,
+							&lookup->group.cg_item,
+							&lookup->depended);
+			if (ret)
+				goto err_unlock;
+			continue;
+		}
+
 		list_for_each_entry(entry, &lookup->entry_list, siblings) {
-			if (lock)
-				WARN_ON(configfs_depend_item_unlocked(
-						subsys, &entry->group.cg_item));
-			else
-				configfs_undepend_item_unlocked(
-						&entry->group.cg_item);
+			ret = gpio_virtuser_depend_item(subsys,
+							&entry->group.cg_item,
+							&entry->depended);
+			if (ret)
+				goto err_unlock;
 		}
 	}
+
+	return 0;
+
+err_unlock:
+	gpio_virtuser_device_unlock_configfs(dev);
+	return ret;
 }
 
 static ssize_t
@@ -1604,6 +1664,7 @@ gpio_virtuser_device_config_live_store(struct config_item *item,
 				       const char *page, size_t count)
 {
 	struct gpio_virtuser_device *dev = to_gpio_virtuser_device(item);
+	struct configfs_subsystem *subsys = dev->group.cg_subsys;
 	int ret = 0;
 	bool live;
 
@@ -1611,24 +1672,32 @@ gpio_virtuser_device_config_live_store(struct config_item *item,
 	if (ret)
 		return ret;
 
-	if (live)
-		gpio_virtuser_device_lockup_configfs(dev, true);
+	if (live) {
+		mutex_lock(&subsys->su_mutex);
+		mutex_lock(&dev->lock);
+		if (gpio_virtuser_device_is_live(dev)) {
+			mutex_unlock(&dev->lock);
+			mutex_unlock(&subsys->su_mutex);
+			return -EPERM;
+		}
 
-	scoped_guard(mutex, &dev->lock) {
-		if (live == gpio_virtuser_device_is_live(dev))
-			ret = -EPERM;
-		else if (live)
+		ret = gpio_virtuser_device_lock_configfs(dev);
+		mutex_unlock(&subsys->su_mutex);
+		if (!ret) {
 			ret = gpio_virtuser_device_activate(dev);
-		else
-			gpio_virtuser_device_deactivate(dev);
-	}
+			if (ret)
+				gpio_virtuser_device_unlock_configfs(dev);
+		}
+		mutex_unlock(&dev->lock);
+	} else {
+		guard(mutex)(&dev->lock);
 
-	/*
-	 * Undepend is required only if device disablement (live == 0)
-	 * succeeds or if device enablement (live == 1) fails.
-	 */
-	if (live == !!ret)
-		gpio_virtuser_device_lockup_configfs(dev, false);
+		if (!gpio_virtuser_device_is_live(dev))
+			return -EPERM;
+
+		gpio_virtuser_device_deactivate(dev);
+		gpio_virtuser_device_unlock_configfs(dev);
+	}
 
 	return ret ?: count;
 }
-- 
2.43.0



