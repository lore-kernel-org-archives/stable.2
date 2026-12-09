Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798750;
	b=Yy0jgSP/reZP1YbP2FKdD9fVsgDFyXGMkRLt5t4r2bgETVGNcU18M0TaFbfUlBrj+MjD
	 sIhUU61J0KHmsQaQxHK6Ur4cFmHa+6InOHy6o+kiRTgTKTXsNbFqyfMGIBqPKyEqxUw3B
	 dcopsd+PWoJqbOi/59HHOUJzpRuhEIEqJ+THbsj2LjQkP5ZmLzq4AA0xl7wRWBQ2bo/YE
	 qMIemLKjTEQmj3jrV0OZMyqNSLRES5iMWgjOIf18hMHkvdhsK7IN5GCFxZY/XESCtDPMV
	 qvshR5OuD3XERHDPBL8MtCE9GU8NNNBhgSEHQdiKMeTT2rpS19V0uTi6eS0m5IbMq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
	b=HP7ULg4EFAl4w/iU0e5IVC6i8+zZiet68I22Ar5+reBj7kNmPnpSfhYpXaeB8pSZuiSi
	 yzoQ/cO2KY1EzdT+ekhR5ZGDeyLDMlJgH2Td2WEs2uuwy+2pmvb9EZXtJOP9fz82j01Pr
	 cA3TxCszWR+PjNtoA8OuJ/mZz7Gm2cyWc/JbOuK/yehZFyhZdmqMPahHou4vrir/l06tx
	 /WSPtUABEcIiQFEoICEjMj5rqt5a5Pq8v2UqY2s/yMJbCC+rWicK+XRoCXM3Ukwi+4IT2
	 cJqmpMxdeMjrr4eQZXVn2TN0oAp2yii4tik6z/IjS+7CaToR7x+WPT0wJK0nABs749w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6S2dtWm;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A787606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A787606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6S2dtWm
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso962912b3a.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 22:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798749; x=1797403549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
        b=v6S2dtWmbUYctsF7SA9Z5xwiwK2edkpl36rP6UJ/8qEhz+x86Cog6JserHGQ0SyBQc
         xuC+FcP5/ZVFEQW2yp0CAqahdTeOcPSzy+XAHQEOgdIP83sJlHj2p6UrMI4Z0tA46snY
         twtbfZW4RpyDxGW6dsHxK0k8uM9H0EaOfxpI/e5V4yH05eKqvRt6pNYp5PN5K2bBo957
         KTHCcDVuQ6DPDOFIDMnNKEnt1d/jv7spPE3uLKPzRl0+KVPQi+ShoKr8z+gP8u7BGvqZ
         acTa08lLU8JGzNIiFfqE5D1/KlEv6GJpIOiLU8608tk7ctKUYK7rTozo0usxajcsWhWY
         XvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798749; x=1797403549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHikxH4iI9JBcAjrdUn8Rjv0AjbwfYWHcpT58bdcV0s=;
        b=xDoLM7lzyzN9b4tjAyNK0L+ugfsGehNPZfpSIMbWJEXUyWAO6acOybHfn5BwE8jDjl
         imFZw2yF0pAX/MG//q5frRURdO433YLW1gLzTdgdAnTdt9iJBXRt0Za02ayFzTm7iNXZ
         8zv9k+aniI9ourz7fJImx3Qb5YovrdoC7naet2e4FpH1CAEvLP/Mp+unl3fDvzS5Z8SF
         vWUhbzkzzyk4O2rM+uECnCPgNWnhDMmoR3HFn5Z+XsFjdMpOXuJqLUVT8q8CWMXf93II
         q35YO68byO4z9T1C55+xE6DxJ10ZwUeO5nRYJF4yGVWm3kFI/owlsfpdjI1k89E+VIlj
         I8Xg==
X-Forwarded-Encrypted: i=1; AL+hErEiHP8U3SOIVx7zI4KxBCEYUQ0XXH/G4hGxeTHNt/Zv5eDxioaBr8Kpwx/f/T0Gt4nvorQtqiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTzBsqVvkfTL/Li8YbpLPxAw7CY5bGc0jru9XNqMqJ7sNDwOnz
	QJgp12K/OYNaywJUSr9wffZ5EmLDW0ztIksVbrkE8TvApFmoxa9AvmlE
X-Gm-Gg: AZFdTZfmnYBvWI7Ud0QzdnmsDLvNHJCtJq8k9YaqLniJq/kx0IbNfX04wfd6L59mndB
	rATNTQ86DIsMXFE8KvoDhsHg91J059Bz7xQEo1ei2NjXsdX/MM7KeBmerDXHLxNOm2I2iefSMYS
	a6IENakxee+IH4cp7FQHaX9hq0AOFquMeL6yd/WzTFzcdQUGRW2tCNBUf3yqGEjWiIVb2f48pet
	21zAmp+wyWjxyjnAZ/jFgq7fvm2kOzmLOfgB7MMrmFJ01rvpvxRBnL0L02PmpTGmUIxMBvBnHgN
	sOhb2awAPUglF3loRX/K/6l6CWOOb9TvzSRIrtnmpa+bl0WOXFn6p23NH9fZEAahfnytlQUkggg
	RiWRW2D0byrv2p5VaxQRvKWA5AcMoamflwKSRBA1fKyB+/EVJmLNkO9JUYWZvWf1womOZU3G8aW
	sIIVCXK+gruoDI7p9W80q5C7wI4xhAOWrQVfNjwGp6f4ekdiUAwHA/tBbCv39FgpVqJ3jWME13T
	r2mT2JCpvW+si024iHrkdEe0KQbFU3NzpbP6Pzr5yaw92ec4CRzZuaGYGOMVorQjcrexxvGZpZg
	dAi6NjEjDuJlwLWGm5x/JggZ68g4
X-Received: by 2002:a17:90b:514c:b0:3b3:b142:e1cf with SMTP id 98e67ed59e1d1-3b84bf94b61mr4153289a91.29.1796798749395;
        Tue, 08 Dec 2026 22:45:49 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319d2sm9416085ad.10.2026.12.08.22.45.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 22:45:49 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: [PATCH] nfsd: reject size changes on append-only files
Date: Wed,  9 Dec 2026 15:45:29 +0900
Message-ID: <20261209064529.5592-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

nfsd_may_truncate() skips NFSD_MAY_TRUNC when the requested size is not
smaller than the current size. This also skips nfsd_permission()'s
IS_APPEND check. nfsd_setattr() then passes ATTR_SIZE to notify_change(),
allowing an NFS client with write access to extend an append-only file.
At the ext4 size limit, subsequent local appends fail with EFBIG, so
legitimate writers cannot append new data until the size is repaired.

Check truncate permission for append-only files regardless of the
requested size. This uses the existing IS_APPEND rejection while
retaining the fast path for ordinary file growth.

On nfsd-testing bed1fe55298316db40f7c1fa94fd638a398427e7, an
x86-64 kernel built with GCC 13.3 was booted under QEMU with an ext4
export. Before the change, NFSv4.1 SETATTR extended a 4,096-byte
append-only file to 1 TiB; a non-owner writer extended another to
17,592,186,040,320 bytes. A local UID 1000 O_APPEND write of one byte
to the latter returned EFBIG, while the same write to an append-only
control file succeeded. After the change, both SETATTR requests returned
NFS4ERR_PERM and both sizes stayed at 4,096 bytes. A subsequent local
O_APPEND write to the non-owner file succeeded. Ordinary file extension
succeeded, and NFSv4.0 and NFSv4.1 mount, write, read, and unmount tests
passed.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index a990c76dce..1768ee1597 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -460,7 +460,7 @@ nfsd_may_truncate(struct svc_rqst *rqstp, struct svc_fh *fhp,
 {
 	struct inode *inode = d_inode(fhp->fh_dentry);
 
-	if (iap->ia_size >= i_size_read(inode))
+	if (iap->ia_size >= i_size_read(inode) && !IS_APPEND(inode))
 		return nfs_ok;
 
 	return nfsd_permission(&rqstp->rq_cred, fhp->fh_export, fhp->fh_dentry,

base-commit: bed1fe55298316db40f7c1fa94fd638a398427e7
-- 
2.50.1 (Apple Git-155)

