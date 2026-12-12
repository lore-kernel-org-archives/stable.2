Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048162;
	b=AGKBm+yej7nbm8LeFUGzt5tObvo+jIYWovSp6K6grUsG21BwhRiL/OAe4UpA0mk4t14l
	 MZZiVcxARPjjk6mdkXluMor6PilK6DD5nmG3llhJgHh2DJg5Pz17lrWid/331RjTafIek
	 4PsqSIy1R7acV5uyQB/ZyEi7JK3ZxKwndKFy/GCq65puz/rvP6/g/RaKcNaQdPl6yv3uZ
	 D5/eaL8BveCxw/XWH76EsioecPHmnwq6L1mCBw45znXLZlLm14x8qleMe/2bGY3YlEsl5
	 1ppt/pv8FBwXwWlQnB42J/vbQ63wV36If3Bl/+BSv+miUZ9ROv7g49xs3d6PSVbiTOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048162;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7mhkUabk3BEQPqjjmQqqj7Srl+Ntf++7V+Y/K796tcA=;
	b=3olgJUpSf5EMFNjxBKrfKJVnVfUQceTL+tNn2OhuU9oiSQFl0hE+ok3deIfJegWY/U5A
	 J4CnjUo272xP6gONlaLx7IzEgEgHIeM5yOtEr1BPDMika9dLWHKyMD6RXmlaVDFwfW6JU
	 Tz6vd8duc/i+94MBERz4F+odxalAGPNKbCJMRnWpE2gYdEILcdG1jL/FVxUNWuBaBIiE+
	 pYGeZaJXgUcY1MhhFdTPnwNH08FDgD/2Qtg8tLR6F3ANwEMxe31VDVQU58KPFkg9x0Lsj
	 6lAdJ/kSg2Gpqiq1Ibrg0fIIXkFE3QsnV/nT6I+NtrF74OHhPoL/cIwpNgdNYWlE6Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BQdmI1/N";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1722606A31D;
	Sat, 12 Dec 2026 04:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1722606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BQdmI1/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7m
	hkUabk3BEQPqjjmQqqj7Srl+Ntf++7V+Y/K796tcA=; b=BQdmI1/N6R5gjC8RA7
	DDP+b0bYlPlbZAzoqkU5c1NBiASEdtzHprHxZO07Q+eUiaJaUjoBEpvr9xlD6Cc0
	TNTFwLAO+52pK57H8jegvjxoQIQ7QTeVdgD8Dp35rvxsdNn5kHqEHO44DDYgZEP2
	JbM179uTXKfUbhmJ7RZBLb2Vk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXBZlWxxxrFsh6LQ--.5S2;
	Sat, 12 Dec 2026 12:02:31 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] thunderbolt: hold sg->lock across attach/detach in tbstream_dev_make_group()
Date: Sat, 12 Dec 2026 12:02:29 +0800
Message-ID: <20261212040229.44424-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PygvCgBXBZlWxxxrFsh6LQ--.5S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr4rGFWxAF18uFyrArWDJwb_yoW8KFW5pr
	97ua4rtrW7XFWvqF4UG3Wagr10gr18tayYkr1UC3WavrW7Xry5XF17K3y0yryF9ry8Xrsx
	ta15Xa1fZryjkFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jyXdUUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RfoOWscx1fICwAA3P

tbstream_dev_make_group() drops sg->lock after adding sdev to
sg->dev_list and then calls tbstream_dev_attach_stream(sdev, sg)
unlocked, unlike tbstream_group_attach_stream() and
tbstream_group_detach_stream() which hold sg->lock.

Without sg->lock, tbstream_group_detach_stream() can concurrently detach
and release sg->stream and sdev->stream while tbstream_dev_attach_stream()
is reading sg->stream or dereferencing stream->svc in
service_update_properties() / tb_service_properties_changed(), causing a
use-after-free. Similarly, the misc_register() error path calls
tbstream_dev_detach_stream() before acquiring sg->lock.

Hold sg->lock across both list_add_tail()/tbstream_dev_attach_stream()
and tbstream_dev_detach_stream()/list_del() in tbstream_dev_make_group().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 6db21d817b43 ("thunderbolt: Add support for USB4STREAM")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/thunderbolt/stream.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/thunderbolt/stream.c b/drivers/thunderbolt/stream.c
index 4f9a57b77..dc3e8412b 100644
--- a/drivers/thunderbolt/stream.c
+++ b/drivers/thunderbolt/stream.c
@@ -1667,10 +1667,10 @@ tbstream_dev_make_group(struct config_group *group, const char *name)
 
 	config_group_init_type_name(&sdev->group, name, &tbstream_dev_type);
 
-	scoped_guard(mutex, &sg->lock)
+	scoped_guard(mutex, &sg->lock) {
 		list_add_tail(&sdev->list, &sg->dev_list);
-
-	tbstream_dev_attach_stream(sdev, sg);
+		tbstream_dev_attach_stream(sdev, sg);
+	}
 
 	sdev->misc.name = kasprintf(GFP_KERNEL, "tbstream%d", index);
 	sdev->misc.minor = MISC_DYNAMIC_MINOR;
@@ -1678,9 +1678,10 @@ tbstream_dev_make_group(struct config_group *group, const char *name)
 
 	ret = misc_register(&sdev->misc);
 	if (ret) {
-		tbstream_dev_detach_stream(sdev);
-		scoped_guard(mutex, &sg->lock)
+		scoped_guard(mutex, &sg->lock) {
+			tbstream_dev_detach_stream(sdev);
 			list_del(&sdev->list);
+		}
 		/* Calls tbstream_dev_put() */
 		config_group_put(&sdev->group);
 		return ERR_PTR(ret);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

