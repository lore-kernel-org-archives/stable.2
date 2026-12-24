Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138243;
	b=rhcfFPaMR5+H6gNGhoc+d9e8xczGGVJ6OLThfPaCQlK7lvIz/DATS+BMTLiu9xt0WQdM
	 mYqOcEpqKlzFeUvrXgJbwOOQ0aYCvye6PTqRcLGTzuoe4K7eWnz323Vngu3gz0w7ZMbsR
	 xAGs9AIXiO5ZqKrzJTS74rQm9op1j2dJGRaGUjaeeiwr3ADGUztwKjiwpm3DZ7eLiL4LO
	 qnCNj6rt7x/V/K08XpZ8IANaLBEPdkEs+2+xiXWjuA01OU9bgXTwTa+EzbvYJInajK4YF
	 crox86KDaNgpPnR3RnNuXaG3EHxNatwD4ZfwsQ5eSEpUK/VABu4tIbk4qxJyKIpUR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
	b=3ko3SuIMFH34Npo3wDsIm/RH24JP6NhddFceZbNggEFDuWRXTIXwEs/7x6ORlPZVVMe3
	 XIV8d1nN0pSUSyc36bcTPBZH+wtlGGiWM42r1/x3F/aHdtoQiPpM+iqtgPowrxNb9y8K5
	 Yq3cEhXzbuht3n2kIFhrdOmvI7XewNB4uNDJL+oEM9XnFWASkiFb0j0K1ba8y5tcfD5s8
	 ojCe1IImHuXvotoD+TFDxW/RMaaa9fnI1EOnEhxmQuhNBWQvwKxDakDlRrcTztW/D/P43
	 gDcIQPqYl5MuzDjyFC8vCkfUxgt4QmC/iaOg0SV0KBpeGBS28A5zYAoBHBpo8Yvc2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46E4606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b92735a6a5so18749757b3.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1798138242; x=1798743042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=YPhKC+9T+IHB6k0KzXf+ceyZe1SP42aisuYak3LnYN4hcF0JntOiDcMAZ6RO2+Icb6
         FEl94hKWjarkOn8bB9vd4r6vmh4gKyuBXsyd7J3RLgJoXf//DUkfeLJv1Lez0GcWOc07
         b3/76fhu2w7/JGweWZKjy+wIxWY70z4NTo4PnDr3+ANuZLSGv30hGTgxc2B3P0OkJFl4
         LhA17JQnYGvQRSm7WrDJRIoAHNB3bdwPtklHhArJfY/LxgVe2l1Acwp6/lmg0Tp72HZy
         ObKcY18Ez/3DTClqWSo3rO3JwvvvAQaGFpsNjvTRizwNj7vjg4wtaWn58rvZXx37nF8N
         yPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138242; x=1798743042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=BSNyLNjoNCoJM9dQsK6Q3fYidZ+OUOOyiGrw/lBnjQ8n8FbfLORhZepdVyo0z++bH3
         M42kofuCRlhsW+VVbnbnsrVT5YIxI/Y42uf0vwUs0NsnljmB+7Y2DYywD8aYr0F+e9xQ
         jP7GDmlFFEU+oOW+GSXc9qMZ6EZBZ56WYM6ZHUtux3vALj0pGPQxhXiFSVwfXLOqazRM
         j/Qv1aqMFc3kNYpCAgtqvmFhh0v5uQZOV5ANXZnqgnTEI1NOsFBLE4Hh0XnzduomtQXW
         v0wl1FqaTUDGVXRnBTfHzvP5h9kJPSyKNonadBimIKEQJeNImn6H3K0bdft1mbnZpHIX
         5yew==
X-Forwarded-Encrypted: i=1; AL+hErHfuwjRFbg1Rp74NUf4QS/1Gh0ymBRpSOsb3l1tCqhf/rGZrrDnrCajHtw4dTKG/ClaCINlMeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcApm8O5SRQM//OBsZ6Nk7Widg+murFkvmvbxEci84ACqr1zOn
	609Y71uRbOag+smnVfkxlkxl3HH4SDWbEYEgwb8g3Zkb5a1WPZRNq6w3Xq6ICnozAg==
X-Gm-Gg: AZFdTZff43DgQdiR061Kcb8hHh4jdEcAn1r+i3u6eOWjvZ9rC2zLdcgFvLv/41FsyTc
	tydrwRZ4AzGl5S+u5wnaflonJVpbi5wLWOG3PcZxTRk7fHPFlX1yAwg/nPulP162v49nnv+Tn6j
	1Iloapeznb6RmpU3MCGK3087K1wMZoGVI42d7QCCFYQF05KP27irF1V+yXlrDWtyY/G/x+CQB0h
	RMR90ydSrdMKm+GWdFs0oTWw5HJPc9yRIjSri0mGz4dBXcKMOfdGnSt4XqGk1QUnBqc2HAZv6qG
	snX4MO7yY6bq7jXXO1dOR3zN1kuXHzxBASxL0MeA4w4YO2iBNFHLXKPkw6wcUENppWmcKNw+HC3
	h+bEB+JkhELcUQP7gsNekd5TgN92ht3l9xVDrWDVzEJLk5xfUUK862jf2z7T217VZ/rwhiFmvLz
	+cngAmSZ0hORMTbaLFxGaGJRRkmxBQQ15Ap+/JojFZsC+4EyhAzsOnvJN9MOjvLQn+y6RoX9fvc
	CDrUVfPPosF2FygJI1MtgubPrtVpws851ugmOTTyWZrvc5+tHpzFFKrFOuSpA9UUJIurbFPPhqo
	ih24z6T63nxc2H85QIAabbFVKJMQhdfyMsaDmzUj789pgm7cQfHnfaAEOfV9/KoAGs947SV+OQ=
	=
X-Received: by 2002:a05:690c:c511:b0:8b9:c50:c72c with SMTP id 00721157ae682-8b91926e195mr43713317b3.24.1798138241878;
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm79534377b3.24.2026.12.24.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] hfs: avoid reusing occupied CNIDs after deletion
Date: Thu, 24 Dec 2026 13:50:11 -0500
Message-ID: <20261224185011.773981-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224184921.772709-1-hengyul@cs.unc.edu>
References: <20261224184921.772709-1-hengyul@cs.unc.edu>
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

v4 is larger than v3 (394 new lines, v3 had 215). Here are the reasons
for the main changes, and the new code that we have not discussed yet.

1. Your questions from the last mail
------------------------------------

"this structure looks like good addition for struct hfs_find_data"
  I agree. My plan was a local array in hfs_btree_max_cnid(). Now
  struct hfs_find_data has the array levels[], with one struct
  hfs_btree_level for every level of the tree. This is why
  hfs_btree_max_cnid() and hfs_correct_next_unused_CNID() take fd now.

"Do we need to have height here?"
  Yes. It is the height that the node of this level must have.
  hfs_btree_max_cnid() compares it with node->height after it has read
  the node. If they are different, it returns HFS_INVALID_CNID.

"we are dropping value of all nodes in the tree. I am still not
completely sure that it's not overkill. Do I have valid concerns?"
  Yes, you are right, only one path is affected. In my last mail I said
  that we need hfs_btree_drop_max_cnid() when a node was freed and read
  again, because its node->parent is 0 then. With levels[] in struct
  hfs_find_data, as you suggested, this is not needed anymore.
  hfs_brec_find() saves the nodes of the path in fd->levels[], and
  hfs_brec_update_max_cnid() takes the parents from there and not from
  node->parent. So I removed hfs_btree_drop_max_cnid().

  Now an update sets HFS_INVALID_CNID only in nodes of this path. The
  two main cases are:
  - The largest CNID of the leaf node became smaller. max_cnid of a
    parent may come from the removed record. Then max_cnid of this
    parent is set to HFS_INVALID_CNID, and it is computed again when it
    is needed.
  - max_cnid of the leaf node cannot be computed. Then max_cnid of the
    leaf node and of its parents is set to HFS_INVALID_CNID, because
    the old values may be wrong. hfs_brec_update_max_cnid() returns the
    error.

"it sounds like we need to have an error checking here"
  Yes. A record with a wrong length is an error now, it is not cut
  with min_t() anymore.

The other remarks are done as we discussed. One thing is different:
hfs_brec_index_max_cnid() does not read the child node. It saves the ID
of the child node in fd->levels[], and the loop of hfs_btree_max_cnid()
reads this node. So there is no cnode / found_node variable.

2. New code, please check it first
----------------------------------

a), b) and c) are needed because the parents are taken from
fd->levels[] now. d) and e) are about the error that
hfs_brec_update_max_cnid() returns now.

a) hfs_brec_find() saves the path. It returns -EIO if the depth of the
   tree is 0 or larger than 16, because the array has 16 entries.
   Apple's code has the same limit (kMaxTreeDepth).

b) New function hfs_brec_first_leaf_path(). If the key of a new record
   is smaller than the first key of the tree, hfs_brec_find() stops at
   an index node, but hfs_brec_insert() adds the record to the first
   leaf node. So the saved path is not complete, and this function
   saves the path to the first leaf node.

   The function runs for every b-tree, but only the catalog tree uses
   the saved path. I have seen this case only in the extents tree. If
   you prefer, we can remove this function and return -EFSCORRUPTED
   when this happens in the catalog tree. That is about 45 lines less.

c) If a parent cannot be read, hfs_brec_update_max_cnid() still updates
   the nodes above it, because their max_cnid may be out of date. It
   returns the error at the end.

d) If hfs_brec_update_max_cnid() fails, hfs_brec_insert() finishes the
   change of the tree first and returns this error at the end. If it
   returned at once, a new node could be missing in the index after a
   split. The new record stays in the tree, although the caller gets an
   error.

e) If hfs_brec_update_max_cnid() fails, hfs_brec_remove() ignores this
   error. In my last mail I said that it returns the error too. I
   changed this after I read your review of "hfs: propagate errors from
   B-tree parent updates" [1]. The problem is the same here: the record
   is already removed. If hfs_brec_remove() returned an error,
   hfs_cat_delete() would not decrement dir->i_size and would not
   remove the thread record.

   Ignoring the error is safe, because no node keeps a wrong max_cnid.
   A value that may be wrong is set to HFS_INVALID_CNID and computed
   again when it is needed.

This patch applies without conflicts on top of the two patches of David
Maximiliano Hermitte for fs/hfs/brec.c that you reviewed. I tested it
there too and found no problem.

[1] https://lore.kernel.org/r/07171709744d5cfd1bf68cf23815b3bbd73d14d3.camel@dubeyko.com

Thanks,
Hengyu
