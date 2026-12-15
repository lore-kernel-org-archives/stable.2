Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342228;
	b=Z3A2nJYKc4Nfb9KAxA9lphUFqGBj+VOCFnQsUZO+SauYZ/7f7HEPUK2daHSu0VHYMz16
	 678+9WmbaNFxDMOl4ENc+yFUrPYVnXUUCv2Jvwncn0pYMUIceyX4h01HWeMmB2J6IM0O3
	 E8zJQehYAKbUsT8OwInTLvI17LvpBpFUMbq9aDh/VDTgEeyMyig5zVxUk4xCoEsctQLXs
	 paZXws3HEkPEK1hIY+4sJB2qSXIrAYzEofJnIzEKrpeDvUcbQCBcrRZpQ2GKZ7IJrUVR8
	 qgzqUyGG1sEoZ4NhbwXJ6gFZ4Xqbi/jpv3hp8gdbV49whVXR5uv8yb+iFc09qOmfBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342228;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rLdgjX3bL3yZJdErkFy9d4NPojKyAFMSFn/df8hXulQ=;
	b=4JjMNmQZJD2a05MDU4zEwUT59fUOYXojRJOoeJMxChazuw/bSgUWymPYoBoQVfrZoq63
	 cYKFunf698L52TKXsAksgkYtc3tE7kKBSQc++5Q460LfrW7yfpPu2V6tRwblLgx97Vgl3
	 4s6aUgCIHuuAWN/FjPF5Teh2NobRC49I7pgCL3NPD5X6nm3ZdJOhywC4bHrt4fLDYoge+
	 DH0QuQ0hkulAsb+Zych0e3HbCJ9+JTu8jkfB1SvMpK/folYNGP7l5hMuTZZLudK1aAI5p
	 QQvv3pYDi4Wq9qnliJbxlMF1FZlJ34cwjCmx6+w30+SngHumV2ZaWjNiV6JTj4FIIgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JX3rcQci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FB2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JX3rcQci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A8A1F01565;
	Tue, 15 Dec 2026 13:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342228;
	bh=rLdgjX3bL3yZJdErkFy9d4NPojKyAFMSFn/df8hXulQ=;
	h=Subject:To:Cc:From:Date;
	b=JX3rcQciDD6nV+sxa50B96QQ9xtvTNThqf9vQWi+Q8/8qArUVTnJRSDp9q96weVO0
	 2X9upV6WjbK/DrhLgBlZl8gkUNfMcgd38kwDSh8tQB8nl8x9gScR7rLuMIxRo4lFAK
	 0idtXjpaXbOjPZggO4L1lO/E6Gc2f4kuY391Ng2E=
Subject: FAILED: patch "[PATCH] scsi: target: core: Reject emulated data-in commands with a" failed to apply to 6.18-stable tree
To: zakaria.belkadi@inria.fr,michael.christie@oracle.com,mkp@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:37:01 +0100
Message-ID: <2026121501-trapezoid-spectator-ec8d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 5024fac61bb1733f07a930ccfda9526be45fc849
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121501-trapezoid-spectator-ec8d@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5024fac61bb1733f07a930ccfda9526be45fc849 Mon Sep 17 00:00:00 2001
From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Date: Mon, 23 Nov 2026 18:04:51 +0100
Subject: [PATCH] scsi: target: core: Reject emulated data-in commands with a
 data-out buffer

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

diff --git a/drivers/target/target_core_alua.c b/drivers/target/target_core_alua.c
index 17386c96de13..59ed713f4346 100644
--- a/drivers/target/target_core_alua.c
+++ b/drivers/target/target_core_alua.c
@@ -63,6 +63,10 @@ target_emulate_report_referrals(struct se_cmd *cmd)
 	unsigned char *buf;
 	u32 rd_len = 0, off;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 4) {
 		pr_warn("REPORT REFERRALS allocation length %u too"
 			" small\n", cmd->data_length);
@@ -144,6 +148,10 @@ target_emulate_report_target_port_groups(struct se_cmd *cmd)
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
index 0f2ff9d42150..7b0a32876610 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -4167,6 +4167,10 @@ target_scsi3_emulate_pr_in(struct se_cmd *cmd)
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
index fd1b82fc7290..399deddbcafe 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -600,9 +600,10 @@ static void pscsi_complete_cmd(struct se_cmd *cmd, u8 scsi_status,
 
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
index 560e62cef7dd..d50be66d32b9 100644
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
index b70e81af867e..a32dfd4ca42f 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -761,6 +761,10 @@ spc_emulate_inquiry(struct se_cmd *cmd)
 	int p;
 	int len = 0;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = kzalloc(SE_INQUIRY_BUF, GFP_KERNEL);
 	if (!buf) {
 		pr_err("Unable to allocate response buffer for INQUIRY\n");
@@ -1052,6 +1056,10 @@ static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
 	int ret;
 	int i;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_MODE_PAGE_BUF);
 
 	/*
@@ -1230,6 +1238,10 @@ static sense_reason_t spc_emulate_request_sense(struct se_cmd *cmd)
 	bool desc_format = target_sense_desc_format(cmd->se_dev);
 	u16 sense_code = NO_ADDITIONAL_SENSE_INFORMATION;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_SENSE_BUF);
 
 	if (cdb[1] & 0x01) {
@@ -1266,6 +1278,10 @@ sense_reason_t spc_emulate_report_luns(struct se_cmd *cmd)
 	u32 lun_count = 0, offset = 8;
 	__be32 len;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !buf)
 		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2266,6 +2282,10 @@ spc_emulate_report_supp_op_codes(struct se_cmd *cmd)
 	if (!cmd->se_dev->dev_attrib.emulate_rsoc)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	rbuf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !rbuf) {
 		ret = TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2375,6 +2395,10 @@ spc_emulate_report_id_info(struct se_cmd *cmd)
 	u8 *cdb = cmd->t_task_cdb;
 	sense_reason_t rc;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	switch ((cdb[10] >> 1)) {
 	case 2:
 		rc = spc_fill_pd_text_id_info(cmd, cdb);
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index 9e5e94f3aa5d..62d42944c07b 100644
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
 

