Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183200;
	b=RK0SedB54c1yH4le0nad0y7nGOKf6WGmM2BCo/LpQc08fmWHTHLBw01KD60s6EW2V1Pu
	 5aexcpejOckVuAMIVIF7JgSSThDmWA0G+i05M3/7le4/a4sWZbaHCCVKCRb1uJruCLRcJ
	 zaZSo5TrPJjYZvXCDA0caOaaXL99BoBxRgOfho5jdxSx/NqFQJK9OCDGnFCQRJVelPuKY
	 rdkKWULTi2tv0BRcP8sQhk5bNWG3L/GyU9ljbDIEbbRJLhMI5oCMW8DY4zGxf9ScMC27M
	 bLwfDuYruRENs/5Ghw2JDObFg64WxnHBC57j8k/JHw6+FwGl49ArNOj/J2nshmtRRoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rW2JAoYOBCMJSwq3wUPenWZxUS0OJ/Z8w2fQ6i7xCFQ=;
	b=GVXifRB85MzPohvOwv6HFZKeMPYh/y6HDian58G0LGVD/wJO5axgYpcwtl9a2hAkLweE
	 RZdKtGSdlY6JC4WzLphR2S4hyshIFRHzMixc0nGiaKyei4/C4HIli3V49SdvhLCQ8WS5G
	 6sXkdUw7nBVsdTHmGWzXtqgF7GazisCloEX4Q/PdzEsJFPswtGqcdVzt9WGf1cK9IzwQE
	 tnMIAAbDx8g+Z8JJhdaLx7lp5v4vf+Rv04LHoQlETZUfhCBRKX/9qJ7BoioGEAfE0hOVP
	 oxN3mYA5oOqI1JTqiFrE3mE6pU92DDXlPDQzaUvQRF3nn3jk3+gxBSfRxJSwazfuANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+KcHgKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5212D606A31D;
	Sun, 13 Dec 2026 17:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+KcHgKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E555E1F01562;
	Sun, 13 Dec 2026 17:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183200;
	bh=rW2JAoYOBCMJSwq3wUPenWZxUS0OJ/Z8w2fQ6i7xCFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+KcHgKe5Ym2BClfdnUAHmpigcZtK5izXLOEuX4/WmpRJxRBc40Ix4+SAVZPVUy6L
	 Bt48a3vwq7xMWOcFKF4lJprqupeU6Qn4yEJe3JMcS1UyTqw0ZIFV+sZFaOhxlg5IPe
	 1QTl3rlTfaEk4Peqffrv9dSuDxEy7Da0HNbFzRT4u+l0b4YrlWL1RQGMCljXYzrcfY
	 RGdC/hqZ9IzTweCBbBOvS38vKchnA4gyQRNehKGF5ROIhei1xh8SjCc/lwIvxdTI7z
	 mAPhzGfBtRFyF8Uzf/MlT5IyO0r/Ic1meEmV+s4hePh9ZBGDrLeh3G2FwMOfFLhcSv
	 oy4E2dYbQTIWA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 1/2] regulator: core: Drain forwarded event work on unregister and error
Date: Sun, 13 Dec 2026 17:32:45 +0000
Message-ID: <20261213173303.3561761-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213173303.3561761-1-lee@kernel.org>
References: <20261213173303.3561761-1-lee@kernel.org>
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

In regulator_register(), the wash error path releases rdev->supply and
drops the device reference without calling
unregister_regulator_event_forwarding(), leaving a dangling notifier
attached to the supply chain after rdev is freed.

Furthermore, regulator_event_forward_notifier() queues dynamically
allocated work items on system_highpri_wq that pin rdev->dev but do not
pin rdev->desc, which belongs to the regulator driver and can be freed
as soon as regulator_register() fails or regulator_unregister() returns.
An already-queued regulator_event_work_fn() running afterwards calls
rdev_get_name() and dereferences a dangling rdev->desc->name.

Embed supply_fwd_work and an atomic_long_t supply_fwd_events bitmask in
struct regulator_dev instead of allocating per-event work items.  In
regulator_unregister(), unregister rdev->bdev first so asynchronous
regulator_bus_probe() cannot re-attach supply forwarding, mark
rdev->unregistered and tear down rdev->supply and event forwarding under
rdev->mutex (so concurrent regulator_resolve_supply() calls bail out
with -ENODEV and serialise link_and_create_debugfs() under
regulator_list_mutex), and permanently disable supply_fwd_work with
disable_work_sync() outside rdev->mutex.  Also unregister event
forwarding and call disable_work_sync() in regulator_register()'s wash
path.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Closes: https://sashiko.dev/#/bug/linux-c298f465-43b5-4d9a-a205-248c300f31e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Embed supply_fwd_work and atomic_long_t supply_fwd_events in struct
   regulator_dev instead of allocating per-event work items
 - Unregister rdev->bdev before supply teardown in regulator_unregister(),
   share regulator_teardown_supply() between regulator_unregister() and
   regulator_register()'s wash path (setting rdev->unregistered under
   rdev->mutex and calling disable_work_sync() outside rdev->mutex), and
   serialise link_and_create_debugfs() under regulator_list_mutex

 drivers/regulator/core.c         | 122 +++++++++++++++++--------------
 include/linux/regulator/driver.h |   3 +
 2 files changed, 70 insertions(+), 55 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..fe667f56d16f 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -87,19 +87,6 @@ struct regulator_supply_alias {
 	const char *alias_supply;
 };
 
-/*
- * Work item used to forward regulator events.
- *
- * @work: workqueue entry
- * @rdev: regulator device to notify (consumer receiving the forwarded event)
- * @event: event code to be forwarded
- */
-struct regulator_event_work {
-	struct work_struct work;
-	struct regulator_dev *rdev;
-	unsigned long event;
-};
-
 static int _regulator_enable(struct regulator *regulator, ktime_t *last_on);
 static int _regulator_is_enabled(struct regulator_dev *rdev);
 static int _regulator_disable(struct regulator *regulator);
@@ -1710,27 +1697,27 @@ static int set_machine_constraints(struct regulator_dev *rdev,
 }
 
 /**
- * regulator_event_work_fn - process a deferred regulator event
- * @work: work_struct queued by the notifier
+ * regulator_event_work_fn - process deferred regulator events
+ * @work: work_struct embedded in the regulator device
  *
  * Calls the regulator's notifier chain in process context while holding
- * the rdev lock, then releases the device reference.
+ * the rdev lock for any pending forwarded supply events.
  */
 static void regulator_event_work_fn(struct work_struct *work)
 {
-	struct regulator_event_work *rew =
-		container_of(work, struct regulator_event_work, work);
-	struct regulator_dev *rdev = rew->rdev;
+	struct regulator_dev *rdev =
+		container_of(work, struct regulator_dev, supply_fwd_work);
+	unsigned long events = atomic_long_xchg(&rdev->supply_fwd_events, 0);
 	int ret;
 
+	if (!events)
+		return;
+
 	regulator_lock(rdev);
-	ret = regulator_notifier_call_chain(rdev, rew->event, NULL);
+	ret = regulator_notifier_call_chain(rdev, events, NULL);
 	regulator_unlock(rdev);
 	if (ret == NOTIFY_BAD)
 		dev_err(rdev_get_dev(rdev), "failed to forward regulator event\n");
-
-	put_device(rdev_get_dev(rdev));
-	kfree(rew);
 }
 
 /**
@@ -1739,9 +1726,8 @@ static void regulator_event_work_fn(struct work_struct *work)
  * @event: regulator event code
  * @data:  unused
  *
- * Packages the event into a work item and schedules it in process context.
- * Takes a reference on @rdev->dev to pin the regulator until the work
- * completes (see put_device() in the worker).
+ * Records the event bitmask and schedules the embedded work item in
+ * process context.
  *
  * Return: NOTIFY_OK on success, NOTIFY_DONE for events that are not forwarded.
  */
@@ -1751,7 +1737,6 @@ static int regulator_event_forward_notifier(struct notifier_block *nb,
 {
 	struct regulator_dev *rdev = container_of(nb, struct regulator_dev,
 						  supply_fwd_nb);
-	struct regulator_event_work *rew;
 
 	switch (event) {
 	case REGULATOR_EVENT_UNDER_VOLTAGE:
@@ -1761,16 +1746,8 @@ static int regulator_event_forward_notifier(struct notifier_block *nb,
 		return NOTIFY_DONE;
 	}
 
-	rew = kmalloc_obj(*rew, GFP_ATOMIC);
-	if (!rew)
-		return NOTIFY_DONE;
-
-	get_device(rdev_get_dev(rdev));
-	rew->rdev = rdev;
-	rew->event = event;
-	INIT_WORK(&rew->work, regulator_event_work_fn);
-
-	queue_work(system_highpri_wq, &rew->work);
+	atomic_long_or(event, &rdev->supply_fwd_events);
+	queue_work(system_highpri_wq, &rdev->supply_fwd_work);
 
 	return NOTIFY_OK;
 }
@@ -1809,13 +1786,29 @@ static int register_regulator_event_forwarding(struct regulator_dev *rdev)
 
 static void unregister_regulator_event_forwarding(struct regulator_dev *rdev)
 {
-	if (!rdev->supply_fwd_nb.notifier_call)
+	if (!rdev->supply || !rdev->supply_fwd_nb.notifier_call)
 		return;
 
 	regulator_unregister_notifier(rdev->supply, &rdev->supply_fwd_nb);
 	rdev->supply_fwd_nb.notifier_call = NULL;
 }
 
+static struct regulator *regulator_teardown_supply(struct regulator_dev *rdev)
+{
+	struct regulator *supply;
+
+	regulator_lock(rdev);
+	WRITE_ONCE(rdev->unregistered, true);
+	supply = rdev->supply;
+	unregister_regulator_event_forwarding(rdev);
+	WRITE_ONCE(rdev->supply, NULL);
+	regulator_unlock(rdev);
+
+	disable_work_sync(&rdev->supply_fwd_work);
+
+	return supply;
+}
+
 /**
  * set_supply - set regulator supply regulator
  * @rdev: regulator (locked)
@@ -1837,7 +1830,8 @@ static int set_supply(struct regulator_dev *rdev,
 	if (!try_module_get(supply_rdev->owner))
 		return -ENODEV;
 
-	rdev->supply = create_regulator(supply_rdev, &rdev->dev, "SUPPLY");
+	WRITE_ONCE(rdev->supply,
+		   create_regulator(supply_rdev, &rdev->dev, "SUPPLY"));
 	if (rdev->supply == NULL) {
 		module_put(supply_rdev->owner);
 		err = -ENOMEM;
@@ -2243,7 +2237,7 @@ static int regulator_resolve_supply(struct regulator_dev *rdev)
 		return 0;
 
 	/* Supply already resolved? (fast-path without locking contention) */
-	if (rdev->supply && !rdev->constraints_pending)
+	if (READ_ONCE(rdev->supply) && !rdev->constraints_pending)
 		return 0;
 
 	/* first do a dt based lookup on the node described in the virtual
@@ -2323,6 +2317,12 @@ static int regulator_resolve_supply(struct regulator_dev *rdev)
 	 */
 	regulator_lock_two(rdev, r, &ww_ctx);
 
+	if (rdev->unregistered) {
+		regulator_unlock_two(rdev, r, &ww_ctx);
+		ret = -ENODEV;
+		goto out_put;
+	}
+
 	/* Supply just resolved by a concurrent task? */
 	if (rdev->supply) {
 		/* Constraints might still be pending due to concurrency. */
@@ -2373,6 +2373,12 @@ static int regulator_resolve_supply(struct regulator_dev *rdev)
 	 * constraints, if necessary.
 	 */
 	regulator_lock_dependent(rdev, &ww_ctx);
+	if (rdev->unregistered) {
+		regulator_unlock_dependent(rdev, &ww_ctx);
+		ret = -ENODEV;
+		goto out_put;
+	}
+
 	if (rdev->constraints_pending) {
 		if (!rdev->supply) {
 			/*
@@ -2422,11 +2428,14 @@ static int regulator_resolve_supply(struct regulator_dev *rdev)
 
 	regulator_unlock_dependent(rdev, &ww_ctx);
 
-	if (!do_final_setup)
-		goto out_put;
-
-	/* rdev->supply was created in set_supply() */
-	link_and_create_debugfs(rdev->supply, rdev->supply->rdev, &rdev->dev);
+	if (do_final_setup) {
+		mutex_lock(&regulator_list_mutex);
+		if (!READ_ONCE(rdev->unregistered) &&
+		    READ_ONCE(rdev->supply) == supply)
+			/* rdev->supply was created in set_supply() */
+			link_and_create_debugfs(supply, r, &rdev->dev);
+		mutex_unlock(&regulator_list_mutex);
+	}
 
 out_put:
 	put_device(&r->dev);
@@ -2436,7 +2445,7 @@ static int regulator_resolve_supply(struct regulator_dev *rdev)
 unset_supply:
 	lockdep_assert_held_once(&rdev->mutex.base);
 	lockdep_assert_held_once(&r->mutex.base);
-	rdev->supply = NULL;
+	WRITE_ONCE(rdev->supply, NULL);
 	regulator_unlock_two(rdev, supply->rdev, &ww_ctx);
 
 	regulator_put(supply);
@@ -6224,6 +6233,7 @@ regulator_register(struct device *dev,
 	INIT_LIST_HEAD(&rdev->list);
 	BLOCKING_INIT_NOTIFIER_HEAD(&rdev->notifier);
 	INIT_DELAYED_WORK(&rdev->disable_work, regulator_disable_work);
+	INIT_WORK(&rdev->supply_fwd_work, regulator_event_work_fn);
 
 	if (init_data && init_data->supply_regulator)
 		rdev->supply_name = init_data->supply_regulator;
@@ -6392,7 +6402,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
-	regulator_put(rdev->supply);
+	regulator_put(regulator_teardown_supply(rdev));
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);
 	regulator_ena_gpio_free(rdev);
@@ -6417,18 +6427,23 @@ EXPORT_SYMBOL_GPL(regulator_register);
  */
 void regulator_unregister(struct regulator_dev *rdev)
 {
+	struct regulator *supply;
+
 	if (rdev == NULL)
 		return;
 
+	if (rdev->bdev.bus == &regulator_bus)
+		/* only if the device was added in the first place */
+		device_unregister(&rdev->bdev);
+
 	disable_delayed_work_sync(&rdev->disable_work);
 
-	if (rdev->supply) {
-		regulator_unregister_notifier(rdev->supply,
-					      &rdev->supply_fwd_nb);
+	supply = regulator_teardown_supply(rdev);
 
+	if (supply) {
 		while (rdev->use_count--)
-			regulator_disable(rdev->supply);
-		regulator_put(rdev->supply);
+			regulator_disable(supply);
+		regulator_put(supply);
 	}
 
 	mutex_lock(&regulator_list_mutex);
@@ -6438,9 +6453,6 @@ void regulator_unregister(struct regulator_dev *rdev)
 	unset_regulator_supplies(rdev);
 	list_del(&rdev->list);
 	regulator_ena_gpio_free(rdev);
-	if (rdev->bdev.bus == &regulator_bus)
-		/* only if the device was added in the first place */
-		device_unregister(&rdev->bdev);
 	device_unregister(&rdev->dev);
 
 	mutex_unlock(&regulator_list_mutex);
diff --git a/include/linux/regulator/driver.h b/include/linux/regulator/driver.h
index af2e2bb613da..f6f2c9d8d893 100644
--- a/include/linux/regulator/driver.h
+++ b/include/linux/regulator/driver.h
@@ -672,6 +672,9 @@ struct regulator_dev {
 
 	/* regulator notification forwarding */
 	struct notifier_block supply_fwd_nb;
+	struct work_struct supply_fwd_work;
+	atomic_long_t supply_fwd_events;
+	bool unregistered;
 };
 
 /*
-- 
2.56.1.987.g2ec0ab4260-goog

