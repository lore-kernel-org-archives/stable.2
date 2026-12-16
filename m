Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412256;
	b=Xlz44GSfn+iNpbvGMqrxM9mDIu3gG1AIw5EajdYBHn9rwXIE8uuuWeNa9ox6mGaSaa98
	 DMBAKCV9YHSTbkwc53rjsr0lb00toa3CCaSUDtwrJ5cd6gcPPjtEoOqwDktbCR0yrGUec
	 EPdohxDnKkJke2D4elTQ3PHUpb8XXPxXqHkh23euC2tgTRN0Drd7mpKTdeVQtJYewY31j
	 KxDFggr9ChRHgCNfRhChDzkOyv6pIEALWiy8NrSEZhkeP7Bfd2riDA3LclqLaoyvJpaLe
	 +m9Ou98iPq6MJKZyXxM/2Ptdux9SUs7Ljfcdx61wayK+qhudWwN7VF+S7xDgpR9oSjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412256;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X+bBmo16BkjIAGab6jQNba4gg8OWgo2vz4LSOVqGXDE=;
	b=iJ7VL8QOpcflNSUNozIAqyb5m1V4tr+UsF9hURC5N8S0q7trYhspHqAaTJeqfUHmeA5m
	 PL1PEA7e9XKa8tQbf+xTeoDxa4KmgEgx4E1Z59s0FL+4bETk+es44oko6U/EZYSeTFQtP
	 PKVPRNaDHj5CVX10pViqoAal6mHq/qjoHy+uZhFaAIzmifwpnEOvik8XUQ1c5kTbjeX4T
	 C8YWzVN2jfUUFmaorg6+qeLx/6J5XSeF/50UHBfPTMCqiKpTNqFxsSJH0cUdVPDLEvbX6
	 x8vU3PtPdTrXciLOdog0hoi5fY0pYF40Zklk0EjUxDA32vQtssdYDw0+UmpxjlgcFeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EclflOlV;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7242D606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7242D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=EclflOlV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=X+bBmo16BkjIAGab6jQNba4gg8OWgo2vz4LSOVqGXDE=;
  b=EclflOlVHBvKMdbl7xb+FLYa3xwd6WP3DVSSrCjE3Z1bom/wgw+BVUOM
   qKLqFKGSO/xdd0Wd3FIt8yg+KVC8+X1snZ22cK8A/UWvHfHmcEXkHApun
   EFmw915e8qzsu6OeMeAiHWeQPdol9iart/XttSzwCZWY0zC7MWy98yKm0
   A=;
X-CSE-ConnectionGUID: 3yKcptmuSD2KxT8KP67McQ==
X-CSE-MsgGUID: Ixwj6HILTCurYktS17Vv0A==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,106,1794870000"; 
   d="scan'208";a="310759578"
Received: from unknown (HELO Dellisimo.rennes.centralesupelec.fr) ([192.70.40.1])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:10:30 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: stable@vger.kernel.org
Cc: Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Subject: [PATCH 6.1.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Wed, 16 Dec 2026 10:10:27 +0100
Message-Id: <20261216091027.247824-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <2026121502-debtless-unimpeded-de44@gregkh>
References: <2026121502-debtless-unimpeded-de44@gregkh>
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
[ Dropped the checks in spc_emulate_report_supp_op_codes() and
  spc_emulate_report_id_info(), which do not exist in 6.1. ]
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
---
diff --git a/drivers/target/target_core_alua.c b/drivers/target/target_core_alua.c
index 704f6ba..512c1ce 100644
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
index 2a20184..fb6b3e9 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -4051,6 +4051,10 @@ target_scsi3_emulate_pr_in(struct se_cmd *cmd)
 {
 	sense_reason_t ret;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Following spc2r20 5.5.1 Reservations overview:
 	 *
diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 7aec34c..b504c24 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -602,9 +602,10 @@ static void pscsi_complete_cmd(struct se_cmd *cmd, u8 scsi_status,
 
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
index 1e7e4aa..c8654b5 100644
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
index 7cca3b1..38010e3 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -745,6 +745,10 @@ spc_emulate_inquiry(struct se_cmd *cmd)
 	int p;
 	int len = 0;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = kzalloc(SE_INQUIRY_BUF, GFP_KERNEL);
 	if (!buf) {
 		pr_err("Unable to allocate response buffer for INQUIRY\n");
@@ -1036,6 +1040,10 @@ static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
 	int ret;
 	int i;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_MODE_PAGE_BUF);
 
 	/*
@@ -1214,6 +1222,10 @@ static sense_reason_t spc_emulate_request_sense(struct se_cmd *cmd)
 	unsigned char buf[SE_SENSE_BUF];
 	bool desc_format = target_sense_desc_format(cmd->se_dev);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_SENSE_BUF);
 
 	if (cdb[1] & 0x01) {
@@ -1249,6 +1261,10 @@ sense_reason_t spc_emulate_report_luns(struct se_cmd *cmd)
 	u32 lun_count = 0, offset = 8;
 	__be32 len;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !buf)
 		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index d2900d3..92ba0bb 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -1009,6 +1009,10 @@ sense_reason_t target_do_receive_copy_results(struct se_cmd *se_cmd)
 	int sa = (cdb[1] & 0x1f), list_id = cdb[2];
 	sense_reason_t rc = TCM_NO_SENSE;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (se_cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	pr_debug("Entering target_do_receive_copy_results: SA: 0x%02x, List ID:"
 		" 0x%02x, AL: %u\n", sa, list_id, se_cmd->data_length);
 
