Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401492;
	b=4JPjB8liW+Ez0+410hjtS9jjGsVeBK0mjdCoPvgw58n7HooHWLDkulSJOej23zITP7Pd
	 OQJ8FPOwfblrGxdzJb+zfi0ECegyMTtjyXaGnFKfb2PDSlb1msxR9fIxsIGKcXs9gcEWE
	 QRgn4099w057zVrV3d+wAihJc9OSCnCch4VnxWVgBbQnLCEP7ssE3EyCsuo+I0yLHgKNT
	 1E1XHbWQnx+mtCxpWwvogDok4x/GwVInw/rGn1a7YKjvY1SMIKpCU8+oiUNYf6eph+oaj
	 0RmvLZi/4sHccLkQZ1n7LDG1Efx23eotszT4diOrX29Ud7ssy+PvBcfjUmwFJE9jOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
	b=Vf+ex6afEWrgNLPTm8pCdwX/YeK5P/B2tZOGvC66wmBPjS0shxUrokoJNxuUEG8AwO9Q
	 G516XwickkcC1upFdR6bqSD/OLw9RNBBfWIe3g9oBFWD8Un80sa8rxgbS9O5Mq+ZgossM
	 9Jtm/NMZILvIxMOdM+8pKejDrqzWR77iP7dQbppyvdIpqXK/yBbOWtLznDu6ICW7D3/vr
	 OO9Vj396M8Mrn4WBLp2TF/Ab+9v0BISJ3KTKo2f8LoOf+k3JEKhLiB1ttGNq7sCQcdog9
	 4oeMeJ/4BvxQNc6CbvOMphZjRsZV5KIMRsbcctYLzsRP+oelokgtLkt0iwlZj7ErbIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OFuOo/Mn";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B649606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B649606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFuOo/Mn
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1555679c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401492; x=1798006292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=OFuOo/MnU7p96MZnvsFlHspgBnF393e/Oopm2t04/BVaQuVv3+npcOkA7mht/Jz1yC
         M/x7v11U7b0kgztAoRRO4xIGx94wn3m5ic8QHEmxKSnCH2HZHsuRKsxGeIGsUyjkxKvQ
         QTSXIYLGC285wQ7GV6LiljIMCx2o/93maQSCA0f3LcBij7a8U2QUwt1TbhFlN6z2XXgh
         UeWtTI3ImUKMK/KtXw9tgzjOkU06PpoNe3JeXEPZ4hcl5J8UNjVq8rW2x3RnffRXE4Nl
         /8TJC7KEfgwJ9euax145Gc4y+3VYsIH5ZZxXC47ctaZsItbG+mgn/M8sn06GMrtMHN8z
         to6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401492; x=1798006292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=Cr3Ofkma8ktjw+gyt1XNsfyF3wh/jEACCJM39GJq/skgbwADQ5qkPoRRquQqdG6uDq
         SZKl6GpNAat2EhAp1XS5QTB/AR5A86t5yy75NGNdMJxQ8fyx2nv/dWk3D7hvMt3YUKgn
         j0MgwB6VvovJ4bBizD96G9ysAFcVELqvlimNRDPWaUAWTCgNzZam7Q8d9xaSCfB58uTs
         CTJmplS3UO5dF3BRPZ7msKf0N3T5YrhPf1N71T9vv+uAHKc20FWZR+zpDWljK9vL90Qf
         x3o6YMjphcHKtBHJKffJLMO9VKC46aBhJBfthdXzsMAabLNLrW9jsat/Lh6Efyoh+jQI
         GxqQ==
X-Forwarded-Encrypted: i=1; AL+hErEOwRNaGtTaE3bBF4TdLv9ABW0ax7gbII8y6deVIMl+OEE7TYqOWdv9t7GPZc2WGvWAVEn5UDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIu4aURcvmydC8FOPDP11/UWYiF5majQuKL3Ywl9NItGnEqsS7
	LngyfNZjp4Nq6GCIBqe5O0BjEjs4EAljrjSTgq1a7BZM+vMmhADKgb6W
X-Gm-Gg: AZFdTZeOcX/km2jMblGNOsT1FO5CsYHGfSEPzMPAuE9XEEUao+AJzvF0Lq33a/CeQ4r
	ugDuLQvI/ZApw/+2tsSuCFAQGDk04UM9gDykG6BX09ED4l0Jih/9hu84QwbkfUYStZKUDLGRTbs
	9Ebe6AWUCaA5t7GA1hcZIfaDv6betIp1NrljGoEm25SmHDY0sFLkcymY7Ja/SLZVE++ZVF90Qmw
	UN0969KFbcn2tEZjkh13ZLE4CkNSNZ36IisbNV9pI0fvHVvy7x6kQatnZo5Mnw/sDOPwT6Jn5ra
	hDwGc68jXb4WWvvso2Sz+QA2g8IXSqCgwEZnUl04rpkon8eJT5Xdlv+sbu0G0p7RsXbkxTTjlAZ
	LCahuLnrh88yXLckkDJxyRfyhVncb/2+VowkyvKwv8WekC9VpeNsN7+jixCT1uAlEGgFjCgtYqS
	kOJc3gb2yBeL9tCo4J07kWEbCWuIHaVKcFyd2LOCFhBUR/rbD2vSzRgAJeA5pZtKmdClMj/TpUI
	y/mPMWoCwkTfJvr4P/+vnf5P8CQChpUX2vOr2brwhoD5G2wNuM6wGW9YQLlgcdzxMg46EaOYsLp
	ImMrWnRecOsAinwZfu55eBmCL2bMyIWnCUcgBpH6rWUhryXC83NM4qPvLxnvt1uOncskqHVfNKP
	WaSOhYA==
X-Received: by 2002:a05:701a:6948:10b0:1b5:f62f:962c with SMTP id a92af1059eb24-1b8ebfe48fdmr1199667c88.5.1797401491597;
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 03:11:03 -0300
Message-ID: <20261216061103.2950294-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

target_submit_prep() takes the protection scatterlist from the fabric
without checking it. sbc_dif_generate() and sbc_dif_verify() walk it in
tuples of 8 bytes and assume each entry holds whole tuples, and iblock
expects one tuple per protected block and silently builds a short
integrity payload otherwise. A fabric that forwards untrusted PI
buffers, like vhost-scsi, can make the target core touch memory past the
end of a scatterlist entry.

Once the CDB is parsed and cmd->prot_length is known, reject protection
scatterlists that split a tuple across entries or are shorter than
cmd->prot_length.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: def2b339b422 ("target: Add protection SGLs to target_submit_cmd_map_sgls")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343..42c9a79c2 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1772,6 +1772,35 @@ int target_init_cmd(struct se_cmd *se_cmd, struct se_session *se_sess,
 }
 EXPORT_SYMBOL_GPL(target_init_cmd);
 
+/*
+ * sbc_dif_*() and the backends handle PI one tuple at a time. Check that a
+ * protection scatterlist from the fabric holds whole tuples and covers
+ * every protected block.
+ */
+static sense_reason_t
+target_check_prot_sgl(struct se_cmd *cmd, struct scatterlist *sgl,
+		      u32 sgl_count)
+{
+	u32 tuple_size = cmd->se_dev->prot_length;
+	struct scatterlist *sg;
+	u64 len = 0;
+	unsigned int i;
+
+	if (cmd->prot_type == TARGET_DIF_TYPE0_PROT || !tuple_size)
+		return 0;
+
+	for_each_sg(sgl, sg, sgl_count, i) {
+		if (sg->length % tuple_size)
+			return TCM_INVALID_CDB_FIELD;
+		len += sg->length;
+	}
+
+	if (len < cmd->prot_length)
+		return TCM_INVALID_CDB_FIELD;
+
+	return 0;
+}
+
 /**
  * target_submit_prep - prepare cmd for submission
  * @se_cmd: command descriptor to prep
@@ -1819,6 +1848,10 @@ int target_submit_prep(struct se_cmd *se_cmd, unsigned char *cdb,
 	 * if present.
 	 */
 	if (sgl_prot_count) {
+		rc = target_check_prot_sgl(se_cmd, sgl_prot, sgl_prot_count);
+		if (rc)
+			goto generic_fail;
+
 		se_cmd->t_prot_sg = sgl_prot;
 		se_cmd->t_prot_nents = sgl_prot_count;
 		se_cmd->se_cmd_flags |= SCF_PASSTHROUGH_PROT_SG_TO_MEM_NOALLOC;
