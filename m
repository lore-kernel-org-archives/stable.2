Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661270;
	b=xjokpG2IotBGKqkmaDrPJ4tTGm4El0bZt4OTbdLW2cCK10maM+RgZOimdk2CtNylFCTe
	 n8czCc7iTQOwMbZFOy0OhJZ/yBAfzcIjqjl6oxxxxfDeQDD1YanXb7j6ndMHCo9KEvQG3
	 1Wui1q9vjsNCFTwKalErmIwODfEnmMiODC4Cjc45d6x8n7FMAM8CtDvUVzYrpNqDBuihC
	 Hab2/XV+S68ykCSJOZKwNrGj21JVVnaYYx/fNAv0tPlwhRWi3iEN5QuNOuiEu6hBRjn2A
	 woyi+ke4M79ncpYhw9KW+Z1jOedWdYHgHzRVS3S34nzxGLOwzlAIqwCUiOSh5T2Sp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sm14ApjEfX/677x+VFcRP8681413okQY8VI/IQ/+tzc=;
	b=deM291QH0IyyrH/GWEzKA2i/p922md8hOUKRUb02jmELQUjQmFbvLvDu16WhBc+thSWt
	 SD0bwXZPlDjyU1O/x1ZwiRLM02tFoMAX3mE+l2uxMw2XUTcKc6/DDrKOLn/Y/HqGK+S0C
	 7j56TCRnIEye+GivSO91go2c5GNy/MeLuhAdtOS1foUxxmJd/zJjLEXp5qStIVgfPldTJ
	 BcUoRLEfbTVflRI1XgiW7ucpw8rIl3bYvMl82LZh1/bweSJ8u1QUJLrA71MJe7kwiDGid
	 gtSvp2sAGjZiK+gxXjufKu8SOVDiN7Syj8Tj26NybdqBInQomVLX8jMdd/Ll7I4jj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvI68SCC;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD09606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvI68SCC
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1293858a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661269; x=1798266069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sm14ApjEfX/677x+VFcRP8681413okQY8VI/IQ/+tzc=;
        b=dvI68SCC578NVHgcVPiFgyqkE5KujN7TUMX3PUGt5NtvizYakwRBgaV/Wfv8Tof1dC
         4/RYsnWSv7n1a0IgMeoj6RPPPAA8BtD43GzArm3wv3yYE68hKrxSU4dWr2ShrevWztgQ
         ed9ymbJQmioeX4e5rIX4bBoI81/VCG5fhgwgTAksV0+Eb42cIuWv0VeqIT88J687BYis
         pLbyTZVlvQxa9BYivaS1drZ4bQk8olCFWrRpmzzqOgKxE1ByUM0CCeFX1qlWnciY/qNk
         uEu3cvJ8Vr1SSNFW2ye4YTNcvaLY0gL1LjF8RDkL/YL25jHO8L9uGXsAd7+TjdfjZtUr
         DuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661269; x=1798266069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sm14ApjEfX/677x+VFcRP8681413okQY8VI/IQ/+tzc=;
        b=oFCYtg05ucjzacDELUOJcqtX+DDYjEHG08lXAj2Cj7kOWbe/9lb7ZHAH+afFk5ogR8
         aK03rskh94/J2AP9b/F7m9J2dYaXVSdSAFX3h4dQ5t2ETl6G8B4HPkL2KXW5sHSKDupj
         MpoDl0eSFmls5VEUtE9gvCnzJ1naxNIHuVb/VOJXlEqONahGqRYqG/Oz5azWxTFI5YH+
         b5gFAKYCOoE6btFkSVTWy9CSW3MEz5nOrmYmHPks7czSEKHUklvN5vq0NVrPs7lGWAlB
         772+KZqP0r3nfRfu9l7uTK4EGvB5c3GAkKgNiTJkI3BOK/yBAe5BuGaMwvL9RrRecYge
         7kNw==
X-Forwarded-Encrypted: i=1; AL+hErEZecZ3eMkevZ9ieesx0GSJf3jcZg2W+cqEaRGtlUJt2ggdmO9XccdP5bgnbahrYhQ1dXRqTFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNRffc3KyKYrMatLU8m9DeYTs3rYcF89Tf9ZOEgggQYMXj0ikr
	9/wr7KqX6YA0CTLu3o+D5TT/t4c9yvP4uApWsinEQNbgpRFUDIlBMtNq
X-Gm-Gg: AZFdTZfEK81Czp9nXHE8BsRBhr7W7ZZShON0Z9+jysNZHrgo+iJzrRjsrIQkWHtDuuB
	FEIIu9dHk06RIi9VtGJLGkUZGyv9tznkaEjUbOimIbyukPLAoEl878gSjyATL3ukiV4j3pXOEZv
	UmHYMDUxeQc7eAUUwJxLtGQf82ACnGD3U22n85JT+neWg17HwoBbTxG4lFORvY1h9GTA0LAx/21
	3ymglI67ajyvp2fAQ7+kSO3aNwP1XNjcK/rYXFJ5eimxY0m6ktXQlITbXrFY77PhPau88M73/VG
	YsbAoSUAZjAEVeniWvQp7A8i5B7y4BIIsl0gOvwNcqLS+8LUdZa7K2w7OtEW8iLSepjLr68Tc7l
	tnX34CdEzn3LMbtyEdmIgOh2liQ1bbKcvX6ir7DCeQ81RKS94D4bKVwE00cfE4oKKeGes86CYo2
	CEpPx4hq22SD5Ao9KC/qh7W3b3gCYN1X+Mdt2JG+3JQpReObQLkNqV1Rp4Xvm47bCis65QBZjq4
	ems2ymUmRs48GpsU3udOG4OOhQezekZHnRhhzPKbqCzoBkt+aKfn3ISCT9nqG1IYP/PzC/yv+Ir
	L4+68R2t4f8ASMbYzb4n0ebVApIYbTFTL6mlwWbAZuRkwX8qeTcnLprbNBXUIIMJzByjkQ6TB4e
	Q3qAK2WwC+rQ+HUksc3CdtA==
X-Received: by 2002:a17:90b:1dcb:b0:3b9:7106:285c with SMTP id 98e67ed59e1d1-3b9b3c0f636mr752856a91.39.1797661268816;
        Fri, 18 Dec 2026 22:21:08 -0800 (PST)
Received: from localhost (220-135-95-34.hinet-ip.hinet.net. [220.135.95.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060c697sm1369780a91.3.2026.12.18.22.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:21:08 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Amber Kao <amber.kao@ite.com.tw>,
	Jeson Yang <jeson.yang@ite.com.tw>,
	Yaode Fang <Yaode.Fang@ite.com.tw>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 2/2] usb: typec: ucsi: recover from silent PPM completion in sync_control
Date: Sat, 19 Dec 2026 14:20:51 +0800
Message-ID: <20261219062051.2858761-2-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219062051.2858761-1-acelan@gmail.com>
References: <20261219062051.2858761-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
ACK_COMPLETE for ACK_CC_CI) in CCI, but the notification never reaches
the OS, so ucsi_sync_control_common() is never woken up.  The driver
then waits UCSI_TIMEOUT_MS and returns -ETIMEDOUT even though the PPM
finished the command.  When this hits during initialization,
ucsi_init_work() fails with "PPM init failed" and the Type-C ports are
never registered.

This has been seen on several Dell laptops.  The EC logs show the
completion event being sent, and reading CCI back after the timeout
shows the completion bit already set.

When the wait times out, read CCI back once with ->poll_cci().  If it
reports the completion being waited for, hand it to ucsi_notify_common()
as the lost notification would have done, so BUSY is honoured and a
connector change in the same CCI is dispatched.  Otherwise, or if
->poll_cci() fails, return -ETIMEDOUT as before.

CCI does not identify the command it completes.  A command that was
never acknowledged, because it failed or timed out, can leave its
COMMAND_COMPLETE behind, and a later command must not be completed from
it.  Only recover a command when every earlier one was acknowledged; a
successful ACK_CC_CI or a PPM reset re-establishes that.

A notification handler may have cleared the pending bit but not yet
called complete() when the wait times out.  Arbitrate with
test_and_clear_bit(), and if the handler won, wait for its complete()
so that it cannot wake the next command, such as the ACK_CC_CI that
follows.  Also call reinit_completion() before setting the pending bit.

ucsi_itepd's ->poll_cci() acknowledges the controller alert, so polling
on a timeout would take a connector change that does not complete the
command away from its IRQ thread.  Add the UCSI_NO_TIMEOUT_POLL quirk
and set it for ucsi_itepd.  The other backends' ->poll_cci() does not
consume events.

->poll_cci() is mandatory (ucsi_create() rejects ops without it); update
its kernel-doc to cover this use.

Cc: <stable@vger.kernel.org> # 6.14+
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

---
v5 -> v6:
- New patch 1/2: stop connector change dispatch before
  ucsi_unregister() cancels the connector work, so a connector change
  recovered by this patch during teardown cannot queue con->work after
  it was cancelled (sashiko, v5).
- Address the sashiko review of v5:
  - Only hand the polled CCI to ucsi_notify_common() when it carries
    the expected completion bit.  A wedged PPM that leaves an
    un-ACKed connector change in CCI during an ACK_CC_CI timeout no
    longer requeues con->work in a loop.
  - Don't recover a command while an earlier one is unacknowledged
    (COMMAND_UNACKED: set when a command is sent, cleared by a
    successful ACK_CC_CI or a PPM reset).  CCI may still hold that
    command's COMMAND_COMPLETE and MESSAGE_IN, whether its ACK failed,
    it timed out, or reading its result failed.
  - Skip ->poll_cci() if the pending bit was already cleared by a late
    notification.
  - Set the pending bit after reinit_completion().  Arbitrate the
    timeout against the notification handler with test_and_clear_bit()
    and consume the handler's complete() if it won, so a delayed
    complete() cannot wake the following ACK_CC_CI.
- Add the UCSI_NO_TIMEOUT_POLL quirk and set it for ucsi_itepd, whose
  ->poll_cci() acknowledges the alert and would take a connector-only
  event away from its IRQ thread.  ucsi_itepd is not in any release
  yet, so that hunk drops out of stable backports.
- Drop the Fixes: tag.  ucsi_acpi_sync_control() already returned
  -ETIMEDOUT unconditionally before 584e8df58942, so that commit is a
  backport boundary, not the cause.  Keep Cc: stable 6.14+, the first
  release with ->poll_cci().
v4 -> v5:
- Address the sashiko review and Heikki's request:
  - Feed the polled CCI through ucsi_notify_common() and check the
    pending bit, instead of open-coding the completion check.  This
    honours UCSI_CCI_BUSY (bogus completion bits alongside BUSY could
    otherwise be accepted, and a BUSY CCI could then loop through
    UCSI_CANCEL), and dispatches connector changes instead of dropping
    them (ucsi_itepd's ->poll_cci() clears the pending hardware event).
  - Treat a ->poll_cci() failure as a timeout; ucsi_itepd can write
    *cci before failing a later I2C transfer.
  - Drop the NULL check on ->poll_cci(); ucsi_create() already requires
    it, and ucsi_reset_ppm() calls it unconditionally.
  - Update the ->poll_cci() kernel-doc.
  - Commit message: say UCSI_TIMEOUT_MS instead of "5 seconds" (it is
    10 s since eb4573cf2fd8), describe the init failure and affected
    platforms.
v3 -> v4:
- rebased onto usb-next (applies cleanly, no functional changes)
v2 -> v3:
- rebase and resolve conflicts against v7.2
- Invert the post-timeout completion check so the empty "silent
  completion" branch falls straight through to out_clear_bit instead
  of being an empty if {} with the real logic in the else, as pointed
  out in Greg's review.
v1 -> v2:
- Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
  the Fixes: tag targets a commit already in released kernels, so the fix
  must be nominated for stable.  Scoped to 6.14+ because poll_cci only
  exists from that release (absent in 6.11-6.13).
- Guard the poll_cci() call with a NULL check to avoid dereferencing a
  NULL function pointer when a backend does not provide the op.
---
 drivers/usb/typec/ucsi/ucsi.c       | 40 +++++++++++++++++++++--------
 drivers/usb/typec/ucsi/ucsi.h       |  7 ++++-
 drivers/usb/typec/ucsi/ucsi_itepd.c |  2 ++
 3 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index fa8d5a2d6e1a..2754b8dd2897 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -67,14 +67,12 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 			     size_t msg_out_size)
 {
 	bool ack = UCSI_COMMAND(command) == UCSI_ACK_CC_CI;
+	int pending = ack ? ACK_PENDING : COMMAND_PENDING;
+	bool prev_unacked = false;
 	int ret;
 
-	if (ack)
-		set_bit(ACK_PENDING, &ucsi->flags);
-	else
-		set_bit(COMMAND_PENDING, &ucsi->flags);
-
 	reinit_completion(&ucsi->complete);
+	set_bit(pending, &ucsi->flags);
 
 	if (msg_out && msg_out_size) {
 		if (!ucsi->ops->write_message_out) {
@@ -87,19 +85,37 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 			goto out_clear_bit;
 	}
 
+	if (!ack)
+		prev_unacked = test_and_set_bit(COMMAND_UNACKED, &ucsi->flags);
+
 	ret = ucsi->ops->async_control(ucsi, command);
 	if (ret)
 		goto out_clear_bit;
 
 	if (!wait_for_completion_timeout(&ucsi->complete,
-					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
-		ret = -ETIMEDOUT;
+					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
+		u32 done = ack ? UCSI_CCI_ACK_COMPLETE :
+				 UCSI_CCI_COMMAND_COMPLETE;
+		u32 polled_cci;
+
+		/* The completion notification may have been lost */
+		if (test_bit(pending, &ucsi->flags) && !prev_unacked &&
+		    !(ucsi->quirks & UCSI_NO_TIMEOUT_POLL) &&
+		    !ucsi->ops->poll_cci(ucsi, &polled_cci) &&
+		    (polled_cci & done))
+			ucsi_notify_common(ucsi, polled_cci);
+
+		/* A notifier that claimed the bit is about to complete() */
+		if (test_and_clear_bit(pending, &ucsi->flags))
+			ret = -ETIMEDOUT;
+		else
+			wait_for_completion(&ucsi->complete);
+	}
 
 out_clear_bit:
-	if (ack)
-		clear_bit(ACK_PENDING, &ucsi->flags);
-	else
-		clear_bit(COMMAND_PENDING, &ucsi->flags);
+	clear_bit(pending, &ucsi->flags);
+	if (ack && !ret)
+		clear_bit(COMMAND_UNACKED, &ucsi->flags);
 
 	if (!ret && cci)
 		ret = ucsi->ops->read_cci(ucsi, cci);
@@ -1697,6 +1713,8 @@ static int ucsi_reset_ppm(struct ucsi *ucsi)
 
 	} while (!(cci & UCSI_CCI_RESET_COMPLETE));
 
+	clear_bit(COMMAND_UNACKED, &ucsi->flags);
+
 out:
 	mutex_unlock(&ucsi->ppm_lock);
 	return ret;
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 5e08ecd62bbf..dbea0c33428e 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -63,7 +63,10 @@ struct dentry;
  * struct ucsi_operations - UCSI I/O operations
  * @read_version: Read implemented UCSI version
  * @read_cci: Read CCI register
- * @poll_cci: Read CCI register while polling with notifications disabled
+ * @poll_cci: Read CCI register, forcing a sync with the PPM. Used while
+ *	      polling with notifications disabled, and to check for a command
+ *	      completion whose notification was not delivered, unless
+ *	      UCSI_NO_TIMEOUT_POLL is set
  * @read_message_in: Read message data from UCSI
  * @write_message_out: Write message data to UCSI
  * @sync_control: Blocking control operation
@@ -504,6 +507,7 @@ struct ucsi {
 #define EVENT_PENDING	0
 #define COMMAND_PENDING	1
 #define ACK_PENDING	2
+#define COMMAND_UNACKED	3	/* CCI may hold a stale COMMAND_COMPLETE */
 	struct completion complete;
 
 	unsigned long quirks;
@@ -512,6 +516,7 @@ struct ucsi {
 
 /* USB4 connection can imply that USB communication is supported */
 #define UCSI_USB4_IMPLIES_USB	BIT(2)
+#define UCSI_NO_TIMEOUT_POLL	BIT(3)	/* ->poll_cci() consumes events */
 };
 
 #define UCSI_MAX_DATA_LENGTH(u) (((u)->version < UCSI_VERSION_2_0) ? 0x10 : 0xff)
diff --git a/drivers/usb/typec/ucsi/ucsi_itepd.c b/drivers/usb/typec/ucsi/ucsi_itepd.c
index 9778d1fb156d..de9e6feced65 100644
--- a/drivers/usb/typec/ucsi/ucsi_itepd.c
+++ b/drivers/usb/typec/ucsi/ucsi_itepd.c
@@ -703,6 +703,8 @@ static int itepd_probe(struct i2c_client *client)
 				     "ucsi_create failed\n");
 
 	ucsi_set_drvdata(itepd->ucsi, itepd);
+	/* poll_cci() acks the alert the IRQ thread would handle */
+	itepd->ucsi->quirks |= UCSI_NO_TIMEOUT_POLL;
 
 	ret = request_threaded_irq(client->irq, NULL, itepd_irq_thread_fn,
 				   IRQF_ONESHOT, dev_name(dev), itepd);
-- 
2.53.0

