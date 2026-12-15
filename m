Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377282;
	b=urBAprOCPcaigQc/JartPCznbIpWtX15SYw+TNVOV70jkACq3rdEUJmRiyYehf2KkqLK
	 3Vw/J2f0Wdt6DL0u7/IW8qxS59AByeWSyD3unkCD+R4lC7+R4cPtQ4UkD6TftY39mucb4
	 I496uyZOR6ZgG8jULNJpamALliD6X5SamIBz7q8VvJZ7bZMbxLDkV1ARs35GehJAIsY9R
	 N7hMfIPnJb0j1ipfBtL7eVYfFXId7DZMvafcMVVV9wZDNW2/3djiMv2SBGJUKvAausga9
	 u5wdCX8nEF3HfVB6Lrso/2fM8NOFIVe6Kobh+xQ36haFuBF5cExkNtT+8swt1vTBOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vwW4EzUp4gbOtAXlY3W17bLijCyEwkfrZ7TLH5HrIwM=;
	b=PFXuDWOKoly1Nirxw5no7e21DdHV1XuUlaSuD/HBUWKWrbHaIYB40RmsjK+mFgXOK5G0
	 6xBXR5OmP2lmCauZeqfDWqSBtLOojByCd4re443CbL1KBdv18OFzWIh4cd/6iusMVYQQP
	 F6votbrJ/HgzWRV7TlLBTmOwb/dT42bBlp5Yxkh3vKduaGh65RJ+yOq1m8c07rMjXThUs
	 YkPkIuBnJyQUc1MsAYu+oH+VHtztii8CKRbH+Zbj50FH+179lz8K5uqNKkUTV+AXvVMKC
	 5Qo8mwE8N2WfNj1vX45jcH73LLwdeg+Hhby40qVQ81x6/j2fQvxtVZwOxxFL6CeVUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbR2AJIT;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F694606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbR2AJIT
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so2059411c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377281; x=1797982081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vwW4EzUp4gbOtAXlY3W17bLijCyEwkfrZ7TLH5HrIwM=;
        b=QbR2AJITe0DWzmWHfcYWmyH3Ypz0DDVtg7n9GjfnZc7iLa5Mss8xaIbtRMjMA/d1sS
         Qwd34eOLNWp4ViJfxxvD2BGEE1ofnaAEMMD30OlPb4GM/IVZNvAEaE6U0KRA7kKtdo4/
         I/5IOi8VQpMKSzE7OdSSkh3BGbgmG07HLNnywznBaEVKzJda+0r/7xH9srFU7FiMeCWX
         9NRRnbVlSYSIsMgT9V+rJwUXqq6qtx/oqYUb4Aue2Cgk+M/fRHuU92kWTnO03+K/34kW
         xUVN9zdwD9UbvzluksUbjEXGc7VGAEDoK92o5XZGLg3ufc+laQE9ACAt9nlGdCo47frB
         cz9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377281; x=1797982081;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwW4EzUp4gbOtAXlY3W17bLijCyEwkfrZ7TLH5HrIwM=;
        b=dORri6valJGho7NVWinQIem3FMdDZpJZZ7QPuCtCyJ53CUPWh+ers90kvyV1gmEAJ2
         Wg7HRLottF/E9JPImEQOBQpfehJYj4DBsEcokOTEdETLVBAce6Jl43rtAqAXcM99xBnz
         OOeC2LqC1sEFLWHRnY5W9aTdKfoHEMnQ+pJhR4LewhoC+dCUY1quzz87T2G5NASmm4nV
         QIHJX/2ZHsD3ujVI5J2/kx0iabRJWjauLwr/urQA+JofB//emhlUdll4T6kTg589o/5L
         uEw1ayd6hZll7ATb5XOwaTqpwWFiR4U3gVHA4wyfMJQt4pmE57ytxco5afh6hfz21Wza
         j4Jg==
X-Gm-Message-State: AB4q+uFDPBzkfBsDprhs5cd4P+w1wb4Q1v6OVLlgtxBEMq/YW9xnm3fi
	Uzfe4nHudHg1CDdi0lwI+4vt0GIw671VN8Bw1w/IHnEijrQip2vl8gURw1VYLoBOJU0=
X-Gm-Gg: AZFdTZeBJ34hIgM2nzB02Qc3CrKXEge5k6POOSsdFxtHGc5Sr5zrc8eHY46SponNSwR
	Qj6gEHU+U6Ed8IAUEOYTKqhif25emkOmbeqSvzumMtGpHe+C3685Y5YwaEmD5L4ofvyuISqAbOv
	4S/I5FoXWOAnofPYSnnAMJSKBuFoRD6ZtgQByFK7ACvAxPv5iFkDVc7z4WOK25wUfDQEE7F/0vb
	fnOfGAsjgztRyBCZSBfu5rwk3gppGWJyx1G+9CysodItPDleufAOaFw2uvYE8S1fb+ApKpAdC91
	j+sWxQEuxtjMZUejM44+QSgFiZPe6ZxutroJ27aZ1/ClcsYhIgvz4QeDbokWHUst+sETja98OOd
	MQFJhZIYFPtoQGn3DLL3fRvtN8kT04xjhLwWtrButVTbWEvOa6gwa3YiW/djQczWeuyv0qWObHC
	CYt3VDP93fdz4HbuTHcvBaYmzX9SO9YMkdivAJx0L/dkImQwElAJLwGWZnD7F6V/pqtMhGrlT+M
	+/FWiu33KJqqqtkfOO/mkP4O6vWzlEbx3+y5CmKZzqmrFSczypjyyFs0/hB7mYAUOJe0iGmHa3m
	TdisdFF/PlZ645PK4dAT7NF7+x6LwtBk4GisFXEPtg43iTwBwRjuLlxkhVmFxmC2BmZY5OD0s2D
	TqljxDsP6oLC1inAyww==
X-Received: by 2002:a05:701a:cca2:10b0:1b6:2ed6:4d92 with SMTP id a92af1059eb24-1b85a29591dmr972257c88.20.1797377280917;
        Tue, 15 Dec 2026 15:28:00 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm6755807c88.6.2026.12.15.15.27.59
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:28:00 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
In-Reply-To: <2026121558-twilight-outspoken-3f6c@gregkh>
References: <2026121558-twilight-outspoken-3f6c@gregkh>
Subject: [PATCH 6.6.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:22:29 -0300
Message-ID: <01cbf8bc-ce24-4452-8e9d-06882de5c1f3@gmail.com>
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
index be92cd880..928365830 100644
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
index 4402b650f..bc74c1c27 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -18,6 +18,7 @@
 #include <linux/file.h>
 #include <linux/fcntl.h>
 #include <linux/fs.h>
+#include <linux/hex.h>
 #include <scsi/scsi_proto.h>
 #include <asm/unaligned.h>
 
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
 
@@ -672,7 +710,7 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	 * save it to the registration now.
 	 */
 	if (isid != NULL) {
-		pr_reg->pr_reg_bin_isid = get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid = target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg = 1;
 	}
@@ -864,7 +902,7 @@ int core_scsi3_alloc_aptpl_registration(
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
index f4e3ba173..9d2ca43de 100644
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

