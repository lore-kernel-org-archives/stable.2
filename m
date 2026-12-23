Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015393;
	b=T7GY61c6epXxU3CCmHIU9W7c0nCtT5pdp8HGYZRrn52RsEPY5kiQRpPQBcVEuDxi4gaF
	 izUFzhl3EhebSovXn9117pzxqlb0HUxA8BSgVLW2kTBHtEz3rYpxtKGhBpR6faW77mHdr
	 yaOLdJm4dFaRQU+U3d1x0eBTN58Rq9pvfIxp8ogRM8UYd69HH+pW6QwaudexkKDtxXnXm
	 ectfm8dhWjWs2qsfj99viszQCvyiSoOO9tvX4dM8Qkgyv+RHJ0wTlJB3rOlN7GMhcx0sE
	 z4vm2NfzhqadaTKl/FpVMSMI2EEqw37pKnUYBxPSynihDdSmJJnteQuGlwLsp4aU3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015393;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=t6FmO0cPePzy9iATQ9IQnJZATBH9VcIn3u3fT2txgLc=;
	b=X4N/lEDs8L/CKEH7VhDDd6rzbAVjtBBUHfU9ZAibMoP5bFzewx+sOhkKHYKd/SvlYkIt
	 8qLMMdjYQjagQLIt79TfZGW/mdAGSCW0yrNCGbjQgE13i0FrToj+Hd9lzboNyWhrkxVW2
	 lvlI6rsBA9RKXKxpRTgmC3DhLt6RmfA7mcw6z8Xmobs1uRiV5mWBKnlSdvJAfW9QHnsZA
	 8+cwrXxO6o0JmJpLPQ3kvWZg1mgYNMmhyrnaZkzmWhwTITCNWiYA7nJX0sw4La/ogSm9G
	 QrYe+kTc//8FEHBVUx9b97VB9UzaLckjXwfugbVPP4nmhfaIvwCIWD40qQJZHlxPuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=4hozkOt9;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9544606A339;
	Wed, 23 Dec 2026 08:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9544606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=4hozkOt9
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQW24rqHz4yjjD;
	Wed, 23 Dec 2026 16:43:10 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jvQVv5vyGz5B7RV;
	Wed, 23 Dec 2026 16:43:03 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798015383;
	bh=mB2eofARhv0ay86jbvFUiMu9GMj5PB1fM7qacwnxuOo=;
	h=Date:From:To:Cc:Subject;
	b=4hozkOt9JvmGfiDOhULOpJ2iFHWxfjEAa1AtGCHqfTLydrysheMfSA4SiYSMLLQNs
	 4KZHbv9ZFSfRcXf+Kbfwm4BtFwyS4IxYsaxGphtoUNYjX5FsJ7Qpx/Tr1wQcGdL8iL
	 FaopsqaY4v2RP33Y9KNVv1Uvb8L0+xqgARyDZiJ9fe1dWxPtZwn73D8nHuN0903Jv9
	 Wd57C4hOJdHf65JlMo3f4zp6FnrM065SDl5K4nFcIdaeYYbNLJbhYKKMt0DR1WSDvu
	 uauMDAz8l5+JesW6mlljfOWkwPNJrZRkQTz4nYGiGQv2syv9PocIsmarsolQYNxv39
	 8u1L0Z1zJmGVw==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BN8gtbp069408;
	Wed, 23 Dec 2026 16:42:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 16:42:57 +0800 (CST)
X-Zmail-TransId: 2af96b2b8991bea-65bfd
X-Mailer: Zmail v1.0
Message-ID: <20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn>
Date: Wed, 23 Dec 2026 16:42:57 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBudm1ldDogY29tcGFyZSB0aGUgZnVsbCBuYW1lIHdoZW4gcmVqZWN0aW5nIGEgZHVwbGljYXRlIGRpc2NvdmVyeSBOUU4=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BN8gtbp069408
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Wed, 23 Dec 2026 16:43:10 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B899E.002/4jvQW24rqHz4yjjD

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_root_discovery_nqn_store() refuses a discovery NQN that collides
with an existing subsystem name, but it compares only the first len
characters of the subsystem name.  A subsystem whose NQN extends the
requested discovery NQN - for example "nqn.2026-01.com.example:storage"
when "nqn.2026-01.com.example" is written - is taken for a duplicate and
the write fails with -EINVAL, although the two names differ.

Compare the length as well so that only an identical NQN is rejected.

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with nvmet configfs
and a subsystem NQN that has the new discovery NQN as a prefix.

Writing nqn.2026-01.com.example to the discovery_nqn attribute while
nqn.2026-01.com.example:storage exists:

  unpatched                            patched
  write returns -EINVAL                write succeeds, value set

Only the configfs duplicate check is exercised; no transport is involved.

 drivers/nvme/target/configfs.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..474f260d48a3 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
 			container_of(entry, struct config_item, ci_entry);
+		const char *name = config_item_name(item);
 
-		if (!strncmp(config_item_name(item), page, len)) {
-			pr_err("duplicate NQN %s\n", config_item_name(item));
+		if (strlen(name) == len && !strncmp(name, page, len)) {
+			pr_err("duplicate NQN %s\n", name);
 			up_write(&nvmet_config_sem);
 			kfree(new_nqn);
 			return -EINVAL;

-- 
2.27.0
