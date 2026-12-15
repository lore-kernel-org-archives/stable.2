Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348029;
	b=XWVuXbhdgzFB0YjZLrDicY7OFBSuxBfhS1tiaYsmMBy6NCQ58pFiwEEwptD6Qiu8thLD
	 ZOUjPxmaKQxFKRprYYTN7MRYNQr11YZ2zQix9f+JuRGLko/PlEmn9dhsZD4DylFv48P/f
	 9J1po7vAHS5yja6EVwGwEp0Fbm6miDva90Z4L2fv2JJ4SWZhIWBpu6vcl4V7IdScZoaoC
	 WY5icbx2r1tGjvvASjPR5dw69bFnIkt0f8HSFviqietK8H+gCfmoPfW0jA/ZWcginAsoq
	 t/RMNlT4voKoFQUc+fl73LkKVhVfRJl4ufDZTiI4K+v0iCYJmm7yRQbOSTC8m5W/7Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E8/V2+RSOcc72wjC4jD3BxOvQLmntpwom1tacQVAnDk=;
	b=njK3i2taogisNDn8ouhZiFaWKgc4ACQC6U1n+9YpFrNEgKJJR9MKg7UJLjl6+w2bMfFw
	 8N/jkKOjq4g95jN4y78RuhneQ+KDeZ66NN/XGiRReXTQjwDfnBZ9dWhNUKSGA2L7pheu5
	 QEAlldcBF51TDLsYnSNOhjBiZHbM0HjHC3aLONeDkskTFOKM3/0xl2dvXTEyyC2ApDUkg
	 clRG8s1aVhH6Mwr58Y56aOKFVL1h4sdl8qshV4mC2zAH+12+HQdimctskxqmTEChDmMN3
	 aPfuxNgltZE8CHBrbkdyY6zHeS0TRIBpygWdakMGZoo6eCClrliZ05g9Un8kio+HPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIS721qM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DC8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIS721qM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF421F00936;
	Tue, 15 Dec 2026 15:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348029;
	bh=E8/V2+RSOcc72wjC4jD3BxOvQLmntpwom1tacQVAnDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIS721qMGKfHNXEAh8Th9idHvsI+BBYFXas6K0TdxyolTAyUvG9dxthykuMt8Kpc2
	 6I5y8ZvwsD3dfP1JiSFsrVsb93MiI3doVVG8nYFWBJs4BdjgEM2xwxjxOrzb/FC7Gx
	 aVH2HRnkzm5GFjROO62Zjaz1QDWR8ANHb/DQmSLFYunJZF5DKxR69DIaVuClvepvq0
	 qhQy7bZFHPy7kNd5wUBKY1qQmXYPNDLvSwPOWMZkix/1p/HOTCJ3QFmuYkrgvQu2cB
	 DYCskauIGaUqmqKWXNjaoptjz3hlGqXOwaeChfpbhGe6sJqUQUwNRrjHxK0766X8y7
	 BzIsWmACk038A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/8] jbd2: replace journal state flag by checking errseq
Date: Tue, 15 Dec 2026 10:20:19 -0500
Message-ID: <20261215151850.3570993-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151850.3570993-1-sashal@kernel.org>
References: <2026121522-rumor-showcase-c619@gregkh>
 <20261215151850.3570993-1-sashal@kernel.org>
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

From: Zhihao Cheng <chengzhihao1@huawei.com>

[ Upstream commit 62ec1707cb071c95706d1bab85fbee8d5a3d2f24 ]

Now JBD2 detects metadata writeback error of fs dev according to errseq.
Replace journal state flag by checking errseq.

Signed-off-by: Zhihao Cheng <chengzhihao1@huawei.com>
Suggested-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/r/20231213013224.2100050-3-chengzhihao1@huawei.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/journal.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 35ec6afc232f2..c2e01fefe28a4 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1920,7 +1920,7 @@ int jbd2_journal_update_sb_log_tail(journal_t *journal, tid_t tail_tid,
 
 	if (is_journal_aborted(journal))
 		return -EIO;
-	if (test_bit(JBD2_CHECKPOINT_IO_ERROR, &journal->j_atomic_flags)) {
+	if (jbd2_check_fs_dev_write_error(journal)) {
 		jbd2_journal_abort(journal, -EIO);
 		return -EIO;
 	}
@@ -2220,12 +2220,12 @@ int jbd2_journal_destroy(journal_t *journal)
 
 	/*
 	 * OK, all checkpoint transactions have been checked, now check the
-	 * write out io error flag and abort the journal if some buffer failed
-	 * to write back to the original location, otherwise the filesystem
-	 * may become inconsistent.
+	 * writeback errseq of fs dev and abort the journal if some buffer
+	 * failed to write back to the original location, otherwise the
+	 * filesystem may become inconsistent.
 	 */
 	if (!is_journal_aborted(journal) &&
-	    test_bit(JBD2_CHECKPOINT_IO_ERROR, &journal->j_atomic_flags))
+	    jbd2_check_fs_dev_write_error(journal))
 		jbd2_journal_abort(journal, -EIO);
 
 	if (journal->j_sb_buffer) {
-- 
2.53.0

