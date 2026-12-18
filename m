Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617403;
	b=clSIrqEKH5GEXOy+UJ2KJ/PcpPo7Tzi6xCeTe2hK2xEXBM9TBf05OX0NekL2QPA6dS1/
	 z15hwYia3ZWAe+sMe4l+bfXH0vSxwnnYvxkVVK0A97IrzeS5Glmb77VfasG40MWKRJGCr
	 q3fLwe8C5FWe0byZV0i5v1VMMA8ogHLzL/nXmpuYxHINZ1LQcKbLvBfK2x013KNsO17vT
	 9HCPTAhqDX4hD71co004DSe+Lv3ZKMU5dIkqfoDsMklGK6xCYROL6vSrue9bDvgN8voE6
	 ggT2JIWG24e4sgStqumOHn1IGLDE3QUD3ILb7S2llpfxQabTJRAJ0eEnCO/VIOcpcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=tRS2lkd2AtdY4jDxgoBHW1tx2PURG+n2xBVa8Ek3wEsygA4Q+sHlFk2kn5uEoQJk5wQV
	 L156Ea/9X0iOAmY+aHUFeHK2ruOVX4FGuOaeSyYQFzx2HObt4lJvoalPN6SL4nEsvg8YE
	 bHgJhhCQa3HN1xSifJMwe/NF98hlWEJCX6veKpaKv/JdAH3MRTrBZSa8+gv2kXz5wAKB9
	 zJ+/htW8Sv7v/dpn2VCueT77/XM0Ms+aIR4MyuS5dqcc5XSSKzkcADCfAJ519ErWuBmSP
	 +iJtXLnAntdCc7FOL54jXSC5wXCj5AFDDvT+5Zue1CB8BWLBpvVE6Q98RnR5VwGVX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRdf22Y/";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C544606A33B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C544606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRdf22Y/
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55fc7e8596fso26284911cf.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=vRdf22Y/VIoNVZszBBdsKgrSN/TnLGxd7PW1b1iqtGVt+Kyb+iqBH3eufbSz/wdITj
         xrUa1iEn1ZsaRsr60yRdaGA/n2RO+hB7zaCtdG5UB0wJD6HPkTptzeZ2InCbiFctwnsD
         mn+Yt4G3xD5K3Y4iaKRL/lkAM7L+NFIWacbgZfCN1mkvui3zmzQ3fng28IOJQN4YXnFX
         L9BXyU5Y/UPfBjW47kr5l5FynQYiuYZc+J77ZJ3U8tmbsIpdr6oBhJJXB9ZGQpwN88Ky
         9NdB9AogNNaPOJnwTTXKH85maqSGGIXf3A/ATDOURwhAAyWAeuphAiY91VPtT7rmLc+k
         h9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=uX8Jc2y0wSVp32aAne5L6pPlvmOOJ9zZUtDMNX7anoP7YdfkuG/clKgLpHPd0Sifx2
         lakN9UzFtWpIsxRB0I2r3vSbctLruhw/aM3wlKx9ZT+diHsgRhTw0DdTDYBgKspW5ykF
         E3ZlRfFD72vAqd2Y3BGy7A7uC1AEnEx2sZ3AyTJhs3PBGRbZbk7f8aQtQIbDHSAwXIYp
         vLkuW64Mx1PUF1bUP2XPB1y4AHsFXi2eIpu+TcNe3nH2wtU1OgbxqfH1cAsgK6I4Uue5
         s8A+xGvYbdP5Bcnb/Y9qqj/F07qNr8Pg7K12DCz55YRkoCeB9rimTS5qP7amUu1XKztd
         PQhg==
X-Forwarded-Encrypted: i=1; AL+hErHibUpACS0MzRtYcviLBgFHpQP4CK2KbknFI8XVkSZEUQSXYophRMo+55rxkKVtadjekKLnmWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHYWpI+NPOAW96C9uVzCHleoHS3czmIkLpby4/W2bM+5lFalOI
	+VFXc4YhwHmLC/5Qv75j3wh3w15pkznVEsr12N/zhA2ZoVll0FGqLiap
X-Gm-Gg: AZFdTZfDo9M6UCMXN8z2f8/6x7TH9LKK6F4kvWzhar3pi8kfveCi//EmnTRvIUa4BUJ
	UdIVcHtRJPm1nPMm5ugeCmLIp7UmEz4OEV1BUzI/lpPqV6jB//0AFLiKywPN+LMFhnUJHy3yMRh
	55qoR9uB/xwfbnSopJE2a7Wx0Ys4zs0LS3/yygNEeT/+1ROj0NN9ZcVIItMs9C0QJJ2PbuFXIzd
	x4/ytIn0NPe1SfvGfeKRz22ho1k5llzlc+pyhn8IzNJuKOwt/Nr86LEjzVXYHb0rw7/8J+m3q5V
	I2jACmMFPjeR+mlzoI058NS2JKyET1adAPAWWMftiISyWuGdlDlJYlhfTuu9K08+es7w4dx9OcB
	5TGvnFNvTOL3VjqHkg2JOpwcTc6M85z0EtShs2zMyldnAp0XPoPrrvrd34DPM8kMxKEnuPl8oGo
	llXlYn5f6yyJxRIrrU5gIrWrH0VWSHQe06bK5CTsQCnsIfokxeNKxuYLY9TCfnSV442XA//ABYE
	7rQAlW2m0MG3LH4tZO0cKAzImSZcDWE/eK6mJWL428JZ7+9KOR/7i++8qJngmPcdgpl5D7q5qS/
	kl+KR61Yel9EHcjkVv3eofgv6iwkc+UdOgNrZ7fXNZVopu/X4rZ6y6pA7QRgYSntsJHjWG410D6
	hl5c4iy4Rlwm0UYX0YdFGMlFtlQ==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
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
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

