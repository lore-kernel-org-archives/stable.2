Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527040;
	b=SbjCvcgFADGiucMUgsRkw7RrWHOuwKbiGzeUGYMEIlX1RHeHc9sHfWdKBsMs2FYl/ZEo
	 6IBt7+zSkSeQeyTMoI8QmcO6fPGiC+n2mjviq/3sDT1/IlcO+f3Ct5Ioeyr/iHqtExgz5
	 BZxxAk0MJkjZXThbpCP2szJF9DiD2fF4Q8DsdsEzPGtYejMfL2VyfXdlM+Vnb7tQkB2+e
	 G5jWllA2EJTV/8639amBrZGFGIOukhvxZ1iMkyc7EEsrslRw4fEngizImbIBnry2iZ+0Q
	 cXIVEjCUibozoBIWlpfrAXJdJNxvqnFE9ebzgKGw5bKV/J24Ug6R9Ayo3YkzI/TRsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OTN4QTd9ngSs6yj85E4ftu5BkbLnA5Fi1vP6EjBVnHE=;
	b=GQHg2ZS9UhuLgokt520mYSVH1F68YHrG3Gr63nAXEfxH77r9lRezq0QmMSfM9PJkzNi5
	 8XRS8T/p+JYcSWrAoyBSop1O+ds60maCnfBDfuEksFuro7xVXVLB2eJex5gf/dNIHIPWC
	 Emjzttgdphvw9uLhfohQLJ+e0ifDYj/sd8vqZhp18yMTJDJ2bwoELFBENvTNXfDPKvXbm
	 u+ZwGvx6GLhwyyWpX5CcfKGqhWgiimTDF7ikSBDC8xiSakYndco9qvlTQIgAuNqBcFqXY
	 FoD4pWNGfaZqRkv16pT1c26H3fO9nFZ5yi1AyIIuqN8Z4ZYUvQEKDHkoHYOWMXa9HsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=bNHTiO0j;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BBB606A69D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BBB606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=bNHTiO0j
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-50a5ee7e950so516261fac.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1797527038; x=1798131838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTN4QTd9ngSs6yj85E4ftu5BkbLnA5Fi1vP6EjBVnHE=;
        b=bNHTiO0jV8EuFGrdcOhlxjz870XedVFTCrlGt2Rh0Fu0LjUjGNE1FZKVTzWB165Z16
         lAZAmvQAd8TT06R/w4OYJ4P7pIa5FWVG3I8VLv/ApX/zionHmGJsHGKCujENx3rW8bNa
         YdA8el3TUeuHcJVgh8wsDTYXgamX0QmBzsSuRSLi/HD1+aaJEpjDY1qeyVfMzSl4ALDF
         8BqBFIF5ZYX84wddkfmU/jAp4m/KE/wLR73ygCKtAKVdumMy0albqR5igOtwt8zT6lT5
         InDdfkZQmVHmu23XqbeBbH5CQtK4EQFJ8x1MVr5Rob3T6bnIfL5N5J/ciV3AAktejwJS
         KWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527038; x=1798131838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTN4QTd9ngSs6yj85E4ftu5BkbLnA5Fi1vP6EjBVnHE=;
        b=f5ZnXowr/qw5aT9k0YzIssT0bjRWVpUuULx1hOSP0jxpch/fC6vWGVXDir/0CH0Jfx
         K8cE/JPd6+F3bBFbN3h2lnlNxptOpe/cYS0vQX8rF1GZ60C0D3XIkX31Fa38NnoX6ca/
         NA120XgmW/Pgp46AlQkKjUkuOxIy81MzCpkwyFkXpdXBjj0KwHbdN/xND6ykeoiBPIhg
         0zB5tuNwKc5IBddofF8hdXLqlilnthapzIGpkUXEXVpr7cCFhgBiv8BHw6YO09LG3nKn
         /oG1w/sbjbghDnRaUl0APaZCfWxX58rPeKmzq6UG37+LnxvrZcJf8PD0nUTh3ukef9QZ
         kqhQ==
X-Forwarded-Encrypted: i=1; AL+hErHY0QOFGPL1hWZKOJ7Ukn2cNOJ2+FtW3U0lhJyQVN2HL7WWsuK5cnE/vL3m0L7UHImRUS46x5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVWaaXUrjNcTec86mDyBRxKFTBK2Vk4shwaVi552OG+hCyYfPs
	17myE107j3Tpg6uwDvkFK7mMNyEEIdG6jV1oqpoMMAfuxnfDzyPjHjEtM0JLIhTmbw==
X-Gm-Gg: AZFdTZeK/hxtkNfvq7cA6oYAUvI/F4+qquutjrCbAPaiYgdW5b6hbVrkv6nZPdv00QM
	0erfn89rocITr676MB4louoeGABLOn2muC0yFDCeXWtCRzjYiXGd5LO9stJN2xlQRmEPhoDZD6u
	kwfiZUwWqeXhjJRpuszP+T2HUKuf7XrcePL/O0uU2gfkkTaVpW7PERm4LOXCRDMmxkkZzP2oK0A
	fs4lSR7o3da2poaoQGO0dks3lLUgtdE4XQ7CnkzTOQigEy42UoavjJtx5kmoVc3S4SUaxgNBTy5
	qmThjziAfvOxPE86UOd+bKIfy1RY3bE46c8yhzBU/yIbpTwJGBSGGqyp8wcMbLFVvpSX1l0vC0H
	473sS/PS9CpL5KMtFMekSy1q6rFBq9yFDWDMVTZuVKj6ddcy5aLEOsgTPT06J1HX3ZL+LwKB/Dx
	4rQpQBfO2ofWM1UW3z8/UiZbAM1LuAyGfLrfgi1MdNgesM2IhkD6phoXZypRlkyZCS3nTU/KzMs
	toudyc/tZeacAF+b4xzhblK2yKEqQRZHyPZwai3pl2gH1X2jXphVGFYYDcP6TP80ttzl28Pkbrg
	tiIaLMSgxOQIYGBszQQvvfNRmNwN/NOGDVAcMLCYjpxwezuoD6/m+TOTk2sTswuQmWQNgr8Q
X-Received: by 2002:a05:6808:30a4:b0:4c4:9f7e:92ce with SMTP id 5614622812f47-582733d2691mr1837101b6e.38.1797527038082;
        Thu, 17 Dec 2026 09:03:58 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841e7asm48590326d6.34.2026.12.17.09.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:03:57 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: slava@dubeyko.com
Cc: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] hfs: avoid reusing occupied CNIDs after deletion
Date: Thu, 17 Dec 2026 12:03:48 -0500
Message-ID: <20261217170348.2297781-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <5c95b15019a6a446deb05c83a20461213388c0f1.camel@dubeyko.com>
References: <5c95b15019a6a446deb05c83a20461213388c0f1.camel@dubeyko.com>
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

Hi Slava,

Thanks for the review. I agree with the remarks; the answers are
below. There is one point I would like to check with you before v4
(the uncomputed argument).

On Tue, 2026-12-15 at 14:28 -0800, Viacheslav Dubeyko wrote:
> > +static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode *node)
> > +{
> > +	return node->tree->cnid == HFS_CAT_CNID && node->type == HFS_NODE_LEAF;
>
> I would like to check that node and node->tree is valid pointers for
> any case.

OK, I will add the checks.

> > +static int hfs_brec_calc_max_cnid(struct hfs_bnode *node, u32 *uncomputed)
>
> I do not very like this uncomputed argument. Could we rework it? Maybe,
> we need to keep it into some structure that is not currently argument
> here?

Yes. I will remove the uncomputed argument and keep the state of the
walk in a structure, as you suggest. hfs_btree_max_cnid() will have an
array of these, one entry for each level of the tree:

	struct hfs_max_cnid_level {
		u32 node_id;	/* node at this level */
		u16 rec;	/* next record of the node */
		u32 max_cnid;	/* largest value found so far */
	};

The walk starts at the root and works like this:

- Leaf node: its max_cnid is the largest CNID of its file and folder
  records.
- Index node: look at its records one by one. Each record points to a
  child node. If max_cnid of the child is already computed (it is not
  HFS_INVALID_CNID), the entry keeps the larger of its own max_cnid
  and max_cnid of the child. If it is not computed, the walk goes down
  one level, computes max_cnid of the child in the same way, comes
  back and uses this value. Then it continues with the next record.
- When all records of an index node are done, max_cnid of its entry is
  stored in node->max_cnid.

So hfs_brec_calc_max_cnid() does not need to tell its caller which
child is not computed, and the uncomputed argument goes away. The leaf
node case becomes a function of its own, and
hfs_brec_update_max_cnid() calls this function directly.

Would this work for you?

> > +	struct hfs_bnode *cnode;
>
> I don't if it's better. But, maybe, found_node?

[...]
> > +	__be32 data;
>
> You are extracting node ID. So, node ID will be better than data name.
> Because, who knows what is data?

[...]
> > +		if (!keylen || keylen + sizeof(data) > len)
>
> keylen == 0?

OK to all three.

> > +			hfs_bnode_read(node, &rec, off,
> > +				       min_t(u16, len, sizeof(rec)));
>
> Is it some error processing?

No. hfs_cat_rec is a union, and folder and thread records are shorter
than it, so this reads only the bytes that the record has, and never
more than hfs_cat_rec. I will write it like the code that this patch
removes from catalog.c: a record longer than hfs_cat_rec is an error,
and otherwise all bytes of the record are read.

> > +				if (len < sizeof(rec.dir))
>
> Do we have some check already for this?

Not on this path. hfs_cat_validate_found_cnid() checks the length of a
record found by a lookup, and is_hfs_bnode_range_valid() needs a
struct hfs_find_data, but here all records of the node are read
directly. I will write the checks here in the same way as in
hfs_cat_validate_found_cnid().

> Do we need default case here?

Yes, I will add it. Thread records have no CNID of their own, so they
get their own cases and are skipped. Any other record type is an
error.

> Should we consider this logic as a function?
[...]
> This flow looks bad for my taste. Let's have something like this:
>
> switch (node->type) {
> case HFS_NODE_LEAF:
>    <logic>
>    break;
>
> case HFS_NODE_INDEX:
>    <logic>
>    break;
>
> default:
>    return error;
> }

OK, I will do both: this switch, and a function for the logic of each
case.

> > +/* Forget max_cnid of all nodes of the tree */
> > +static void hfs_btree_drop_max_cnid(struct hfs_btree *tree)
>
> When do we need this logic? Which case require this?

When max_cnid of the nodes above a changed leaf node cannot be
updated. node->parent exists only in memory. If one of the nodes above
was freed under memory pressure and is read from disk again, its
node->parent is 0, so the walk up stops there and cannot reach the
root. Then the nodes that were not reached may keep an old max_cnid.
If it is too small, next_id could be lowered to a CNID that is in use.
So max_cnid of all nodes in memory is reset to HFS_INVALID_CNID, and
the values are computed again when they are needed.

> > +static void hfs_brec_update_max_cnid(struct hfs_bnode *node)
>
> Can we survive without returning error?
[...]
> > +		hfs_btree_drop_max_cnid(tree);
>
> Why should we drop everything? If we cannot calculate, then it sounds
> like serious issue. No?

You are right. In v4 the function returns the error here instead of
calling hfs_btree_drop_max_cnid(), and hfs_brec_insert() and
hfs_brec_remove() return this error to their callers.

> > +	if (new_max == old_max)
>
> If there is no change, then why have we done the searching of new max
> CNID?

The function gets only the node, so it does not know which record was
added or removed. It computes max_cnid of the leaf node again (this is
one node that is already in memory) and compares the new value with
the old one. In most cases they are equal, and the function returns
without touching the parents.

> > +			node->max_cnid = HFS_INVALID_CNID;
>
> If we have valid max CNID, then why have we changed it to
> HFS_INVALID_CNID?

Because max_cnid of the parent may not be valid anymore. max_cnid of
the leaf node became smaller (new_max < old_max), and max_cnid of the
parent is not larger than old_max. So the value of the parent may come
from the record that was removed. The right value for the parent is
the largest max_cnid of all its children. Instead of reading all
children on every such delete, the parent is marked as not computed.
It is computed again only when it is needed: hfs_btree_max_cnid() is
called only when the deleted CNID was the newest one. I will add a
comment.

> > +	/* a parent could not be reached */
> > +	if (this != tree->root)
> > +		hfs_btree_drop_max_cnid(tree);
>
> Ditto. Why?

This is the case described above: one of the nodes above was freed
and read from disk again, so the walk up stops before the root. It is
not an error.

> > + * hfs_btree_max_cnid()
>
> This is useless. Let's remove it.

OK.

> > +int hfs_btree_max_cnid(struct hfs_btree *tree, u32 *max_cnid)
>
> Why not return max_cnid? If we have error, then we can return
> HFS_INVALID_CNID.

OK, I will change it.

If this looks fine to you, I will send v4 based on the discussion here.

Thanks,
Hengyu
