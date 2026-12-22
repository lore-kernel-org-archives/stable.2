Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940072;
	b=UG0xcaGz2c66QjubCz275RAbas2ysnzWKRGJHZq4sKQo65dRhydVGsqvWn3cUxGWBbMh
	 ukBvP0DBbOeIte2ubgkQaA2XEi7NnYTz/VMQzhi7giriZVXwGNFrRR+h8Lk+ix8O8dI8b
	 oey1ksh7HifHQfmedaDKV0RLrxguKu92K9Go621ML357bsVGDUFOvId3XD3+t91o36d+l
	 q2J0fso1gOkThEEyXggLI3qlpeKQmL4j9J36qVJEdCeZs7bHV94Zb/DtE2FhF5XaRU8az
	 L2MfzMSEqqavClBZgLC08Pxv6X/mK9ZOyDAMHl96WmOCQgDEVNFuMQWQeGs8iYfgeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940072;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QlZiiaRahvweldLFxQjmLRR8z5afBjLwa6CnlDXLkD8=;
	b=0jRkPfJ4g9chp4x646mb0ZmctBYBwpl/4K6wShnbxI22Qqv6oDC/nzaI1kibcbln6KWm
	 PuyZlhPKY5ktncGdFRxCFq6dXS2Hm8tbhm1ejrraGO3vv5+m9xZ9IIpKSMCxhZ08JQO0t
	 yWwX1xmSeJQmxEyswFNAyQ/J6/3NCkkwZln1hGCYcNCqPhRWnYczrKV4gSbwNEu9/X+xV
	 O6UCdft8dhAU27c0gpgvpdD4hEFNTs2IYZeFjqp8yV1jzmkVWF8TCrLDtxvpzW9JIHIF9
	 UtR4u0h4VzadATzkAdvWk6bkJNN5/7RRhiH8UWMH3ffk/f4EOTuwtctk7WNz9e7dXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="JumMKS/S";
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7D6606A69B;
	Tue, 22 Dec 2026 11:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7D6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JumMKS/S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797940067; bh=QlZiiaRahvweldLFxQjmLRR8z5afBjLwa6CnlDXLkD8=;
	h=From:To:Cc:Subject:Date;
	b=JumMKS/Suz0d7PYBidhLtSvNbmtkL9m526rVt52KfjuE7l78eZUPv4EoSVYEoGaYw
	 984/sxyWCuQ/isychsGKq4nA6WTSY7sXvIARrnK63mTDGapTTamGrCIfFsGz22W3RO
	 X3newEeIXoNyhIwkdHA6/X8vmCIuiGFy++F1O4Gw=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id BE9B6E86; Tue, 22 Dec 2026 19:47:41 +0800
X-QQ-mid: xmsmtpt1797940061tgjizcwy0
Message-ID: <tencent_E20A3C3B1A458BD0A9A77B832E4E85AB5006@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XY1GaS899LaVhmKqyVOH5mV2GweDHEIol9VrCaefrmoE2LDzcUN
	 2qbdNq8oWSiPhqAeMcH59MC/wFjrNmaPJ7huuVPh5f4BBvgXtJ3E0Y+EKpVdc6nm+/NCIUN4vSAl
	 7MFPZRypW4YxYDJIOW1BE12a1+jmrgqcitNgxb90UhKZ/zuIT9JTOoK99yk/2bvxJT10PvwtYvh/
	 4Tbo9cyUKQOW5NHMQyC/h8m3s9d5+gaUn2EkUV0HCcwNLNKuIRf0OWfAMb58kJMwIVRnel9hxj3c
	 MRAnyt/swqQ8URH8f6yBBprm/HuIKFiPu6HtIVAzWWSZG1haAxF/pHT2KUgO8XTjKZK3BvdnDn/2
	 97Bu9sSKv+NPLECECzALCw6a34Xw8FnoWwifkpwaCLGJqooO31J4s4CPhzzvkScq4ExykGXgFGC5
	 hpCiyyOtOpnw5R/VlvKwV3BwYSiaFz0D532XAbXZ3nIfzecdqACl2790J0cyP9WcSKz6B3+MW1ih
	 PEexrPIYYUF+sBbFgg3onlhvfsuXc8Hifkf8W2HnnUpKy9jK/byTjPMMRTJK0PfrVUDwlg0qMSSU
	 senAGZ7yqWRUhbMzuplYkgN/2AcXBSszRzWADE+6fm6mLwQqq8IU7ZJv5QqdFRL6MUGayE1DU1ki
	 /9BO/PNU7fG+zEWqF/2l+OyjC7F1B8EbE1s5lFVtmsW3ZwK4bLX7fl13GQ8GmgCdHPCtsSRlzP7W
	 zPvETl4QBeeMl8S0KTbYGV/RK1LZLpuMUObD6iHsQ5HC9BE3ogwDnMpc5nBBQPiKlruqJnt3HQR9
	 i0yrKkpCy2U+dEjje/pqoyKi1U0K5VzWKPysApEWJGm2dTMuwXqohV11uMqDoPCsdTOAWK/gFGiy
	 SuXe5sXotycSuhROr5gx5LLjNaIRr6VyQ3axfsQIkZLP40UN5zUvAO/UZUUp5jVnp5OGxaDJsyb+
	 B0E+yRGNAwUO7w2S3ICGI+lE/bTyMXz+GGa+OghkAxXUy67RMpzXPTZmNvAHCs12CTx8wnh+gyG8
	 Pf7VC58s6r6YvMMW+tB5Qx7maXcnZBvdkKLY9udEWz6Hl6h27R/nf+0T9swPvgG9xOCTxzZ0inub
	 gRQV4EbhvMWyHvwltO3JLMzwj/fd5bTcJDOSHSANE64e1KNFo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] fs/ntfs3: avoid 32-bit overflow in index header bounds checks
Date: Tue, 22 Dec 2026 19:47:40 +0800
X-OQ-MSGID: <20261222114740.47440-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In ntfs_read_hdr() and ntfs_dir_count(), the initial entry offset off is
loaded directly from the on-disk u32 field hdr->de_off (which
indx_get_root() does not validate) and checked using:

    off + sizeof(struct NTFS_DE) > end   /* ntfs_read_hdr() */
    off + sizeof(struct NTFS_DE) <= end  /* ntfs_dir_count() */

Similarly, indx_get_root() validates the on-disk root->ihdr.used field
using:

    offsetof(struct INDEX_ROOT, ihdr) + le32_to_cpu(root->ihdr.used) >
        le32_to_cpu(a->res.data_size)

On 32-bit architectures where size_t is 32 bits, a corrupted disk image
with hdr->de_off or root->ihdr.used >= 0xfffffff0 wraps the addition
modulo 2^32 to a small value <= end (or <= data_size), bypassing the
bounds check and leading to out-of-bounds reads via Add2Ptr(hdr, off).
In ntfs_read_hdr() and ntfs_dir_count(), off + e_size > end can also
wrap in 32-bit u32 arithmetic.

Validate off <= end and compare against end - off in ntfs_read_hdr() and
ntfs_dir_count(), and compare root->ihdr.used against
le32_to_cpu(a->res.data_size) - offsetof(struct INDEX_ROOT, ihdr) in
indx_get_root() (resident_data_ex() already guarantees data_size >=
sizeof(struct INDEX_ROOT)).

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Fixes: 08e8cf5f2d9e ("fs/ntfs3: Add length check in indx_get_root")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/ntfs3/dir.c   | 9 +++++----
 fs/ntfs3/index.c | 5 +++--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index 7ee1a5d4189e..deaddf91a194 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -420,12 +420,12 @@ static int ntfs_read_hdr(struct ntfs_sb_info *sbi, struct ntfs_inode *ni,
 	u32 off = le32_to_cpu(hdr->de_off);
 
 	for (;; off += e_size) {
-		if (off + sizeof(struct NTFS_DE) > end)
+		if (off > end || end - off < sizeof(struct NTFS_DE))
 			return -EINVAL;
 
 		e = Add2Ptr(hdr, off);
 		e_size = le16_to_cpu(e->size);
-		if (e_size < sizeof(struct NTFS_DE) || off + e_size > end)
+		if (e_size < sizeof(struct NTFS_DE) || e_size > end - off)
 			return -EINVAL;
 
 		if (de_is_last(e))
@@ -689,11 +689,12 @@ static int ntfs_dir_count(struct inode *dir, bool *is_empty, size_t *dirs,
 		end = le32_to_cpu(hdr->used);
 		off = le32_to_cpu(hdr->de_off);
 
-		for (; off + sizeof(struct NTFS_DE) <= end; off += e_size) {
+		for (; off <= end && end - off >= sizeof(struct NTFS_DE);
+		     off += e_size) {
 			e = Add2Ptr(hdr, off);
 			e_size = le16_to_cpu(e->size);
 			if (e_size < sizeof(struct NTFS_DE) ||
-			    off + e_size > end) {
+			    e_size > end - off) {
 				/* Looks like corruption. */
 				break;
 			}
diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index c06b36760448..1a3b931e0ede 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -1045,8 +1045,9 @@ struct INDEX_ROOT *indx_get_root(struct ntfs_index *indx, struct ntfs_inode *ni,
 
 	/* length check */
 	if (root &&
-	    offsetof(struct INDEX_ROOT, ihdr) + le32_to_cpu(root->ihdr.used) >
-		    le32_to_cpu(a->res.data_size)) {
+	    le32_to_cpu(root->ihdr.used) >
+		    le32_to_cpu(a->res.data_size) -
+			    offsetof(struct INDEX_ROOT, ihdr)) {
 		return NULL;
 	}
 
-- 
2.43.0

