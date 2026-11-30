Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078850;
	b=F4xi/FjTFn992s75TkzCpfmIvBoSRvugXQa5PB59UpsIUX9OgcspDptrO0EEyKytk8bx
	 r8VJMZXUod7xA8oUtBvjCpxKgjTeQjuIyihYtF+9Zr7BQCcmjBh8rI3tVxq4Kj3qrnfPF
	 2XD3Mm2gZrx7HsGi/VsVQ5odrFnSNOqbUsUYFT/t3L0kCU/u5L/8x4SPCPcT/fhb70nDy
	 IOliLpeK1tQ2c94teC6YP8skoFRczVkfST1uPbsi/jbhbdjQrMU8b2U8N8EfaHWbtky/X
	 S+G/9sVOtyMWt1QiEvfVQZ3XSb0IwLpkpC+XRvIzxURryqHZ5Tz37wJ/l4jKx+hSm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Qr5gSjceHIHkp7Wz7UqtFQSFg80sXG2bNurltCi2iN8=;
	b=QlFNU3jP9MrWu/xIkmiOY8rjS+d5BNIsq+vmE4YX/sEO4jBBt71JTdxhusv1OjdUw5jO
	 hB0cWQppB9g1M6cjEO8aCyloDFLZ3jG1qWfHkNSEyZYpxDLRJ9c/cGpOmH6pafXG3sGFl
	 z7eYQ9FHHgj55Njs5Mzzax5BisxcBkdCB3b4Bk4PR+O7PL76+A4u/rZJ1RTleqIjdXVFL
	 TJ6oe2r+YyLaeLxB2vIiSpjzK7W+SXsBNQS3PJYM3DqNPUWswl7Bli9ptXnzNatn4wDhh
	 6JVaCTPGnLyCK7gJ9oI8+gM6mT7QK9OMuVaoFtRKyYyKP9qrKhUhZhQeS176gqCqeBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dPipAZqH;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E23606A31A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dPipAZqH
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e246acc2so80231287b3.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796078848; x=1796683648; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr5gSjceHIHkp7Wz7UqtFQSFg80sXG2bNurltCi2iN8=;
        b=dPipAZqHPzb/3WetHgqnhj0m5qTi4Zub1ELfCMvHVP+OGf4DBxq6noClRZ9iH6sDWn
         iUFj0BY05J2CSaXZjjYzDIPl8apGPWpM93AUEpF0eBwf/nexUi8yeDQ6P0TNnA9CBQBZ
         2xv2ioFeBAw7MceVPIJIliXlZgzdgY+ZbZTef/bYoZluRQKK2nAzrmXfagORJnZFjGKR
         G1c6Sq0AaRFQKrepv3XwpBYcV1mRWg5QoSHIm5Km6fpO8mzrElhZ8R4Ctbew70yMo0RN
         tiSRHe6NjuPUeHzN0II87+N7y5Q7DONRNrAdG/7vyju0K7308pT4CYzRYC2gPfVJA2AI
         GqUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078848; x=1796683648;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qr5gSjceHIHkp7Wz7UqtFQSFg80sXG2bNurltCi2iN8=;
        b=crlH/T7LFksZhSDDZHiWxppIqhU5fkmT1mmmuEXkk8viChDavbF7GSZQiuFnHJtrB+
         L6O7cGrv1I+4sqdinHmtdKq756zwlSJEZKSHC2hS56ZaGNK3OArVDcElyV7XEf0+YIzk
         uWVTUv/j+7iB/idaSYwAYtvsAacTOYtlwEXHNG/K6iA37cywCdaN+WqafUo3PPrydukY
         MfRxaNB77f2N0KS8+ZlzfxV8RsTTnM1ZjHjM80uR2yer+KgTM6rPclXixWysrzMGyjNZ
         WRDE8Yb00AlCHHIpz/yRPVYwh/Slasr+nT/ql42U6G0E5pRPG7NEs4Ejg5BEBlDn4gVI
         FKXQ==
X-Forwarded-Encrypted: i=1; AL+hErFHJTqBFjD3Oe9pzNNJFjyHSBpDlg8oNO1NQAlJA8sodthjBCcUPkcEYJ7Ordm4tnU+sYj0zaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tj3X5oAsIZtoBR4IFX40mMglGekd8oR0U6+jGB4Mrt8mchB+B
	WZo5/1XDvsNoM3+SnWjmBg157yK9wAOJtbdq6RteURt266aTrnB77L1Fu4evehMNHJM=
X-Gm-Gg: AZFdTZd7EHfgFdgSbsVCSv+LST+4egL0UKk0JWmEfmWQ3+IyetBfh6p6ZAyVsmtJKJu
	Y16RT4Y44kbv+b6xQ+hsq68P8+DC19rO1RphyiB3Sfnha+w+du/30Ucx2yygn488C4qOkx0LAAo
	pqfDqFd2tIf3eyvBSc1Ap+sQ6fPFXpXqyrUF4biax1dZKnSfrO1DBulG1BCXAQCDLXkfAdCmbdc
	ipsv63pCYvq41a3Umg70G/LLUvgU812BdDxD0CVqHkFanT1nDw6gMaEbIobDJIduXeye1gXAmlK
	QGLtEkOm3g3VrMeteBL3JT0rMN4e0cZL/G75CW1MU6vRlMhrrvdxJPOBNdt9CzyTAc/yJDA9neh
	QU6senNMOXspV2O7F4SH0daKaygfFkH+9+pMMYTUFecKA+qnMGMxxiYx7FMAxaibch7hnK4joWX
	9iRtfWoooZQ79PNAWuANjFMQEhb90u8c6PJLHzh0TvmybDjqqArXvzBzlpM43aGRAYmr3NMvoE7
	/RGZDp6TvOY9WIYCZR/M6qL2hb6xou57O4+VzgJHMhuBL0RCjkestWsfv9TFy8uKeDOYL3iceVa
	qzuhXpg7nOL/YU1CmRysxN7R/HCdfgXB653Pi/tW5Q6qWwwlFYPgPF8SIvOQR3OmWCcmEBaDST9
	pcsoTgzMzuf6oIPNhpS/Q+pa4NdjUNhOyJ6++CPAMoc3+uwepBeNBmYzHQ7zRh0aBWIM=
X-Received: by 2002:a05:690c:6b82:b0:8b4:b5e4:e776 with SMTP id 00721157ae682-8b5204ecc83mr152890707b3.51.1796078848311;
        Mon, 30 Nov 2026 14:47:28 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:6296:81e6:c:6227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033c2d4sm133460717b3.36.2026.11.30.14.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:47:27 -0800 (PST)
Message-ID: <1b9fedbfb76318edcac1a966540557ba78d868ca.camel@dubeyko.com>
Subject: Re: [PATCH v4 1/3] hfsplus: pass the key buffer size to
 hfs_bnode_read_key()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ozgun Kultekin <ozgunkultekin@gmail.com>, glaubitz@physik.fu-berlin.de, 
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org, yangguikun19@qq.com,
 stable@vger.kernel.org
Date: Mon, 30 Nov 2026 14:47:26 -0800
In-Reply-To: <20261127045416.1160-2-ozgunkultekin@gmail.com>
References: <20261119005943.37851-1-ozgunkultekin@gmail.com>
	 <20261127045416.1160-1-ozgunkultekin@gmail.com>
	 <20261127045416.1160-2-ozgunkultekin@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-11-26 at 20:54 -0800, Ozgun Kultekin wrote:
> hfs_bnode_read_key() reads the key length of leaf records (and of all
> records of variable-key and attributes trees) from disk and only
> checks
> it against sizeof(hfsplus_btree_key), 518 bytes. The destination is
> always one of the two key buffers hfs_find_init() allocates, each
> tree->max_key_len + 2 bytes long: max_key_len in the b-tree header
> record does not count the __be16 key_len field, as hfs_btree_open()
> checks (HFSPLUS_EXT_KEYLEN - sizeof(u16) and so on). For the extents
> tree max_key_len is fixed at 10, so the whole allocation is 24 bytes
> and
> a crafted leaf key writes up to 516 bytes from the image into
> kmalloc-32. The error path clears 518 bytes of the same buffer.
>=20
> hfs_brec_insert() reaches this with a key that was never validated:
> when the tree root is 0 it reads the key of record 0 of the leaf it
> inserts into, and after a split it reads the first key of the new
> node.
> A read-write mount that extends the catalog, or an append to a file
> whose extents spill into the extents tree, is enough.
>=20
> Do not let hfs_bnode_read_key() assume the size of the buffer. Store
> the capacity of each key buffer in struct hfs_find_data as
> key_capacity
> in hfs_find_init(), allocate the two buffers from it, and pass it to
> every hfs_bnode_read_key() call. Keys longer than the buffer are
> rejected as before, and the error path clears only the buffer.
>=20
> The allocation size does not change: max_key_len * 2 + 4 is now
> written
> as HFS_FIND_KEY_BUFS * (max_key_len + HFSPLUS_KEY_LEN_SIZE).
> key_capacity
> goes after bnode, where it pairs with record, so struct hfs_find_data
> stays 56 bytes on 64-bit.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: bb5e07cb9277 ("hfs/hfsplus: fix slab-out-of-bounds in
> hfs_bnode_read_key")
> Reported-by: Guikun Yang <yangguikun19@qq.com>
> Closes:
> https://lore.kernel.org/all/tencent_F85118A9AFDF9B230D4E8FA672510A3E2F08@=
qq.com/
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
> ---
> v4: now 1/3 so it applies to stable trees without the cleanup; uses
> =C2=A0=C2=A0=C2=A0 the literal 14 that the cleanup in 3/3 replaces. key_b=
uf_size
> =C2=A0=C2=A0=C2=A0 renamed to key_capacity and placed after bnode (no hol=
e, 56
> bytes),
> =C2=A0=C2=A0=C2=A0 struct comments as section headings only, as suggested=
 by
> =C2=A0=C2=A0=C2=A0 Viacheslav. The + 2 per buffer stays: max_key_len excl=
udes
> key_len.
> v3:
> https://lore.kernel.org/all/20261119005943.37851-1-ozgunkultekin@gmail.co=
m/
> v2:
> https://lore.kernel.org/all/20261118013337.67813-1-ozgunkultekin@gmail.co=
m/
> v1:
> https://lore.kernel.org/all/20261114043522.48764-1-ozgunkultekin@gmail.co=
m/
> ---
> =C2=A0fs/hfsplus/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 5 +++--
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 7 ++++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++++=
----
> =C2=A0fs/hfsplus/hfsplus_fs.h | 21 +++++++++++++++++----
> =C2=A04 files changed, 32 insertions(+), 13 deletions(-)
>=20
> diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
> index ca9813f58..fcd6d50ee 100644
> --- a/fs/hfsplus/bfind.c
> +++ b/fs/hfsplus/bfind.c
> @@ -19,11 +19,12 @@ int hfs_find_init(struct hfs_btree *tree, struct
> hfs_find_data *fd)
> =C2=A0	fd->tree =3D tree;
> =C2=A0	fd->bnode =3D NULL;
> =C2=A0	hfs_find_result_init(fd);
> -	ptr =3D kzalloc(tree->max_key_len * 2 + 4, GFP_KERNEL);

This allocation will look always confusing. The main point that we
tries to allocate memory at one call for search_key and key. Logically,
it could look more clear if we have two allocations. Should it be more
inefficient, then?=20

struct hfs_find_data {
	/* filled by caller */
	hfsplus_btree_key *search_key;
	hfsplus_btree_key *key;

<skipped>
};

> +	fd->key_capacity =3D tree->max_key_len + HFSPLUS_KEY_LEN_SIZE;

I don't think that we need to introduce the HFSPLUS_KEY_LEN_SIZE. It
looks like local constant:

const size_t key_len_size =3D sizeof_field(hfsplus_btree_key, key_len);

> +	ptr =3D kzalloc(HFS_FIND_KEY_BUFS * fd->key_capacity,
> GFP_KERNEL);

And this HFS_FIND_KEY_BUFS doesn't improve situation. It looks
confusing. The better way simply to add comment explaining the point
and compute it as like this:

fd->key_capacity * 2

> =C2=A0	if (!ptr)
> =C2=A0		return -ENOMEM;
> =C2=A0	fd->search_key =3D ptr;
> -	fd->key =3D ptr + tree->max_key_len + 2;
> +	fd->key =3D ptr + fd->key_capacity;
> =C2=A0	hfs_dbg("cnid %d, caller %ps\n",
> =C2=A0		tree->cnid, __builtin_return_address(0));
> =C2=A0	mutex_lock_nested(&tree->tree_lock,
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index 3a1a1fa6f..144348bdb 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -71,7 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	return data;
> =C2=A0}
> =C2=A0
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
> +void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> +			u32 key_capacity)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> =C2=A0	u32 key_len;
> @@ -84,8 +85,8 @@ void hfs_bnode_read_key(struct hfs_bnode *node,
> void *key, u32 off)
> =C2=A0	else
> =C2=A0		key_len =3D tree->max_key_len + 2;
> =C2=A0
> -	if (key_len > sizeof(hfsplus_btree_key) || key_len < 1) {
> -		memset(key, 0, sizeof(hfsplus_btree_key));
> +	if (key_len > key_capacity || key_len < 1) {

I started to guess if key_len < 1 makes sense. The checking on 0 and
negative values sounds reasonable. But I don't remember why we have
key_len < 1 exactly. Do you have any idea?

>=20
> +		memset(key, 0, key_capacity);
> =C2=A0		pr_err("hfsplus: Invalid key length: %u\n",
> key_len);
> =C2=A0		return;
> =C2=A0	}
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index f416e562d..c9fb6873a 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -148,7 +148,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	 * at the start of the node and it is not the new node
> =C2=A0	 */
> =C2=A0	if (!rec && new_node !=3D node) {
> -		hfs_bnode_read_key(node, fd->search_key, data_off +
> size);
> +		hfs_bnode_read_key(node, fd->search_key, data_off +
> size,
> +				=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		hfs_brec_update_parent(fd);
> =C2=A0	}
> =C2=A0
> @@ -166,7 +167,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14);
> +		hfs_bnode_read_key(new_node, fd->search_key, 14,
> +				=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -464,7 +466,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key, 14);
> +		hfs_bnode_read_key(new_node, fd->search_key, 14,
> +				=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> @@ -476,7 +479,8 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key,
> 14);
> +			hfs_bnode_read_key(node, fd->search_key, 14,
> +					=C2=A0=C2=A0 fd->key_capacity);
> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> =C2=A0	}
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index 6f240f87f..06d30bd5d 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -257,14 +257,26 @@ static inline void
> hfsplus_mark_inode_dirty(struct inode *inode,
> =C2=A0	mark_inode_dirty(inode);
> =C2=A0}
> =C2=A0
> +/* hfs_find_init() allocates search_key and key as one buffer */
> +#define HFS_FIND_KEY_BUFS	2

Please, see my comments above.

> +
> +/*
> + * Size of the key_len field at the start of every key. The
> max_key_len
> + * of the b-tree header record does not count it (see
> hfs_btree_open()),
> + * so a key buffer needs max_key_len + HFSPLUS_KEY_LEN_SIZE bytes.
> + */
> +#define HFSPLUS_KEY_LEN_SIZE	sizeof_field(hfsplus_btree_key,
> key_len)

Please, see my comments above.

Thanks,
Slava.

> +
> =C2=A0struct hfs_find_data {
> -	/* filled by caller */
> +	/* set by hfs_find_init() */
> =C2=A0	hfsplus_btree_key *search_key;
> =C2=A0	hfsplus_btree_key *key;
> -	/* filled by find */
> =C2=A0	struct hfs_btree *tree;
> +	/* filled by find */
> =C2=A0	struct hfs_bnode *bnode;
> -	/* filled by findrec */
> +	/* set by hfs_find_init(): size of each of search_key and
> key */
> +	u32 key_capacity;
> +	/* filled by findrec, reset by hfs_find_result_init() */
> =C2=A0	int record;
> =C2=A0	int keyoffset, keylength;
> =C2=A0	int entryoffset, entrylength;
> @@ -372,7 +384,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
> =C2=A0void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32
> len);
> =C2=A0u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
> =C2=A0u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off);
> +void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> +			u32 key_capacity);
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len);
> =C2=A0void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)=
;
> =C2=A0void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
