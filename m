Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142809;
	b=pDVH/OINCbIq2UBVpSJAI1oVHSUjOOTjkbRBU2+3P1VG3oTqXJsfMArAv5vkEpkN8Wee
	 eTkDWi7nazleXqhDo138DPl4zyKVtiHhKAKv9+eSxK0MPr6coE7XuWv4e/1j5zNuNRNo2
	 8bCwDAMfayHDP9/M29BdHp8AjIyiKvf/guOpgoBdqIg/IJPnr7mDEtdl918rK2tQOQE+R
	 BHmPh9RfO600If4BvH5egk2nkcVam8EErsQd0dAqCQ4gyNqjl3vIPP4dlTIpBFR3rEtk+
	 cOurvFwprBITlOM+6PlIwql2KT4gABr7zpWeTsgMddgG30UI0V6OQ3ww4nJ01uVtC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
	b=SKLgAR0gy9vMdsPCngSrrtES5HZwfVG22/OS/TbuaTRGBWjJ2e9UHwwxo3QflZZCnv4M
	 XerTYZ6Ql93YtMbBWf2zves/+I3eqV1Z+K/srfTPqwX5rCjpWxYpCIJ0BhZoSwPhEsuVI
	 JGrKC/ml04hMzdA7UoXJ5LNQTi6zkneGNwOiLzmZXHm9sWlaYPbF1nwD7qx3YA+sws8RJ
	 Yf0tHmvYV01LNhDksBQ9QKkSxnqyJFJJnb3DlOoitx48O1V1ROryhocIazxQmIH00tu42
	 FnxKhlJMe5HOo41TNzGQZLXuImH9Z1VBFQutIwg2hEB62sOV5VjAL6yc7WdPoL5YKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q6/lkjaJ";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8D8606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6/lkjaJ
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ccca948203aso8288305a12.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142808; x=1796747608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
        b=Q6/lkjaJ1XLzQ5hVGyhLg6nCJ3o10FsG0v0rfsTsJzxir/Gx5v64KNHHwGWnnl8pvE
         d2LwIjcTy/Ia/mPO9AFchbkXZE9jLReFMGWe3lC9tKjsb6YvfNgmJfBP/amPWsokPGBn
         omQ2RhUevjoTU7niyedBlmr8N8zA1KVSeX+XDJb7Z93SCY3ZXSflbfY2Pr94sUzGRE02
         kfSX1tWv1K02sKdC4LpGXjOQTPv1qoL+4GiCmcV8hnpqFqZeHkvM4UGeyE81lOMAfAno
         aIDGF+smX90vElur7RdXF2OSX7teplW+SscFERrw0mKePeKtZubctmBuzFGuJ0K6Oh25
         m5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142808; x=1796747608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
        b=SP6nrL//pFRD910IEurwv3bSETOxkSVXiFTDqE+a4bLtCEw8MVee5NwUYuYF4eQhtg
         LVmn+P/iCJwSRM4c7ObYzRgDRLbEjFjlzwiSfOM5t3Mnnxt93/z3XKTGXxpqAJzcxs0A
         7XTIfTexEvjeaqIm/p+YP7Ama+ToOezvv/RmQlxDDJBnQWGEBk6kaT1MsRkkTlZcco4p
         NJFF4fY8liyxvwGrljUheJ1Lm86iCW/TAz0AwdLjLD7GRazI/PcsX/kiBkcMn6Je6Ro5
         xfKYYLjt7pPMQBF37Yb4UfCnx7T/ll8HJQMBw08KzYF7k25bc308pww128sxtCHmFnNx
         +zLg==
X-Forwarded-Encrypted: i=1; AL+hErGGuro176VkaskcmJdouk2c6exJLPb0GJe5SYp8xVuyg7n2vtfIbn7yVZc//jSDM1//wDE044w=@vger.kernel.org
X-Gm-Message-State: APuU4Z89Kzf2+6Wg+WAhKLXmQfvkrBv6+TR0f7sN4opCARYyaN/MhNna
	d4d+F7sXFfYKkz8PpDkuJJSQavAspH92+BF7n5za6QdMfudeVy2zj+1I
X-Gm-Gg: AZFdTZfBCJ1PNwBgDzKgTQP93ynFSDMxeV+FWBK4F17G31UnJC7d4cu67zkfbZOB5E0
	NcyYsY7s4wdoGoGkQeCiOOiLGeeZd6nY53MmR4e5pgC6W4bUsr7cPCXcY4fSvT5/jGyEDIK/Z5R
	xZ6WY4487b4z4KhSVKg4b4b/jmsbiXHH6vD/JC9vl+IlMKvku/JLr6cqb7bZSTgMuFNyaxFXg6U
	BOXmKjZDifCEGDFeXmM7RhgRpkKIEiiDiBYUt5nqnC3g6QkMo9vKFWoBjbGyvY7Z45106PuTw+t
	DZJOzk2LdQvSL1hZMqTgeCgD4zMvBHx6/qsXm2HoESFx/DToiDrw90fl5EJOw47lg1W45Bpdpsx
	mXVTjITbuZCXFgBbMVn8MG2S8379IU7Wy2Dn6U26yEzYweora6UmbbZJZ034jTxZUbm5tzm64vi
	VzLljQ7MmLwwLBKkBhr57g5ZmQB7V6sSPRYvoq2htRbpWbaeRLrHOJb5YJOCK6cocGLCSYUNRlL
	sAQlVmTyBLrgWVfdW1jGNGiHx9d33YIcEMiQUNjiNSbAdlMAEF2Ggefmk9rliSCXoyteGNNTcZD
	t64AmrYvHYsXpbQO93cr/3/yDoe6v/ls14Q2uFhKIgXUc5rnOQ==
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b41c7b6864mr34805206a91.1.1796142807803;
        Tue, 01 Dec 2026 08:33:27 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm61123762a91.4.2026.12.01.08.33.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:33:27 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH v3 1/2] nfsd: reject LAYOUTGET on non-regular files
Date: Wed,  2 Dec 2026 01:33:14 +0900
Message-ID: <20261201163315.15426-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075502.22214-1-dwdnlzj@gmail.com>
References: <20261201075502.22214-1-dwdnlzj@gmail.com>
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

LAYOUTGET expects the current filehandle to identify a regular file, but
nfsd4_layoutget() passes a zero type to fh_verify(). A client can obtain
a directory delegation via GET_DIR_DELEGATION and use its stateid with
the matching directory filehandle. This passes the filehandle match in
nfsd4_preprocess_layout_stateid(), allowing an RW block layout for the
directory.

With a nonzero minimum length, the block layout provider asks the
filesystem to allocate the requested range. On XFS this can create
noncontiguous directory data blocks. A later CREATE can then index beyond
the leaf directory bests table and cause a two-byte heap out-of-bounds
write.

Check the dentry type after fh_verify() so its security and access checks
retain their existing order. Return NFS4ERR_WRONG_TYPE for non-regular
files before any layout provider or filesystem callback is invoked.

Validation used an arm64 kernel with 64 KiB pages, Generic KASAN, and
lockdep. The full kernel built with GCC 13.3 and CONFIG_WERROR=y; the
changed object also built with W=1.
The unpatched three-block directory layout trigger reproduced the
out-of-bounds write twice. With this change, directory and symlink
LAYOUTGET requests returned NFS4ERR_WRONG_TYPE, while a regular-file
LAYOUTGET succeeded. The CREATE following the directory request and
NFSv4.1 mount, write/readback, and unmount tests completed without a
KASAN, Oops, or panic report.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
Link: https://lore.kernel.org/r/dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67/
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
Changes since v2:
- Add the Tobabz team research and validation credit to the commit message.
- No code changes.

Changes since v1:
- Explain the GET_DIR_DELEGATION prerequisite.
- Correct the Fixes tag.
- Add a separate LAYOUTCOMMIT fix as patch 2/2.

v2: https://lore.kernel.org/r/20261201075502.22214-1-dwdnlzj@gmail.com/
v1: https://lore.kernel.org/r/20261130070511.65684-1-dwdnlzj@gmail.com/

 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9a..92a92b3e6d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3082,6 +3082,10 @@ nfsd4_layoutget(struct svc_rqst *rqstp,
 	nfserr = fh_verify(rqstp, current_fh, 0, accmode);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_wrong_type;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lgp->lg_layout_type);

base-commit: 3c6328ce32970f15f882ff3c6ab1b1648723b000
-- 
2.50.1 (Apple Git-155)

