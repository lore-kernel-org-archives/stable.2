Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762923;
	b=eHZWL5v2+VmuAdex1lXcpinWb6Q9JHZlk2Rjl29BGL/PrjQZjZaBYhLYn2TLl1K5yWwn
	 OIzI5s4kofoF0XZHQlw+oCgfDd9XK+eL/R3vVbvzB3hDnZCzIopGirKCUGCusV6jcBNCA
	 cEuUfaqiJWiZc4YKGUQwpn5RgQ8BeTwThBd52VY5utyAOvgSlnuFiPaEP6zKb1l0RzXk8
	 lIi50uxqf50Rkrc/6mAphQMBmXMtyBvF/Wj9x85loDFptRMsjiUeh+NNzHS471l4+xjr5
	 qXRftgohToV9FSTSTthEZ+3o8+ZiuLMcx20iaJb22pwQ7Wj2Y7l2AN80XglMrRrLleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762923;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RrnBGhfEMQeoTxcMvteW0UbeBcvTtowvRNc2ZsYPdYc=;
	b=ehiexe3VwREGbRuENVVR4BwnF6m6O9M8VQRmhrf94zlGfJSKc4DH7+UHjZEnyWHzk2/i
	 K+wCsCFlLQ3hwfvVZeDwzbFSqrYG5uSJh6RIUl2XCrZ1L+WKUXJoGlewK3/cndHZW1AhP
	 l5gPsrGcrPOnYsJExP8usJMLEC7XUC4nAwtEWPF5BQ3z78n/ssqVVDq+6lLvBhu1M5YjZ
	 kxTb7jBKjsywZEbuGLkZvkw2V6BLwGPrIcLPkBBGN7Oqolfb+9T7T1Upqu5uHOlsUwWH+
	 o0nuTaL/ZkYhEwKc3LGqc++eYSAET3foeXFf5GNpsxG5gizuO1Q55bYZkiUW40wCTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=al6CIoiI;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88578606A31A;
	Sun, 20 Dec 2026 10:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88578606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=al6CIoiI
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190f7701;
	Sun, 20 Dec 2026 18:35:17 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: pr: Use non-RCU list traversal under pr_sem
Date: Sun, 20 Dec 2026 19:35:17 +0900
Message-Id: <20261220103517.4087009-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa29305247503a1kunm5bef96b6ac211
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR4YVkhLGEhLThofS0JOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=al6CIoiIya47G3as0NwC6E9BFxNQpEgLIlJ7znEeZdUq/92tFBi50xTW25hr8gxR7pdYhb78lAfDpBIoD2KJ/GoFTq3cdaCUTlW8lEXA3yyY3RZT7FRHSEjI5VV9H0+HU8/fkoQ66pI2vt2IH+AgaG4AL4DYf0v71+8Cu7OOcFE=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=RrnBGhfEMQeoTxcMvteW0UbeBcvTtowvRNc2ZsYPdYc=;
	h=date:mime-version:subject:message-id:from;

Several reservation control paths hold down(&pr->pr_sem) without
rcu_read_lock() and traverse pr->registrant_list using the 3-argument
list_for_each_entry_rcu():

- nvmet_pr_unregister()
- nvmet_pr_replace()
- nvmet_execute_pr_acquire()
- nvmet_execute_pr_release()
- nvmet_pr_find_registrant(), when called from nvmet_pr_register() and
  nvmet_pr_resv_released()

Because pr_sem is a semaphore rather than an RCU read-side lock, this
triggers suspicious RCU usage warnings under CONFIG_PROVE_RCU_LIST.

Use plain list_for_each_entry() for these pr_sem-serialized updater
traversals (matching the existing list_for_each_entry_safe() loops under
pr_sem in the same file), and add nvmet_pr_find_registrant_rcu() for the
rcu_read_lock()-protected reader in nvmet_pr_check_cmd_access().

This issue was found by a static analysis tool and reproduced at runtime
in QEMU on x86_64 7.4.0-rc6 with CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, CONFIG_PROVE_RCU_LIST=y, and
CONFIG_NVME_TARGET_LOOP=y using an nvmet-loop namespace with
resv_enable=1 over /dev/ram0. Issuing NVMe Reservation Register,
Acquire, Report, Release, Replace, and Unregister commands via
NVME_IOCTL_IO_CMD triggered "WARNING: suspicious RCU usage" ("RCU-list
traversed in non-reader section!!") at all five pr_sem-held sites before
this patch, and all six commands succeeded with zero RCU or lockdep
warnings (debug_locks=1) after applying it. Also build-tested with
x86_64 allyesconfig and allmodconfig W=1 builds (GCC 15.2.0,
CONFIG_WERROR disabled; zero warnings in drivers/nvme/target/pr.c). An
LLM assisted with this patch.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/nvme/target/pr.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 63ea607d48646..dc87d340a1598 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -29,6 +29,18 @@ nvmet_pr_find_registrant(struct nvmet_pr *pr, uuid_t *hostid)
 {
 	struct nvmet_pr_registrant *reg;
 
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
+		if (uuid_equal(&reg->hostid, hostid))
+			return reg;
+	}
+	return NULL;
+}
+
+static struct nvmet_pr_registrant *
+nvmet_pr_find_registrant_rcu(struct nvmet_pr *pr, uuid_t *hostid)
+{
+	struct nvmet_pr_registrant *reg;
+
 	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, hostid))
 			return reg;
@@ -306,7 +318,7 @@ static u16 nvmet_pr_unregister(struct nvmet_req *req,
 	struct nvmet_pr_registrant *reg;
 
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid)) {
 			if (ignore_key || reg->rkey == le64_to_cpu(d->crkey)) {
 				status = NVME_SC_SUCCESS;
@@ -375,7 +387,7 @@ static u16 nvmet_pr_replace(struct nvmet_req *req,
 	}
 
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid)) {
 			if (ignore_key || reg->rkey == le64_to_cpu(d->crkey))
 				status = nvmet_pr_update_reg_attr(pr, reg,
@@ -707,7 +719,7 @@ static void nvmet_execute_pr_acquire(struct nvmet_req *req)
 
 	status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid) &&
 		    reg->rkey == le64_to_cpu(d->crkey)) {
 			status = __nvmet_execute_pr_acquire(req, reg,
@@ -818,7 +830,7 @@ static void nvmet_execute_pr_release(struct nvmet_req *req)
 
 	status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid) &&
 		    reg->rkey == le64_to_cpu(d->crkey)) {
 			status = __nvmet_execute_pr_release(req, reg,
@@ -999,14 +1011,14 @@ u16 nvmet_pr_check_cmd_access(struct nvmet_req *req)
 	case NVME_PR_WRITE_EXCLUSIVE_REG_ONLY:
 	case NVME_PR_WRITE_EXCLUSIVE_ALL_REGS:
 		if ((nvmet_is_req_write_cmd_group(req)) &&
-		    !nvmet_pr_find_registrant(pr, &ctrl->hostid))
+		    !nvmet_pr_find_registrant_rcu(pr, &ctrl->hostid))
 			status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 		break;
 	case NVME_PR_EXCLUSIVE_ACCESS_REG_ONLY:
 	case NVME_PR_EXCLUSIVE_ACCESS_ALL_REGS:
 		if ((nvmet_is_req_read_cmd_group(req) ||
 		    nvmet_is_req_write_cmd_group(req)) &&
-		    !nvmet_pr_find_registrant(pr, &ctrl->hostid))
+		    !nvmet_pr_find_registrant_rcu(pr, &ctrl->hostid))
 			status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 		break;
 	default:
-- 
2.34.1

