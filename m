Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245590;
	b=T0/fxAsGgDqTLs4bjS4Iq3v1j7sEfRJ/LcP6j34o8jh0tU96p3S9JZ+BuWTdmsD8KcWd
	 z1wLHaMRDlTimJrWz5OJSZjKbMDrnJXrTVDuw72DmicUXVe7b6EeO64ZcorCwXofZ6/Dz
	 2iOX/PsWQgjrdMqNdnZt9/fkGVYAE2m7+NlzyA5AQOqYQkJft5rfyUFD7K7Lp5frc611B
	 OPSokVz5u/7TuLZ12XJMBV23LvUWA8qDfCPNv8jVEoQC0ercSm08+CO5uVsDf8ogNMRdD
	 be55Cb2az9tQ1byyYrpJKq6ZmnhESXB+0RADTEb6qh4AP31FibOVQx8qEWCXkuQ8ssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
	b=cCSnpLRYEfCOsRdp5hGgPTU/4hPbaYjBxNbVp/HW6hOkeweD6oPOJc38YrH/0+l21X2i
	 w4IcdUV/3I/5bjO6137lILspjO/T/y69qsXH41FO0E2beWomZe2TC0kM4auEYxAapKt6e
	 cUmH8xdiD8A1/k4vNn+MYB+pFfuUyfnadg3X2gX8pWeL4YOtwOTAC7xz+QLNDpcd6dkvl
	 wTONFBa3o+t0/PbXq1NEShvhzxn3UBlpyRhGEzO+rHu7BYFyPA4aLqhb6QPcqzTXEKVeJ
	 8ZnOs0ODW6sVibMZV5Nh0F1g2cQQJ/u3WAbUf8RlK1FVXgowsumAXNoHtYNZQOMmyCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F784606A684
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F784606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so5445060eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245589; x=1798850389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=xR8wKB7fvjk7NnY6HWAMkPAcewhkIgce+/EH18oBIsM4qZvRuiShTU38g/YvwSpf4L
         uzyeC6TUL/UTAz3geb0eMVL0W2YkglYlz/hxtM00OEQgUPWNhk050VGkz/8nDfAcJLo1
         1eZPFarJsxuUv4w7Qpt4QD6QDdsBJHnseCHQrepVVNbpirdgDhPIoFVY3NcHPpsRttHj
         Z+Q5AhV6Fc5ozbdg+M4lKCHJHhl4+QI51Q0SLoIWTaC7zL5JIcWDtBnyOLzpyiKJoS9c
         UMmZfeC3+MJLYk32XMMycskSdtCUIUhTuRFrU3wfq1gadnon/UZCZkja4pWDYBru8IGN
         MiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245589; x=1798850389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=puUKkoWpCfd/oPLi9X5syC7NGXMcZWSL6B4i9gxyhg84eLW+ubtZrsG1IN4i2buBWT
         GqLAP7hJV/G+FRE5gEBU3jrlXd1JwWR5hCw1Dk3nqyE29Deoo34J57Io1RaIqKU3C3Ix
         ERAax6+1guHk03MKR8xoXMyY0vPQgUsD24mP52y6eYWXVFwxLpRA6U+41HUhyMdfk2Sz
         Z06Jp1eYkBc6WH2bJKjlu2uf+O6c9NkDI8KBUTWBG2tg6L+tSEcZnEemIHZ9o2OyMR7k
         /JdN7ROUxfuUCBlG18MeRuIgiLf7KLN4O5SlekF/nQSiaIqHQrf94VDdGpkiRDzbPH5w
         Pbwg==
X-Forwarded-Encrypted: i=1; AL+hErEE31Ri8wJbu/Mkf0CixbTqu0y9EyZwtXisSTJOso7M49KWw0ezJViM9NxGOnTZHOIaYM3KlHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnPDQodDTZzTtd4oYMaL4+b7HI/m7ylniMzqRKlRryjZBab5Oh
	SefF0Ot2z63ifzzUD0mtdD5aqRTto5FiDbWhu1H7bipc2r4LZPr5QHUK
X-Gm-Gg: AZFdTZcoJq4rUCT0Y1phEosxIcKgzSMgMpVOrLwjpmAOpPVHQYqSyQYA+5/xnbXz06X
	2kFmYmVhRq3zx4BRDtvZ+xmD2y79w5t4abnDZphEPvt3btmskgIWK+PPEnUGB1pQE5wdtv50SME
	1KHHZQIBFW8XKsbGRx5ZBpyIj1poTpIzCL0qhuFQ5KFpLPDbvonHTwIz1F2v/f7g/Y+7iauZ4yX
	vf0bqVIFoktcwBxcth3EN3VFwrX4BumWD9Y9cMkQESI9/aYw64v87LBs7HORX/oYPJFAgEec4+T
	1OsgEiJNhtnxNEL7iq2efPURMaJkbVP45QmXX9+TK4VjjZDzMQJIXi+F/MByDyuIeeW8HC8r4nS
	Xg9wRF+S4El8MOFG19Z5gpJpsGdYPw4S5+jvwtx1rrmSGbHT0YFe/cbcI5+q9pVscJFxowu9oMD
	S9XuDfc5Me7dmJzfrTD1oh350A+VDCwR3KEVg8M9Xn92Qyi27FQotI9v92G/1WZ+auzWc8IvYcj
	85QTA6++EEahSzJDALVSX4Ms8fGMjFT00lr88WvFFaW8Ulv00omkG7RZX+iSolQ+eOJX/MXp1Tu
	M+/9oxAKeKboiH5gyB76cC2sZYt44mt1b10z94V6UekViREY95RIZ1FeOkXqi/xn8DMKxMYIwKh
	LLgSUvag1C3/pkCV3hA==
X-Received: by 2002:a05:7300:2383:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38b27b00d42mr18932940eec.29.1798245589231;
        Fri, 25 Dec 2026 16:39:49 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm19178457eec.27.2026.12.25.16.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:48 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 21:38:18 -0300
Message-ID: <5dc6ff51-83fb-4259-aed0-9807418d24f8@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides the commands that its switch does
not list by the data direction that the fabric driver reports. Under a
Write Exclusive reservation it lets a non-holder that is not registered
issue every such command that does not transfer data to the device. That
includes commands without a data transfer that change the medium, and
DMA_BIDIRECTIONAL ones, which the ramdisk and fileio backends execute as
writes. With TCMU, such commands (MOVE MEDIUM, ERASE, FORMAT UNIT, ...)
go to the userspace handler unchanged.

Reproduced on an iSCSI fileio LUN with emulate_tpws=1, without Sujal
Tuladhar's WRITE SAME patch that this series is based on: initiator A
writes a pattern and takes a Write Exclusive reservation; initiator B,
not registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over
that range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated. Sujal's patch
rejects such a WRITE SAME while the SBC emulation parses the CDB.
Passthrough backends (TCMU) do not use that parser, so they still
receive it, like any other no-data command, from an unregistered
non-holder.

The fallback also runs for the commands that the switch has already
refused (ret = 1), such as PERSISTENT RESERVE OUT with RESERVE or
REGISTER AND MOVE, because only an explicit allow returns early. A
request of that kind without data-out from an unregistered non-holder
passes the check and fails later with a different error.

Use the direction only for the commands that the switch leaves to it,
and treat only DMA_FROM_DEVICE as a read, for registered and unregistered
non-holders alike. Registered non-holders already get only
DMA_FROM_DEVICE commands through this path, and the Registrants Only and
All Registrants types keep allowing everything from registrants.
A WRITE SAME or UNMAP sent with a data-in buffer still passes as a read
here; for the SBC emulation, Sujal's patch and the next patch in this
series reject those while the CDB is parsed.

A read for which the initiator expects no data has no data-in buffer:
iSCSI clears the R bit when the expected data transfer length is 0, so
such a READ(10) or READ CAPACITY(16) arrives as DMA_NONE. Unregistered
non-holders could send it so far. Keep accepting it, now from registered
non-holders too, for READ(6/10/12/16/32) and the SERVICE ACTION IN(16)
actions READ CAPACITY(16), GET LBA STATUS and REPORT REFERRALS, when no
data is transferred. The opcode alone is not enough: the ramdisk and
fileio backends execute a READ whose direction is not DMA_FROM_DEVICE as
a write, which here has nothing to write.

Other no-data commands that the switch does not list (VERIFY, START STOP
UNIT, SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from
unregistered non-holders, as they already do from registered ones; a
later patch allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 90 +++++++++++++++------------------
 1 file changed, 41 insertions(+), 49 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..0d8452a2f8 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -342,7 +342,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
-	int other_cdb = 0;
+	int other_cdb = 0, read_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
 	int we = 0; /* Write Exclusive */
@@ -515,6 +515,27 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case PERSISTENT_RESERVE_IN:
 		ret = 0; /*/ Allowed CDBs */
 		break;
+	case SERVICE_ACTION_IN_16:
+		switch (cdb[1] & 0x1f) {
+		case SAI_READ_CAPACITY_16:
+		case SAI_GET_LBA_STATUS:
+		case SAI_REPORT_REFERRALS:
+			read_cdb = 1;
+			break;
+		}
+		other_cdb = 1;
+		break;
+	case READ_6:
+	case READ_10:
+	case READ_12:
+	case READ_16:
+		read_cdb = 1;
+		other_cdb = 1;
+		break;
+	case VARIABLE_LENGTH_CMD:
+		read_cdb = get_unaligned_be16(&cdb[8]) == READ_32;
+		other_cdb = 1;
+		break;
 	default:
 		other_cdb = 1;
 		break;
@@ -530,42 +551,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
-	/*
-	 * Check if write exclusive initiator ports *NOT* holding the
-	 * WRITE_EXCLUSIVE_* reservation.
-	 */
-	if (we && !registered_nexus) {
-		if (cmd->data_direction == DMA_TO_DEVICE) {
-			/*
-			 * Conflict for write exclusive
-			 */
-			pr_debug("%s Conflict for unregistered nexus"
-				" %s CDB: 0x%02x to %s reservation\n",
-				transport_dump_cmd_direction(cmd),
-				se_sess->se_node_acl->initiatorname, cdb[0],
-				core_scsi3_pr_dump_type(pr_reg_type));
-			return 1;
-		} else {
-			/*
-			 * Allow non WRITE CDBs for all Write Exclusive
-			 * PR TYPEs to pass for registered and
-			 * non-registered_nexuxes NOT holding the reservation.
-			 *
-			 * We only make noise for the unregisterd nexuses,
-			 * as we expect registered non-reservation holding
-			 * nexuses to issue CDBs.
-			 */
-
-			if (!registered_nexus) {
-				pr_debug("Allowing implicit CDB: 0x%02x"
-					" for %s reservation on unregistered"
-					" nexus\n", cdb[0],
-					core_scsi3_pr_dump_type(pr_reg_type));
-			}
-
-			return 0;
-		}
-	} else if ((reg_only) || (all_reg)) {
+	if ((reg_only) || (all_reg)) {
 		if (registered_nexus) {
 			/*
 			 * For PR_*_REG_ONLY and PR_*_ALL_REG reservations,
@@ -578,18 +564,24 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	}
+	/*
+	 * Write Exclusive non-holders may read.  Only the commands that the
+	 * switch above does not decide are judged by data direction, and
+	 * only DMA_FROM_DEVICE counts as a read: a command without a data
+	 * transfer, such as WRITE SAME with UNMAP=1, ERASE or MOVE MEDIUM,
+	 * can still change the medium.  A read for which the initiator
+	 * expects no data has no data-in buffer either (iSCSI then reports
+	 * DMA_NONE), so accept it by opcode when nothing is transferred.
+	 */
+	if (we && other_cdb &&
+	    (cmd->data_direction == DMA_FROM_DEVICE ||
+	     (read_cdb && cmd->data_direction == DMA_NONE &&
+	      !cmd->data_length))) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

