Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650836;
	b=iclL9rwZt8lnvzKgnMsHn+p0NrM42xE8lZjUhJmOL+902cn6eq7vyJCdl9QafJoJzqUf
	 IyMpLnR5CbA5vVhBpvhNgncrGfqn3XgRu6XeOYJppcqIbwExrgmexRNDVdYvCvkrYG6Yf
	 IKE2jWklXlSFMFlno3NFqe85Gvx2PiHJ3DaRuaifhdLFJSogaJqrVb2KNhocAcKUWY/EY
	 peBNftEnXqepZBWam9riIHriixnOsxyJLetzFm3LbUspnJdlWq5u4YTNE23gMeIKGlHEC
	 /H6/3InjL9yKx3Z50H4J3pV4oVnsOndTX84XyyWN0huLlLlCbAYkbjKkO2eBnwxqAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xvFouyX/n14KBLI65MysT39+hCGkkkPPFFUk9XbcNjU=;
	b=Z6lvBy940NM7OpRGzFQ2ACJuUa91bzmj7jFNlI7Vujo7BK2YIY5mVltoNyvWHgxoo0dd
	 BQDEFHAA5rE9WNGM/2S1wv63gohocI68bmFkstVWKuljflLBhvg33eqNpLSBhXweSRJZP
	 fDAAdtGfJ9YBZ8pW0QQfR/Zwr6PtrXr9ViuPdonIm4mlDoCjaiKElF67AnNBLmyoizMkL
	 ayjXgca07KCMhVdX5Pk1ZeljW/fKbkVFE2zozxJkEwkhoS/+S8jSvWcrn9GYnYuQHCLFq
	 JCrsGkNoNgoMs4om8sVHC2eL+tL95krYWlUrjaQeQDDPOi/sM6ngq/RoJbw+gBNDo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImoPZBJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7685B606A68B;
	Mon,  7 Dec 2026 13:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImoPZBJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC171F00A12;
	Mon,  7 Dec 2026 13:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650836;
	bh=xvFouyX/n14KBLI65MysT39+hCGkkkPPFFUk9XbcNjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ImoPZBJX0GQBWx2IvWJ91ty+o7dmwctUMINcZsxwsfAykQIsxnQDE7sdoSZKSQYsK
	 CcraE+vr19RPvPqrcBNVc9+oTX7WOGE6aC3mJg4HJ70mC9GPwX1jNeLqPvOuH50JTT
	 PzJkYis8/ZsE4x2fPX6oPdY5r+XuoF1sn/MMf4QdBiGOy045PLagR/OmuOhEmRxd9/
	 6mCz7uhSdgXrH4j4zDON0RNXSpv4lAlKBJcqDsJmN6ddWj7t5eNb6yemAYE9zEqQan
	 KO2cS3bRsFeMGuHTa0eOo5jergp1hp3lHv3FdgBAuVtyPvsbMG33CgJxGZfU5IFukz
	 xT4QSIF3BcjKw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Abhishek Sahu <absahu@codeaurora.org>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
Date: Mon,  7 Dec 2026 13:38:59 +0000
Message-ID: <20261207133948.3527519-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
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

qcom_clear_bam_transaction() resets last_data_desc to NULL but leaves
last_cmd_desc stale.  If no command descriptor is prepared for a BAM
transaction (for example after an earlier command descriptor preparation
error), qcom_submit_descs() dereferences a NULL or freed last_cmd_desc
when installing the completion callback.

Clear bam_txn->last_cmd_desc in qcom_clear_bam_transaction() and verify
it is non-NULL before submitting descriptors in qcom_submit_descs().

Fixes: 6f20070d51a2 ("mtd: rawnand: qcom: wait for desc completion in all BAM channels")
Closes: https://sashiko.dev/#/bug/linux-94a08e6e-a8e6-46e6-8946-06cefc85646a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/qpic_common.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index 72796d612d51..19acc60c2d48 100644
--- a/drivers/mtd/nand/qpic_common.c
+++ b/drivers/mtd/nand/qpic_common.c
@@ -88,6 +88,7 @@ void qcom_clear_bam_transaction(struct qcom_nand_controller *nandc)
 
 	memset(&bam_txn->bam_positions, 0, sizeof(bam_txn->bam_positions));
 	bam_txn->last_data_desc = NULL;
+	bam_txn->last_cmd_desc = NULL;
 
 	sg_init_table(bam_txn->cmd_sgl, bam_txn->cmd_sgl_nitems);
 	sg_init_table(bam_txn->data_sgl, bam_txn->data_sgl_nitems);
@@ -578,6 +579,11 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 			if (ret)
 				goto err_unmap_free_desc;
 		}
+
+		if (!bam_txn->last_cmd_desc) {
+			ret = -EINVAL;
+			goto err_unmap_free_desc;
+		}
 	}
 
 	list_for_each_entry(desc, &nandc->desc_list, node)
-- 
2.56.1.915.g69d5ec7298-goog

