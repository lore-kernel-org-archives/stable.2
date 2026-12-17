Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533885;
	b=yPOSef+UOGBok5vBOU4isLfsAAsGAonVGymVoR6hplR8iikdwMUDjo+Gi38m/Sh7/pze
	 TxbPbaEZKDfXwwNGETxiru/N52omkcHKURluXIm0RIfRAvETE/EH6mRjFP5WXYzOaD2Lk
	 kxmc8DoWk7VhUcrcgIiVNoNKaade2MPfijFouMd0sNIXX0NdgZLBPI6z0AsMSmfbewkNP
	 P+LqDYuwtlLfLoux+qBf1OOiaos5LWACApsojUbbw304BtOmFIqm55AhFy1cyscqH336i
	 +mHmpSE2nI/rpzDkBrG2Pv/ixIxHXNNWesbI5nuhqQ5rm0ZP+XLjcKFa8bgJesbfXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AecPPg1ezLIPKA+/12z7M09B+KUKqrQsgx80THRVD0U=;
	b=XJHrgv/gcQwprDleFGMzIi22/7e4JkrHVds62c8C5KLpJIYPb4Yebp0Io7Q9WnaSnk3H
	 3oOo8m71wq6x4PVOEtzKUOlA1Nr+pIfq2PUkv9RrVdZ2shgAuaNuQQTsG4MeejamU/43c
	 WAD9oR4hP0KZdYEq7LXAk0c4wkMfXy1AU45gP1Y7KiGMqUSIsCh4XTSFwLYHYvT1A6671
	 GtGvZT6VKe5OahiyVvDQ31TgZ0ZZYm/YCW7NrA/3q53NK9vXtfCQa5LEoKzoFA/sPKZUZ
	 AC+bda+xSnXUKxy2yOLv2aUCcraDHmT5F+3vOLT+ZG8QGrxlGXQNjRxdsKHCi8h4vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1bTUXdO;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14891606A68B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14891606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1bTUXdO
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so17795806d6.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533884; x=1798138684; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AecPPg1ezLIPKA+/12z7M09B+KUKqrQsgx80THRVD0U=;
        b=d1bTUXdO+IKstCFXIZyyF6MZ97cClAwCN/kUDvh7+oAYyw/3AFQ8zDND2ALQb1IFmh
         U0y1eSImEKUQuKAGfZ+2R1nISjCCz8yqCj6r5G/kbSMOP2Yx8/p/6tl6w/XWH02gs3IR
         S941yIMQ5wo49IAZWWS80GUN77CH5CGfDkEx3ae7dii0FM9yxCSrVqYijr1TId9yBtOh
         rr5C5VpbMlNqon7QQ7y5eIi+q3SKZJ9raS17YNA3jVM0XcaKv3/5pC2tFmjWfv1DEWpD
         FhwvCcNH0Qp75ss++RDUy9DoGFDqoPoYIAdYTflyZWFJMxsS2/bHkW6B0bGWdAxyI8Jb
         LIeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533884; x=1798138684;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AecPPg1ezLIPKA+/12z7M09B+KUKqrQsgx80THRVD0U=;
        b=RjlBpDYvGD8FnqpgoTDEFZkT7/uWUrQVW4b16S0GMuHG2qOq3OtIOCwFQoKRj7Jjs3
         pHyXsWzHC3WajpP0riS+nIFMGYfP91HDUXEH6t1aBcpAcR3xarfzlylWPnIK+jLYJiWd
         VJVN5W337/HYvRYnKVhAFUFtS+k+oMpYCj8BMPPTn/iEOrc5dl0FKWWw7OYFdwVs/mzw
         /WQ4CZv88kEv7HFyBxVu9UXoDsJi7D8PdqOpKUEz++VazrBTpjfEBmwxrFE1V7elYTLJ
         Ztd6XRU8Hdlwa5EjGGPVsLbpvWFe/3enbVj5Hcp4UGmPqrGta0A9B4PTpZ+D4FyUyvVh
         2jUA==
X-Forwarded-Encrypted: i=1; AL+hErEoyvSyyw57sI+jRcySWvewgz6WlR5gV7XwDgZH8Bx2qNDtNFDds9JSMGAUKo/M4WnS5XKETSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzi5UfDydf2yU+0dgvppKx22I9iMP9s8lhoJXxSYvcxFjTHofA
	3yNEFO86f3ld2QmJ0I/rZTqsiBPWNH1CgtvyEMyqFOtz+4i3PPeeqRmrUBnDE0c94p6dalpC0Aa
	A9Mp6hyobt5EG23Y26TfAoQ==
X-Received: from qvjr6.prod.google.com ([2002:a05:6214:c46:b0:920:fee2:1621])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5009:b0:921:2010:4a0a with SMTP id 6a1803df08f44-924533476dbmr53523536d6.19.1797533883592;
 Thu, 17 Dec 2026 10:58:03 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:56 +0000
In-Reply-To: <20261217185756.3837321-1-madhavadas@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217185756.3837321-1-madhavadas@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185756.3837321-3-madhavadas@google.com>
Subject: [PATCH v3 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During Type-C hotplug and initial partner discovery, transient CC line
communication errors (UCSI_ERROR_CC_COMMUNICATION_ERR, mapped to -ECOMM
by ucsi_read_error()) can cause partner polling tasks such as alternate
mode discovery or PDO queries to fail on an early attempt.

ucsi_poll_worker() currently retries only on -EBUSY and -ETIMEDOUT,
dropping all remaining retries and freeing the work item immediately
when a callback returns -ECOMM.

Retry partner polling tasks on -ECOMM as well so transient CC
communication errors can recover on subsequent attempts while the
partner remains connected, with the following safeguards:

- Cap -ECOMM retries per task to UCSI_ECOMM_RETRIES (3) while still
  honoring uwork->count, and pace retries with at least HZ delay when a
  task is scheduled with 0 initial delay (such as ucsi_get_src_pdos()).
  This avoids firing retries back-to-back and prevents a persistent
  -ECOMM on 30-retry tasks (ucsi_get_src_pdos() and
  ucsi_check_altmodes()) from running 62 command cycles over 31 seconds
  holding con->lock and controller-wide ucsi->ppm_lock.
- Mark queued con->partner_tasks entries stale in
  ucsi_unregister_partner() under con->lock so stale retries from a
  disconnected partner are dropped even if a new partner connects before
  a delayed retry runs.
- Read into temporary buffers in ucsi_get_connector_status(),
  ucsi_get_src_pdos(), and ucsi_check_connector_capability(), updating
  con->status, con->src_pdos, and con->cap only on success. Because
  ucsi_sync_control_common() still reads MESSAGE_IN when
  UCSI_CCI_COMMAND_COMPLETE | UCSI_CCI_ERROR is set, staging the read
  preserves cached connector state across -ECOMM retries (such as
  prev_state in ucsi_check_connection()) without altering
  ucsi_sync_control_common() behavior for UCSI v1.0 DisplayPort entry
  or transport wrappers.
- In ucsi_check_altmodes(), only call
  typec_partner_set_num_altmodes(con->partner, 0) when !ret so retries
  do not prematurely clear the -1 pending state or emit spurious
  KOBJ_CHANGE uevents. When ucsi_poll_worker() stops retrying (or when
  ucsi_register_port() calls ucsi_check_altmodes() directly) with no
  other non-stale ucsi_check_altmodes task pending and no altmodes
  registered, publish 0 so number_of_alternate_modes does not remain
  hidden at -1.
- Suppress dev_err() for -ECOMM alongside -ETIMEDOUT in ucsi_read_pdos()
  and ucsi_check_altmodes() to avoid repeated error logging across
  retries.

Fixes: b9aa02ca39a4 ("usb: typec: ucsi: Add polling mechanism for partner tasks like alt mode checking")
Cc: stable@vger.kernel.org
Assisted-by: Google Gemini
Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 88 +++++++++++++++++++++++++++++------
 1 file changed, 74 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index dbf3a80c9561..cfd63c2f8230 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -37,6 +37,15 @@
  */
 #define UCSI_SWAP_TIMEOUT_MS	5000
 
+/*
+ * UCSI_ECOMM_RETRIES - Maximum retries for -ECOMM in partner polling tasks
+ *
+ * Cap retries on CC communication errors so a persistent -ECOMM does not
+ * inherit the full retry count of long-running polling tasks and cause
+ * excessive ppm_lock contention.
+ */
+#define UCSI_ECOMM_RETRIES	3
+
 void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
 {
 	/* Ignore bogus data in CCI if busy indicator is set. */
@@ -301,19 +310,37 @@ struct ucsi_work {
 	struct list_head node;
 	unsigned long delay;
 	unsigned int count;
+	unsigned int ecomm_retries;
+	bool stale;
 	struct ucsi_connector *con;
 	int (*cb)(struct ucsi_connector *);
 };
 
+static int ucsi_check_altmodes(struct ucsi_connector *con);
+
+static bool ucsi_partner_task_pending(struct ucsi_connector *con,
+				      int (*cb)(struct ucsi_connector *))
+{
+	struct ucsi_work *uwork;
+
+	list_for_each_entry(uwork, &con->partner_tasks, node) {
+		if (!uwork->stale && uwork->cb == cb)
+			return true;
+	}
+
+	return false;
+}
+
 static void ucsi_poll_worker(struct work_struct *work)
 {
 	struct ucsi_work *uwork = container_of(work, struct ucsi_work, work.work);
 	struct ucsi_connector *con = uwork->con;
+	bool retry = false;
 	int ret;
 
 	mutex_lock(&con->lock);
 
-	if (!con->partner) {
+	if (!con->partner || uwork->stale) {
 		list_del(&uwork->node);
 		mutex_unlock(&con->lock);
 		kfree(uwork);
@@ -322,10 +349,24 @@ static void ucsi_poll_worker(struct work_struct *work)
 
 	ret = uwork->cb(con);
 
-	if (uwork->count-- && (ret == -EBUSY || ret == -ETIMEDOUT)) {
-		queue_delayed_work(con->wq, &uwork->work, uwork->delay);
+	if (uwork->count) {
+		if (ret == -EBUSY || ret == -ETIMEDOUT) {
+			retry = true;
+		} else if (ret == -ECOMM && uwork->ecomm_retries) {
+			uwork->ecomm_retries--;
+			retry = true;
+		}
+	}
+
+	if (retry) {
+		uwork->count--;
+		queue_delayed_work(con->wq, &uwork->work, uwork->delay ?: HZ);
 	} else {
 		list_del(&uwork->node);
+		if (ret < 0 && uwork->cb == ucsi_check_altmodes &&
+		    !con->partner_altmode[0] &&
+		    !ucsi_partner_task_pending(con, ucsi_check_altmodes))
+			typec_partner_set_num_altmodes(con->partner, 0);
 		kfree(uwork);
 	}
 
@@ -347,6 +388,7 @@ static int ucsi_partner_task(struct ucsi_connector *con,
 
 	INIT_DELAYED_WORK(&uwork->work, ucsi_poll_worker);
 	uwork->count = retries;
+	uwork->ecomm_retries = UCSI_ECOMM_RETRIES;
 	uwork->delay = delay;
 	uwork->con = con;
 	uwork->cb = cb;
@@ -854,15 +896,20 @@ static void ucsi_unregister_altmodes(struct ucsi_connector *con, u8 recipient)
 
 static int ucsi_get_connector_status(struct ucsi_connector *con, bool conn_ack)
 {
+	DECLARE_BITMAP(status, UCSI_GET_CONNECTOR_STATUS_SIZE);
 	u64 command = UCSI_GET_CONNECTOR_STATUS | UCSI_CONNECTOR_NUMBER(con->num);
 	size_t size = min(sizeof(con->status),
 			  UCSI_MAX_DATA_LENGTH(con->ucsi));
 	int ret;
 
-	ret = ucsi_send_command_common(con->ucsi, command, &con->status, size,
+	bitmap_zero(status, UCSI_GET_CONNECTOR_STATUS_SIZE);
+	ret = ucsi_send_command_common(con->ucsi, command, status, size,
 				       NULL, 0, conn_ack);
+	if (ret < 0)
+		return ret;
 
-	return ret < 0 ? ret : 0;
+	memcpy(con->status, status, size);
+	return 0;
 }
 
 static int ucsi_read_pdos(struct ucsi_connector *con,
@@ -885,7 +932,7 @@ static int ucsi_read_pdos(struct ucsi_connector *con,
 	command |= is_source(role) ? UCSI_GET_PDOS_SRC_PDOS : 0;
 	ret = ucsi_send_command(ucsi, command, pdos + offset,
 				num_pdos * sizeof(u32));
-	if (ret < 0 && ret != -ETIMEDOUT)
+	if (ret < 0 && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(ucsi->dev, "UCSI_GET_PDOS failed (%d)\n", ret);
 
 	return ret;
@@ -921,12 +968,14 @@ static int ucsi_get_pdos(struct ucsi_connector *con, enum typec_role role,
 
 static int ucsi_get_src_pdos(struct ucsi_connector *con)
 {
+	u32 pdos[PDO_MAX_OBJECTS] = {};
 	int ret;
 
-	ret = ucsi_get_pdos(con, TYPEC_SOURCE, 1, con->src_pdos);
+	ret = ucsi_get_pdos(con, TYPEC_SOURCE, 1, pdos);
 	if (ret < 0)
 		return ret;
 
+	memcpy(con->src_pdos, pdos, sizeof(con->src_pdos));
 	con->num_pdos = ret;
 
 	ucsi_port_psy_changed(con);
@@ -1023,7 +1072,7 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
 	int ret, num_partner_am;
 
 	ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP);
-	if (ret && ret != -ETIMEDOUT)
+	if (ret && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(con->ucsi->dev,
 			"con%d: failed to register partner alt modes (%d)\n",
 			con->num, ret);
@@ -1036,10 +1085,11 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
 			con->ucsi->ops->add_partner_altmodes(con);
 		ucsi_altmode_update_active(con);
 		return 0;
-	} else {
-		typec_partner_set_num_altmodes(con->partner, 0);
 	}
 
+	if (!ret)
+		typec_partner_set_num_altmodes(con->partner, 0);
+
 	return ret;
 }
 
@@ -1079,13 +1129,13 @@ static int ucsi_register_partner_pdos(struct ucsi_connector *con)
 
 	cap = ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
 	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+		return PTR_ERR(cap);
 
 	con->partner_source_caps = cap;
 
 	cap = ucsi_get_pd_caps(con, TYPEC_SINK, true);
 	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+		return PTR_ERR(cap);
 
 	con->partner_sink_caps = cap;
 
@@ -1191,6 +1241,7 @@ static void ucsi_unregister_cable(struct ucsi_connector *con)
 
 static int ucsi_check_connector_capability(struct ucsi_connector *con)
 {
+	DECLARE_BITMAP(cap, UCSI_GET_CONNECTOR_CAPABILITY_SIZE);
 	u64 pd_revision;
 	u64 command;
 	int ret;
@@ -1198,13 +1249,15 @@ static int ucsi_check_connector_capability(struct ucsi_connector *con)
 	if (!con->partner || con->ucsi->version < UCSI_VERSION_2_1)
 		return 0;
 
+	bitmap_zero(cap, UCSI_GET_CONNECTOR_CAPABILITY_SIZE);
 	command = UCSI_GET_CONNECTOR_CAPABILITY | UCSI_CONNECTOR_NUMBER(con->num);
-	ret = ucsi_send_command(con->ucsi, command, &con->cap, sizeof(con->cap));
+	ret = ucsi_send_command(con->ucsi, command, cap, sizeof(cap));
 	if (ret < 0) {
 		dev_err(con->ucsi->dev, "GET_CONNECTOR_CAPABILITY failed (%d)\n", ret);
 		return ret;
 	}
 
+	memcpy(con->cap, cap, sizeof(con->cap));
 	pd_revision = UCSI_CONCAP(con, PARTNER_PD_REVISION_V2_1);
 	typec_partner_set_pd_revision(con->partner, UCSI_SPEC_REVISION_TO_BCD(pd_revision));
 
@@ -1318,9 +1371,14 @@ static int ucsi_register_partner(struct ucsi_connector *con)
 
 static void ucsi_unregister_partner(struct ucsi_connector *con)
 {
+	struct ucsi_work *uwork;
+
 	if (!con->partner)
 		return;
 
+	list_for_each_entry(uwork, &con->partner_tasks, node)
+		uwork->stale = true;
+
 	typec_set_mode(con->port, TYPEC_STATE_SAFE);
 	if (con->ucsi->ops->remove_partner_altmodes)
 		con->ucsi->ops->remove_partner_altmodes(con);
@@ -1985,7 +2043,9 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (con->partner && UCSI_CONSTAT(con, PWR_OPMODE) == UCSI_CONSTAT_PWR_OPMODE_PD) {
 		ucsi_register_device_pdos(con);
 		ucsi_get_src_pdos(con);
-		ucsi_check_altmodes(con);
+		if (ucsi_check_altmodes(con) < 0 && !con->partner_altmode[0] &&
+		    !ucsi_partner_task_pending(con, ucsi_check_altmodes))
+			typec_partner_set_num_altmodes(con->partner, 0);
 		ucsi_check_connector_capability(con);
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

