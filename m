Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243840;
	b=MxohRqgMfOaqTAPCdf1uUzK5gWSuJE70CygXyJgHY2bG+vlH6i/aeIiPeffaLJx4LP19
	 IFw/yu7E1+RcF1X+7O69XmX/HxB/qtu0ml2d2AqRm64t30w+poWPiAlPvQfKuee4AWDFd
	 rdy9zROtmT1TRcFf53J6iKN4ilfUQNv+Q4PcjKXf7LeNLZGYSYGLJrSZzDpuPGc0kDaVW
	 e49vEjt9gvdNJVdUVEjyM3SYR23wGiHmfZIjJ5MdT5gEGNe/98UcIom4EIf95tDXCegm3
	 ZpCx7rDsyia9HCzjb9mNOoxLCNGnO+2T5AlWynmB+Cg4V9rdp2jb54aJO7UDnNyyjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
	b=0j7lqRyqDGa+O2T1MuqKE83gfnD15ZUzurcLaNKuHhchLq8qRuKe5ETSEGPo1BUjr035
	 +ho6yag4tAceMuFhLGzCI7JUGltoy6yP+Oi/kGmqkgTppteVwJWs8sBbczZcTr5KDcZxR
	 42seEkc/agLgbnjzzPXYKVM2Lt9ofunhFWJIKloh1UJEwBOkMHpwUy4o4MAaSFJuaoBGV
	 u1S3a9RHsqN7aDwcwgocL6WqDD7HYjXKhaKiycbogvaLqsCkJHnX0UKMsCNleijJ4P12S
	 G08IxjKZSsCJUHx1Cw8pyh9iRlfvcxkrNzwFwMirbYP+WUMgb+SvRSzVWzkYY8sXNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qroelevR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2310B606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2310B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qroelevR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so13132115e9.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243838; x=1797848638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
        b=qroelevRC3WXI6aUjqgVNu4l93C8Jx4xYpMVVAzz/tDqga196j3ADtjrj3a4AGhWE0
         nq6OZYR9k+bCjfZUxIO/nzqL1/5c35Ev82pGfXGKquKHpJVrpPnaBO2fOjmX824Pq/lD
         +7eVhp9AZOeNadOBq16oYvEI8L8TOAA+OezWB/57lCuoXhFpjudwTMEW/0qcxXfxWd6P
         5C1NqePVeY8sUp3+CvLm9dY3LFVPt1CquOm9mtDWr//3p82LhGao1TXSOJmG0tLYokaa
         bhSYaopujgLhl0yd22zVVZ1Q8jHNDzRt4Z2Bw25f3djcOZBC5kwL6Od7OKtW8TCQPm1+
         I7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243838; x=1797848638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
        b=0CZHoe7RD/WKJA/4eBXvnv+C4LPQSmM/kRoZhl1acStYKqrJ8T/9KDrGyum7M6mzL6
         tLJhsdVBSTGroysOwGpxUbWgVwXE4b8deDCnq4jy70xkZbszYRVNdWrYRUnVVRr3u2bf
         Zv8zBEoAfn/+dczS9TdGZNMUKhRpfg8h5hxnnjbro7tRSWli5tH+5XNjXyY4YgiTBgAS
         oQMB7Tcr4Pis2BjQYcgW6XmPPQTIIlwLZiJQJ7JBb/ZJmksR2leKa9O+vlL2A68JTj0X
         aZrmA9L6p5eQBSsm4Oq/pBZSNezTRLF7RvQAWfji10j8xAAT/nIbZhpRdJGq837Y7cwB
         KMnQ==
X-Forwarded-Encrypted: i=1; AL+hErGGmjhZOTr+x+D6KZ5h47Ty46bR9iU5dCpQ34yB1xl/LKV2qHiDR+P5IR6OfUvLhMGN3YOchR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ON15mz/Kd/bJeowMTKxka+8a2ppbAq4NdGAddjEDVpotAULO5
	OdTXgTqgDBNfKUgZ5MKlXLI69qtQ5kCagxAoZUaRQbMSA+xQ4UG/V/mM
X-Gm-Gg: AZFdTZetNHHrwpnBVNAolDebZ2U5bhAOttmJrXKWp0EYItLPQUOvtZphJ4Y5AYrmMYI
	nVjWzblmkuO0brHOafEZs4wmCpGNRIcxWNvO/AcqIrNJv9AQSRcyVFxwOOsz4fWQGlPyUJ0u8FC
	1ZPA/QUpO4Ao2HG55nfcnMnq5l6gIgaXTKndXf/cVB74xa5r3zEyLjIn/TmQhBPPK/tD7hfso9N
	vDkcBcCwxJAz7EAePIwCxy+uNmpmn8AWjQC+tE1uPnRim/tho5qSl0a+EsISPRKMdwwsqL/Bgoc
	28sQtgDG59vCkijI/liLtKE//vS7dC7kyG6XF9Nji6L9tUe4ugaZ1Cm+hDyK/iPlcFy1nGw2tmp
	5oEMFIij+C4gHhdjTsBvELBdAqPjM//lQtse1YBQW86Qe6DrBz9toVvBN3RUmhlOBXRq4a48ELF
	AOaE3qdGXC8G9FtbxUug5M3YSHHkHbiOaCYJru0DFg2c+DPtaC8oeycCecBMY0RDFCiyGjecRnH
	9QQy3V0CRUTu7RrB8TYIstGNsP3Vf4s1644U5hn4+0tEeFp2sU1iAOi6p3zXKBzgVt9j5R/QaI/
	Qj3IJ7LsNyBP3adeD7MeG13Pnvm6qLit5Q8/bE24oMWUwGHNc/RW68lym3oT/pesgVSpAoJBfq/
	4pca6
X-Received: by 2002:a05:600c:314f:b0:4bd:8751:8a4b with SMTP id 5b1f17b1804b1-4bd87519033mr14809425e9.22.1797243837969;
        Mon, 14 Dec 2026 02:23:57 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:23:57 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 1/3] smb: client: clamp SMB1 reparse point buffer to the response length
Date: Mon, 14 Dec 2026 13:23:50 +0300
Message-ID: <20261214102352.73068-1-suruurism@gmail.com>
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

cifs_get_reparse_point_buffer() takes the buffer start from the
server-provided DataOffset and the buffer length from ByteCount.  The
only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
reparse header fits between DataOffset and the end of the response, so a
malicious server can set DataOffset up to 512 and ByteCount up to the
frame length.  parse_reparse_point() then reads up to
DataOffset + ByteCount, running past the received response and up to
~320 bytes past the cifs_request allocation.

This is the remaining gap after commit 56e84c64fc25 ("cifs: Fix
validation of SMB1 query reparse point response") and the subsequent
CVE-2026-98168 fix (5f0306e731e2), which only added the 8-byte header
bound.

Clamp the length to what is actually left in the response so the parser
cannot read beyond it.

Fixes: 56e84c64fc25 ("cifs: Fix validation of SMB1 query reparse point response")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/smb1ops.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c0d0eb0cdd2c5..f525725f1015b 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -1256,9 +1256,18 @@ static struct reparse_data_buffer *cifs_get_reparse_point_buffer(const struct kv
 								 u32 *plen)
 {
 	TRANSACT_IOCTL_RSP *io = rsp_iov->iov_base;
-	*plen = le16_to_cpu(io->ByteCount);
-	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol +
-					      le32_to_cpu(io->DataOffset));
+	u32 offset = le32_to_cpu(io->DataOffset);
+	u32 len = le16_to_cpu(io->ByteCount);
+
+	/*
+	 * ByteCount covers the data area including any padding, so it can be
+	 * larger than what is left after DataOffset in the received response.
+	 * Clamp it so the reparse parser cannot read beyond the response.
+	 */
+	if (offset < rsp_iov->iov_len && len > rsp_iov->iov_len - offset)
+		len = rsp_iov->iov_len - offset;
+	*plen = len;
+	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol + offset);
 }
 
 static bool
