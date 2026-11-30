Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998334;
	b=TNtjxzgzhzvhAOG6/xNqisQJULK9C52Wy+T+eInZSdY1OuYFJGqrqM/NgXaFUgnk+fxr
	 QYRfADPKRqlhHn2xZmZ6/1r6fTpOBTe/j+rhAF4SZ3DqtFNKYSizIWzeZRcWOeZ1wlww+
	 p9LhVmWkJ/zPDrLyr1TPDlTuUez8S6rIzXGeJj//A18uujDRU4xJYCgB7g+M951rfCPHm
	 /FyPWwnZ79pR6PCAC8UZUTPmiXG0hcyV007w3p3Zk97lMxUaJ512DL6RKV0SUaZgjbwY2
	 N16wpcL4aM9n1uVGTCpMNJ61ELQAx2ftPIpaVBneIBS+BB6azX6rfYUK4XoSjoWcQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
	b=RDpSGHM+nAYCC/op+/xo/7DYkqicT/msCvbWDQwDZ7bkjsXdd5bIir3QLsLIhX+adhc+
	 5aVsw4zuwoMWrZMcOan51pPVXOnuEf45c781RiDd3niCZUcr0f77csblP23BOsqIwFBSY
	 5FQKCbdtsuFsnb7MdfymImN+dsgG1wtzxbkpy9DCrmbpbRoC1cE1Vm/PxHl8+ep4uNRUL
	 ogn85u1DpsHUJDeRafVFlAOnngfn5+/wiVgNJkH9xaulU8rZ6nG+bu8k5sppvTkz5ak+f
	 NKs+RTtUy/DvqDxYjIS2lHM8n3cMylFuAesxNkUmBHe6YS5TXyFk/AxZNmLitnU7QsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CXsYXXE5;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763A9606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CXsYXXE5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so14493411eec.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795998333; x=1796603133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
        b=CXsYXXE5mjoJNGNbHgBAJREVC9njmuFmlE8gdyYdlq2iuCQYrNJ5S8qIihSIidiYwi
         FtL8BKOIr7pESclwFaGeTJ9ZOy4XuJz3dRVFRjN1XSu6CHof7r7+LdYHMRUn8nQCgoW/
         CivSR5yiaMAtArBgxZpkktHqMtgtdfKEydLLH99DeGKXHs5ijtLVRF8s2T70RDhPMyck
         0IKdmU2hP/WTR/U9Gqiu+a3ipcBHMpCWHMOeH/u/NLAbTcSIq510TziiRq3pXmJvDo0D
         XZH4KZPtXJbpRk9XE6ConkqStz5ch8mc0EcDSn1vc3DfU5I39dtiPXu58W6QJKL2eokk
         FTQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998333; x=1796603133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
        b=lc8B6y4y7x/19/2N6XGPxXbqpYOkt/f0kH/ZVEQste3j7KgbdMiwpgexo2TQw9gMD9
         znNkuhCbDDPCMuhODCJlW7OUlr+0Md6d3QyvmNIlm8XZnMmB8hkg2MKypCRBDcsLyEu7
         yvJkpQ1URVK10gsJBDlsAPsiKv8RIig45otXLzI7pdb6X1Z3ibnwCPqg/ozmrL5MKLCv
         lPfOg8DuV71HMrDeWyTfAeQhIH54MiLHbCfviWncqLPEvHo/+OlkbMc8txVMWeVzWUJ7
         c41rVqLOYlMyIxzxrhPHlb7dhaF1KH6UBy0jLZbeRkaEU9Hn0vZ0T1G9mGxYsY7XbMWX
         yjXA==
X-Forwarded-Encrypted: i=1; AL+hErFu22RiAvEvErg0UtgCk6C0kO9hxKvbhmzfPt3x5AQXzUE8n00S/IJxgqpy5cVnRTfrrHoQRZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LeuQ8msCtjsgD60RileNhepReBL60a5cRlrzKAOS6T6xlTGtH
	35b68Cpae96L1T67JscCC0e0mh1VakFARU7VlT7QQQCyNgP2AhPTubZY0TP5p/TIvA==
X-Gm-Gg: AZFdTZf2AR3euBGPAkCf0vU3H7QoCMlIy+LDBtgD+G85xUpVanHhrbAINJbze6wPSy0
	Bk6f5hoFwdMtnCs1FySVC4i51BH/8RP6LU1AGYMZ64Lv2RxCQonqz4DkJpherbVzD3/KQb+P4Fb
	wg6boAMLIKkgsVB51fNpGCPOjowpDmzzzN9YlvyTSPbPz+v/4A6YHzuddmsnTZs2dwciwAZTRe9
	MvSiQKfo2iSfgpGqBaNYpXLtLn6w/5noVCm/HJjo3nK2l4DJ8ewBoJ04se/HE/q94ZPnnHHRTIZ
	nUUAwGzEA2Qb1T1/V/vwqUa0KfOpRvSsWpDLFxnRc5VmDybQ5nLv8yK3Cwyi77M1lLqVbakUnfd
	AEPbgxO+ebcDrJO/7BX8cslJJy2jOzqHaM98w9T2uVH3jeE9e25TCufKrmVIW1PVICb9ZuIYO27
	U6G8DQJRZ6ID0pAjgJH7kYcrA1NfF+LHrQkkA8wSbbszYwA/qAuofbuj3RpKPlGIzDNKL7xy2YB
	52d0jlAhlkXMyra/alabR2KBr5YEPRCXDsJmQNhM2aqEMiFM8lv+WVUSOkatbm3YpHrN1LCz6x1
	SiiMuNvIZORC26GZbYMCovqH3d/5QX3yY0ImAlaVteL23nTq6oo8gVm0SWJaGW5i5P/TU1DHfDp
	W9wCPvKFj3vQIiA==
X-Received: by 2002:a05:7301:7e07:b0:36f:9d8:4a33 with SMTP id 5a478bee46e88-38570e21c39mr32986612eec.31.1795998332505;
        Sun, 29 Nov 2026 16:25:32 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm85746689eec.20.2026.11.29.16.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:25:32 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org,
	co+1911453fabc95dcf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] udf: clear s_partitions when freeing the partition maps
Date: Sun, 29 Nov 2026 17:25:30 -0700
Message-ID: <20261130002530.444258-1-xmei5@asu.edu>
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

udf_sb_free_partitions() frees and NULLs sbi->s_partmaps but leaves
sbi->s_partitions at its old count. udf_fill_super() retries
udf_load_vrs() at several block sizes without resetting the partition
state, so a crafted image can allocate the maps in one pass and fail,
then in a later pass make udf_load_sequence() free them before parsing
a reserve sequence that carries no Logical Volume Descriptor. The mount
then continues with s_partmaps == NULL and a non-zero s_partitions, the
"No partition found (2)" check passes, and the next statement
dereferences the NULL array (udf_load_partdesc() walks the same pair):

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
  RIP: 0010:udf_fill_super (fs/udf/super.c:2383)
  Call Trace:
   get_tree_bdev_flags (fs/super.c:1821)
   vfs_get_tree (fs/super.c:1881)
   fc_mount (fs/namespace.c:1282)
   path_mount (fs/namespace.c:3910 fs/namespace.c:3986 fs/namespace.c:4337)
   __x64_sys_mount (fs/namespace.c:4350 fs/namespace.c:4563 ...)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Reset s_partitions together with s_partmaps so the array and its count
are always released as a pair.

Cc: stable@vger.kernel.org
Fixes: bff943af6fe3 ("udf: Fix memory leak when mounting")
Reported-by: co+1911453fabc95dcf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 fs/udf/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/udf/super.c b/fs/udf/super.c
index a81a8509524a..670b665880d6 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -380,6 +380,7 @@ static void udf_sb_free_partitions(struct super_block *sb)
 		udf_free_partition(&sbi->s_partmaps[i]);
 	kfree(sbi->s_partmaps);
 	sbi->s_partmaps = NULL;
+	sbi->s_partitions = 0;
 }
 
 static int udf_show_options(struct seq_file *seq, struct dentry *root)
-- 
2.43.0

