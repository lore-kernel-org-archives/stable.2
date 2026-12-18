Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595963;
	b=3qncHQxPyCtSDxKhvmJPPrynWOQdQC8bq3wBg9Nm+Zbx8f6Cc8uMJNZ6Ss+DnIK/rNS8
	 EP5G3++2xfrG+weOMV935cWfwGOcDCo9cyx5NEJVBiT4AQeEEFecsT0OGSclVLLsoTQNi
	 WJ0qB6ZHnbeI0cccyQET7zku1xYiwE2vgGEzzqYW/Wv9gTNR+IUwOoWuE/pesn2e201d+
	 UWV3Ek3qxlYechHSauoTQFXQTAeTOLbcetTiGpA5NRK2VpU5zEaKa9JVrZzEjp4LSgXX4
	 yW65AtCR0w1LGOLhX3HFI68JTTrLnGm3RiNBwtuVNfyS6PwNBOZAhaehmxKJFA9d8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595963;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=R5LrsLD+qkjSkSqmbGPFgcr50jFVc6XoCqfsrmWJgVc=;
	b=ZnODaCPeRH1Fed0by2shKRqFXvG4eXm8Pby/5AGPBfwX2teNeDRv4IaK4Cl+22tMMW3k
	 QKNaKl2e5LScqMPddpselwN8VQAM4Hf5pdVoF/fPsXe/Kt0a96ywoW3nqRmIKQ0DMQfi9
	 NOtOj880miWTCgdLCkK/A/HpVngO1Uv9psvdHbx997hUZ7E24cPuhP+EcQnc4Yj8ECfyL
	 KS3/EZZCkBF1GnONmwHPYLEIdOuQ4rGwRuZ+xTIYBdTdnD8FV4utiR6G6J2F7rk1zGNrp
	 Zs1DI5cyRokCc2kUNgXB0sZI35sQL3nrcSpYXakIFwZFm/R5VJFtxBc/u0n58p+Rv8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GOYa/oQL";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895CA606A32D;
	Fri, 18 Dec 2026 12:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GOYa/oQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=R5
	LrsLD+qkjSkSqmbGPFgcr50jFVc6XoCqfsrmWJgVc=; b=GOYa/oQLcG8pbDU/fV
	YHmOex6bmsxdT19jxmIdIPeqKgWFXOAGFf4cYluMeyyvJAmIEncwV/oVFG+vg/ko
	dvcNmABgPPIYKu5COz+sZLn+kBGnB6+tUhcKy2NvN5CGgI4rEcw/LD0ne/enxOSZ
	OlfjG7xYFfKI+EbMSWv/MKTpc=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD334gRIyVrq7a3Pw--.50484S2;
	Fri, 18 Dec 2026 20:12:11 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: jeff.hugo@oss.qualcomm.com,
	ogabbay@kernel.org
Cc: carl.vanderlip@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] accel/qaic: Read usr->qddev inside SRCU read lock in qaic_postclose()
Date: Fri, 18 Dec 2026 20:11:53 +0800
Message-ID: <20261218121153.44907-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD334gRIyVrq7a3Pw--.50484S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar48ury5Cr1Dtry7XFyrZwb_yoW8tw4xpr
	WxJFyjkr98Xr47C3srAan7WryxtwnY9FWUWryfJ34SvF1ayFyYg398Kw4aq345Kr1xAFs8
	ZrnIvr1kur1xAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zENeOJUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9hvyFWslIxsaAQAA3n

In qaic_postclose(), usr->qddev is read into qddev before calling
srcu_read_lock(&usr->qddev_lock).

During device teardown, qaic_pci_remove() -> qaic_destroy_drm_device()
removes each user from qddev->users, sets usr->qddev = NULL, and calls
synchronize_srcu(&usr->qddev_lock) expecting any reader that observed a
non-NULL usr->qddev to finish before teardown proceeds.

If qaic_postclose() loads a non-NULL qddev before acquiring
srcu_read_lock(&usr->qddev_lock) and is preempted, synchronize_srcu()
does not wait for it. qaic_pci_remove() can then complete and release
the devm-allocated qdev via devres_release_all(), leaving
qaic_postclose() to dereference the freed qdev (qdev->dev_lock,
qdev->dev_state) upon resuming.

Read usr->qddev after acquiring srcu_read_lock(&usr->qddev_lock),
matching qaic_manage_ioctl() and the qaic_data.c ioctl handlers.

Fixes: c501ca23a6a3 ("accel/qaic: Add uapi and core driver file")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
v2:
- Drop inaccurate mention of qddev->users_mutex being freed by
  devres_release_all() from the commit message. (Sashiko)

Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including qaic_destroy_drm_device()
clearing usr->qddev and calling synchronize_srcu(&usr->qddev_lock), and
qaic_pci_remove() releasing devm-allocated qdev) were manually traced and
verified against drm-misc-fixes and drm-misc-next. Compile-tested on x86_64
with W=1 and checked with Sparse (C=2); no hardware runtime testing was
performed.

 drivers/accel/qaic/qaic_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
index 9e1e184ef..cd083d655 100644
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -209,8 +209,8 @@ static void qaic_postclose(struct drm_device *dev, struct drm_file *file)
 	int usr_rcu_id;
 	int i;
 
-	qddev = usr->qddev;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
+	qddev = usr->qddev;
 	if (qddev) {
 		qdev = qddev->qdev;
 		qdev_rcu_id = srcu_read_lock(&qdev->dev_lock);
-- 
2.53.0

