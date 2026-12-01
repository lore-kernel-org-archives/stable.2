Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118203;
	b=UPfmjHzCVTypmrUuIWK0TMhNNxsTIW33Hg8AKrJmVaYrYN4Gg06tsIlrSIt2B05x9Zlz
	 vvJZ2DfFB4CR1+CwCIsfaed45O6zRFQUArvVwskM17WuwbCc77hDmQBia96OGz81FzY4O
	 p+wUZRrjMxfqFwOStGJg1MOi7qmXu2v2j+04u4FobroIwTrAhSSNs0mFVY8Hc16Kktri0
	 Tp3zxc5mm0QaXO0e5PIVoHc6YQ7L+F+6zTMVeFsKSx/E0EyLG2jrTD8wIIvsfEpg0//tB
	 S8mPm+lFCFvZBgBa0zvE9hB4evIqa5KFivMebtpMe2eE0EA6X2KReOKJVo3835mdLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
	b=H3lXivBlvR/sH9aVOe763hGudJP5zJ6ejMEQRC7f4guDw7Pc3Gvn2N211mwhUCcqCUcL
	 2ex8LJMbv5sagNM3PkxsJkGNKYRL0D1SdjGn5omhn56yDMPvgbUEa7o+en4pD1v+zZ019
	 +52H6wN++EK1gCXO0KK7vySKpvo+n1wfuAgTk5JTpbFwGPD0loNIhIk8XSxm0EYwcoa3o
	 jtqhXMhnBfzC+sFfYecHdHxUmG6DTS0gVU1o2gbZAUc0YV5ZsEn8gN7eC16TsQV4Ipts3
	 LzC+mRcvx0urUbntukcE2XK/0n8hdEXZ1zZEyLgRfvx0y0+mNDYcegIK87Z/m6v/Iog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6jdEmoK;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2D0606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6jdEmoK
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5756435eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118202; x=1796723002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
        b=n6jdEmoKU3tE0EDmEEPjBovCitzqUMeXZVMhimKE8k5d3OO8wrRNHkaO7T1dceiAqL
         6Dq6fiHQC/2ruM9/DPsjMjuH7Sj1lDRjGkH6PN9Ln7HI33TpwvhunoPaBz7rEtijbaPg
         TWpN87oBu7Nxy/nM/x/TKF2JZTpApRvYR48C9RH8pCuiaMlDjw8kgsTgpFmRpF7oMrmM
         o3Rc0fXRAWy7jsbrJCSCQfZmo1PPcYmOr4cJTWKkVhj79huqlB46vQhpvcP4ZHqDn3pC
         5oOeExChfLWEs4JoT9ftmc3VGRo8umffrYtp+Gj0NHrh8P3bNs33AYPG53oE5DCWPWws
         KhMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118202; x=1796723002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
        b=Oo7R9W2RljtnXSCgUjpNeQLNFOUpc2GfZryMaYLJaILlGBqE4uVak/ElRGoV5bLzMW
         WH6wHOnLUaaKHuL1LCKJs8WKJekTi8AxvkcUtA44fgEA8woNddm3B8HpqgVS4pzayeDc
         Z8/S++z6UIHPVDUUO5iY3cWvf/DVGJ/+7pY2lakJE6gxzvppEYiVfTn/B1SLkvyEdScJ
         NRc/GsnBYxaYKSdtWSGg2Oea/+bXwVelO428fPszfDCUG7v+WuaEcE23vhgw2m0v7cEE
         6XqiCr3nTCVfBFx6LiChPVyOW95dqIEJzJpW3KZ6ZAofZUEfxxp6egRIu5deVPfonQFV
         /yyw==
X-Forwarded-Encrypted: i=1; AL+hErEFxXR8r1eN+XGljRTraWv6QabT86ERoizTH1gYktFUOsg+mFqTVLAW7BBlZZXGCcW/sAs5VjI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xj88mlPk1vZipo9NzxzbeHgLdAkSgcg/aqdbT/d0ZchIpd1Lg
	5RIfkNtWxyTF4SdbteqNY9YAbvELIwYYjQnhF1MtXSy60atJkZL6zeDz
X-Gm-Gg: AZFdTZfrrvGVgWBs693b5uubfgHgWM0H5oNxUc3fBP+ooXt6uNU3C7DxQ5N/bj1mD/m
	5AxJrBv1gl5qmPP4i/QPKcczxeJwJfc9LI521EJaRQjOwM3q57wTmJPjmVX2IXiQo0dIlY8FMxI
	XGM27//+b7Lf2Qt7I6aBwCw4hIvyEChrSP+IBESVMBSPk4LZfgkFFWs4jRyD2CIuMlEaSrOR4Xs
	Dq4inWuGua1D2gpmSFv6qBcVjcLFjRTh64mT3DZ2iWx/u4XZxbR4t0SGrejvUYYb1J8qCXZ3hS5
	+d8lWnIAJYnJK3Qy/LzCw/wKnVruVRx4jPB3uU8A1pqNwyo3puxuYrl1bcw5nWph0GhCVDY4UMM
	0XSInKGHiOpHcVQ2H6HbGuEUaaPtfoHV7T8GveDPozLpsm3R/LLEGbcopm9hbqI9oD/x1qkRyln
	cgttVnqaFW4WeWnEpFnan4UHZD8LQw1HForVqDTb0YZFuSNtdt+19IfLboOL3mffKc9SkTjYVFo
	EGhg6lCKt5y5FtGHTVN/UwMMYxBiScOJatNQptxn0D//4q159VB+5As/Wu6takZswwlt8imF1W+
	UgLgn8iwZwDP5YbCKusyEdWcv9o//0J29Uty1Jdb6HyyXb+Y/QO1Uvq56WREkXIw0+IOmw0NEow
	nc0PVlucrfS74CE0iD0OukTrwFTLl
X-Received: by 2002:a05:7301:4284:b0:382:1aea:c21d with SMTP id 5a478bee46e88-3857191bcf7mr36550239eec.41.1796118201829;
        Tue, 01 Dec 2026 01:43:21 -0800 (PST)
Received: from localhost.localdomain ([2601:646:4300:d042:f49c:45c4:c676:a80f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm49142650eec.2.2026.12.01.01.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 01:43:21 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	Ozgun Kultekin <ozgunkultekin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] bcache: check the uuid bucket size before reading it
Date: Tue,  1 Dec 2026 01:43:16 -0800
Message-ID: <480f2f8de127b45f60c7baa1fcafce2f7656259a.1796081695.git.ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796081695.git.ozgunkultekin@gmail.com>
References: <20261128033609.42213-1-ozgunkultekin@gmail.com> <cover.1796081695.git.ozgunkultekin@gmail.com>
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

uuid_io() sets the bio size to KEY_SIZE(k) << 9 and maps it onto
c->uuids, which is meta_bucket_pages() pages.  The bio has the same
number of bvecs.

On read, the key is jset->uuid_bucket from the journal, and uuid_read()
only checks it with __bch_btree_ptr_invalid().  That limits KEY_SIZE()
to the bucket size, which can be larger than a meta bucket, and only
for pointers with a device index below MAX_CACHES_PER_SET.  A larger
key makes the read run past c->uuids, and bch_bio_map() past the bvecs
of the bbio.

Reject a uuid pointer larger than a meta bucket in uuid_read().  The
uuid key that __uuid_write() writes is exactly meta_bucket_pages() *
PAGE_SECTORS sectors, so it is not affected.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 drivers/md/bcache/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
index 97d9adb0bf96..166e4f8fa7b8 100644
--- a/drivers/md/bcache/super.c
+++ b/drivers/md/bcache/super.c
@@ -458,7 +458,9 @@ static char *uuid_read(struct cache_set *c, struct jset *j, struct closure *cl)
 {
 	struct bkey *k = &j->uuid_bucket;
 
-	if (__bch_btree_ptr_invalid(c, k))
+	/* c->uuids and the bio hold one meta bucket */
+	if (__bch_btree_ptr_invalid(c, k) ||
+	    KEY_SIZE(k) > meta_bucket_pages(&c->cache->sb) * PAGE_SECTORS)
 		return "bad uuid pointer";
 
 	bkey_copy(&c->uuid_bucket, k);
-- 
2.39.5

