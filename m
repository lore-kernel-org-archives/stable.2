Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377280;
	b=fItlaA2LWyD6Sf2Rujj09SluStkP/kiIGFeYdBpKzuOQn6pEmn+detkilb35hzpKCO6Z
	 BJ4ChmaO4d/PM1mx79Xs3p9ZxfICcl8A7ZHVHAGA2hujf24tw62If3AMfmOkNlXN40QF2
	 Yd9CRi6Lazlbd1f7mU0QfDnqUP7UtnqTqp50oU0cZ5fh5lunCjo73PE0rFYMJwM1W6vAn
	 dqSNE4PH+YHScQSfrNVdyG4HG804sTnGJ5zwD0nOyJhlNRnO9ttbtQn8vGUljlQpQepY/
	 hsHtFfE7AW/CRATMxmbHMfZQ8s1BOKjMJ+9pluvLJyMw3J58AyPq9e0Hf1lN13YaEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yynIjD2L+hfGM/75AwcrJSapFI3Q9GPHyk9PBmWGzr4=;
	b=BvOOprlauM0ju8G1LB6d9LYsyZrUL9IXcuT4/9wfgPyztvboNgZ/7dNBwcatp742kcc8
	 1YJNEoTP2oP4mXsJKfNxd+B67xiyPddmfDzXfTyTzG4iVxNeuoZCOuFoRcgR4qK0s1WUI
	 cEnuVGxAsfBn4tcnejzycdJvaPvBqeF57CZsl6Hx75Fqi84+xDfb+Lwr9scYAQAuRdU2X
	 zayjLrtN+M936DY21pezVwbYC0Ue1VQ4SJdKdUJ5MY36L0lU/tmJk00RA65OLIQpz2XTW
	 T4kxlSH/wQXQ+6TWfCBr2pBEq8Yvxf7RRKbCjNdotvObUee6elmae25oOUjJOAXEE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8FF8Q6X;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC21C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC21C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8FF8Q6X
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2525856eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377278; x=1797982078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yynIjD2L+hfGM/75AwcrJSapFI3Q9GPHyk9PBmWGzr4=;
        b=m8FF8Q6XsQ5f0vnDRcyKce6XTiWBMzlj7zNk2Cqx5nqUXDukxSDRjvtOwxY0mJen/5
         72QWwb9tf1aotmgiHV4oPg6VI+TeBcUiqYk1Z6EnS1Y3/4szb8bwQmK4v0QEUxssXLx8
         3PI2CETL/P9QHsqbiaOu9YdBf/Qgbn0NCbT6zgvh2nPDeID74w9J8HJyjX7gyGX9rbO+
         +6mjxtt2GjwHJWC/M2oeuRsUE7XLK2hmnD62xaV4l7ttG4or/CbCDcwLlc32B18FSeq8
         DtMnQanV0PFjE9OBg9Z7FgxAZIMQD/FgCR7/P3t/cUAX8/+QM+uLFmjuDFun+vBJkG0s
         NvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377278; x=1797982078;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yynIjD2L+hfGM/75AwcrJSapFI3Q9GPHyk9PBmWGzr4=;
        b=ysfnuhBEFz3BBGFUdvpS7gy/eVjCmG3cCjTDPWckC8m1CBqIFEalMbZ0zbaetkW1zY
         29Uvp3G5eJGvXgjckv1MsHSbxqkPzgulTVrjNnfpfIpAky4dY8VoVZqwCxO0cwEUmOdx
         lKsrDS1BCJQVFgoKLo69YuF08FonoFUwFSZ3d1VqWGwHRqIHu7ebwv6i6uLu8qUEm4W1
         wvRPjqUhdVPiWizQd0XyKtGnGsgoYyShyeHo0lFhvJohfrYg7C4LFL95675v59SxN6Hj
         2osPk8+HCFLQpkoxp6T81XXW8c6IfgAp/TnzbcaHxkgBnH1dfIp3U4mgD1CTgSpGKbxz
         dpRg==
X-Gm-Message-State: AB4q+uEKoZj7SMcuPmvxNbal5RmtMvk1iEBbfPU5BOxJw1fjQ8T1JN1x
	ql88mgqTQ9d2kC3Q+dpxXs55qIcJ7JTlF8cgnPzjDniXJ1wYyXnTF4IzJUq/IAoI46U=
X-Gm-Gg: AZFdTZegRWnhavroKbpUpzxxfqrRE2tVeBJkHOhFAUkXLq0D16iWbKMHSZs2OcSvkxQ
	q+skKsQvAS0Y7VxFHj8d7CC3zjoB2E21yqLXa3Yfyb23oGH1ssIKohDlCERjMPNMzppk5Qvq0pC
	8ByTI1/f16l0LXH0rRub2r2HY1X8wmyFlT+Az3D93wnBVfOzD74h2saapJZMjoExuXuf39dX1rr
	aqlGfqMKOwfFwRyl7Z7TyVeDgRN2jYgSbbU/3CD6PtUg+eUKOUajKXKeKgksG8QqETkIAEsbmcU
	EM8Wp9KXaVnM5htHYkazjLzpz5HVS+1oCNmbXpjOaIzMyc3i92xPOrtC9SFpEGTMwg8VdIuzSFt
	WHG0sKiEbmizBzizhUboSbFhGmoDE5FwMU98hG+QlzPcfdjZyo0Zy41SH9h/MID48Hk1kSXuwvU
	D/tLyLaD5leI+Ffqwp+X9PyBYxA37JreTvC8G9dUcenjtyYrAkZva4PD22L35l0p+SmMyS0J7AZ
	saYOWaTPomJOI4vfg/xl1/LqEVL/QH2E0a3dOxFK2v1kSzPm6oKexaBS/qaVSffc0n1KtGZWmnf
	yPjNXYDz5hK0qxIRI5CWndXEKoD7L9fHGRQ2oHaL+qypG/iL3N+BZgt9kzA2d3fNfyEADma6iiL
	5OZEDeKDXRKYf2ZPWteEVx1ij0fY1TRwPvoqRImnN
X-Received: by 2002:a05:7300:2308:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-38a54377e31mr1189925eec.8.1797377277361;
        Tue, 15 Dec 2026 15:27:57 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm4319675eec.15.2026.12.15.15.27.56
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:27:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
In-Reply-To: <2026121557-treading-starting-3642@gregkh>
References: <2026121557-treading-starting-3642@gregkh>
Subject: [PATCH 6.12.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:22:29 -0300
Message-ID: <53a37079-22b4-4b81-a3a2-c79b35193c4f@gmail.com>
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
index 25df74b2e..7308260a3 100644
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
index 3dc49f6c7..9e965803f 100644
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

