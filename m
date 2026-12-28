Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485898;
	b=ao6HvUTpDKYn7+M0j/zlwRyM3DGsnjqs4PjO8KCe3F/lRm17DPD9T8UWiyxyN5/gP/ah
	 wA5ILOzUJwlt/7qEIAA6Cfl+yDq89bZ0Q0OyQEN3BLOG3J1tlKVtoCsVaZ5vJy/yECGaH
	 7LsRIG5VoYR7suRHWBq5wwRLIsRiSRnzFcTTHNMfVSjnrgMwFDQB+f/g3HbnlwDj5jYx8
	 GCcrJlHa29Vipjlj2qP8FNVw0Q47NDENhzqSMRnGefCKJ7E4mWtJO/zWgAZzg7kQ1c0jb
	 CyTm1oqtpAjFKC/SvA/vN9NbhM7sZ517NDz4pjo0bDoz/FOd4TfSZWbG7lUd4vUhSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
	b=vp2aKb7nK1pX5ndduCyUbyJKxB+8bCInHFDafqFrgR9ceQ6JTU99QYAs73blqBjNGvnS
	 1W9ywZcxo8+AeLIe0T59wJ8AHQ73swhcXxpkkF9UTjrW/7GTRzkRO/JktDLCnre/M0xDg
	 pRAmFAwtdGoBFdy82rzSs69FYrlDAsVUeAKm4PBCKcsLiTcpsP8BuIXbLNA2UQ3Rf+wpY
	 DE3Mz850jW6MYKEhBE5aIYySTM1zhZx0t6yYfzB8fuanjN815VJMY1pl5oR9vdefZ2Sn2
	 eXjwsbZve0ECbJiymQKQHov93HSzjNBMpCnFxOZnkV3XLa1NzlOfyHgUojC8tOKY1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQFMM7V7;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D59606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQFMM7V7
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866d2f23036so2039414a34.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485897; x=1799090697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=pQFMM7V7cidqFy6/jQ5OrKceTSpTJ+HHFvHRjejF9X9Eyll8pYBlwro3nfpRYgnCRA
         hfZEuzV4e6FSbEGGBauQVwFVO5ABvNftvXlJHAXbLji6uXbMxCH0/IkPURv2LEs2+wfa
         y/f25peaG0SWG0MccB/7+Vir7yvdDYjw4d/86/zutnJtyfad+9lg7IjkPZBRKrsJbuJk
         2+l634an+eeRnECq+DwTT4+plyVouk8+giVr7owgbJgXvau0UqcsZK+k5jM607aKwHRZ
         TU91kklsAjSaXO8iZ3fTjQOlz7Yj2gIxZW+lPqky47auIwoQJQi5C08KrgXMu5lRAjI3
         TrSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485897; x=1799090697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=uvvnDjJA6lVMmCeuwneR2q7SDQecDFWB6ULHqHnajbrGngsLLfsF43+KASwHSlAhlg
         zeqGRvhGnTzPHMP5IiKpRqx5jaZtbo3tbQLjqzi/gyqSXMX6YYBR3wldzit02Yfe/bQa
         BA9eMi+w8ObvwcMPc0RJjyxQXlBNedEVNkWO0Wmg0ErsvLicZFf4iQAI5V4Nd8FQyRRF
         H1o4U4zg3kh9Gcm9ghEWa6X+h/CTsXJSPAnHNQxVHU6Gt1ew27i4M+KQCpyUyFImjFPD
         NzEdvWTr4iRgNKA/nvP4vs/enNs8XarHma/Dqv83OQDzW4awHOpBXFoP586d2xto5ElE
         9J0Q==
X-Forwarded-Encrypted: i=1; AL+hErH6sx3v8ivnAUJt3sgZk87mGGUhYiQWa+g1U4y4eSStvupvRhyQpZd+c5wv0JV3oCDmZVFN95g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLjU1IlmrMvBUlInWbRJ2LM7lTU+1Jy2dd/pH6oA0zpvPrgIon
	373TpZhAkmLk6DITU34CV3f9WyYHARkKCW6EjBWiAKYffpF6u3YCHB93
X-Gm-Gg: AZFdTZeKQzJWaBWYt3kAIETNjTTmc/q+Lti4p2m6p5NDkFa/Gmqh0ZqcKKVeNDRz3eU
	C2qwuQvB53EPTKzmadayXDLHYe3PUXCXiSS+aNQoxpDVQ1bO5u3XncNMgdi6ciyBDg112Ml+YDf
	sV7wuAxf7CfpxEAia7Ivz4jFjRYReeDoPJ8sW0PRclnEkiYMzu4/5Ak+wISLCPW2AuVxpPMnCir
	pvtN6Ox/XES9/XssLWlsqNACBxa+cSV3Uf1JotrZrWHpQabN286MnJAhJ6K1AMkBv7qly86LGOc
	yQQRNOEvb5hzBQFB672aFnIKl/V6wsgdzduHDwdIsTSRMKDye+E7ELHAXHyZuwxcEkgswlov9//
	G55H05e4HQtMoXKIxFTn6HETqMdlRlkOw1kLgD5oWBlbPi500lknpBql2G/FvMZHBimrwYYts9U
	/D2KGgwdPmUNLlNJRHmjuXCm7Cumh6RlMPwK60TxE9MtBUTQu/gBpmSVDTd1snjE+RzoDRtnjlv
	BnROlVUp+zqclRd/HwLDwLHk3eREv9xFd8c8Me/1kzd/9E8ILpspi8qBlFiRc1JhXCJNCJnB0aW
	uEbF6bekSHNnjxXlWhiO+p04kKVKy1zaeXoPJ2Z9zeoq6LdMX5q82P6Ufa0PSGbjjQSiGm/qyNa
	5NySNlKRh7ivuWwg=
X-Received: by 2002:a05:6830:270b:b0:866:21ef:66e0 with SMTP id 46e09a7af769-8667b645be2mr14627921a34.37.1798485897543;
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] btrfs: abort the transaction if the system chunk array is full
Date: Mon, 28 Dec 2026 19:24:07 +0000
Message-ID: <20261228192407.618242-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
References: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

btrfs_chunk_alloc_add_chunk_item() inserts the chunk item into the
chunk tree, sets BLOCK_GROUP_FLAG_CHUNK_ITEM_INSERTED, and for a SYSTEM
chunk it then calls btrfs_add_system_chunk() to copy the item into the
sys_chunk_array of the super block. If the array is full, that fails
with -EFBIG, but the chunk item stays in the tree.

Since commit 79bd37120b14 ("btrfs: rework chunk allocation to avoid
exhaustion of the system chunk array") check_system_chunk(), now
reserve_chunk_space(), calls this for a new SYSTEM block group and
ignores the result. Because of the flag, phase 2 of the allocation
skips the block group too. It is used for the chunk tree, the
transaction commits, and the next mount fails with "failed to read
chunk root": the tree blocks are in a chunk that the super block does
not know.

Abort the transaction at the place of the failure, so that this state
never reaches the disk. In the test of the previous patch, without that
patch, the allocation of the 22nd SYSTEM block group then ends with a
transaction abort, 21 chunks are in the array, the filesystem mounts
and btrfs check finds nothing.

Such a filesystem gets rid of the block groups at the next mount with
the previous patch. If a balance was interrupted, it can need
"-o skip_balance" for that mount: the resumed balance wants another
SYSTEM chunk before anything is removed.

Fixes: 79bd37120b14 ("btrfs: rework chunk allocation to avoid exhaustion of the system chunk array")
CC: stable@vger.kernel.org # 5.15+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---

Notes:
    Refusing the chunk in btrfs_create_chunk() instead was tried in the same
    test. The filesystem then goes on until no byte of SYSTEM space is left,
    and every later mount aborts with -ENOSPC at the first block group
    removal. The abort here stops while the space for one more chunk tree
    update is still free.

 fs/btrfs/volumes.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f58002..f50988e43ee25 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6447,8 +6447,16 @@ int btrfs_chunk_alloc_add_chunk_item(struct btrfs_trans_handle *trans,
 
 	if (map->type & BTRFS_BLOCK_GROUP_SYSTEM) {
 		ret = btrfs_add_system_chunk(fs_info, &key, chunk, item_size);
-		if (ret)
+		if (unlikely(ret)) {
+			/*
+			 * The chunk item is in the chunk tree already, and the
+			 * caller in reserve_chunk_space() ignores errors. Tree
+			 * blocks in a chunk that is missing in the array of the
+			 * super block can not be found at mount time.
+			 */
+			btrfs_abort_transaction(trans, ret);
 			goto out;
+		}
 	}
 
 out:
-- 
2.56.1

