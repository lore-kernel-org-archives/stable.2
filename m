Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129784;
	b=vuvUAjSS6hDB3jUOSdJrEed72eAn1oD7PLajGg2H4h8iEzG4Ii8kWxq7GSqPzVsZoGPC
	 Bxsl7VywlUxKSzc3kJan00l1UhtwEIRAD+To07HXFMs07LY94pZ39XWaHU5uytwWBUzU7
	 ug2tbd1GIokKbU4Bk8yrwhb0RvOfkrrrQZ7/kV8N60HqL8o25zpv2B5RjPSs4eKGBBTJT
	 RL+uXu3qywboGDhWRc6brIqrsQkhs6DQD7BxjuCv1z+VK14uquFisoOT15ZnlcxrvPz92
	 bTLIcSwtETHtseMBTM9tpPwvb5KqofE68vyp9n7GutPW22GgS6gtpgh6jRnE7xW6ddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129784;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0Op8yqmfzHfkxg2nAhjYzYvSqoVP9rZLcJOiHNXzwsQ=;
	b=coNZJmzLCfpW6cEDBbw2yPnveIW0uxPlQNSSHIxmYWtPT/swvyTeHQrB4+id6uaCb180
	 +nxnVHozYl7woso/jlWtC+898udiDNVLVxmicyJmTFBTkP0GViEl8e06UYxMj9+akILFP
	 PorVC80mKoFwE2McUD6nLPofaC8NcePVDoC1vI1NVjHN8AmsDWwj+qNQejO9Pqm/iRMnF
	 5Vy2nZ0mKufLWWLPqeqazwl709ltIXyfapF+8hLjLsLeOjivsAGL/otsG/FO9NLcy2k9n
	 mKeB/hayS4vUDAO+KsSW2b8WDU7h33/BQbnCD8kHPnxaKTzbcIvJKe8PKcPaWuiBYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MGvvHoNi;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45DB606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45DB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MGvvHoNi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0O
	p8yqmfzHfkxg2nAhjYzYvSqoVP9rZLcJOiHNXzwsQ=; b=MGvvHoNiaEgsBVcF27
	nqm1NK02MWjD3Ux+gwJ4EEFfKuHmi9ZJM6nOwfSpB3p4S2L1oZCi7RCr3kU09gOQ
	ceFMSX9gaVcXrFy5Yau+4OGYSyFNqM0jJYwfk2/IUsy5OdK1ej5lSV1LbYRRwU9g
	3URiueTncrvZA51Ap2S4FoiaY=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnt9lgSC1rwxgkQw--.27919S2;
	Fri, 25 Dec 2026 00:29:21 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org,
	Forest Huang <foresthhys@163.com>
Subject: [PATCH] f2fs: reject atomic files when activating swapfiles
Date: Fri, 25 Dec 2026 00:29:20 +0800
Message-ID: <20261224162920.2447730-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wDnt9lgSC1rwxgkQw--.27919S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWDtFy8AryxArWfWr1kAFb_yoW8urWUpF
	Z8Xr98Gr4Sga40gayvvF18G34F9aykGa17WF4DXw1rZ3Wvga4rtFy09asY9w15trykJw4j
	vFs2vFyvg3yjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UcqXJUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8gJQV2stSGK0egAA3V

An inode can enter atomic-write mode before it is activated as a
swapfile. The swap activation path checks that the inode is regular
and otherwise suitable, but does not reject FI_ATOMIC_FILE.
Consequently, swapon can map the inode's existing blocks into the swap
extent tree and mark the inode pinned while an open descriptor still
has an atomic transaction in progress.

Committing that transaction replaces data blocks and truncates the old
blocks.  Those blocks can still be referenced by the active swap
extent tree. F2FS may then reallocate live swap storage to ordinary
files, corrupting swap data and user data.

Reject atomic files in f2fs_swap_activate(), before flushing or
mapping any blocks.  This matches the exclusion in the atomic-write
and pin-file ioctl paths, and leaves eligible swapfiles unchanged.

Fixes: 4969c06a0d83 ("f2fs: support swap file w/ DIO")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Reproducer, kernel configuration, and validation logs:
  https://gist.github.com/ForestHYS/ef55b6d443d265ebbb61ca8afe5cb595
- Unmodified kernel: F2FS accepted an atomic-write inode as a
  swapfile; after the atomic commit changed the file mapping, the
  active swap extent still referenced the old physical block.
- Patched kernel: swapon() returned EINVAL for the atomic-write inode.

The patch was prepared with assistance from AI.

 fs/f2fs/data.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 000000000000..000000000000 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4614,6 +4614,9 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 	if (!S_ISREG(inode->i_mode))
 		return -EINVAL;
 
+	if (f2fs_is_atomic_file(inode))
+		return -EINVAL;
+
 	if (f2fs_readonly(sbi->sb))
 		return -EROFS;
 
-- 
2.39.5

