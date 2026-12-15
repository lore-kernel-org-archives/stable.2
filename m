Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377285;
	b=ZeOE4fcxq69m2vDXybcarb087h5ZeIX7UKgkukl3mneZIKqUxgoBIzOtGUe3Wpu8LWkQ
	 14drwc3btnrpwsASNP9/a8ywmctNmhcM8PyXCitlG74Kd4RFuAlkDRdsVvr0eRqSby3aG
	 gSMU+h1FefVpNC72BjkOSAw9HypHFP++ReEF4TeUKmrOFcdxJ1rjpo4tIInaFabE5aGkG
	 5ymFIwl3ks0izBDrDFejQNt6Jz2Wx2f+gpI9hGxvYu3dqMqwLbydb906zw1Z45rWcPmNz
	 EsGLcr8tbmNh8CCC6gZ44RGMA2pXzinGFe+eeOmd5qCUsO7Xh6yzZm1Glfq9rt4GRig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z2F2NrLsPWhDwbYhGzzjlCfFqVERjDhsTTHyFCdSui0=;
	b=seBq5bm0DLmckOgjW409mLVgsl14ypOOXZ2IDTSuJornAif43F9kk9wdXG9erTZUEmZN
	 SV0J5/vXD9Uf8ZjO0j+h8bocmDxie0hBB4qYZDMGPNmCVtZ6yoOwXGGGlyhhVy+A9qUIZ
	 hmmq5p/oRpP7e7/hzLmEMh9i0DyNZ9Mwdb/iQouXiYGySq09pBMf3jCLe4NP9ztk6vO+r
	 rJtlV4Q718IpvYrBvGUJRASB5pte3NPOwxhJIxHU7OJS4sZXm7ODiSGRFk4UB6BmSuZR5
	 SOC7FdKRqwWUNxu/9zHNxhEeygVC9t3ShhZu4iwSYOTV/e+It4Zw/l4YhY89mSOnsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmqxfKp+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27C606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C27C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmqxfKp+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so3289078eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377284; x=1797982084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z2F2NrLsPWhDwbYhGzzjlCfFqVERjDhsTTHyFCdSui0=;
        b=mmqxfKp+4J5VHmt+/p0MJpSqKUTg6sv+oKBCbhmmJMSsWaxVHQYtl8V/EJQy94QK78
         RKDu2Dr1nOEp6VoPiayMxWabhW859uK7LiwrFF+4Qg71u85AaDR/rcxIea3dXR4vt+bR
         S5hm1LfyytFppsjUTK4qrDMTKZVr7nomHK4qvxzAz7PipsOv6/mCTC2b0UMfQr8SUn73
         faMBFWHHnebZ9E6V5Wv06ZsiSTwxAefqe2QVjTMTbynbqSmGamUIO955sUsbnVdPGiA0
         Pg9UZEspN0gMoGHlrkpW2eL5L3+p29+SzKbce1xZ6Svk282ZphkzbUy8BvIvWyZPxCD1
         2YZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377284; x=1797982084;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2F2NrLsPWhDwbYhGzzjlCfFqVERjDhsTTHyFCdSui0=;
        b=BeGJwYNvoV/YGGzzoGK4QQCofKbLHjO4voHYsrJE4tSlfliwelbFVQBE7tmSb1kYIg
         Olv2q4dItwwt91UnNPOYthbKqFKbpJeP2GLIWps2rH/Jv5k7/FaYAv5FEC3sqWRJ4Qmw
         WDeB4eWY5RCvnwO5+kxTHeCsp/jqDSRZIZiQ/WWQ5lgSYt/HOHXisFZSEBm0BDPcPP2z
         BJn7Udp/YjZal61aCu9zO91ceBuAvtNxGLiaZGSVFaW+VydNsS1TGnTd1PLYbaIeV2qo
         ssr+cQkaf56FMnWkj66hDFfRbRv6lx0/BYl/0j1alFA4mSXMLIvGei5hZoOH8OsVk6Us
         nPvA==
X-Gm-Message-State: AB4q+uEr03DgE+o0krhVXb59I1yWVviRkYIPrXaCHMwdLC4To5ote44o
	qxSv8qtKL2wHwWQ6PRKi3K17vvP2BCgU8jp70Qhk6ZW4DNS4MuOo+PJP/ybUjJmD834=
X-Gm-Gg: AZFdTZd9bCk98wHZ7Zk+kxRZUtCAdWATTZe7RHE2TnYbDkBvhzWK/p/Q0wI99w/Llsj
	A1AAUNDkFwWsf3hNwXJjtIgG5MGz1E/a+8miehYoAHCemgJoggKmbHb9a9TOnNPebrQbho6vp+T
	6lg4yF720D+GlFYsMtPmNTI40ab07knnfpm8fW+cgIJLVP8TsTufQxvxus/RlWOfRXIos9lw6tU
	YshNPXqU9LX5eGm2KsXtyOcFWaOeGE5sCSGKa60xTWOIqVMuqSvTyhlHwcbm8OUeaP+j7DWF5kD
	sFVXC2d6YyBu7g8ZiXsotd0DHD2ao1MpcBw7gP8E7WXAs5kLwIxyuMaTrdtvbs3zLdyAEN9L4im
	8Iho6Jf0LwaVfFUcg1NzsNM1lIbl5t0FRf2MsVBtkhTODUvAeVTSXrK1HJG5mIY/OEOn1bQ4tWv
	imntTtAUZA8ePBuZa/XsdBXvOMJBq2xEYMojevZAkeUbSvPWq75JYSBr7sEhsWAXTp+YUCVK/3Y
	1sJw9dfYt8cqTbb6CzOdwaqys80M9yGZk3gBMksTzvjInsLNaaU1HVTtlzRKralB4+nnwqHPjnC
	NyMXsDeujB4mJ6Hgb+BOxWVfaCWePciAKdiK2DabZCXUFLtTchfvXG/SKEs/zb7fOhjCsDgAxQ5
	oUY3Wk3pdpoPtRaVzOw==
X-Received: by 2002:a05:693c:88da:10b0:36a:1709:458 with SMTP id 5a478bee46e88-38a577d65d8mr173686eec.27.1797377284049;
        Tue, 15 Dec 2026 15:28:04 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm7317661eec.28.2026.12.15.15.28.03
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:28:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
In-Reply-To: <2026121501-tannery-paragraph-d7e3@gregkh>
References: <2026121501-tannery-paragraph-d7e3@gregkh>
Subject: [PATCH 6.1.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:22:29 -0300
Message-ID: <46d70063-f82f-41c7-8e65-957c2c80f5c7@gmail.com>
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
[ Ciro: drop the <linux/hex.h> include; this tree has no such header and declares hex2bin() in <linux/kernel.h> ]
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c |  9 ++---
 drivers/target/target_core_pr.c         | 45 ++++++++++++++++++++++---
 drivers/target/target_core_pr.h         |  1 +
 drivers/target/target_core_transport.c  |  2 +-
 4 files changed, 48 insertions(+), 9 deletions(-)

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
index 2a201841a..3a33ffb80 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -29,6 +29,28 @@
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
@@ -284,7 +306,11 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
 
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
@@ -322,7 +348,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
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
 
@@ -672,7 +709,7 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	 * save it to the registration now.
 	 */
 	if (isid != NULL) {
-		pr_reg->pr_reg_bin_isid = get_unaligned_be64(isid);
+		pr_reg->pr_reg_bin_isid = target_isid_to_bin(isid);
 		snprintf(pr_reg->pr_reg_isid, PR_REG_ISID_LEN, "%s", isid);
 		pr_reg->isid_present_at_reg = 1;
 	}
@@ -864,7 +901,7 @@ int core_scsi3_alloc_aptpl_registration(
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

