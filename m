Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360991;
	b=FDKRO23q/NmY6bDXHLq9dew8/HoWEONO+U9DdsSXzm2hiV8ooa0EOAZGa7Eo+KXynf6m
	 4IdoiLbpySyeD5ir3zM5XNuIEKYZnRlBlq1pypuGzFYIi/YI90cu/aCPcl9bWKqPdIw/U
	 t2Znmgkaokn2XRU0XJbxDgjLur533mRc7DV8bfVlOESiIzlbSNsx+o51xOVY9tyvV0HIv
	 5/MAUnzCELgttETIifQPmzMQl1uA1k6kyUnFO42X5PhCrEmvR1gAbH93ZWMCdbnWHuB4g
	 l/R/u8dSSMamOSBnDctmSVXbXCDVtCESGdunyObf9XyJQpCDFu2zNBrf4ql5mky8MkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7/XvVECyxqxZ1zKPcaOdXFb0Uwm767vkOtfZDo0Dmjw=;
	b=cpI6LzC0b/d7SPvyyAtA/oEe/SLgLFiSd5hx3Ik2I4b0+dx4LJoUUOr47jgMbIntNVSx
	 DIo3Xm57tPROCCVXYH8K7Jd51ZDW7BkKoqXej+82vTA4NAuofOvhtNZupNrhy8aMiFTSl
	 ZSGUhiQeroC9vQIbw3PGvDZBMay2pNkjhzo+8CrGSmNSYeg+PN8DSSLsDcJzyCVnXru76
	 sp5eRUcWYhdnLxplc1wX7me+ATb9nJaU1krVNrl51sc9fgTibMrRjvR/qGuqgNiYhVbeD
	 GPobkfy6YalM5spk76m9Ci1D1T9m/qtMUo8dPIjAPY9mXaw8j2EOPAK9OlheLPw7NUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NK7iWD+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B2E606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK7iWD+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC38C1F00935;
	Fri,  4 Dec 2026 05:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360991;
	bh=7/XvVECyxqxZ1zKPcaOdXFb0Uwm767vkOtfZDo0Dmjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NK7iWD+/jyvSPs6+EGLEGAtZSgyywwtqxsAWGl8k+IWMjGRRm6JOdeQbdKaEZtmL2
	 TmF6ui2rkhSynMZsMlMEzHDJJ6Uqb3/Gtf3Wqy2Dg7qFTmlw2A0v6+s/w+lbQMssYp
	 Dm5YC4JSPrQYVfUNx9VA+igLhlL0d/hcIBF1LfvgQx6ut45+5fJj6RTyMQVxAOkH9r
	 ZgdzqqC4uGG6nP0q6yhJfO84/rARYzzYZ8WEaofuLhgS06Rs+iw49rJGz70vr7NeHo
	 7Lzl7peG+/6WbGjDLNkV027yJFPEB1Ar3G0Ro1lzbKSrdIB8F00yBGYXri/+aMvFqY
	 VjESRdCnWQVxw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yingjie Wang <1075151112@qq.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] nvme: avoid wrapping admin_timeout and io_timeout
Date: Fri,  4 Dec 2026 00:09:44 -0500
Message-ID: <20261204050939.2727542-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204050939.2727542-1-sashal@kernel.org>
References: <2026120223-catatonic-tackiness-4d69@gregkh>
 <20261204050939.2727542-1-sashal@kernel.org>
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

From: Yingjie Wang <1075151112@qq.com>

[ Upstream commit 4a5aeebf1a00360bcc53c9e29fcd8d47aefa4c1d ]

NVME_ADMIN_TIMEOUT and NVME_IO_TIMEOUT multiply the admin_timeout and
io_timeout module parameters by HZ in unsigned int arithmetic, and
nvme_fw_act_work() does the same through secs_to_jiffies(). The parameters
accept any unsigned int, so values above UINT_MAX / HZ wrap. With HZ=1000,
io_timeout=4294968 becomes 704 jiffies, and a controller created afterwards
times out I/O after 0.7 seconds instead of about 49.7 days. On 32-bit
systems, results above MAX_JIFFY_OFFSET are also unsafe relative delays and
can be treated as already expired.

These large values are used in practice. AWS documents
nvme_core.io_timeout=4294967295 for EBS volumes and says Amazon Linux uses
it by default. With HZ=1000, the current code happens to wrap this setting
to 4294966296 jiffies, which still behaves as a long timeout on 64-bit
systems.

Add nvme_timeout_to_jiffies(), which caps the seconds value so that the
result fits the u32 timeout fields and stays within MAX_JIFFY_OFFSET for
32-bit timers, and use it for both macros and for the firmware
activation wait. On 64-bit kernels every timeout that did not wrap is
unchanged. Larger values saturate instead of being rejected so that the
documented setting keeps a long timeout.

Fixes: 8ae4e4477d8f ("nvme: update timeout module parameter type")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <1075151112@qq.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c |  2 +-
 drivers/nvme/host/nvme.h | 13 +++++++++++--
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f73e42bfae9de..f912a7cbdb5a4 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4513,7 +4513,7 @@ static void nvme_fw_act_work(struct work_struct *work)
 	if (ctrl->mtfa)
 		fw_act_timeout = jiffies + msecs_to_jiffies(ctrl->mtfa * 100);
 	else
-		fw_act_timeout = jiffies + secs_to_jiffies(admin_timeout);
+		fw_act_timeout = jiffies + NVME_ADMIN_TIMEOUT;
 
 	nvme_quiesce_io_queues(ctrl);
 	while (nvme_ctrl_pp_status(ctrl)) {
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 70cd76e32226d..051ef013c4a74 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -22,11 +22,20 @@
 
 extern const struct pr_ops nvme_pr_ops;
 
+/* Seconds to jiffies, capped for the u32 timeouts and timer delays */
+static inline unsigned int nvme_timeout_to_jiffies(unsigned int timeout)
+{
+	unsigned long max_secs;
+
+	max_secs = min_t(unsigned long, UINT_MAX, MAX_JIFFY_OFFSET) / HZ;
+	return min_t(unsigned long, timeout, max_secs) * HZ;
+}
+
 extern unsigned int nvme_io_timeout;
-#define NVME_IO_TIMEOUT	(nvme_io_timeout * HZ)
+#define NVME_IO_TIMEOUT	nvme_timeout_to_jiffies(nvme_io_timeout)
 
 extern unsigned int admin_timeout;
-#define NVME_ADMIN_TIMEOUT	(admin_timeout * HZ)
+#define NVME_ADMIN_TIMEOUT	nvme_timeout_to_jiffies(admin_timeout)
 
 #define NVME_DEFAULT_KATO	5
 
-- 
2.53.0

