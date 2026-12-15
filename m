Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377276;
	b=4TVheGTQ9+gVeUf6FtXbT3Ov3maIMm+sUgLedtYlHQuads4d6/UtAWNmBkIgfgW7QYX+
	 fwuD7KH+RVtUkN74Iif/wQQJ2LAFCCjnfmfq4BHAbgyGeFE0IC9v+PSMq3T6XOBBhcPeY
	 mrgd7N6NSXC1Ai4ypEjRPbXNUmhbpda0AkwvvT3mvlh72xwv1OsbQWxQBVtowWbqFxUXg
	 nNrFJiUnTOSxESWEl2yh9Qss7G7VriGfklP/3cQqWcaly7L4ypOnpmFhh9qPM5dbjXEwI
	 pe59MBVba0laRVNoBqb8CQiSV2eJwJBgxbju7WlQKr3+j/j5rEqw4g/KS2TZDbG0Prw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cvxcHhg1LEknSn/HVBqI415wseLeMeVvZFqwOQ+8IRs=;
	b=EpSFz9u5Ge453IRPRL47agGWN3eB+DcjvTPa4QjVNCKFbH4CRPZqj4lUrzbyXhkn83te
	 QQSxf4LJdSwKrZ9GdBCaBXrtz+8zuw3VoilWGlpbw9NdegoYqADDaRAoYVRvZK69kTdT/
	 kU35QPZJypmG/Gx7ZuxXaa7kKJj3X9F0+qi4fvjXlfwB46+2zp+NSmpeH7ZMacb6AwupP
	 DdQ4EEPQn6zzxKjBwX7DYXz3bdTkV64+GwsA+F5DFlNGEbK5MLU+cceTlvlugOwexLLDx
	 hn0AwrQZu0VMN80G5o13hyeqEtEMWchx56TGKfJJ+ki5qXRHTRNpHaaOr17D+pgh4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0SXT27J;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88449606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88449606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0SXT27J
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso2171049eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377275; x=1797982075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvxcHhg1LEknSn/HVBqI415wseLeMeVvZFqwOQ+8IRs=;
        b=H0SXT27JW5T8uJzvQ4TxT2Nsy6BH2HUEVa/pYmWSItC06TjT1NDPlIS+C2IcAuYU5z
         cav4tkygPpBY8kVl8Gldt2+/HpveuGUC5XG5QR73AdnGHcB6kATgpAGtX3GMhzMjgUd2
         DBC94fXMBOdgQH/7ApVkyPUlrDcdIbBVazpZuFz10B2w6Ar9yX1ZZOkIBgFwFpwRUwkc
         r/ClC0EZsbhcMhH8NCXxO1Ki0vqB4sAmpGoY1I2qwAO57QTZt9Xxlm4lKAoHx3YZIQ3N
         IuP8o7sBRlQYrkzfjAb/p1Hep3U2Vn0O70J1GBGgZTWOBF360S9i5q2dQZCvxL17+dz0
         IBEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377275; x=1797982075;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvxcHhg1LEknSn/HVBqI415wseLeMeVvZFqwOQ+8IRs=;
        b=SbKV95xgtkiZM12RmUW3eF1cA1I/oTf3LnSQksiNqUo/cvL43t7DS8t1x2c/eELqTl
         FJN2XD1kQV097Zw5nkzGmIT0tb9BqwYd6HL7vk7oj/xd3YI/QzS/uuHZj76isEDXp4oG
         ZZM20AGQKmJFU3daOlf0dWaqh0n7rrWa56kNzl3gPAUz98EEknbJQ+bBxEw7xoTxFVEo
         d0cIvo4tDENpBFXYpRUQD7r8Up0iU5lszvJmJeMkbTaWfExQOvpS4efl0Gd2acddAd26
         BzY0fqaWNuA25V9k2sZZeIz7nI3WnBdTInMhCUJacS3UiuAVpEH4aJnNP3qSqXhNz6l7
         cNJw==
X-Gm-Message-State: AB4q+uFOLYkwphBCdUohfIlBAJ6D+0D0mFV3do6FwrnoK+GH+0hMQuoq
	i3jhCpeFIUuWVOwzfNcTceQssPWDKLsLvewygYDgtuPjS95BVYRmp/o4qTq+1E09RN8=
X-Gm-Gg: AZFdTZc5jWCyBUHYo/wGQkgV4zRk23Xa1slgkXCFrKSyKr1ge+3Nbdr6QcoL8TJ5a/K
	KJY/31oTGp3RXCIRpLt3xElLW/cQ12JMhjVnTvW1whBjEf2leTmVneO7vN2gk59Ju3ZHQ0SpEnG
	h2f/klUvkdRdK+r7VPkyl74dWD97H+n8l8DmG20EQrWXv0XwBVsnMJ5mGmrzQjCv837dJ+/jANF
	I0xJaJQFeddZnRQ/fEcQhvihqDPpJmvxKlh5EYMY1+NifjoRPfasnwW7AozgI2emEMhrC/GorJH
	ixtcoqp3w5vgexb7qTqAi1HhHLJsb7rmmg6k5zyolPzVmawWmuZYpuOUvgICEtxH1lWe0TS/gMS
	6bGY2nLB8fxWvSXQomadp/pAt6/HEyd3kxgfqUml0h3AsHXuXaW2d064deKuqhboa+562ahyqsW
	ckME8309Ap6ac9Zazt/zRkClokPeRhUPfZpo0lV61NXHgHNiGO4mA3/1kztBIG0ql4/nh8BjRfV
	ZpGltFOeF+hsqIM4xdKv5QFanP6mtIaCXF30Dx6zpL2LcC/WbvlPx00B4WAJC57WnDpnBnN0O4x
	H4MWW+rBIhz53lS//Pqv/Dw3JQLXLz/GdngN0fBUe5WIwLqjLtIsB0JIBE+AA38C3AVXlxekbnJ
	sWXvlpBEJy2QYOhyBRw==
X-Received: by 2002:a05:693c:83cf:20b0:389:9758:295f with SMTP id 5a478bee46e88-38a5430c8aemr1074784eec.29.1797377274333;
        Tue, 15 Dec 2026 15:27:54 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm7407932eec.29.2026.12.15.15.27.53
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:27:53 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
In-Reply-To: <2026121556-skipping-clavicle-5d51@gregkh>
References: <2026121556-skipping-clavicle-5d51@gregkh>
Subject: [PATCH 6.18.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:22:28 -0300
Message-ID: <b7707f3c-ce32-49bb-a62f-979de2f8c450@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lio_sess_get_initiator_sid() reports the ISID as twelve hex digits, and
iSCSI TransportIDs carry the same digits. __transport_register_session(),
__core_scsi3_do_alloc_registration() and
core_scsi3_alloc_aptpl_registration() turn that text into sess_bin_isid and
pr_reg_bin_isid with get_unaligned_be64(), which takes the first eight
characters, i.e. the first four ISID bytes.

open-iscsi ISIDs start with 00023d00 and differ only in the qualifier in
the last two bytes, so every session of one initiator gets the same binary
ISID. target_scsi2_reservation_check() and
target_scsi3_pr_reservation_check() then treat any session of the
reservation holder's initiator as the holder:

 - after RESERVE(6) on one session, another session of the same
   initiator can still write;

 - with a Write Exclusive persistent reservation, another session that
   is not registered, or registered but not the holder, can still write.

Reproduced with two open-iscsi sessions (ifaces default and if2) to a
ramdisk LUN: on v6.12.113 every TEST UNIT READY, READ(10) and WRITE(10) the
test sent from the second session completed with GOOD, under RESERVE(6) and
under each persistent reservation type, whether or not that session was
registered.

Convert all six bytes. Text that is not exactly twelve hex digits keeps the
old conversion of its first eight characters, now copied into a zeroed
buffer so that a shorter string, such as an initiator_sid written to
res_aptpl_metadata, is not read past its end.

An all-zero ISID now converts to 0, which
target_scsi2_reservation_reserve() took to mean "no ISID". Set
DRF_SPC2_RESERVATIONS_WITH_ISID when the fabric reports ISIDs instead.
Also update the TransportID parser comment that referred to the
get_unaligned_be64() read.

With distinct ISIDs, target_scsi3_pr_reservation_check() now sets
isid_mismatch for the holder initiator's other sessions, and
core_scsi3_pr_seq_non_holder() treated every such session as unregistered:
DEF_PR_REG_ACTIVE is kept per se_dev_entry, which all sessions of the
initiator share, so it cannot tell them apart. A session that registered
its own key would then get RESERVATION CONFLICT for writes under a
Registrants Only or All Registrants reservation, and for PREEMPT, CLEAR and
RELEASE. Look up that session's own registration with
core_scsi3_locate_pr_reg() instead.

With this patch, TEST UNIT READY and WRITE(10) from the second session
under RESERVE(6) return RESERVATION CONFLICT. Under Write Exclusive,
WRITE(10) from the second session conflicts whether or not it is
registered, and READ(10) is allowed. Under the Registrants Only and All
Registrants types, WRITE(10) from the second session conflicts until it
registers, as does READ(10) under the Exclusive Access types; once
registered it has access and can PREEMPT the holder.

Initiators that relied on the old behaviour, reserving through one session
and writing through another without registering it, will now see
RESERVATION CONFLICT, as SPC requires.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
Link: https://patch.msgid.link/8b1ac7d9-b0e4-42ac-b8a2-c4c70cccdddc@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>

(cherry picked from commit fb8fd1da808feef6af8686986fedcfe45c693dc8)
[ Ciro: adjust the context of the <linux/hex.h> include ]
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c |  9 ++---
 drivers/target/target_core_pr.c         | 46 ++++++++++++++++++++++---
 drivers/target/target_core_pr.h         |  1 +
 drivers/target/target_core_transport.c  |  2 +-
 4 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index a1ee10697..c78171be8 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -371,10 +371,11 @@ static bool iscsi_parse_pr_out_transport_id(
 			return false;
 		}
 		/*
-		 * The registration code reads the ISID as a C string,
-		 * and its first 8 bytes with get_unaligned_be64(), so
-		 * require 8 bytes after the separator and a NUL inside
-		 * the rest of the descriptor.
+		 * The registration code reads the ISID as a C string, so
+		 * require a NUL inside the rest of the descriptor.  Keep the
+		 * existing minimum of 8 bytes after the separator: a valid
+		 * ISID is twelve hex digits, and target_isid_to_bin() falls
+		 * back to the first eight characters of anything else.
 		 */
 		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
 			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 24b240786..503d7c021 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -18,6 +18,7 @@
 #include <linux/file.h>
 #include <linux/fcntl.h>
 #include <linux/fs.h>
+#include <linux/hex.h>
 #include <scsi/scsi_proto.h>
 #include <linux/unaligned.h>
 
@@ -29,6 +30,28 @@
 #include "target_core_pr.h"
 #include "target_core_ua.h"
 
+/*
+ * lio_sess_get_initiator_sid() prints the six ISID bytes as twelve hex
+ * digits, and iSCSI TransportIDs carry the same digits.  Convert all six
+ * bytes: reading the first eight digits as a big-endian u64 keeps only the
+ * first four ISID bytes, so two sessions of one initiator that differ only
+ * in the qualifier, the usual case, would compare equal.  Text in any other
+ * format keeps the old conversion of its first eight characters, without
+ * reading past the end of a shorter string.
+ */
+u64 target_isid_to_bin(const char *isid)
+{
+	u8 bin[6];
+	char raw[8] = {};
+
+	if (strnlen(isid, 2 * sizeof(bin) + 1) == 2 * sizeof(bin) &&
+	    !hex2bin(bin, isid, sizeof(bin)))
+		return get_unaligned_be48(bin);
+
+	memcpy(raw, isid, strnlen(isid, sizeof(raw)));
+	return get_unaligned_be64(raw);
+}
+
 /*
  * Used for Specify Initiator Ports Capable Bit (SPEC_I_PT)
  */
@@ -284,7 +307,11 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
 
 	dev->reservation_holder = sess;
 	dev->dev_reservation_flags |= DRF_SPC2_RESERVATIONS;
-	if (sess->sess_bin_isid != 0) {
+	/*
+	 * An all-zero ISID converts to 0, so test whether the fabric has
+	 * ISIDs rather than the value.
+	 */
+	if (tpg->se_tpg_tfo->sess_get_initiator_sid) {
 		dev->dev_res_bin_isid = sess->sess_bin_isid;
 		dev->dev_reservation_flags |= DRF_SPC2_RESERVATIONS_WITH_ISID;
 	}
@@ -322,7 +349,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 			 * RESERVATION CONFLICT on some CDBs */
 
 	if (isid_mismatch) {
-		registered_nexus = 0;
+		struct t10_pr_registration *pr_reg;
+
+		/*
+		 * Another I_T nexus of the holder's initiator.  DEF_PR_REG_ACTIVE
+		 * is shared by all of its sessions, so look for a registration
+		 * made through this one.
+		 */
+		pr_reg = core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
+		if (pr_reg) {
+			registered_nexus = 1;
+			core_scsi3_put_pr_reg(pr_reg);
+		}
 	} else {
 		struct se_dev_entry *se_deve;
 
@@ -673,7 +711,7 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	 * save it to the registration now.
 	 */
 	if (isid != NULL) {
-		pr_reg->pr_reg_bin_isid = get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid = target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg = 1;
 	}
@@ -865,7 +903,7 @@ int core_scsi3_alloc_aptpl_registration(
 	 * SCSI Initiator Port, restore it now.
 	 */
 	if (isid != NULL) {
-		pr_reg->pr_reg_bin_isid = get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid = target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg = 1;
 	}
diff --git a/drivers/target/target_core_pr.h b/drivers/target/target_core_pr.h
index b793c9963..4debfe4be 100644
--- a/drivers/target/target_core_pr.h
+++ b/drivers/target/target_core_pr.h
@@ -72,6 +72,7 @@ extern void core_scsi3_free_pr_reg_from_nacl(struct se_device *,
 					     struct se_node_acl *);
 extern void core_scsi3_free_all_registrations(struct se_device *);
 extern unsigned char *core_scsi3_pr_dump_type(int);
+u64 target_isid_to_bin(const char *isid);
 
 extern sense_reason_t target_scsi3_emulate_pr_in(struct se_cmd *);
 extern sense_reason_t target_scsi3_emulate_pr_out(struct se_cmd *);
diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 5ad2dcf73..c7ad1a463 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -419,7 +419,7 @@ void __transport_register_session(
 			memset(&buf[0], 0, PR_REG_ISID_LEN);
 			se_tpg->se_tpg_tfo->sess_get_initiator_sid(se_sess,
 					&buf[0], PR_REG_ISID_LEN);
-			se_sess->sess_bin_isid = get_unaligned_be64(&buf[0]);
+			se_sess->sess_bin_isid = target_isid_to_bin(buf);
 		}
 
 		spin_lock_irqsave(&se_nacl->nacl_sess_lock, flags);
-- 
2.47.3

