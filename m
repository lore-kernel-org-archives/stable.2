Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=rPInOM96fqf1eAa4ohK+Xt5HmUtP9x0rDEvfpn2xugtUu5feSIRMxlLWd2iO+EnFbSRj
	 /yQQjtHekx+tNFYUL059H0Dkl/UzHKwAibFfK9OvtMJH64q3mYMPR41l5oRWnJWFJAmIT
	 JhDgYFgPV3FwCmhFhJtChGmjxbUjJjF8iEba8A683tRj2TsJbykLfPymWHxu50AT1+lC1
	 o7phlH32RAwXE1owXw8Z+dlYwgpzEOAiXkh95jgQAUjhhBoaoKIe5U8BJmlOekU7MDkuu
	 ZEeYYq97yqNSC6clTXe3CGociST7e7/yPH7BUTyGo6uh4P5vLgjctFLY5jKvHdfQXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
	b=H7vsE30aOI1DwMaPLUou6v7TbSGZBjwQmRDUECNBvZTXUAOBL3KrYlP6VKblSTwVwSeM
	 sCGh7WD06Ao3Fn+uxPCfoc1/3e2JQkdfONY8uakxmS/Y5bdH78IVBD7olHIwmu+tPjaea
	 8lEjZ8wVFqjMSLy1mOu+Wd7Jvy5EHIRlCnMjEnJeIEFF+deBrw9Un5WheEV4bcIAAzWa1
	 Um4Wtcl558t369TnkJLkPI3qS45YLxaLt7AiFbKER1d0ouBIc8+kWZ3DtgC2T3upHU1AK
	 kISmT3/UQs+M9GeninCD1Y1sKy4+kBslvOIG5CG9UcXG2+VWvnu1UTsbOXhrpJbHFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YK8A5nug;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7FB606A68A
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7FB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YK8A5nug
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso161128466b.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626698; x=1799231498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
        b=YK8A5nug6XvOpfC65lC/sDUbBywZJ57YUozxENu6v/9jtx0V/XpD6rZRvvk/VhkaOK
         FLWPSQ/O+7MBmsqhGhsWbKilaZnauHlKlVB2HeF2qjDmBOAtvWpqdta62UGSFi0K7jX4
         MqmDVirqdM5Q1fwHLDwII3BB0vd3U1EkMll5D/xHOC4diNo0o/In/Ld/gCSb8abCtuSB
         0bYR3C75tkHUM4Qj0DTiU5dVwD7bIbZ8O8kmzFN85TgTnrhVHhozv5gAw7DB1MffJFnc
         zyTNfZ4pODoSN/gBxnCLCtu6TgRrprXvbfDnPk2gC1xvHl7DHqfBpveaYFeB9TSFRL21
         rQRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626698; x=1799231498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
        b=T7R0dUWlenlBraOJ/B8eCTOXMZLCrLDXsZlzhLRuVoemGC7avBqTbQQ+8At2uuw/pg
         lgs2gxy0Aq70fk0yOovboHJEbnM1X/ufRkC+5leflp4eDGUy73g4V8WtNu+sO0GrjT7H
         X2ATWAlngbP4f1XQkb2naTcAjkXtlbTxnw8oLoSab2JPsWOdYQ72Afpmra4gZx7dRlwJ
         RhJdVf8mSAVCnnYrkKVfot5b3MJdc0AFwWwVP9xODhN2IF23+hQp/M8vpeY/zn2N3QgF
         E91YXF+LWYbXF7TRGHzpgbuxX2DjmBT4sSkLrGt+Dj5t/ctgd/35RuiInGTi3Oo3tuYE
         cwwA==
X-Forwarded-Encrypted: i=1; AL+hErE8moyr7zawwo5yOe78ZFIGZKq00hmoHmkE3IQ50m8QQVqTwx4HpOyzgds99vWDOquQv61S8Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiR2Ip46rncBXyK+yHKB8zPYrcQfNeNJIR0TUh2g1IgZVNZVJJ
	0J+jSSoMxeaTxZ0iFL8KcZy4TosfJc2zyubgzWNpu1suQauaXgRid++fiGBYGTdxOHY=
X-Gm-Gg: AZFdTZd1rKBVWbS6dlmTvc44L/rDbS4SGyWiXaRKEaKx0UKBQnxb0Vev8+yRfVrgncW
	tTT3ftHksoe9Aebk4xu4LXvsyYWzCCewbiNqzBpX6tGKOSlWx1arG16PZQcvzSudmpdGC6sscdv
	kJdu+0yGiqW3PlSHcygZbLsiA4tPD7C2s0RQ+QNvHUoy//XpWLFNLdNEZ1gSKs6hCSEcy8w0Pvb
	i3XWfCYh0caavSzdB7w6AugiQ+5h+mT5sqt5mleZ+JQP8QsETxNnuFqCx+NWzqTfkgkIGTlYH+O
	PEbyhm58wMW1pbSX2S8Q8fpIhUPFTPNY30hBvUxl3RUykxZBm4lxR4/ZFesykPEeFU9OgMMgLgA
	M/ehs2qkq+TtliPa8NBCJMpsrEZulk4jMVheLgl+zw3kZjWbP0Lk8lKzXfzR2kLTf+Nju7bJsMT
	zWpuee3234d56JLDS3F3pGbBnUYzjiK3Qr71Gjpf/Dzf/VAP5jCLFZHh1+5AkwinS14b7LKO3gz
	8iA+EpCfiinvpwFhZNCOW/ndEhnamzgZE7o0UIvJ3sN6BcFGqgLGGeDwHCnCi39rVhpZIsp/lUy
	E0Q0ahoiAi8SNjkMP3o/fA2mWUYJFwR+Shd3MDEUvvoECHjuU72pO4xrn6at+d4FkMAfGXMbtyL
	yKR0Wp60CliEYDVBKzDimGkY8ja2uUyEhSZtWYxw7jyxUJ8MGBetOdNHN+GFM
X-Received: by 2002:a17:907:b41d:b0:c59:6a25:f8c with SMTP id a640c23a62f3a-c59ea828c73mr1346022966b.30.1798626697820;
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:32 +0000
Subject: [PATCH v2 2/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-b4-ufs-core-fixes-v2-2-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When stopping an MCQ submission queue times out, ufshcd_mcq_sqe_search()
still reads SQHP, walks the ring, and nullifies an SQE while the
controller can fetch from the live queue, and ufshcd_mcq_sq_cleanup()
returns without clearing the latched SQ_STOP bit in REG_SQRTC.
ufshcd_mcq_sqe_search() also ignores ufshcd_mcq_sq_start() timeouts.

This happens because ufshcd_mcq_sqe_search() ignores the return values
of ufshcd_mcq_sq_stop() and ufshcd_mcq_sq_start(), and
ufshcd_mcq_sq_cleanup() returns early before calling
ufshcd_mcq_sq_start().

Change ufshcd_mcq_sqe_search() to return int (1 if found or if
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if not found, or negative errno on
failure). Check ufshcd_mcq_sq_stop() in both ufshcd_mcq_sqe_search() and
ufshcd_mcq_sq_cleanup(), and on failure call ufshcd_mcq_sq_start() to
clear the latched SQ_STOP bit before releasing hwq->sq_mutex.

Propagate ufshcd_mcq_sq_start() failure as -ETIMEDOUT in
ufshcd_mcq_sqe_search() when no earlier result is set, matching
ufshcd_mcq_sq_cleanup(). Update ufshcd_mcq_abort() to return FAILED on
any non-zero result while logging "cmd found in sq" only when the
command was actually found or UFSHCD_QUIRK_MCQ_BROKEN_RTC is set.

Suggested-by: Bart Van Assche <bvanassche@acm.org>
Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 37 +++++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0e304f15e593..b64bfbd289b9 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -599,8 +599,10 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
-	if (err)
+	if (err) {
+		ufshcd_mcq_sq_start(hba, hwq);
 		return err;
+	}
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
 	nexus = lrbp->lun << 8 | task_tag;
@@ -668,31 +670,35 @@ static void ufshcd_mcq_nullify_sqe(struct utp_transfer_req_desc *utrd)
  * @hwq: Hardware Queue to be searched.
  * @task_tag: The command's task tag.
  *
- * Return: true if the SQE containing the command is present in the SQ
- * (not fetched by the controller); returns false if the SQE is not in the SQ.
+ * Return: 1 if the SQE containing the command is present in the SQ (not
+ * fetched by the controller) or UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if
+ * the SQE is not in the SQ, or a negative errno on failure.
  */
-static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
-				  struct ufs_hw_queue *hwq, int task_tag)
+static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
+				 struct ufs_hw_queue *hwq, int task_tag)
 {
 	struct scsi_cmnd *cmd = ufshcd_tag_to_cmd(hba, task_tag);
 	struct ufshcd_lrb *lrbp;
 	struct utp_transfer_req_desc *utrd;
 	__le64  cmd_desc_base_addr;
-	bool ret = false;
 	u64 addr, match;
 	u32 sq_head_slot;
+	int ret;
 
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_RTC)
-		return true;
+		return 1;
 
 	if (!cmd)
-		return false;
+		return 0;
 
 	lrbp = scsi_cmd_priv(cmd);
 
 	mutex_lock(&hwq->sq_mutex);
 
-	ufshcd_mcq_sq_stop(hba, hwq);
+	ret = ufshcd_mcq_sq_stop(hba, hwq);
+	if (ret)
+		goto out;
+
 	sq_head_slot = ufshcd_mcq_get_sq_head_slot(hwq);
 	if (sq_head_slot == hwq->sq_tail_slot)
 		goto out;
@@ -705,7 +711,7 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 		match = le64_to_cpu(utrd->command_desc_base_addr) & CQE_UCD_BA;
 		if (addr == match) {
 			ufshcd_mcq_nullify_sqe(utrd);
-			ret = true;
+			ret = 1;
 			goto out;
 		}
 
@@ -715,7 +721,8 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 	}
 
 out:
-	ufshcd_mcq_sq_start(hba, hwq);
+	if (ufshcd_mcq_sq_start(hba, hwq) && !ret)
+		ret = -ETIMEDOUT;
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
@@ -749,13 +756,15 @@ int ufshcd_mcq_abort(struct scsi_cmnd *cmd)
 		return FAILED;
 	}
 
-	if (ufshcd_mcq_sqe_search(hba, hwq, tag)) {
+	err = ufshcd_mcq_sqe_search(hba, hwq, tag);
+	if (err) {
 		/*
 		 * Failure. The command should not be "stuck" in SQ for
 		 * a long time which resulted in command being aborted.
 		 */
-		dev_err(hba->dev, "%s: cmd found in sq. hwq=%d, tag=%d\n",
-			__func__, hwq->id, tag);
+		if (err > 0)
+			dev_err(hba->dev, "%s: cmd found in sq. hwq=%d, tag=%d\n",
+				__func__, hwq->id, tag);
 		return FAILED;
 	}
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

