Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617394;
	b=jP/B6hkJUxaZzReqEHdXk5pyg1bxGKgwSFWsNIGE5KOukietTPOfIEpD2jVs0Ll0tWwa
	 xi4IeCLTwWuHbS6E4z3BlOv72VODmQQsmaloXjnxqP+D7j2f0EpgTRAznTnWYNLkyp9HS
	 OTrYpTjjtH3JuDyO7sLUM38A57tWk13zPH1cCyZcsVXRIvyBGgXSdScQyPmj3vSphGo6q
	 KiHpQvFqcHWZQ0611bLDMC2RFk+HXtVVuZvgTqTYsR6bWWXJCnd3dhzeAYx+SbDFMCIXO
	 emhZheqpt/wGPap3G2yvX4nvh4z6IZNlJ2RCX5QL+wEq2KbaIJOb+bI40/Uxif2xrBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
	b=YEgy83+epnAPDFGOZI6iwD5uK4BeDbVASKlFCPBjOg3z7cKelePAPHW6+7HFV57MaYl3
	 7NWzfpnjhAxArh2+lu1fmJRl//30BsaX8wNQ3Z5Fv1hzb09Dni9nUpXzizmW/VhRjfygG
	 DzSW3InsEwmG7oG/vaglrYngg3Z5io23g3lBS5Aqutj4V/CnnYtX8cupPXVLw7iKMWbzq
	 FQ4LrxIg/54Nf8xDtQJI8VWxzHP9Ogf35Z8s2im5oFj/DNAtqJ5x3KhAHeYtBzhCie7IZ
	 nOR+OtNk6jLDJLnOhO540ZvX7vTA9creRKpgg5aWRGl+7ziT0xSOPy+woh62an0HYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4B2606A33C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4B2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9243d1d479dso18248186d6.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617393; x=1798222193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=sWD5dOAJznaCaUtWcKu6XqfCukMmVX39VhDcVgJl31paUD3z0fvsy5Skj9NjzBKsIp
         XuonvwVTxrty5A+VL3mill3NoOIQyeWG7f9xK5XwJfq1LIXqB+UC7JFMhv7nVYP4quv5
         C2wDDt5g/wsNnCgFRQbc/BzKZP/jfU/R4oaS3qnUex8Wx2qdpYeIYyPqzAnjEaVAm3nV
         nYFubhfHK/nHKnHYkoT/cjHq+lLJReiBpSC2Fl7OczUDdGY1tORfiapjrTB1jiu8fD+L
         K2EcvycCtv0Cr6YSzTyAqbndHCEQ1xZSG/2iUqYdetdW68EH49rE5jAFiSQsLlmG+SJ7
         /SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617393; x=1798222193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=knWhXrMb5ZPkhCnS+pO3R69c/wPPXJqFUt+vUKmEsKCcN60aCOb9EtRmMNbLDMYIjU
         KwlV80C4cUnXMTj3JUMutWHIS/aEb0Qpx6oaHJj9lGYC7ZkS0rGyG4f/92vAvRR2uTO1
         uI3GCFm7RB9z81KrlovuOV1M1AC4Dz1w0s1P7g7xggVv6X/MCLEImjaWDuUq7Bxwup8g
         8iU1T4XEL/8zfZrngTchIhm97GRkd43601gu4GNNsFFxQd5jtrr/oFgCWvwBEztbWOi0
         X35dBCb5W4UETjB9FVf9ibgLyPwogZ2UPaJVS9Ckxq75SGRG7bH8RSTO2+mXm7zmctSF
         XLsQ==
X-Forwarded-Encrypted: i=1; AL+hErHVyxi1/ia8dBScEemOeG8HAdqTUqJqEk2mxKYrvq0tRn3CMd2nXBnWUHcxbIl8uIiH44Fe8H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEd96feyKxXdhofC7x+UnncNFY26Kw04gCOV5RaSZ70s5NTzeI
	Td1ZBOJSKmdng+vOleEOfDGMnB5vreSJRirJAvRcVopKLoVftAykmGXB
X-Gm-Gg: AZFdTZfoEGDhDQU7kZF+Kvr3PsEwcCc5b+ktOU5BRj11mlfYAUaDXkqafhHzWdbkZZd
	r8fI+MOqy05F9z9ZWQ5o7KYID+ooBpbEBZjJ8Dj95vKJY5S7s9EfWks/+Tmf+vVsulgk0+WNrLK
	dMfnNaVpSqw1hj0ef4NnTnHLAM3o4DoPeP1OSZFo0xzJN8COT86gmAge9OTewBOEnT8U9NbUhVN
	fOcLsSW/Ksn7wT1bQOfcj9xGQK31bcLjj7QhE1Zg6gYFrc6cAstF5NTeOX7/eDlRIYDJ62AI7ga
	2czidNjigyFA6fixa5gOL0m2JAuEcBf1AjAgTeOiwYopir4CE6RwWmagRCuT3xpLrqh+3iz35yG
	NlnKBlhjHaiq6i3PEwi8xDeF8D2ciFhV9E80fxVYu11j4QbXX66Dku6Do2L1v/IXWnO/+zL3fGM
	9pD1TMDb7ZSPCUluG26JNWOfCrLG1rU76GY8knYRiyZ0k5fqzO4hpdGN9f+jzrqIsBgjCr4CxJP
	MKQ8FCoqH9A+Lq0H/3dTz2mY/LXOONmL4v9+/BPm3DEGmYj6bV/JsEkeCViaTSps0ja/LfiYHnQ
	xyAffIcasho+pjX/SMm0LdWIt/QheaWm3NyqmLwjhl3RvJKIqmlkiXXDMFiZgUAwZ18IiMkkLZA
	UJ2E3VywSPFlYi3bZANu6+DiSs8+jLwgOBvVpykZhQl6Xi9s=
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-924534d1f99mr121424136d6.55.1797617392667;
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm74482576d6.40.2026.12.18.10.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] ufs: fix 32-bit truncation of directory page offsets
Date: Fri, 18 Dec 2026 21:09:41 +0300
Message-ID: <20261218180946.77-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Use folio_pos(folio) + offset for ctx->pos and cast page_nr to u64 before
shifting.

Fixes: 1eff23433e73 ("ufs: use u64 for directory size in ufs_last_byte")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..def96126af2d 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -215,7 +215,7 @@ ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -442,7 +442,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

