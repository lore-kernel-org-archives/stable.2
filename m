Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620508;
	b=fwzqlCfMab/e4KVeT/XliBrzrwkh8ZxEMl2UezKP3d+4jhjg5mvRaQW3VtZT/CQ29wf4
	 6eS+xbKjmdQk2nRuS8lnRHVqzdGHbAvLNm8uAKxpP5azeTqSmir7WFE4iGj5SbEGcmglX
	 eeQ74MRcz/PoXBum2tKhaP7HEgBmsqb3F7bJW7ehKz9Vmtv3W1GZf1/Du8x+w/x1uonvL
	 T9qK1AZQLej2pqig7HknMmp4aWDfc07MNz0dQC69V81ZOPaEazNKwLZNHetCzlnWzw0sU
	 OxGS3kwGA5COshbwQ0Zd9CpL0CgGErexJlWpbwz+YmqiZPRnJ3tUA+eb+KxNMks4LjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
	b=Rsr0ilNDMDTZrmfUaf9xJxX21J4Z95eiQjmMPk1Zl02ScOpJJAAQ0lacEeW8U3L4cJjI
	 XSs5RwnNcXSKtqjOjgWeI7EpMYg51ueHXItfD3UwNy86puW0BE0eXWY3beKTT/FHK9ta1
	 KkUthCPMZfFLzCAszEbx8U/dhfSWlG55TJ7mVBENAn+akzu35gRhR2Q1h5jOCr3N4T0S3
	 9hn6LfZ/wyld+MMOQCtFcY6u8GzCvXrW/8uc+efR8cVWj62Yproa7kHXODnGHN87T1LJI
	 abobXClfoNH20bmCfYqQSrvmCLYcgGBKxPxU5gCdGVNo5RdghtFJbqTAqBjqESa3p+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=J+ysdIq3;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E799606A338
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 05:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E799606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=J+ysdIq3
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b10d24345dso22978767b3.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 21:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796620506; x=1797225306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=J+ysdIq33M2HQzelByeLOM/Z29Ts5kJB82cv5SzJjsp/IbhN/1pErIa5L/Nw6ULp+z
         bd1BP1UmA2C9f7cmXYVzkQLsx/wBZBuCfyrJmJ5O/GjLKEOdYYVFDB1mfhGhwDkp9i1H
         YTiJYK+UQIx+nzzGrGUiyRV+bxRcxjbsTqeACpWFNmhDdtsHbhFQb1FxHfFiVD9/f02T
         jeQxstX+vFeAXNRrOMkjoropqED2PojkraMEMlQWvOy0JEZ0X9l2e+Nlurbr6p3kV6N8
         i5o0DZVzaGvawhWt5Gx5Ln+T05xq71AmTZS6MAhfcTOU4/wrNF6N/vk8hHW6Y31HVWtw
         20Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620506; x=1797225306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=pC5rEKp38K5YBWYzvzYAGT9pqLW8elrGvzRQMsOF7h0CVv1kl5UYSgYka6Cbj0trZW
         haoht459pKEQxqRAuCoVJ7lZ8uxHEUm5ZT9HvdJhdEUMAZ6o2HT2ae6TfmOU4fqPcHOM
         4hEu1KGEd4hIWGA6C0lwzsf0/KqRqW9033HAQJAM2NNr88njx/URX2+oJSzc2wL/grnK
         bVUDyA+cMf1947ufc8Xn5fRv2w3vDbs7WkePvXBZvQEwee5OXwooWHaBQ1WHlrwMs6FD
         QodwtLG7VaIabTm72jlDso0oP8+mHdEDbYftmMVQPr7+GdndskHd9CzAhyUU4kq3vuCe
         1Agw==
X-Forwarded-Encrypted: i=1; AL+hErG6LnZcU/F/LT/rlaWbEBcgmS8WugJw7dF9KgTuhQ83nMF4+TO71Nv48cj3I0P0INE+1ySRUxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm5Grc98ZMnJT6CEq6EMZT9Omah7V4PihgmUKnvAgxPMRsagXS
	ce6nX1Nw4p0lhQdrm3Yh581Z9+4FtLkcS3djny7KN/nHKQzfGWYRgsLaY7JXhU2O/g==
X-Gm-Gg: AZFdTZfIvGIlGb4fpz5C7lpaKVaEYS2F4vSLdD2BTFtQV1AqOZkZ/QohiKAaEcsVAer
	r/J1xeVqjcCdDdPBcQ0m8j/eUYLMvVVRpgwzP5+Jz9u3UXQEDQhE/rmIdbpvzVwM8nZhhxtcdzB
	f5ZThZkRrBbsybutZx6MGsD1GjUiScSh+1tp3ZHjqs0so0li2qtsZ9oXHJz5iIWWdyQWy8p5ALr
	xVbDPfwQLDpGnxkyEG0yhdxnMsy7vVBY0RsIH0riVIhp2zauf6cepZNDJwi6OEmDud7G9hUJfsW
	9YkvnFQt4zm7DkDSCx0yOiEhFDpQ8hwBpk31LyAMNUHAwK+DccC/qXA52KIbLgcCU/za3RiN5vr
	Jm1UlFKWzSFN75R67nMZ/e8P/jbYFHok6Q3NLaeju8hZxeRTX4OQZboE+SHKqL1GR5N66EZt8Gj
	Al+tq/TxgV4llJ4pgIC9uhaGa2XL1HpUCpMlZ4QRaJCjEff/QZQ+Y88p5QI8c3Cnordru3damSi
	LeNBuaFh9LZkOSaU24ejDU7R6keRHMHbn3Jrg6BvvYslTE8KPzTGC9RYmIADRB42DMq0J19Fh5h
	gxwwCBH82fXUX5BnTLiFkU6OyoLkwwDlU7T90VnbvCPXevnAaSDL
X-Received: by 2002:a05:690c:61ca:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b660637f8cmr46375077b3.13.1796620506441;
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm41218937b3.1.2026.12.06.21.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Edward Adam Davis <eadavis@qq.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 00:15:00 -0500
Message-ID: <20261207051500.949104-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
ends past the inline capacity of the inode. However, the data of an inline
file ends at i_size, and a range past that is normal. It works on extent
files and on the other filesystems.

As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
block or more on a small file fail with EINVAL and leave the data as it is.

The issue can be reproduced on a default 4K volume with:

    xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f

Before that commit, the call returns 0 and zeroes 2000 bytes. After that
commit, it returns EINVAL.

This patch limits the range to i_size and returns early when nothing is
left. Both ends then fit in the unsigned int arguments of
ocfs2_truncate_inline(), so the syzbot issue stays fixed. i_size of an
inline inode is already checked against id_count when the inode is read.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/ocfs2/file.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..08f701b3f34f 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1824,16 +1824,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 		return 0;
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
-		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min_t(u64, byte_start + byte_len,
+				     i_size_read(inode));
 
-		if (byte_start > id_count || byte_start + byte_len > id_count) {
-			ret = -EINVAL;
-			mlog_errno(ret);
+		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
+		if (byte_start >= byte_end)
 			goto out;
-		}
 
 		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
-					    byte_start + byte_len, 0);
+					    byte_end, 0);
 		if (ret) {
 			mlog_errno(ret);
 			goto out;
-- 
2.53.0

