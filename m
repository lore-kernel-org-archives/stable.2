Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488830;
	b=j5Ks6yDjrake/no1aNjBnYp32opLdcnDr/zYem0L1jrh89hOlqPeL4CxOGIJ6CslGQ5B
	 DIbE/Ui2lB92SY0lO/7NIgQ7HXpVcv6Tdmmsu916rDz2Xfnhj96BJqY0z2BLeXnDy8NMX
	 iNWAbFs9xuzQ95ZVA16OuJuPQ6Xxyu1PTXck/cyeMF/Gv3+mAMIwTvRYBMUWWZUmvOQpq
	 HzfXiqAMX1HI3T1L97MzIPGBWbImp74SJ+i6pACqssi7JOI7CmtkTD/y0uAyFjbYiOOCh
	 ki31as1Ov8YwTLlcZVWMbmu2Pl6ayTOX3VTvvYCD16/iBX/88e2Xq+dY9UAqLbOdeSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cyD3uFNA/YdfAKSAVxVdGHDxdiYV5eo7MM03tgRhG4M=;
	b=lMbS+ng5bYnpAvjprfBurKL8sttbMVTNsbscKxsP+3BQ4vIgGv6CRyyFIsCHH2ljwyCH
	 CH60FREAgOP9N9A/os/i9JgoF6DaknsVKVm6BDdGDoq0rzWWhM39kAgMY2EkthMhgEvN4
	 nLKLQiKk9gOaYyHWacepgYmh+Ik6K0rSKcW0f+Io6JofPOSg6eNnPWeV3PpKEXovdL7fw
	 yHoofK/tjgwe/HBx59LPqnsi1XXXtRrMBN746WTk03GmWIfgKx8aotA9mu3LtWlq0c0Jw
	 OF31GnmfLaRr7U72Be7gEdbcEvcZZCGWu0iPhFHBYGjBV3hbw52Y8UdapL+jabOC7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X3Sjp76C;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CDC606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X3Sjp76C
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-537548d4bc0so11213091cf.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488829; x=1798093629; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyD3uFNA/YdfAKSAVxVdGHDxdiYV5eo7MM03tgRhG4M=;
        b=X3Sjp76CZhBpJB3IgM4Aiqf9bJkh6j4Ge3Im8g8tZ09Ccj9TZVhhO2uHM+iph2dkXQ
         002O8pV6l7S/NtLTbuhG6mnt/d/wODY8XZtTj2WAp0YmVnIZwG8wh1o5wcwFsfB1ZA4l
         JWnd9vzAAXrkNncVESz4NlPftYrZV79aFf3ZqFvrul1uJ+rOcY3+wjLYSnDb5lBVDHlD
         j31gd4RlVnAp43tLzwSi+lKx/OSjwmq4NAAmYd58KVt3CVRWqu489ZPbRPmD995M5NaO
         R9pflQNc+oPcPFt/cXG3eXoIk9JqqPLAV/uOc2pwpOE2DMPXig7yVnElNXKVtLBK/eeU
         23Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488829; x=1798093629;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyD3uFNA/YdfAKSAVxVdGHDxdiYV5eo7MM03tgRhG4M=;
        b=lXMWWYCwVhYVRWTh4xs/I29KnNAu2eETPi1N2SQUBZBQFXJcPsBbxs/lRm0zcx1yZK
         m3K95ggAoJcYBwCXYajW2Sw9c9NltsO/OXJ+dYh3rFrYB9fYHicwC7fTgnoClfxEG+Pc
         IRUsJj7lRhsjd2wK3YBkzXPv7a0ViR9SE11ZmZw0XjbiKNZvD1qsj7Rrs+h9LsA102QU
         ZW339KdcApaug8QO5xzoruc/h7K3OJyxrL2rJMBRY1GGH83nS6xAh04kHFsQkHCNFFVL
         V7jhWq4Pfu6iOruqDiflYioIZEwNnAL0emx5TGHxxSj3j8PdK10Zz2PiM5kaAsM9yb6J
         BJ3w==
X-Forwarded-Encrypted: i=1; AL+hErEQ9ErYaK2IQ5BX1REfBjCZEXLxvO5c/wYusjccfDcwIH6h4lmdjeztkAmNI32KESedlsqF52A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzDbv1g6PQigecJ1N4gqBr/fM6mgi5dOTRRToaTSpHsLe3HidA
	dUIdz3o8SuDKDuXPoirLoeQC/NZjYk2SU9QFU4OSFdds0ATRHcdwD0yArOu4458atiZU+Hz+5mI
	BIKnkevLJkhL0D+zzKKHARQ==
X-Received: from qtcpo28-n1.prod.google.com ([2002:a05:622a:e41c:10b0:55a:2bce:723])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622b:307:b0:560:2320:33be with SMTP id d75a77b69052e-56050b4a187mr8926841cf.66.1797488828479;
 Wed, 16 Dec 2026 22:27:08 -0800 (PST)
Date: Thu, 17 Dec 2026 06:26:50 +0000
In-Reply-To: <20261217062650.2954177-1-madhavadas@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217062650.2954177-1-madhavadas@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217062650.2954177-3-madhavadas@google.com>
Subject: [PATCH v2 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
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
  other ucsi_check_altmodes task pending and no altmodes registered,
  publish 0 so number_of_alternate_modes does not remain hidden at -1.
- Make ucsi_register_partner_pdos() and ucsi_check_cable() resume from
  the incomplete step (avoiding storing an ERR_PTR in con->partner_pd,
  and preserving already-registered partner PD capabilities and valid
  non-eMarked cable devices) instead of short-circuiting on retry or
  tearing down valid registrations.
- Suppress dev_err() for -ECOMM alongside -ETIMEDOUT in ucsi_read_pdos()
  and ucsi_check_altmodes() to avoid repeated error logging across
  retries.

Fixes: b9aa02ca39a4 ("usb: typec: ucsi: Add polling mechanism for partner tasks like alt mode checking")
Cc: stable@vger.kernel.org
Assisted-by: Google Gemini
Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 148 ++++++++++++++++++++++++----------
 1 file changed, 106 insertions(+), 42 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index dbf3a80c9561..c7b9d8100846 100644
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
@@ -301,14 +310,31 @@ struct ucsi_work {
 	struct list_head node;
 	unsigned long delay;
 	unsigned int count;
+	unsigned int ecomm_retries;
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
+		if (uwork->cb == cb)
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
@@ -322,10 +348,24 @@ static void ucsi_poll_worker(struct work_struct *work)
 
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
 
@@ -347,6 +387,7 @@ static int ucsi_partner_task(struct ucsi_connector *con,
 
 	INIT_DELAYED_WORK(&uwork->work, ucsi_poll_worker);
 	uwork->count = retries;
+	uwork->ecomm_retries = UCSI_ECOMM_RETRIES;
 	uwork->delay = delay;
 	uwork->con = con;
 	uwork->cb = cb;
@@ -854,15 +895,20 @@ static void ucsi_unregister_altmodes(struct ucsi_connector *con, u8 recipient)
 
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
@@ -885,7 +931,7 @@ static int ucsi_read_pdos(struct ucsi_connector *con,
 	command |= is_source(role) ? UCSI_GET_PDOS_SRC_PDOS : 0;
 	ret = ucsi_send_command(ucsi, command, pdos + offset,
 				num_pdos * sizeof(u32));
-	if (ret < 0 && ret != -ETIMEDOUT)
+	if (ret < 0 && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(ucsi->dev, "UCSI_GET_PDOS failed (%d)\n", ret);
 
 	return ret;
@@ -921,12 +967,14 @@ static int ucsi_get_pdos(struct ucsi_connector *con, enum typec_role role,
 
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
@@ -1023,7 +1071,7 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
 	int ret, num_partner_am;
 
 	ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP);
-	if (ret && ret != -ETIMEDOUT)
+	if (ret && ret != -ETIMEDOUT && ret != -ECOMM)
 		dev_err(con->ucsi->dev,
 			"con%d: failed to register partner alt modes (%d)\n",
 			con->num, ret);
@@ -1036,10 +1084,11 @@ static int ucsi_check_altmodes(struct ucsi_connector *con)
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
 
@@ -1069,25 +1118,31 @@ static int ucsi_register_partner_pdos(struct ucsi_connector *con)
 {
 	struct usb_power_delivery_desc desc = { con->ucsi->cap.pd_version };
 	struct usb_power_delivery_capabilities *cap;
+	struct usb_power_delivery *pd;
 
-	if (con->partner_pd)
-		return 0;
+	if (!con->partner_pd) {
+		pd = typec_partner_usb_power_delivery_register(con->partner, &desc);
+		if (IS_ERR(pd))
+			return PTR_ERR(pd);
 
-	con->partner_pd = typec_partner_usb_power_delivery_register(con->partner, &desc);
-	if (IS_ERR(con->partner_pd))
-		return PTR_ERR(con->partner_pd);
+		con->partner_pd = pd;
+	}
 
-	cap = ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
-	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+	if (!con->partner_source_caps) {
+		cap = ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
+		if (IS_ERR(cap))
+			return PTR_ERR(cap);
 
-	con->partner_source_caps = cap;
+		con->partner_source_caps = cap;
+	}
 
-	cap = ucsi_get_pd_caps(con, TYPEC_SINK, true);
-	if (IS_ERR(cap))
-	    return PTR_ERR(cap);
+	if (!con->partner_sink_caps) {
+		cap = ucsi_get_pd_caps(con, TYPEC_SINK, true);
+		if (IS_ERR(cap))
+			return PTR_ERR(cap);
 
-	con->partner_sink_caps = cap;
+		con->partner_sink_caps = cap;
+	}
 
 	return typec_partner_set_usb_power_delivery(con->partner, con->partner_pd);
 }
@@ -1191,6 +1246,7 @@ static void ucsi_unregister_cable(struct ucsi_connector *con)
 
 static int ucsi_check_connector_capability(struct ucsi_connector *con)
 {
+	DECLARE_BITMAP(cap, UCSI_GET_CONNECTOR_CAPABILITY_SIZE);
 	u64 pd_revision;
 	u64 command;
 	int ret;
@@ -1198,13 +1254,15 @@ static int ucsi_check_connector_capability(struct ucsi_connector *con)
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
 
@@ -1417,33 +1475,37 @@ static int ucsi_check_cable(struct ucsi_connector *con)
 {
 	int ret, num_plug_am;
 
-	if (con->cable)
-		return 0;
-
-	ret = ucsi_register_cable(con);
-	if (ret < 0)
-		return ret;
+	if (!con->cable) {
+		ret = ucsi_register_cable(con);
+		if (ret < 0)
+			return ret;
+	}
 
-	if (con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) {
+	if ((con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) &&
+	    !con->cable_identity.id_header) {
 		ret = ucsi_get_cable_identity(con);
 		if (ret < 0)
 			return ret;
 	}
 
 	if (con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS) {
-		ret = ucsi_register_plug(con);
-		if (ret < 0)
-			return ret;
+		if (!con->plug) {
+			ret = ucsi_register_plug(con);
+			if (ret < 0)
+				return ret;
+		}
 
-		ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
-		if (ret < 0)
-			return ret;
+		if (!con->plug_altmode[0]) {
+			ret = ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
+			if (ret < 0 && !con->plug_altmode[0])
+				return ret;
 
-		if (con->plug_altmode[0]) {
-			num_plug_am = ucsi_get_num_altmode(con->plug_altmode);
-			typec_plug_set_num_altmodes(con->plug, num_plug_am);
-		} else {
-			typec_plug_set_num_altmodes(con->plug, 0);
+			if (con->plug_altmode[0]) {
+				num_plug_am = ucsi_get_num_altmode(con->plug_altmode);
+				typec_plug_set_num_altmodes(con->plug, num_plug_am);
+			} else {
+				typec_plug_set_num_altmodes(con->plug, 0);
+			}
 		}
 	}
 
@@ -1985,7 +2047,9 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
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

