Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594308;
	b=nuWT/D8kfx8ZgMuef6A/leEHzRdgkJh3aUoEaOreW+/er1Ojos3XzEe+Zt6OYLSJRHjS
	 8EEkU23Q8QQxuvQVXNgzRRAiZYgDaVVXB72WlLb2nsPJ2LYXZU63ZjcgGUa0z9dSBOZdw
	 c/W1EFuH338mSePTN/YGyDH3lHdBckv+pUrLihUYCPzGtsISINODULo7R/OdHQraWiroE
	 f1qpeRNbSsxD9i9ZHjyydTICgDXGjQFK2NlaRIkWy8bzT0YLNp5sus9OSAVM4VGp+ycld
	 GPXnzWIV7uNkRS3V6eyp7PEVTLAghQLnwO1oljVRPwPp6bf01IOEKlhedbUj6KDkRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594308;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=45cAW/hYH8rm5RtCSZFYY6OaGcyRM4Shy78Xy6W4030=;
	b=MYzfPer4UlaCxYDBHxqn7rKeWU8oNJ6cv2LZnySGCl3Fh+hL0oRP0r4+fKujALYpwujh
	 m5CTy+atP0Xu+8JciGpHzXbM56Hfeg9hH2H/aIVHIoKZoDL4pkQFx0VKrMp8cCn/OnJGO
	 tkSse6HIkHhXcdzLREx72UHezXAiLvCsSzn28CrszCKdPD+TJdQiefD++/bbMwxm2d/Xx
	 IpJVz0IA8c2w411F+CYzELUeGmMsWSYozyCmrLJKajDeIQM8iEBxEKCQT8A8bLiEb7wks
	 AZqylKbEdGgdhTuPbS2gfeXEFXocE28BtgT0ZMPE9QMSPUkV1FRYc+0hJUh31zP3bUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oP7jbF89;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC40A606A32E;
	Fri, 18 Dec 2026 11:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC40A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oP7jbF89
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=45
	cAW/hYH8rm5RtCSZFYY6OaGcyRM4Shy78Xy6W4030=; b=oP7jbF896U2axxdjsN
	fHLumwRwC8tiCBsSh8ENIIMlk6iT6+QGx/CXLuS7RBlEqfcDz5oeRwKBKjCs2T8a
	Vv6MX1BS7HC5kl7RMxbqNS41LLKh67ArpTMYSR7gh+YIZjNjerLXqSluG4tJqbU8
	ZwpwUf5OS1QUQXZvr/wcMBpMA=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HyCiHCVrZf9vPg--.65471S2;
	Fri, 18 Dec 2026 19:44:39 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: jeff.hugo@oss.qualcomm.com,
	ogabbay@kernel.org
Cc: carl.vanderlip@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/qaic: Read usr->qddev inside SRCU read lock in qaic_postclose()
Date: Fri, 18 Dec 2026 19:44:28 +0800
Message-ID: <20261218114428.44476-1-yyymoon3@163.com>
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
X-CM-TRANSID:_____wD3HyCiHCVrZf9vPg--.65471S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar48ury5Cr1Dtry7XFyrZwb_yoW8tr13pr
	WxJFyjkr98Xw47C3srAan7WryxKwn09ayUWryfJ34SvF13AFy5W390gw4aq345Kr1xAFs8
	ZrnIvr1kur1xA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEJKsUUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC0wdUdmslHKfSrQAA38

In qaic_postclose(), usr->qddev is read into qddev before calling
srcu_read_lock(&usr->qddev_lock).

During device teardown, qaic_pci_remove() -> qaic_destroy_drm_device()
removes each user from qddev->users, sets usr->qddev = NULL, and calls
synchronize_srcu(&usr->qddev_lock) expecting any reader that observed a
non-NULL usr->qddev to finish before teardown proceeds.

If qaic_postclose() loads a non-NULL qddev before acquiring
srcu_read_lock(&usr->qddev_lock) and is preempted, synchronize_srcu()
does not wait for it. qaic_pci_remove() can then complete and release the
devm-allocated qdev via devres_release_all(), leaving qaic_postclose() to
dereference freed qdev (qdev->dev_lock, qdev->dev_state) and
qddev->users_mutex upon resuming.

Read usr->qddev after acquiring srcu_read_lock(&usr->qddev_lock),
matching qaic_manage_ioctl() and the qaic_data.c ioctl handlers.

Fixes: c501ca23a6a3 ("accel/qaic: Add uapi and core driver file")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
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

