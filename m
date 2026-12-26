Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272263;
	b=p4nI0QIrj3Y1MyYBUEo/dnJoiNDDQO403k8HS/jRugVPYnx9Isnc9dJZHASO84jjpeEV
	 aVx/v/DGyRIwP3uB/lXlll2YwJxopwkjXM+9ORACpK6VJVYi7cAy3TlF7sPJcpGYDoki9
	 4pXBtuZnC+//a4hxdrpKdGQ9KNzXI/5YjfUoXn7cf1in8c9UGmwV3Yqp+M5o+EYuF0S91
	 LNYLRibUOe4oJtPU6GpIeKDSy7ln7DHg/X11Yeu4XpLOk27UNxsnJas1oxLbVMHHLChCi
	 rUM5b/rCsFKmIJJluDIRpmhRfI0ZGGz/SwiUqmHr5mBfFT+fDsCYnHZ6dPOB70aPvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
	b=Gq5Bce+T5yfoQRIIYnjrvi3H3O1vjPzt3yLM2WC0l8iRAZXdgvTUsNxR+ncrbf/VZ/n6
	 zGwQ3J9adesGP9E4CiW6/Bx3RGx/kuSyqSDHav8ja7htpTQnzKTu9ViKmeCGicYJA8EGq
	 iS0Db2FvPPQvZ8gU72TQK50JwzpBPAmRv2UpcikDFNnnCtnuGvjxVsEF2k3KtV72rue4+
	 0oF4MWxrJz9GJYvoYKe4NmfOyySwebmvIQdAwUFVAB7Ch/bVIxcOaG0JyrZ3JReSJXP4r
	 4Eb73FGPl+YroXzk1GjjermbLNwRVwa5p+vgcFZi0zv8FfJtpGVsS2caVkzyGeC8t7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cILD5Kj2;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E37606A327
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cILD5Kj2
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4386138a12.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272261; x=1798877061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
        b=cILD5Kj2vF6h0AeBKLUAhmCdlA1TEUBJ1mCqeOQxYdV2TwrWFPpE7FKDY/ldLL6+oy
         H8FA0mapW0rC7emR2k5AaHahHQ7d6ft94qhwbsWqZc5WDuSy4vKLnflrKtR8halJwN0K
         ik8N4pjnQiWD3MOdeiaipn3HgHleBep6jCjAlZ8Ez2cnZ8LW7ng7Sfkoeinqzx9QP1Bg
         y60M7cGHmOy6zWhib3ZlAIOnHjJZvaNOMlnDwusXCNAJBLzJcJWIsVsilNBmNZSKoZeU
         3M0ssQpOmM237N3nZsRNLXmn+lxt+/sVMkMZuQhtaTwPbu9LVuEBnTsOr7yrtH5QL5Wq
         i+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272261; x=1798877061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
        b=KFTW4GfP2CCET4QoM894rMteneFY3nnohngUL1jPx+tELOdHpOukTdpVTSzwaS/OCy
         tYLWpVvkADIGNb5M/h4bLOdfX2Y5F7AJByyMQv7BRmJ4lGA92f+aEfo729XAe9V0A0lD
         5EzZeKE3oau0u9rf0YnVORvEolC+NcH4UZH9jqYoeobRnb8DxyhvruyMoypAU4LAWKDq
         j0vszEwBNE7Q2aOSzJ+udgO0UV8mIBRZB0yfZUn0sspoa3wHRi5iZzXpfIM4igab4Mb2
         yCZRcbPtbKKOzmEHFWiM7JL17KFhWUCPxBcwXygTCRRWNoEHfXTtvEnj3INI1ImSKqeJ
         V+KQ==
X-Forwarded-Encrypted: i=1; AL+hErEGGGikLzHFor/STR+c/OCDeTKCJHTaiJ1iikkEQoLq05DWknBfV4Fy3gxROT4/rcf76Hmno7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqoEPF/Xv6ISPuban9QpbG9SuPDZMspREkt+uBm52d8l3LvSA0
	7XQ+TS4Z5OVOcr7/lfsSII+0VtsQFi9mOmxv6ax3WNDp1F4UrPPwB94RF9Cn2l6sF8M=
X-Gm-Gg: AZFdTZc0t0AF7khcz7E3OsZjLPoEsEfROPF2I6MoOoq1G9buqZ9ZNQY2eDcg0hRaQPX
	kWsWsWYGbENiQEi0tzrGHWoFAAS+HyAhBQywL6+azdqLUwdhIjZKYQQ2QvD+TWiK2fnsn34vHph
	kaM89nJCcqHhLBiInkWVPx4rHh3bT+Wp1HyxREwWtLIOyL1PBjbMw7/qBOWm0DEUOCG7oFviBYq
	+bNdc4chQwsS/d/LCklriIKlDLiNLggecBdMM7UyzZjeN9QadIe7pYTJ+RlThmEKKUJ0Tia0gR7
	SQ4szOgSB1SRVoan8sRD3RJjmrWI5gnmwpgSU65AEdkYYeEruDSg/HRB8AQYUXggrrr0o7hNmsr
	aXN6Tk9JPZnfKSmiWUD1NFLPjkzTQDJOKk0HoGI4Rp6zR7aqISYZSfFNB5mDQx+yVPgXENtPSMj
	XzG4sx4aPDPrnFLCDdyIr9EcOEfOuPoZiFCqw//apTBv8cb9io62igfB8FYGtAmqIfRj6nEQe4B
	LgZzsythuOBI6iM8m9PyBK4+qzH5OlYZLBxTWRUzJtXuzFgCFFdVXAoY4rnbAnxu2T+q0YORyP+
	enCDbHM3jn2+mbmKwQlFXvuQ/PA+N/eJr+1LPJKd20xLRUWfntW8wYtGK+N4v36yfu9P4ryfubb
	+8WBwA+Yw2qTomK2za5cEmpio3XFJtKuk51FRgGi1GpfDE8t9VGLTGZs6dAng
X-Received: by 2002:a05:6402:2750:b0:6d4:8a7d:ab6f with SMTP id 4fb4d7f45d1cf-6d48a7dad02mr4909364a12.26.1798272261041;
        Sat, 26 Dec 2026 00:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:13 +0000
Subject: [PATCH 3/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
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
Message-Id: <20261226-b4-ufs-core-fixes-v1-3-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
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

This happens because ufshcd_mcq_sqe_search() ignores the return value of
ufshcd_mcq_sq_stop(), and ufshcd_mcq_sq_cleanup() returns early before
calling ufshcd_mcq_sq_start().

Change ufshcd_mcq_sqe_search() to return int (1 if found or if
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if not found, or negative errno on
failure). Check ufshcd_mcq_sq_stop() in both ufshcd_mcq_sqe_search() and
ufshcd_mcq_sq_cleanup(), and on failure jump to out so
ufshcd_mcq_sq_start() clears the latched SQ_STOP bit before releasing
hwq->sq_mutex.

Update ufshcd_mcq_abort() to return FAILED on any non-zero result while
logging "cmd found in sq" only when the command was actually found or
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set.

Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0e304f15e593..863e7b97d911 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -600,7 +600,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
 	if (err)
-		return err;
+		goto out;
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
 	nexus = lrbp->lun << 8 | task_tag;
@@ -641,6 +641,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 				__func__, id, task_tag, err);
 	}
 
+out:
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
@@ -668,31 +669,35 @@ static void ufshcd_mcq_nullify_sqe(struct utp_transfer_req_desc *utrd)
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
@@ -705,7 +710,7 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 		match = le64_to_cpu(utrd->command_desc_base_addr) & CQE_UCD_BA;
 		if (addr == match) {
 			ufshcd_mcq_nullify_sqe(utrd);
-			ret = true;
+			ret = 1;
 			goto out;
 		}
 
@@ -749,13 +754,15 @@ int ufshcd_mcq_abort(struct scsi_cmnd *cmd)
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

