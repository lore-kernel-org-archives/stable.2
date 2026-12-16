Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437160;
	b=nj+oKYIqu2rF13Euw/a/DLREii4oEhrqVxm05TU52fNzm1I/Wb6FYtJQwhIa+1mUtIqI
	 r2jnu2rFYV9rp0dRYMMv0pampAuGgz8W4D/pKadJ9PWGaRXMQdU2tSqm9dNm5LGC8ezbC
	 v2mzdwoCzKt0EL+X89PyDbWfKkJZOKxCj2fmXBuSYpULRKGMsID81tSTLBnMnJLAQWSwQ
	 AtsD+gtAr5abnBeWLIsofVEhQtSUe3ez+3YYeCZtw/PnAElcWZYOA3j4HQaeRQwMSAEIV
	 n2lYsSRXO7qF0v8fXFO9T4+myT6T4Oa4n98VaBfMF14/mVJF3t5x0QUEdazoTLkzUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
	b=4r38M0kFsFBTnKnwhRr4AmCEKm+8VFearrt9aBxNFQkLNweVi2GZ1HHVNbGvWBxB/GWE
	 /1P0cCLnVs3DZCD7lz1rOcrtsHdB5v8Z6RUHfwbW6SNIEVUiF+7Tt8PUdt0MugsszKiz3
	 x1txZ4WlpqryLHdBY2Fk90ZJdXU8jq3I3GIRbdLKQe0yCYfMPwgGMoGbkfwycqqsSmk1e
	 ebxgGud7NrzoZhGedpBQ/Jt0W4mQ5zUW553cKhtyYdSzEysS8JPFog3BGy/OcH+bBhQqf
	 vuWoOevLPggUEgEafkB9Y+L3abErvrnYwS8lGSuv2UD4x6hgt+OO2tnLE5jngUeB0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2EC606A337
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2EC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufo6gFbF
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so2281801c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437160; x=1798041960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=ufo6gFbFb3qV68Amidju1v3LSHGJrgv57zaTN9ssiUegvAnleFDj3UROFosLvfWoEA
         jMj05b7wq3Fa8oUy7/fL0sVARaEVxwS0YlyxvYu8GrEeP/IrcTE+IGHeHEZpdQr4yYfv
         cHWJGu35xwdbModO/EWT8iDUJ6qDLJj2Q4QzdpPvX+cnKKR7wt0VzRyxEeMGwr7gD6Uz
         RZeQ615rKxU/Lzhnow1++meCyqr562g6jbOu2FLtnj1H/zrsfnkRSr+JmBDhWFZjoD19
         LHuNAESUOYegR5JlI3BoU9edp2ZFoju4dVe/aFW/PeoIpRAgGvdTYn4vWIMBIL8EdezD
         WxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437160; x=1798041960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=iDkJ7nLDMXeH5A/zgPMFqHrfnTCgP07mPjQsvodfhiLHxwlgsBH3HlaNrkn/vYvZeR
         n84puXIys2e59aQ8THF6UhnVvzEbg5mdW+RfIHz+AZQ/4b+0KRhqEPAZQRbrrCD9/O2F
         elMa2jKdWZ0ekmrM45BrBuiwN63T9wcslplr4lcGm2N2LuZdbk9K2LBpu/HN+JP7VQ+u
         k4bpiV0nEAxvVYoy5pFg7B0V9RPMCOg6UtC/FQmJK2e0nJWDGvAxheF0UsQce8DiGKzd
         QfsshHF/wVMSt3VQH5ophXvkJ0ulFExWKEuRgV1xPyTZLVFZFfg7k8AE9+1MTCKOx8AV
         28Pg==
X-Forwarded-Encrypted: i=1; AL+hErGkr5oVJqY0+EsZWkuWL8wG4SyhBll/puwt41lqB4j6+9QpO9JWQ/KTt8nI0Jrob8Qo1Or1cH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUqsFcgGKkcvL69hBT+XD9Hm5Oo7UK5Q5nATl2/Bj/spXtu/S0
	kn06IaREeKospCfpl9sbhKv2y6J8Ij43CuYuwQZit/l2UVKm/kfGl8MY
X-Gm-Gg: AZFdTZejEl4oAxXYCROynzx+lud1VZl4zdyagzQYfj1NvmZiiErKe6aYQFvNy4knoxj
	34EE/XVXyKgJV3xpHqsOC5ld0nFu+eSLx9iJ9USFsLz8NFHrHgkUAEbgQxZG+QvLxNd62UOUDTN
	e83sX6w+0dhxzK6OH3TqBsfBZ6GDUoA01twdD9FmWDAIlclm+5NcJ9TqhRYIOJWqcJgTRfl/cPK
	v2vH6ScBKZ0evAOHtogE2Svv9BmbPLQiiBwuhv2ZV0m67Rlv7Sj6OwceC/Jko66vgwwVJyPAnRC
	Cy31JcYoVHM80skX3p7FZ7bQAA01fV1eXVXI9RjLBCcvPje1T0ZGEO8V2n+xqAOGuWZiHcs7cJv
	mW6u5kTOtPLBRwnA1xgxq5Vbd4yK4YxjWdaa2SZyBU+qoN9+Wz8kLjL/u6nc1KNNvG3N/ClxAT9
	z13HO3xnUNaKCArLd/i/D3+V2FrkWGswFR1fFm13r21vm8CzhL3lbBhLs4fJjKgj8wUK0okRlsu
	3cSr/6WHtOQj734gwJd6IqsHHnbPszh59UEYwaRoY1Sr+nTRpeyDky4J8HW5DtRfVecMDU7PB1d
	cICYqkqE1moBSc2jrgdbCE+6b6v0g5gLldPohNgrIUN//4Z/zFDoeAxGEvE4CXO2RI+4HY84x7M
	Zhm2nD3uo1p33JrGIXdsx2agMPB0zEwPLcCE=
X-Received: by 2002:a05:7022:b14b:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b858f4cedfmr3142152c88.12.1797437159590;
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 13:05:33 -0300
Message-ID: <20261216160533.26497-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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
v2: No changes.

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..42c9a79c2f 100644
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
