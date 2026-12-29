Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519482;
	b=a3ooMauXmVs7lw/GFa19L5wi3yoDc3iiYHl+U5CyLPGcK0n9+tHVnhg6iZqXdh+sqbFJ
	 C6TOMo6AbpGvHnLnwei5g3xNCOv1bIyz/P2mKoQMnxDKMIvoCS5VdiDkQsCIzEaa8qyJg
	 5OgfjxrQAwFt2cqKNKGiudvqxn/55edH+ZPTj5SM4ZWAKuCqmFW87QO2wk6CJc5wzCSWK
	 uEmzKlCV5ZpC+dhOVt4StYRAgL2QWHe/HMCXgPeva9iMCIjDnQVwsDFsXe5EAXl38aRmV
	 AejwoEEd/NEHpwyMLWv0U17/r/epsVkmVq4Gp2AgDrQCzJMLlWCRvw5mPGTl32t4F2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
	b=YUN//DIduaQt8sIIseEipkEArBMyerGMxxNaVUkUB3nvZ0qXDZY1Gd+uVF+0RIbeuPpl
	 D2YuvFUtAYhXmzpLChsgVTplC+0pTP2S3dCid3xNeFjvCSEqlyvGT+vNJ/GAMeBf7OSA7
	 mvWLjoMeMaZVLfWqog9DhYzQ+/zR59NDeQE6Ldb/tZ8MtA/uTc64QKMpaw6xaFz8gd4de
	 LD8D90uU8n5ivf2uCt9MTww3RLAWy+fyVj72mWqn8BJuMOQ/nwrFVeDlCdUdnWo3vF40m
	 cBBj2c+BeSpTycsHO7Dd7E16FSspV77tXBhJrMXRG/hxnr//ttN+qmARmYH1bWDY//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95A8606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso1776408a91.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519481; x=1799124281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=0dE4mVRG7UFH/RNABN+l0ZX2XByb/rW6LMsWzXbCRqIBS4XNkmOEl++GYRILNy6Pz1
         7et9Ide2MSPXDKx9NdOwa+Pxb/eVu6jagK63wZv3pZmViB4gBYxcIcgHJJnAkaTUzLT9
         LZTpCe5tgVuCL2JhG/nklCcHpSFzBRELXXqfh+K56wBp7QcpC8CfktI8L4qVBp8DCR/2
         RD6Q8hVC1ghr4p2MEOm0d9c2iqA2/Wr333sXMQ+tA+/5ThYnhlvntCiev1odmlBkMymH
         +QGdsjNY0BDu3Np/eofRllT2I8i0xesFnU18L9KA290PqiRWWD747k1gZvRkBfZ+4BBh
         l4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519481; x=1799124281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=B2KsdSjxq44iQXoYp+qKMyWeoMZlxy7iSc8VLLPhrQRWCcjnxvJJ6Tgg+R5F0LuUR3
         CEMLWGQVQH/oE9aFHELF9zkwWsKDUREFsEbrtWlfLzxGe6xmKyz2zJblqv86aIx2KTEC
         XNQ/cBGZHogRoij8hOf5Q+tosjQNblg4fR0BOm2GPNCpk3qIchjalRPJBRqNn5g+eDQG
         N9d9lIdLjxuYYq9jMzwEjonc+BDn5CBiImKgyNGBBp6b4DKj3BXtSsTBxsYygtqflkFh
         zog34i7dBqqNTm6goZRbGI/FLytV2ZSW0kbRw0SRCZR1DE07naCu1yy0LOOv4rRY/ZZw
         kfkA==
X-Forwarded-Encrypted: i=1; AL+hErGaMbirOwnYo4cd/UTKDHbeb+bI0p9P2mEI+2I+1t96TDyVJVnd8sLsfInSZkWUJCd17WjrKbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJdI2T8t1yCpGwVy2c0SRL7AdMsgFc9H64oGOqAymPo6E2tjQr
	e92ndzkJsxtcMDsqVtRrsOa9E3/nx4WbAhSMdFLEI7B+gPNb3cuGnziZl4qUQg==
X-Gm-Gg: AZFdTZeALtLeWwdqtNYy0OTfAVRtuuWm1cW5HTVGBg/mF0dsYxEuJoWJmJOrpZDFEln
	sJpqDU0YWDf1+JmF6YcimGcgL4eQxfyUlW4O5IcxgQt7UfTjAhXTymArSecTDE0WOW/QYDADKfD
	2Y60iYI0CZLG0PowKdt7J2thFS17o5rOj2Gy/Nv3Cb3Z5pgRWzD+moylqZNmoo3WvP9B6DVQm6h
	blq0PzIR8INF4IpvDRD5qPWQyq77iWcM2ZdPYpBJmvYJFKINrpy6nQmNW3AwgbPxTDnWzGQ2ixu
	PmJTYic+GaH6L+Gbm2wHXVeJ9B6hb1v0IzsqxBRdr/Fr8dfAhb3zoeSsbV4PriVFSS+dpr0POrM
	HZ8ZbmaNj7XsXL3PxXEqUCdspF/iNJEFiAxb2wvHbovmx6GbLB7YUUYgy+fr6rOjfE7yzDK70Kx
	wiKJjdfVXL9KM+4h2w+FFsZlM/tXn7I+6tTG57CAr4yYP7Phs04zmedoAtxBqZbjNO47UNnyabn
	gdqFoam1hRXBz4aaeVkniEck9nAKydai+tSr/+pq2tz9MRIDB826uCXt6BOc0rAdyhjRMnkGXVD
	cfOPXNLDjDuIUF4ttscWHSDsJF+uramKcrbooq2jC1puIfF8DFrFvCKd8Tc=
X-Received: by 2002:a17:90b:3f8f:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3bbbaeb8431mr18318386a91.1.1798519480789;
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm33934425a91.11.2026.12.28.20.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: pscsi: Avoid use-after-free in pscsi_detach_hba()
Date: Tue, 29 Dec 2026 12:44:35 +0800
Message-Id: <20261229044435.197331-1-xyangxi5@gmail.com>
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

In pscsi_detach_hba(), scsi_host_put(scsi_host) is called before
pr_debug() dereferences scsi_host->hostt->name. If the underlying
Scsi_Host was already removed while the passthrough HBA held the last
reference, scsi_host_put() frees scsi_host and the subsequent pr_debug()
triggers a slab-use-after-free when debug logging is enabled:

  BUG: KASAN: slab-use-after-free in pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
  Read of size 8 at addr ffff88800a35c178 by task rmdir/99
  Call Trace:
   pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
   core_delete_hba+0x62/0x160 [target_core_mod]
   config_item_cleanup+0x8f/0xf0
   configfs_rmdir+0x35f/0x580

Moreover, scsi_host_lookup() only holds a device reference on the
Scsi_Host and does not pin the low-level driver module, so dereferencing
scsi_host->hostt->name is unsafe if the driver module was unloaded.

Log scsi_host->host_no before calling scsi_host_put(scsi_host) instead
of dereferencing scsi_host->hostt->name.

Reproduced under KASAN by detaching a pSCSI passthrough HBA after
removing the underlying Scsi_Host, and verified clean with this fix
applied.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/target/target_core_pscsi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 399dedd..ecae1fc 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -76,12 +76,10 @@ static void pscsi_detach_hba(struct se_hba *hba)
 	struct Scsi_Host *scsi_host = phv->phv_lld_host;
 
 	if (scsi_host) {
-		scsi_host_put(scsi_host);
+		pr_debug("CORE_HBA[%d] - Detached SCSI HBA %u from Generic Target Core\n",
+			 hba->hba_id, scsi_host->host_no);
 
-		pr_debug("CORE_HBA[%d] - Detached SCSI HBA: %s from"
-			" Generic Target Core\n", hba->hba_id,
-			(scsi_host->hostt->name) ? (scsi_host->hostt->name) :
-			"Unknown");
+		scsi_host_put(scsi_host);
 	} else
 		pr_debug("CORE_HBA[%d] - Detached Virtual SCSI HBA"
 			" from Generic Target Core\n", hba->hba_id);
-- 
2.34.1


