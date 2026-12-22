Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969562;
	b=5rknJ+il5LzFGL8EV8HFQBjetLs6FstdgN5OwUw2em5kyep3EEodFi0OuT/O+5OoBYZ0
	 2Rgace/ham+42ZsUbKbnYeK8AKzv9tkfDCr+53cbhborMb9YnHzS2MHok8zPxjBACXiY9
	 ++VvBznjf6u1pFcynuzhHZZ3pu/+3swICBGstoBKRpWyIRGDcoBqPMOc7R/hEOtbP9lKK
	 /0dWWwA/mukujAKJ23WGk4niMuh4udxZv3FPY/z6l1KLx2vq23IzE6rTon7/Xucgh6AmU
	 EyTeIOrsj0MoVf73tlLZ7pOxt2s0CWjszssQEe+0dC8mySqgZwN5XMTFpwcUrFUA3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
	b=ElJc5uS4nUXyXWnb5/ToNnyI1S+oEkepIz0jgFfjY1AJtu1b9kDzhjuoJWui0AWLno8j
	 SLcocYXoe+zqljA26W/Q8NXfsMhr6bAsz0Bn+hA65WtUBirR0hgq/E3nwshsxWOpIVhB9
	 qTda0gUTgezEUKIw+13h1ISTzgNGIZAZcU1RPBKR0DupGYWBOO35wyECo3IDQUsSmr0o2
	 lXKpwP+bE7EH91bCFXSsyH+u0XhTfy9ttGGVPDh3PEkiDPyo+rzVebSIvq3KAZJZpSivx
	 COKBwuqX1mp3mIGir3KuCbbj3z0gDkV7DZaBMZbQPOJHZ2Mzdw3OKCwKaI8k4AkEuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025F6606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so781326a91.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969560; x=1798574360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=hyuYLb51YIH0CLMiRlZLDIyS0WPY3gFaaOp9xzWocWriUCOxQ1UL9+0e1DoBoVAn7z
         Q2HMa+VeRwrx+q6HIq+8k01mrZHGKy331IMM5xVY9V9JQWw4TSyQvAJO++iu0B4V5uSr
         b4847eNzPdkM2SdbNhIL7RbVX7Aq+BFMU7XAj/T7g2Mk3FYD2aqfFSrJc/lJgLqFWRrI
         0JB/gEXlvDA35v5Yq15Qeq10MW2+GxT6g/gy3IgYDZlZVGLykULsw27A7IIhB1gLJPZh
         dJ0t2ibvFaUolZQUazVvBxg2vywy2m+MfSDUhEaaFJVy8q9LNNRofb5OUugGXvtbDrt7
         QO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969560; x=1798574360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=gkvrmjnwUdgyJrIDcO9VHaYnej67+ZOQDHK6OJMgiFTUZvVkeMXLktpw9e0fKQsoPP
         fbWCeSZXhX3f3aYj95Gkj6WBGDlapAJ6NcfJPz8uJrmEKtX3tWL3iEyZPkucc8qXIhNS
         PZXYbUR7IHxTyfDQA6pQqMqeMTP8F5sd7Q55VQMTwr4+nYJ6GULsDiITiJIM47y1Qay4
         6CHqOMzGEHpV8czbQzu7cKgPoNrvuZ4j948APWCy4P77Jl3UPI4r2osL8SevpTaW9gxr
         ye/zfGGT0BHaQTt2bXuTUMnDMWcIIGa6AVIbbTHY7bdY2ViqfLS2wVJSX6f9xs4+6/2v
         q5EQ==
X-Forwarded-Encrypted: i=1; AL+hErGFV2ug2Q7/rwz07pqft8hwA7nrgv7fZMDELteFaHQCQgFqgjj0bGscwmMyTgxLw9+HX4cgPEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw5AX6XQS2MljhZjlVGfazUvlL235VFF8IPV8YiLa8NaR0meuP
	B+iOFrkE2so63Re7+IR7Kz7jV2UzInQirsG3FHohQUda44HkOtLqi9pd
X-Gm-Gg: AZFdTZeCcchvTcPk7TtqbJu1AQDHH7+A/A9p5pPkmRJ09mwqdDgnHI+3GXVa3u1EZ+B
	Mp8JKiAXvC2otRNJ49esEGDKxURK192zxGHhCnHKKG7BEqsoUAfl8QSScyOnuXl3WhMN/N5lxY4
	0EyuBIhifwFW7YULMldzWE3mCPs7c8EzQRqhQ35W1MAgvoz+g7V7f+GRs6G1GJ7kPu/Okkt5e5F
	QgGO5DXGnG9x3Vzy9AlvKydcp6/+GOvBX7Nu6AoXicda2X2gicegZ2lLj1GkQQGF/FTR8DFjY77
	wEp07F1eXRLXc7D1/dkHZYOaVAps5x+8tu2hhvgLEKt9CciPf6BNVdgisnSM1YI5H++rQjAfbue
	VOhySz9PPo0lGkOZ5+KaEOEebH1eNsv26QT/EB3VjNpj8IFznQfJUq66vlnhdfRvZOXMJtg5W4L
	IVzOdu/AQAvVtCAXoOlP9i04jV5z7FrglgP1ceR1ecIvgeryluaSxaioRRtBQ+0zIW032+VyDLf
	RAEDVwgwfWfmq/mArv8N9DPTDTrb/UTktaDZltsbl2VDvh0bUagj9BCLH7M638rfL8A+pXDwT/k
	6W3762cH7/YSzLIOQwSdJ/6XZW6X/P7Gy4JRiHhpqbZ8//KpA/MItoPcJ2wkCW082y9/x4rJu4E
	81amNmPkuLwjkAYOCsQ==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr2986968a91.10.1797969560187;
        Tue, 22 Dec 2026 11:59:20 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm26589315ad.3.2026.12.22.11.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:59:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix pr_kref double put in REGISTER AND MOVE
Date: Tue, 22 Dec 2026 16:58:37 -0300
Message-ID: <88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core_scsi3_emulate_pro_register_and_move() looks up the destination
se_dev_entry with core_get_se_deve_from_rtpi(), which takes a pr_kref
reference, and releases it at the end with
core_scsi3_lunacl_undepend_item(), which drops the configfs dependency
and that reference.

If the destination I_T nexus is not registered yet, dest_se_deve is
passed to core_scsi3_alloc_registration().
__core_scsi3_do_alloc_registration() takes no reference of its own for
a caller-supplied se_dev_entry, but __core_scsi3_add_registration()
drops one once the registration is added. The reference from
core_get_se_deve_from_rtpi() is then dropped a second time by the final
core_scsi3_lunacl_undepend_item(). This puts the se_dev_entry's initial
reference, so pr_kref reaches zero and pr_comp is completed while the
LUN is still mapped.
core_disable_device_list_for_node() then no longer waits for PR users of
the se_dev_entry before freeing it, and the next PR command that takes
a reference on it triggers refcount_t warnings:

  refcount_t: addition on 0; use-after-free.
  refcount_t: underflow; use-after-free.
  refcount_t: saturated; leaking memory.

Take a reference for __core_scsi3_add_registration() before allocating
the registration, and drop it if the allocation fails. The reference
from core_get_se_deve_from_rtpi() is then released only by the final
core_scsi3_lunacl_undepend_item(), as when the destination is already
registered.

Reproduced on an iSCSI ramdisk LUN: initiator A registers and takes a
Write Exclusive reservation, then moves it with REGISTER AND MOVE to an
unregistered I_T nexus of initiator B. The next REGISTER through B's
mapping logs the warnings above. With this patch pr_kref of B's
se_dev_entry is back to its initial value after the move, no warnings
are logged, and the mapping can be deleted and the modules unloaded.
Moving to an already registered I_T nexus and a failed registration
allocation leave pr_kref balanced before and after.

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..f7cd5dee57 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3498,9 +3498,17 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		struct se_lun *dest_lun = dest_se_deve->se_lun;
 
 		spin_unlock(&dev->dev_reservation_lock);
+		/*
+		 * __core_scsi3_add_registration() drops a dest_se_deve->pr_kref
+		 * reference once the registration is added. Take one for it, so
+		 * the reference from core_get_se_deve_from_rtpi() is still held
+		 * for core_scsi3_lunacl_undepend_item() below.
+		 */
+		kref_get(&dest_se_deve->pr_kref);
 		if (core_scsi3_alloc_registration(cmd->se_dev, dest_node_acl,
 					dest_lun, dest_se_deve, dest_se_deve->mapped_lun,
 					iport_ptr, sa_res_key, 0, aptpl, 2, 1)) {
+			kref_put(&dest_se_deve->pr_kref, target_pr_kref_release);
 			ret = TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 			goto out;
 		}
-- 
2.55.0

