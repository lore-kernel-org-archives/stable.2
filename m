Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499847;
	b=GHm32LHbHq0xwfHLgfhWmFCaJfB29/TRa5S0mwstG6/MqI0zz5DI7ai0AZaLUUMF/KFV
	 XicomLNIXSFXoAUOjbAOe7FuVIk4rOkBWKbdj636phC0seIX4mO7k91/VOD3Y8tn4imZ8
	 WEqglyNt+6n8raKLYrWN23AT8+ZGlBNfWYFDHKRCK8BdRDdYRq2xbcKi/po5Pkb5VbDww
	 hqSvGyCt6i5PwsCmJxqV98ue2yyQdMognTO5/WZVvRMXS/ecC6hki9twm7kW3g6gLd6YY
	 2US5MpOeDCY383Ca1BunlZkwW1bzKZqKgqCWgh5/UOY+jItsrxmkjVB5AxiooHFR81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
	b=F5O/NaiK/S880q6/LNYK+ktQnKu5zeVziN9zFC+bfiNZNNGdEhLPgUZ3M60pQGsQf2Pk
	 F+XlQAAum9S2yhH/+6HCSdAa/rHsser8MGX4L/ztTJW3Eb76Qu/4YQyoqe37QQpyFY6ZJ
	 Rw2m/BCIBzTsYhC/KYUEYo3PGPug1B46cR/MwyxyQsHlTNygmWdUHQQgNtEsNs6xYq2XQ
	 /TI25uxy2ZqFq8jgs97IIlwtRMU2JnYU6Hjp4M0+nEO3Xa714BUn5LNmqEuBpoFcuWzuE
	 XKD1xzTqfuN1wAhHe8GZFHEaO1UCkmqZVXoQkZjuKtFNBwD+QUOzTAw3ckwxDnYJzAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxqS1mMQ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96688606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96688606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxqS1mMQ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so433105c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499846; x=1798104646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
        b=pxqS1mMQ/Gz7tBXZTFtZgv9rfweeywtSFg4mVIAyIvEa3QwlTYUjkITnTIJ80MyTZw
         hXiK0Y5Q2zbPI0F9DMt+6/B3qwRbkmtZ9CtW5Hk2Nvfa/kQrTJMKCtaGoK3CtGNS6/jh
         A3ef1R29nJKvUm5pnPT+djyiAA7I3WpbEpnWQGU/aPbZyh58OpPnHx2H2cb1VJkitlV9
         FZe3we8r+b0volimcMWpMbsiht/ZdUiK9zmaKuVSU+aqSQt7qd1BKaBGCmOPbksWWW0l
         1B4czgqPwsPSe+fie+/+ivPrlZr0QtBKNBpilH5JLrJBSn0xo/DIo9H0VF8jjMvlBaWV
         Slag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499846; x=1798104646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MVnd6tj497HmRnfHoAV+h8puuMSI8DEXytH9U3sB7w=;
        b=m9iBb2X0vYKOfXjksvF/S4GXR89BzCWEWYMEqb9Rcq6Ln8QGkcqmXoSP+Fo1ooWTtE
         +44d33rzGK//8Dlfm2BPzaEIy2SXXqM5z9WUDDtPusoqObJX1BUCBLYY91jo4wPFJy5X
         LJvNDPG99eewfaiKfqnJRgU5C0gGh54QM6lEP/8Y41YWz9NsOqLIjR7rHE2S/FkSeL81
         5FABxDtnLd2ejF73qIm7itDOzh9t1gK2LBFNwPjTwA2D7S4uO5nXKTQG5jyT2YYOqvWb
         lhrXzweyre7BrbMfDxSU4zDjb1puh+MM0t6+307W5h1TSf0Hv4f0qRL1jkGOgX9HesnG
         H1DQ==
X-Forwarded-Encrypted: i=1; AL+hErExNDmXsMey4JwBrnfem2+QQ5BpR4742xhlg+2GuWeXk8n3xUnTffYFpZ24P4CVFwtC9yiIEKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uErR3K4tAdGHZIlw/hItblA0M+SGoxtIESLq8F9wW1lkQc+z7cs
	+OqYjWE3NlA4oIsu6cCyidcSxK42dsWgQOjaTQZcRejSigbgAACcXiaX
X-Gm-Gg: AZFdTZf5AWaaICGptFpoyC9ld2rl6eRmdfSLCIiOlroASnm3z1pGQcyuFIhu0E5HW7/
	MrAjZszZ62xD/OjF40YxCMY7604GZXkRBF7mzcutV5j6I3KXZJ4LAEugCcgGTHuf1HQUEcsY9B3
	7r2wPZ07tLdIQGriubxCGORs5Q2u9N3KbDCv4HHNoqIm24kuY8s/Df/jb85I2N1TN6fHqBZZ1Vv
	35aZt9vzpGx3XIjU3b2t1Fq+8GDa5yO3BRHknRI766/TGn+i//vZC1svl/ltktK+mxCHbT/mu9p
	JftXAJDZD4I8by1uWg1paCMcz0Ll97NqW/wxC6miRtVrr2YemrzAWSFU9GVzYDLfi3nTsa/fnkK
	30YW9qwXLqSofyTj8b6YEzl+k33zICSj8q3iUcrYN2sYCKDCrCX7Sbi9BBUc3KQKi97+c71pB8A
	UZTIOhRluU11QviREZDpGVntg6YRPTtKVyr8sczG4sG0ajE7gD57+VbNoHcGHxj4zRF/azwZbDg
	bxLcJbaoi8B8ANB8oIuHbYRJ4+igO5uyWR3I/mO3Mk+fvpWc1vB7HruKGLWG+w7LGLnOFFiEcG3
	GYIORrFpSdufeXypfzpMn9cNcdJDAjFLFdWJJ6PcFdEF9IQS3q2K9Fki04GfkGO8UHGcv6Hl534
	gMItZ8k3kVpJdyOlgbFiNOm3Eq7A=
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2eff:956 with SMTP id a92af1059eb24-1bc0948d9e5mr1012161c88.25.1797499845407;
        Thu, 17 Dec 2026 01:30:45 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm17196531c88.7.2026.12.17.01.30.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 01:30:44 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] btrfs: tree-checker: reject non-dir inode sizes above S64_MAX
Date: Thu, 17 Dec 2026 17:30:35 +0800
Message-Id: <20261217093035.78465-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

check_inode_item() currently skips all validation of the on-disk
btrfs_inode_item::size field.  Because VFS represents inode->i_size
as a signed 64-bit loff_t, any non-directory inode item whose unsigned
64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
btrfs_read_locked_inode().

For a regular file, this directly breaks the buffered write path:
during a buffered write, btrfs_dirty_folio() compares the unsigned
u64 end position with the signed loff_t i_size, converting the negative
i_size to a large unsigned value so i_size is not updated.  A subsequent
call to pagecache_isize_extended() then triggers its signed
WARN_ON(to > inode->i_size):

  WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
  Call Trace:
   btrfs_buffered_write+0xf82/0x15f0
   btrfs_do_write_iter+0x6c2/0x8d0
   btrfs_file_write_iter+0x28/0x30
   vfs_write+0x610/0xee0

More generally, no non-directory inode should carry an on-disk size
that cannot be represented in a nonnegative loff_t.  Reject such inode
items in check_inode_item() with -EUCLEAN while continuing to exempt
directories so legacy filesystems with historical directory i_size
accounting errors remain mountable.

Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
in a freshly created mkfs.btrfs image and recalculating the leaf
CRC32C checksum so metadata csum validation passes: unpatched kernels
reproduce the pagecache_isize_extended() WARNING (3/3), while the
patched kernel rejects the corrupt leaf at read time:

  BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
    slot=4 ino=257, invalid inode size: has 9223372036854775820
    expect [0, 9223372036854775807]

A matching legacy directory underflow image (0xfffffffffffffff0)
continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
selftests pass.

Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changelog:
v2:
- Remove the Fixes tag as suggested by Qu Wenruo.

 fs/btrfs/tree-checker.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index a2aa4013e..70b3fe31d 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
-	/*
-	 * For size and nbytes it's better not to be too strict, as for dir
-	 * item its size/nbytes can easily get wrong, but doesn't affect
-	 * anything in the fs. So here we skip the check.
-	 */
 	mode = btrfs_inode_mode(leaf, iitem);
 	if (unlikely(mode & ~valid_mask)) {
 		inode_item_err(leaf, slot,
@@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
 			btrfs_inode_nlink(leaf, iitem));
 		return -EUCLEAN;
 	}
+	/*
+	 * The on-disk size must fit in a signed loff_t.  Skip directories
+	 * as their size accounting may be incorrect on older filesystems.
+	 * Leave nbytes unchecked for the same compatibility reasons.
+	 */
+	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
+		inode_item_err(leaf, slot,
+			       "invalid inode size: has %llu expect [0, %lld]",
+			       btrfs_inode_size(leaf, iitem), S64_MAX);
+		return -EUCLEAN;
+	}
 	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
 	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
 		inode_item_err(leaf, slot,
-- 
2.53.0

