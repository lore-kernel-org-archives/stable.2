Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466802;
	b=Vka08AGhy2t/7M+5IYOq++DldJE9HmmzZJMEN55yYTMvrnwWmfuSUJ3AhwvOcIXvXEPk
	 AaOFy+VwB9vClVmOpqHaUY1cAYyZ7eAcDm99p+vUjiK57JkWu0iEvbdoeLfAdXqenxwLA
	 B0FAcalR/7TH5EobBF9weOAUtc/y4+P7dCTZpIL/FPWGySGSwIQ7vaQaSBR4VDoyQSTSF
	 0Zd5J724rDd6TQeha6S52pxGWVc3envJhiM1gFVcNRvSNe6zsTKXZL4+ep+Bt29S6MBkv
	 D9+rFUH2VzyYWQGIO4aK2thiIxgvajyf6EvloHL2MsIlUIssJ5hVjfKpYSHym47k7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466802;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OfXrMvfvl9WvSYs+qa1DfvD162d4CqZH4Pk+A3hx95s=;
	b=F8OhGpUBVDlMRNgXsULhTJV8+SJ+63eCuXisVuw7hhO8wBThACLGbHhEPtkMK6ybSP3I
	 IOvjdDKh9fomBS7w2MlH34Wj0oTSMKQPvFAldFjHaT22xfntavZKneGkkkHrgWQIip/xx
	 zzpWiaikwjuofX6K6OjVw3sG26XrRmjwpXP2rzldYN0W/i8iUSeUd4S1qH0LDvyKSrxQH
	 wCv9uyXIE1THwDvT6jaqBhTL3JWp3QDdN/5Ti4eNrmEiIscQU9iORQ3upwnDox5P00zq9
	 //SjV/E/ytdpk0KH1Jv3HAwfyYSxVe9I1W8VMn6nL8Ajy4fWzOxysHZ2kdb1f0mPXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a9eP8yT8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EFB606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a9eP8yT8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Of
	XrMvfvl9WvSYs+qa1DfvD162d4CqZH4Pk+A3hx95s=; b=a9eP8yT89qpkV8Nqdz
	Lr+xzflcqE6dJwn6A9N0/8C2LegRY6MuzzlT/gkXFY0QAXn88LWKspIum9NJ5ViP
	uvqJiKb1HsuNBybKoHFo+G2tQCGAdybYTE43ty/6BTjg3fHUBk8yjRQ4FgeQC3/5
	wJWj32lR11NXpJfzCU8oE6PfU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXP17bbDJrpLOKRg--.20208S2;
	Mon, 28 Dec 2026 22:06:20 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: reject inline data inodes with blocks
Date: Mon, 28 Dec 2026 14:06:19 +0000
Message-Id: <20261228140619.3605736-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDXP17bbDJrpLOKRg--.20208S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr17Wr17tF47ZFWfXFW3GFg_yoW8GrW3pr
	yUGF1UG398uFy7WFyvyF18XryF93s8CFZ0qa15Krs5AF1DXw48Kr15t345ZF10yrWrZa4j
	vF45uFn7uanxJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5jjgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxy5x2sybNy9cwAA3K

f2fs_sanity_check_inline_data() returns false when an inode marked for
inline data has blocks. The caller interprets false as a successful
sanity check, so the inconsistent inode bypasses the remaining
inline-data validation.

Return true when inode_has_blocks() detects blocks so the caller rejects
the inconsistent inline-data inode. Valid inline-data inodes are
unaffected.

Fixes: c240c87bcd44 ("f2fs: fix to do sanity check on blocks for inline_data inode")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: The supplied QEMU evidence reports that the baseline accepted the
        malformed inline-data inode. With the patch, the guest logged that
        the inode should not have inline_data and rejected the later access
        with EUCLEAN. The log identifies Linux 7.4.0-rc7+ but does not
        record the source commit.

fs/f2fs/inline.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/inline.c b/fs/f2fs/inline.c
index 273b6428c9f9..ffeb0732a339 100644
--- a/fs/f2fs/inline.c
+++ b/fs/f2fs/inline.c
@@ -53,7 +53,7 @@ bool f2fs_sanity_check_inline_data(struct inode *inode, struct f2fs_cached_block
 	if (!f2fs_has_inline_data(inode))
 		return false;
 
 	if (inode_has_blocks(inode, ientry))
-		return false;
+		return true;
 
 	if (!support_inline_data(inode))
 		return true;

