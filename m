Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412776;
	b=t5qzmLsYj5ks4PafB13COzr7/ct30633XzduZfF38KRSvpgf9h/d9Sg+qsAu3WN1JzSX
	 Kpds4sasXt/aypSuzpf+kp9wj8FNLFlya5GwJgE6cHW3jxJU85I3EjY/F3z3UzJV6xquX
	 m8MGC4Mae+A9xm9520a8UOKgMsg/LvSs3pplTXHaLHnu4RgmGj1HiAgA1tSvMMYFkTnwL
	 olw+YgFHCRm/deS9OdKcG0871hOFWk0mYRdBvt4XVRSiYpu7z3TJ8zLFA7EOXYGATlmSl
	 zlGGLSOIUXqXCFHcpCrJ3WDBOSJxR4hMHtSe2hKFfWy8X+uL2Sip/mAKBD5KOkE/1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R6y0NAUZiJgEil2U+733KJvGHPWlTT81twgLLzOpKy4=;
	b=PzpU2vG+14fsDrjIdP+Pne01z0yzWAC9j2WAlKkHZ9lGK7MUZL04uWdmjCev0PQkNm2M
	 6CWoE01F+vMXCJU5kQPNOMEyeMev/mZ/MRWclkFncWasbgOktmju47GFK0OEBQreQvZbK
	 37b9vV/vY8f6TtNUdWoPMptecn+CyGsjat8FPrzd7V2UZHbVpWsDphZZFO+v8n+AixEDQ
	 N8W/5UlKRBcED/cue3AsfOkgWQGtf+bqN4gODf4nT6OrC+YpQD+AGwoaeRTJW45jrns+a
	 iFAn+O5U8mr2H1j0ttKq7S8umEer1YZ0cMtSHvSuAGKsknqmPFRXle/chJSlkXO31Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gHlsYcnF;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677C0606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gHlsYcnF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=R6y0NAUZiJgEil2U+733KJvGHPWlTT81twgLLzOpKy4=;
  b=gHlsYcnFFhmYiCU2ThYaUv5akJyKNOR8gPa3So3IFZ5ZETvgABe3rnOu
   ecEAuJzBb8ZfZ7lbhtk8tXfHYBPaTIKz1AfiIQF5PcIux7UzIeSQ0cUz+
   BIvPuNdMwKborD5KMrfzIn40gZiui8uN216zpVDl6XtBybiFBhDm4fOoU
   k=;
X-CSE-ConnectionGUID: e/H+mBtFSWyHoAnZZBVdSA==
X-CSE-MsgGUID: lznfj379RI+NJ9tmcyyZfQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,106,1794870000"; 
   d="scan'208";a="310762206"
Received: from unknown (HELO Dellisimo.rennes.centralesupelec.fr) ([192.70.40.1])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:19:33 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: stable@vger.kernel.org
Cc: Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Subject: [PATCH 6.12.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Wed, 16 Dec 2026 10:19:31 +0100
Message-Id: <20261216091931.249387-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <2026121502-semester-fastness-c63c@gregkh>
References: <2026121502-semester-fastness-c63c@gregkh>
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

From: Zakaria Belkadi <zakaria.belkadi@inria.fr>

commit 5024fac61bb1733f07a930ccfda9526be45fc849 upstream.

Some SCSI commands are answered by the target core itself, for example
INQUIRY, MODE SENSE and READ CAPACITY. Their handlers copy the reply into
the command's data buffer. They do not check whether that buffer was
submitted as data-in or data-out.

With vhost-scsi, the guest chooses the direction, and the host takes the
pages of a data-out buffer for reading only (no FOLL_WRITE). A guest can
therefore send INQUIRY with a data-out buffer, and the host writes the
reply into pages it was only allowed to read.

Fail such a command before the handler touches the buffer. The check is
added to every handler that writes a reply. pscsi_complete_cmd() cannot
return an error, so it skips its MODE SENSE fix-up instead. Handlers that
only read the buffer (MODE SELECT, UNMAP, ...) are not changed.

This is analogous to CVE-2026-99587, which was fixed for libata by commit
a4845f077415 ("ata: libata-scsi: reject data-in commands with a data-out
buffer").

Tested on v7.4-rc3 with a vhost-scsi LUN. Before the patch, the INQUIRY
succeeds and the buffer is overwritten. After the patch, it fails with
CHECK CONDITION and the buffer is unchanged. Normal use of the LUN still
works.

Cc: stable@vger.kernel.org
Fixes: 05d1c7c0d0db ("target: Make all control CDBs scatter-gather")
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Reviewed-by: Mike Christie <michael.christie@oracle.com>
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ Dropped the check in spc_emulate_report_id_info(), which does
  not exist in 6.12. ]
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
---
diff --git a/drivers/target/target_core_alua.c b/drivers/target/target_core_alua.c
index 60e5e35..4f7e157 100644
--- a/drivers/target/target_core_alua.c
+++ b/drivers/target/target_core_alua.c
@@ -61,6 +61,10 @@ target_emulate_report_referrals(struct se_cmd *cmd)
 	unsigned char *buf;
 	u32 rd_len = 0, off;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 4) {
 		pr_warn("REPORT REFERRALS allocation length %u too"
 			" small\n", cmd->data_length);
@@ -142,6 +146,10 @@ target_emulate_report_target_port_groups(struct se_cmd *cmd)
 	u32 rd_len = 0, off;
 	int ext_hdr = (cmd->t_task_cdb[1] & 0x20);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Skip over RESERVED area to first Target port group descriptor
 	 * depending on the PARAMETER DATA FORMAT type..
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 25df74b..4066db1 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -4123,6 +4123,10 @@ target_scsi3_emulate_pr_in(struct se_cmd *cmd)
 	u8 sa = cmd->t_task_cdb[1] & 0x1f;
 	sense_reason_t ret;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Following spc2r20 5.5.1 Reservations overview:
 	 *
diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 287ac5b..3e90a47 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -599,9 +599,10 @@ static void pscsi_complete_cmd(struct se_cmd *cmd, u8 scsi_status,
 
 	/*
 	 * Hack to make sure that Write-Protect modepage is set if R/O mode is
-	 * forced.
+	 * forced. A data-out buffer may contain pages taken without write
+	 * access: leave it alone.
 	 */
-	if (!cmd->data_length)
+	if (!cmd->data_length || cmd->data_direction == DMA_TO_DEVICE)
 		goto after_mode_sense;
 
 	if (((cdb[0] == MODE_SENSE) || (cdb[0] == MODE_SENSE_10)) &&
diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index 167e4e7..d88ea2a 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -38,6 +38,10 @@ sbc_emulate_readcapacity(struct se_cmd *cmd)
 	unsigned char buf[8];
 	u32 blocks;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * SBC-2 says:
 	 *   If the PMI bit is set to zero and the LOGICAL BLOCK
@@ -82,6 +86,10 @@ sbc_emulate_readcapacity_16(struct se_cmd *cmd)
 	unsigned char buf[32];
 	unsigned long long blocks = dev->transport->get_blocks(dev);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, sizeof(buf));
 	put_unaligned_be64(blocks, &buf[0]);
 	put_unaligned_be32(dev->dev_attrib.block_size, &buf[8]);
diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 701dcbd..640fb45 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -740,6 +740,10 @@ spc_emulate_inquiry(struct se_cmd *cmd)
 	int p;
 	int len = 0;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = kzalloc(SE_INQUIRY_BUF, GFP_KERNEL);
 	if (!buf) {
 		pr_err("Unable to allocate response buffer for INQUIRY\n");
@@ -1031,6 +1035,10 @@ static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
 	int ret;
 	int i;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_MODE_PAGE_BUF);
 
 	/*
@@ -1209,6 +1217,10 @@ static sense_reason_t spc_emulate_request_sense(struct se_cmd *cmd)
 	unsigned char buf[SE_SENSE_BUF];
 	bool desc_format = target_sense_desc_format(cmd->se_dev);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_SENSE_BUF);
 
 	if (cdb[1] & 0x01) {
@@ -1244,6 +1256,10 @@ sense_reason_t spc_emulate_report_luns(struct se_cmd *cmd)
 	u32 lun_count = 0, offset = 8;
 	__be32 len;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !buf)
 		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2212,6 +2228,10 @@ spc_emulate_report_supp_op_codes(struct se_cmd *cmd)
 	if (!cmd->se_dev->dev_attrib.emulate_rsoc)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	rbuf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !rbuf) {
 		ret = TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index 877ce58..b86fc35 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -1016,6 +1016,10 @@ sense_reason_t target_do_receive_copy_results(struct se_cmd *se_cmd)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 	}
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (se_cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	pr_debug("Entering target_do_receive_copy_results: SA: 0x%02x, List ID:"
 		" 0x%02x, AL: %u\n", sa, list_id, se_cmd->data_length);
 
