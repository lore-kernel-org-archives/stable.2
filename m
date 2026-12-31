Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744894;
	b=j6J9tcMQvb97PPyTAjX3UGLpNWygGxJNLQYwkZet1NWHTOpqOaop7naYc0DRhhhu9GQ8
	 1UGDCfZvz/wFe4XijCGyT17NmavcpAunEwkmzGCh67Ha1+1cu9/d+zSydJYv0pXFobltr
	 5maPjhpYKgKMYoCIJzjbdivpG0hmElqD4tcd2xv2xG7NNGw1DJj+6JgvZ9NaA4TAZ3wHO
	 q8sw0+UXZe0frkGc26UkNL6V3uGhI8eXjrzFeqRDcBzFU8InjLyCW7P3JPKkS3DLmI9HZ
	 XVOc8vKR4ZlnqypGcbQDulQxL4oGSfSklxzX0VEmYXg/ErthsE70729KqbVj9dmQsFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744894;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DI5BhOyYdlLXRS9+LVMQxlQLFaIXg9GajktXEcZTzx8=;
	b=H9v55LdyHLR06TNlklGQeWGxEB9a4i6h5KDPW3PxBesMTbCBXsgYZrUJiHmaJM/3fLSA
	 r75b+isLVD/AmQRW06mBWJXWxTx+wAGqshN0I8WgPJeyuJ1lCLX9dzKzstW0aJoXiMqUF
	 NhUbn+9du+IulONQgdCNH2ilrEYZHG/exPSoJiCSVeTykXQ6jE2LedIAgWSR9KW3WCEEf
	 ngixNL4X9mehiK/7uqeZfMq0Cd/U3nOnK0awN1Hf8oNLT60opvthM3A/gO4J5YIU2YSvz
	 OytJZjUEE27jVOZqr2Ii/cXpBkvixpxwLew3B1JSU9G6A7kFuEk7sIy9J4g9E2GDGtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrzIR5uz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337CD606A683;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrzIR5uz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744893;
	b=VaJYECltmgHdGN1l6aEvfvGm/Y/rqaiTsCJvDXugE/Bu8t0SicvviAGSa1HvKjskJyJb
	 EOZ7Cg82ODH/tGqeGv0WkAokAkd4MeWO7m1AHiAx080vsjUGbChIXcSaoIlGEbLO3hgJS
	 B+xg0AylNQZ9UINHyQkH3PsJDWpV68rvJzwwj6dcn1tohHZfWmMSPsldqUawaj5YucYVq
	 A5m9EOcNgFm4biUXMyIDLoLCg9QSiLhzDXkkxiNFdd6RaSNM58Z0rPQpFbWzl99vIT5T1
	 ONt0IKOif81woy0JqKgQ8Ygk1Usga/5B1B5ynvoRk07ePOe+AQNeWHXKRl0uxmuzFAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744893;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DI5BhOyYdlLXRS9+LVMQxlQLFaIXg9GajktXEcZTzx8=;
	b=Lshfz6tT+S9NhTKnBuoN+O6c8BDvv65hChfPd8Tcogzofx9vpZ7NxgoHz9OA+6NvR0Tc
	 yIha3PbXoXclhGpte7zRAS4e5zVwqP9Wq9a7f/AxGQ9bMqGPOhkiieKP3/tyIyvk0nJLs
	 c5oh3SXw3X60VJ+WJfv92aH5trRBs0nz7vaWH2nhH/EzNuu5E/FA5GH6GXZ+E78z3uAu9
	 UVGn02mCO52RXZXPYhRMC1FdERGO8dWM7dYarYIpPd/7mwrD19IfhcoDroSw4ZAdcaaW4
	 KOlzlyAP9VYtT7hJjr6jMTpiPhsf+XGVBxb1q1YuCRjlfcIQU5MdRSE9zuHHnn3pPgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31FA91F000C4;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744893;
	bh=DI5BhOyYdlLXRS9+LVMQxlQLFaIXg9GajktXEcZTzx8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GrzIR5uzvWaB79ENVt1ouj14OehxI0eCtqA41pl/NBoGRhAhB8zZFuFb/QKBHQraI
	 v1X/p/r0CZ1TCZRheKzjhRQJWo1E5b3JTVJgNXBZr035pRnzAnVbgg0xft+d6hK5vh
	 pDqiYPxL9eALy12BKkQ8GoUTZDzdLLtToC++Sexx0iBGl6o0ZFym1Fko+tLkLlW+Bd
	 Mn3UFnDdmLgP60S0G02+mICKWflHOXxH16F5XDzJuUXszcoSKiuUxPwd5dYifu+mKK
	 olEqhFpIfKnOk4LFPiDESp9IDPKYiRQ1Ulj4ktT/d2BtZCl0GW2SEkaiwn0BSqH2ly
	 v5RXm44HKDELA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A439354E68;
	Thu, 31 Dec 2026 19:21:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v8 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Date: Thu, 31 Dec 2026 20:21:29 +0100
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43R20oDMRAG4FeRXBvNcZN45XuIF5OTjdikbOJSK
 X13k4pQFyx7+Q+Tjz/MCdUwp1DR090JzWFJNZXcg76/Q24H+S3g5HtGjLCJMqJxbrHifWjgoQG
 O5SMVnEufERKpoVJyJSTqzw9ziOl4oV9ef3L9tO/BteGNDQs1YDtDdrsxGvLjhc/h2MbCLtVW5
 q9LuYUO6LeH+b/HQjHFxhgnuJ+Ed+r5MJdW8sM+oNFjYVcQozcghgl2oBkwJcFFvob4Voh3SFj
 QnmjndPBrSGyFRIe44UY5Yr3gcg3JrZDsUL9mAGetNRHW0HQNsRvQNL6mgpBaWg+RriG1FVIdU
 pZwwgLoSfyBzufzN7kiSD+pAgAA
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3166;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sTc88ygzs7HIuWxAWzpYAEZoCOgtwxBlbnaQR/VJvzQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1VbL9SRXGeRU/BS37zjWzpCUvDGjLNWySqRGfvPpr
 t01U4Q7SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMBHOYob/KWdYjW61fH/OMCNj
 u9xE/vQz6U/mrY5oWLrdXTi26PfSWoZ/OmV5YsJimtmZT6Padpl0hZ5ftE4uLFV6qcfF7Tqhjxe
 zAgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
record, so an allocation under an mrec_lock must not enter filesystem
reclaim. Patches 1 to 3 fix three paths that did: metadata folio reads,
attribute writes and readdir.

Patches 4 to 9 fix ntfs_readdir(). It skips names when the next entry
is deleted between two getdents64() calls, it can deadlock with
the eviction of a reparse point, and up to v7.4 with fsync() when
the user buffer maps a file in the same directory. It also reports
a directory as complete that it cannot read completely, or that has
an empty index block. A damaged index can keep it busy for hours.

The series applies to ntfs-next 2a9ce7ebcb9. The linux-ntfs tests [1]
show no regression.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v8:
- Rebased on 2a9ce7ebcb9. Since the 7.5 merge window, getdents64()
  no longer writes to the user buffer in dir_emit(). Patches 3 and 5 say
  what is left to fix there.
- Patch 1: add the Fixes tag and Cc stable.
- Patch 5: ask for a large buffer only when the names already read need
  one, so that a caller that stops early does not pay for it, and read
  only a little more when the caller's buffer is exactly full.
- Patch 7: readdir keeps -ENOMEM from the lookup of the index root too.
- Patch 9: multiply instead of dividing, which did not link on 32-bit,
  and take the index for no larger than the device either.
- Link to v7: https://patch.msgid.link/20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me

Changes in v7:
- Patch 5: DOS, hidden and system names take no space in the buffer,
  which cost extra lookups, and the buffer grows only if the caller has
  room for more names.
- Patch 6: do not return an error about an entry that the caller has
  not reached.
- Patch 9: take the index for no larger than the volume, stop on a fatal
  signal, and return the error at the end of the walk instead of losing
  it when the names take more than one call.
- Link to v6: https://patch.msgid.link/20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me

---
Ernest Borowski (9):
      ntfs: keep metadata folio reads out of filesystem reclaim
      ntfs: keep attribute writes out of filesystem reclaim
      ntfs: keep readdir out of filesystem reclaim
      ntfs: do not end readdir early when the next entry was deleted
      ntfs: do not hold mrec_lock while readdir returns names
      ntfs: return an error from readdir when the index cannot be read
      ntfs: keep the error when an index block cannot be read
      ntfs: do not end readdir at an empty index block
      ntfs: stop readdir in an index that is not a tree

 fs/ntfs/aops.c  |  44 ++++--
 fs/ntfs/dir.c   | 417 +++++++++++++++++++++++++++++++++++++++-----------------
 fs/ntfs/index.c | 139 ++++++++++---------
 fs/ntfs/index.h |   2 +-
 fs/ntfs/inode.c |  32 ++++-
 5 files changed, 430 insertions(+), 204 deletions(-)
---
base-commit: 2a9ce7ebcb946e3c168b6b8185fd0494234b8908
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


