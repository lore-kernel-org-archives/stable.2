Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572735;
	b=pCluStm3l4b01tpCZJfSeKFXsAUtWc34j3X4UZ7feu+dYjDmeBXjRcaCxOubF58QpRr1
	 DdRpNLW5WcE3mIITm/L2v0NdJqS1JcNzifvDbmLKpqIYvjMElAns73vU2A9YLkxaIrH2o
	 h6LfbnO+cltiErjf+r8NvGIza1n4n8QXLIGcghh/YDFRkmLzYG/KfOqcYTkd/gSco1sO9
	 pZo40i7njLU4HG2mfkgbAvKwF2RgW3r7Ai00QXpJB4L+1CIuO+jSxpkvHoNhpDvIil6Kb
	 cHq218WTvoI4WHDn37zQNKPTHpJ8UWOjX9GBkoJjujuPtx1/mFtL3Wgide78iONA1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
	b=D2mEw6U+HZfsg/aY5U62l+uCa0hnfMzL8MA8Z1ZrN55nT09RiZuztRiLtq4DcozAZyl+
	 nLKtSuw0Einkp3Ze7XMGKqGZUReD5PQrtdNznObdVroVhDf/XIKuMUObtg+lLd5CfAxhF
	 7yCvyj08aXnCAz3+aZw9ubDS1WOU4umBp2UvZ8PE+GtZ1OPDqdqz383cSJMsnJCknX4r9
	 iErQmJn8GE8E2figNLKy8tKXoV/735acqCjqHXzwG1rwGGiCV94tseTONtQ7AwAMuBo6+
	 tcZgz50nPA2KogmOKgZ0LZ7EI8HREZh2Lvz4reNYHOoe0Dd0dEksz87J3b8qrQrIe9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE7eZvy;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AAE606A33D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AAE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE7eZvy
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so926624a12.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572735; x=1798177535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=MGE7eZvyyTL4HdJySuXOtWNZqQGs7XNDBzVuNeXXxgXnM6Lajf18b7a5+g0r+2KIC7
         Lyctxu3LUoJuw+nGYFbs3rKGkuYt1QH+gAzf8sM+FshEXeLJwkU88w9WtcEo8V597vCQ
         wwkSfgYuBE8I6EGZVOeNfE893RUnOMmvQtPzgvSb1KDSPJuD2u+zuL/xDUBwn4zs1G/R
         Ucg/Ip6dhFoxLm5PCWi6ucXV7lAEoCXFrQDPSKb+jzZBeYQgcclz62S9/UoSwA9Ws78W
         jk6Nzxrg4ulAG0gEfADDs7WnqNF5CUlRvnPYQ+wxS3wfEtKyurX26Qc+pOpDridkgITs
         E5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572735; x=1798177535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=DhMEuU3ESVM1FpyugoTv/rQXMzw3lH5DSCL+d1wTZqHU64M0u+l7XF+UoLNbt16ZYf
         XUI28UzT5bzZhOCBQvOS/CqTE2A4HQn+EdfjLigWTnOatJ5GiyS8j33sohRnsR/Mk2IF
         A5e1AxcIXMLBVNUL2Jk2avTVi/2TNF//we2kUqlwGBUe4/f97+VJywZTlO7ZYijALw5K
         /vXfGzGNsM/dB7eTdkHuFlJM3LPx2R33ErmkMqbdKq5fZpoNSvvqp9/RvCfCyUrPuL6d
         E3U6CT6D1FsL+QI/U7hxjkotnThHwBC5HvFQZG1i+SoUqyNY4HPsf4Ai30CtTaOeZOLD
         Uujw==
X-Forwarded-Encrypted: i=1; AL+hErGOeKqzpcWnmOBm6gM365C9veAKaczG6xbExXt8Z3+gqRnDvu6jSkuzGg00OkOwjGl9pNmoNMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkemTcpsa3Y8p6ysy2iK1P3NwsrwVkrKDRftH8zFEaafockAUB
	7I3WMFQFFqsut4H4PAITIrzXDbUVxWZm0cyAktPoAJlKIwiMELXbVUGd
X-Gm-Gg: AZFdTZe2U3ivSnYi36dvgO6IGLMGV1oU34yxFNomeXVMe64xWtbW9HljIPj3GobgbJ6
	97Gos8NCzWuw76pdkd1J81QOxJvcztMOztjBQ7/OlNzUCfuAAXYeX5YdyT0gzl//pYIzZmhlx2t
	RcWBjXzh/kewssKUQ7TBG840dBmpwvZVBRESPUKkTrughI5RS4yuOFfgQJfTakZPb2qexv2kxaO
	6eZy3BV5gSeFc7TEOCsil31rO+zbv8rtVuyyjh2BnHbNG7uBgajV0hPeukyRBFVMwzehjU+hxWR
	4bN7IVIcEkJGMTfcOmSIeMPtouB2u3V4ukv5Z7GMQBKCE9/d67ALQ03wK2/IZ8zYbTUsJvDWuHS
	xWdtVXbr0yO5JQBlOFnQ8924waUHxnjzpCPw2OPVnOqIQxCnIoMG2WGNpz8YHT5reqw/Z2bnFxS
	I3j+nzAuijljJY2yjS+Wi4sV9PNZqzrZ0wB8a+87VQnirkkRBGrlz8h6EthQnznztvMfoYfctpU
	JIHwjpnWN+GqY7BdpSDdqUszs/xp6rx6Uo4BwHxq7WaFYs7lqNwG3aL/0QqEo799euqokK0sMJB
	hqjSI+xCc83yZ8WOVI/nOOFkyWLbq8INtq/A8HIRi/bIHDSvAGlh5AZolvUmV2TT
X-Received: by 2002:a05:6372:4582:b0:423:116b:9e70 with SMTP id adf61e73a8af0-429e9d9b5d9mr4440162637.33.1797572734593;
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 13:45:20 +0800
Message-ID: <20261218054520.84792-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218054520.84792-1-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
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

When gfs2_inode_lookup() instantiates a new inode with type DT_UNKNOWN,
it reads the on-disk dinode via gfs2_instantiate(), unlocks the inode,
and only then checks whether no_formal_ino matches:

		unlock_new_inode(inode);
	}

	if (no_formal_ino && ip->i_no_formal_ino &&
	    no_formal_ino != ip->i_no_formal_ino) {
		iput(inode);
		return ERR_PTR(-ESTALE);
	}

When gfs2_create_inode() allocates a freed block, alloc_dinode() marks
the block GFS2_BLKST_DINODE and drops the resource group glock before
inserting the new inode or overwriting the block.  Because
gfs2_free_di() wipes unflushed journal metadata via gfs2_journal_wipe(),
the block can still hold a stale dinode with di_nlink != 0 on disk.

If a stale lookup (such as an NFS file handle lookup with a cold glock
LVB) races into that window, it unlocks the stale inode and calls
iput().  Since i_nlink != 0, the stale inode stays hashed on the LRU
and forces gfs2_create_inode()'s insert_inode_locked4() into an
infinite -EBUSY retry loop on a healthy filesystem.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched inode is unhashed before
waking any concurrent creator.

Fixes: b8e12e3599ad ("gfs2: gfs2_inode_lookup cleanup")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index b8a06007e62e..bfa30b1fa06a 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *sb, unsigned int type,
 				glock_clear_object(gl, ip);
 				goto fail;
 			}
+			if (no_formal_ino && ip->i_no_formal_ino &&
+			    no_formal_ino != ip->i_no_formal_ino) {
+				error = -ESTALE;
+				glock_clear_object(gl, ip);
+				goto fail;
+			}
 		} else {
 			ip->i_no_formal_ino = no_formal_ino;
 			inode->i_mode = DT2IF(type);
-- 
2.43.0

