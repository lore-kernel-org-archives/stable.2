Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295887;
	b=kCflBcdDXAWV1urUQf6Iy+1a/2DDNXCSvpWoQHotoHrtpiU0JMCXCY9K9rXW3AlwcOlG
	 i9sc1wHqEGc7Y/PoosHhe+IaamEl634JqtD1kka4M0B1yW3bnVphpGyjA/2gS5n8ihjOY
	 DRkBhqqP2UiO6CvT5mIl/q/XVX/mhvoEx41BNX3oBBR5ywOu8Mx9ypRheDnz/0P14OZ/Q
	 JDNWlyLgEeE/h4X52K/UnEYY8v21HyKRbbU8A0t9dPXMshIxwvDP+FEfmDy19om8OvORA
	 x1ouTmcJZ4tgR4nJT/R2hBL4p1GidOZqY91o1zwvrFt+vnhpSXw20/17LKfC1dPkzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
	b=PYcEOCrPYyp9H1DxERTHzkXVA+RCzVfVGcDR59oBUv09xuyXZLkpe0b+H9/482CUSYkP
	 v/VGQkTuopEVHgXtbjvQKGF2kU16ZENTgJhriEZEcmCCmqguAypn7EfPA/I4i62tvkufc
	 wwVPi98uLvACkW/KcA6R2vew2GUH2lk0UA3M7Ofv82/1ZBvzZPHFgT6943tC1NvPRK6tz
	 ZslImVIvfex6tC9VmhKBHR34uh+SOvKaBvGkDJkciNKRfxUzOik1uTEUMbE20zwits3qC
	 zzEGRziS2qc2917Q7+hSbZTvQyHjWhoDW4hQ2ftdlrvqUcfJhxDteNF++WBC+4JL0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRnUlSV;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52B7606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRnUlSV
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso79634b3a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295886; x=1797900686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
        b=LLRnUlSVGdGpSl2sTibtuVGEcVYe41sJREIPjY3cSL8GGr6YFsVWpPHzTAMtBiMUDl
         yezQrArSpTUIY5j3kO51qBlprksgVqMZ7Zwp8lrxfjikFQboeuBarMCC9+9dJL9n29v3
         UwqmNHef8qNXtfvL46a1YIadjdBmvsMAd5s78Y6gpJWXxE2YuYchaCYef3Tg2w2Jsk08
         e9eQJYxkhzwkIJ8bGdIeUV+yvNlc8xO7s98dzPkGLFXEexTBieJQNf0niGCVeCaRJPDD
         enM3dJVfjggfy3ewe++mQvhhDvD5lXz3F3oT0FfOy7brGKd4JKSqfzP5F/IAIgYC+tAb
         kdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295886; x=1797900686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
        b=M1lrz793iNeUEjeeBB9fGqKjHRqCOKPDE/6fC2pe27rNpIzsIVaChVNWQ6p/SgIx/N
         J7DSM5YzIJka+shp1sXtlC496egMkKvaB2NU3rZydXx9fQbpwNqOKoLJE2Hp9jOnJksu
         1Urt97wAvQQGtDt/r7xBA5+qfOeOWrblHRoxqbCvDJ+o2Jj3BA/1TVzqC4KjJqPG1/zO
         IjRUcBcfmEXxwg93BlqqB7cBua4Zf2P4gRKNE61ZJnXiFN5O+Tvu5QP0tUtekQESCduz
         XMeZvyHRZelpmhOH8IHzhoUH/vnaQG73l4upu/pCbDsIB7mLz6RWOEMyWESTIjozRGg+
         OHgA==
X-Forwarded-Encrypted: i=1; AL+hErEwA8QwE+f32zZ/gnpYkTP3Wp7lPztnnJ9UCnPIlsUGpk2ethOmHLi2XJ7PGeZrvb5LXgf16Vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN0m5YRWcZqDLsvMYf97LQWNVDOqQWN6RV9PgKKROUatmzLuM8
	rpBtEgX3X3uFvM/XcT5kNpN01G58O0coEx9VihwjDHfl49jbXnFuWFCn
X-Gm-Gg: AZFdTZetC09msLC3AaqCvYEmFG+zurGLafqFdmbFPKPtONM1Cnkz4jd5I+0KGJX8W2a
	qrXNYScaHcxJ1k8NPY7LJpV29EmbP8RNJq4+dagGtzQTN5f9INHwlqawMkeE55smsfFV/3Z1MYh
	uqT8/nHR44XwshF5YaDh/PVMNvSrDSnUTV5s+MsXSm5j4cAQ7Evt8BDCnMZXBZhT7RP5N0pAL9J
	tqLl4VWOg/BO3LZtJXueYSynDr3zZ2NJBGP4xF8d27Ct7yvzGbj53wsV0rwADR+yAtsGm+VYbcs
	iz2AgdIaXseXPOxt6C96c7HiaDcuoLkzujxhxxw88p5RlJJ80+KgCIb2KpOsQ/6UeAThgCPm3LL
	tyHYbDNZu5nZwuEenejgMNI7DWC5O6XAthSqa0nywwFySDbJ7SPiQdYCOiLQ2lHIrHQaSpQjIfS
	Rl2zH/OVPUG+2WQMYulK6HI2oV4t9X9YCKiq3GhXCfnsYilGbPqrZfchvopNEZgqPs2DFfO/dHv
	fIYAjs/nch4iiJdrAdOiyAajJAzncsInG1dHuocAlMb4rvDlpiaUDoUfwinInAI6/UBBx8mXK5z
	vp8tw/HT2lw=
X-Received: by 2002:a05:6a00:4c19:b0:8e3:dad8:c440 with SMTP id d2e1a72fcca58-8ef4e76ca59mr386906b3a.18.1797295885753;
        Mon, 14 Dec 2026 16:51:25 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm67944b3a.38.2026.12.14.16.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:51:24 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] usb: typec: ucsi: recover from silent PPM completion in sync_control
Date: Tue, 15 Dec 2026 08:51:15 +0800
Message-ID: <20261215005115.1796127-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fix this by reading CCI back from the PPM once with ->poll_cci() when
the wait times out, and passing the result to ucsi_notify_common(), as
if the notification had been delivered.  This reuses the existing
notification handling instead of open-coding a second copy of it:

 - CCI is ignored while BUSY is set, so bogus completion bits reported
   alongside BUSY are not mistaken for a completion;
 - a connector change reported in the polled CCI is dispatched rather
   than lost (on ucsi_itepd, ->poll_cci() also consumes the pending
   hardware event);
 - the pending bit is cleared only if the expected completion bit is
   set.

If the pending bit is still set afterwards, or ->poll_cci() fails, the
PPM really has not completed the command and -ETIMEDOUT is returned as
before.  A late real notification racing with the poll is harmless:
whichever runs first clears the pending bit, and the next command
reinitializes the completion before it is sent.

->poll_cci() is mandatory (ucsi_create() rejects ops without it) and is
meant for reading CCI when notifications cannot be relied on; update
its kernel-doc to cover this use as well.

Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
Cc: <stable@vger.kernel.org> # 6.14+
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

---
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
 drivers/usb/typec/ucsi/ucsi.c | 11 +++++++++--
 drivers/usb/typec/ucsi/ucsi.h |  4 +++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index b8a6ed0d5aa7..f9296e486ddb 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -92,8 +92,15 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 		goto out_clear_bit;
 
 	if (!wait_for_completion_timeout(&ucsi->complete,
-					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
-		ret = -ETIMEDOUT;
+					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
+		u32 polled_cci;
+
+		if (!ucsi->ops->poll_cci(ucsi, &polled_cci))
+			ucsi_notify_common(ucsi, polled_cci);
+
+		if (test_bit(ack ? ACK_PENDING : COMMAND_PENDING, &ucsi->flags))
+			ret = -ETIMEDOUT;
+	}
 
 out_clear_bit:
 	if (ack)
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e7420d..7dfebe17558b 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -63,7 +63,9 @@ struct dentry;
  * struct ucsi_operations - UCSI I/O operations
  * @read_version: Read implemented UCSI version
  * @read_cci: Read CCI register
- * @poll_cci: Read CCI register while polling with notifications disabled
+ * @poll_cci: Read CCI register, forcing a sync with the PPM. Used while
+ *	      polling with notifications disabled, and to check for a command
+ *	      completion whose notification was not delivered
  * @read_message_in: Read message data from UCSI
  * @write_message_out: Write message data to UCSI
  * @sync_control: Blocking control operation
-- 
2.53.0

