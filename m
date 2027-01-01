Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816253;
	b=Y4rBfpugfwHETFFogPwVHfHJU5r3bwgXvVwK7AC5kyOwrIwQHC5UpTqaygqwKtJwQ/6p
	 i3uo0tcMfDXc9/rTnoABArvcozNnPRQTTp+mNcWm7ySY/oLzvlZq5/Ygdvh6r6HBcSCkE
	 0u6m2J6TiPNhx7EpkCMoAS0Fs8PSSpFZ6LwB8Ij6ShuxyvxJTi71t7Dir+AVVjgKrhyhR
	 GDKyfrGx3a5W/ga/p6EOY/YIKjLBQnEpN1xd1/v0j2Vdt8lTlr46x7b0KVryv8NVlYYRK
	 ZK7rEX0k6mj+3kR1WUQYxJ0+tpYX8tCGy+JFxXWe8NscEhfMyAPbisXihPgvaD1OWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
	b=aqMjylrbWE1x00H9LezzPd/uOy+Euf9XzSov85uADibikyYaTWFtqNNvahZmitadwc6G
	 19v0UoDvAQ+7DOaWwFirakOstgHkl5gkqQWE68nelOuc/3CKW7BQ/Fiy8LCW4obFmdE6D
	 zTHf0V8VvYniZ/ghWCAEMmQgZF+PVnvi9ora2q0PuCOqzx837GTR2kjIkJKRib2858y0y
	 eeM+MguLL5/vTeVFTxYl8fqk3uOxm0WLes6+0BwPFovwnaM493n4XSYLi6p4RJxiBKn1U
	 jjgwH3ZEvaGUBLLOVrSQzO1+gNKd8mBIHFq/YDQ9lYWRuAv8HQW9E94HQiW/j7qSn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Mhut7rH0;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3505606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3505606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Mhut7rH0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c9d325d1so6343850e87.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816251; x=1799421051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
        b=Mhut7rH0/xp6b3a1U9DNYFhL+ZkgZeF9rSopNzgaMe7I1zLss3qi+nRf9aVH6nGkFf
         /35EWs/60cTmdS/SZn7ydyxWgcow56YTWYSwkLeSJIjOTAWHbMAi7qm3kgF+O1F7CY4f
         vrVjbn6Qt8E/Oad9BEkJfUWucDSmI16kJMDqVQPCrH/L75P1sb0of5Yd1w9BirKLW0z2
         e5ifDBMON2KQpaeHDONrtsyypP6AoqLGyHKbLAASM0e96GEZGMmaSZWenPu3oHjLEl8B
         ox/nsrzPhbz07tpHCjmSvCeCFvGR9Y87aStQEQgbkVj7G8StqXVSlmBhlCPuPTOVOCfh
         SilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816251; x=1799421051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
        b=ju5SxdUDFRyDgArD1ZoAiJ/bH/eHlxg//5yPfCzgC8v822M6m3umsDRXBUJRIY1iKG
         P4uemp5Lp2rsUo+4BT/t84cavFslQNdzdlGngkTZlzdsGx2gfwaRecjE3OzGMtCXaY8p
         cJz7qsig6TfKq4pGSaYZdgsAjIv6tYv4kP+1bORHhblt48DQ6BwqQ4NghTulCRMajBp8
         +cpTQHr6BzaXBLuHOPeJ5M0Z1BEnFCdRtsUzG67dsdv0Tlj7soLLOr0OSZqlivtfApXJ
         Paivg+EOpFCZVf3tXTB469uvwCFHn27ClNbmXA3Ei58yEQAfYqniX7g84+iBM+aRngQX
         /O8w==
X-Forwarded-Encrypted: i=1; AL+hErGS1YFz8iK9tHJIZbKuH/fcTIB8+5wNMxEJXcQZdEv+0F7gRyugsx36C1g5OqeCZguhRzgXuvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7Ea9EwLwobKkAo73hBX1BPMKuiCCq3OpkiACpgu1eUtl09pF
	PRa5PBWYmwK31xYdxcxQe57ChrP2ecs23s88f6NHcni4zsQDDsvhR1BvTD3HnzWGPAk=
X-Gm-Gg: AZFdTZeBXdRmfneJSl81ivwEEpt8072gqUqXvc2VbEmMPrOVnyoIXsjomx08UyCsDIO
	vMa88k/PbYCA1CwEi1gx7vwKPEw50tFxKPff98xZr2xjzcjhzVgWRJFTH4mU+/apCOOJocy7r01
	2cUQFDw3R30i/u/lrARsftXz4IHDZPeQZhUwtz28TRmbvbWwrSsXK3gQTSXPb23fT5mr8om2jH9
	naAh9bb1uNYifX3BZuHumlWGffnTGYSz9MlTs+PwIIo/2bwR/yTt25/tqyeQaSmjRPw7rJYo7iu
	e8rGaHKYKY+volceWeTZ15sXrbHrWr/b7Ebh6mRgEa6R/D0q8EaV/vLIdFLZq/36TikVlCb1hph
	qCsPsufueT5z0TmFgGushJK5dhmaJp8ZgX6UVPGOKcBEMQZiEXrTp7E8CTXRvOlvp8I7fc8ykA4
	LUiDBhZzEUwcUbqIYCSfeasBS3FTW77d6GC1G/piJBsA+XMe+L96Vv0DU+Tmi7KWyHlJZYQSYOW
	09e04zSu/rUKiyOCy7PoxeAoLtZtqKxs6FYkiBLE4OK4890R+Sy0TrebLYKzkpuxyPuph/SYmkz
	a8Wn6Vop1NbyDvg+CxgEl5d037xsRbz1j/6ARqTb8ghd/t2Jrl2SYEltKQTnk0VCchvcF9MKtXJ
	ttaAUQQY=
X-Received: by 2002:a05:6512:3d94:b0:5c5:6de6:30d8 with SMTP id 2adb3069b0e04-5c5a3d2c3d8mr7767057e87.63.1798816251126;
        Fri, 01 Jan 2027 07:10:51 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:50 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 5/9] ext4: retry inline data conversion on -EAGAIN
Date: Fri,  1 Jan 2027 16:10:28 +0100
Message-ID: <20270101151032.1913906-6-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.  The previous patch restores
the inline data when mapping block 0 fails, so the retry converts it
again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 6d67fe39ab03e..a9203b521865e 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -722,7 +722,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

