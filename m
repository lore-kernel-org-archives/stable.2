Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593201;
	b=XiN/R/tdQiJBbCQEhcCQaw7J8qwNGDFvMKzPEPEW7VlYJk85RttIQTxtuKr5DJ/8+2FN
	 Ok8KhpNgJRkrPowiRDtvQl8SZNOJE5fdqN/uPo3zFlDNEJURnndV1MDpBmhJtJ7xAHzP8
	 ivC36aJJtWMAN+Eqi/4H2W8ddY6i5fGsX2tJlLTk5nCdhRmiKNmd87DkHdRUHDRHXYErE
	 6lAsIaXDJN7fXXmGFZYTCfur/7iub55i+9dSDvhiIuJ5KDnHaNGqPIAhfmBnBc4iRi3uJ
	 ULDfQOPgwgHlu6C2SmnEsIbDbcRZmXHCLB6pKYiR4LKI7nDC9JNaQRv7oCe7pg2F/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
	b=C9TRAXxOPiHPYLyi7M5WcCkuHKmXpVIAO2897NJ3zlU0bBLl5JnCPdoCbD3bwVEHzAJp
	 osWt4/NCBUw8O8QU0Ms3ntrUy3/a1/0RdRhZQycOAId8O4TNfp7Hg7e5s0UccS62EG6rZ
	 ZLQ8W31SlpT40K0r+zibFDHRRbcvKZvGXNZ/ryYuv4gtNErPfRZjQdZOzlPnQMcEDf0C+
	 yF2x4gG1O2U8UxPRj1t4YaawhN04/0iEBYyhWgHn+6kraNy50Paq64BO1HcKq+jeOjkGw
	 OcMt1O43Kwd1f2LpnSPepGPsvvV7XB9Gte2k4GzRuTjISg0Wy8gY4oCQQKHc2moSs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OitZAFHn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F2A606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OitZAFHn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso15687225e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593199; x=1798197999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
        b=OitZAFHnOzYJ83r0rhFvinbForjh5FMqqasR0oS8xDeU+g5ol4sqE+iJoAIUvS473S
         xpw5rfPx0pWEae0BzeFjnnKZGPKqc0x2fx877xxTGVUOJmvQNvc1pTYPERX6c+QY+pKm
         v3ebgfP9idCVlSOdBzXbKn1RXhqujpedmMv9tyz9Xn298G4GBtOmlRrkS7AfPClEfKXh
         XQKOnQ4B7KDTIBHtkfzhE1/JjMyQ7UNsDybzZy3j20ZEnZ/yy5Jh+fTmpbZyDPkFIL63
         kIILWYoWQ+oEGATupLjBrmft18XeRckZuT80tA0s+4nVOIBPFCamQnnW2Csg32GPot9q
         vKwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593199; x=1798197999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
        b=h8A2uBvTsz3byCa3K0rM5iEtkxXVYZEzgGVkvagCOhzuwRPjGzM1045a53fu7zylNG
         cV7LZfhMvh/1goro4ZWmUOH5Hcl4aBvzXw0H6YPGO4CP3/yvFX3zmvrV33XvtJGnvHAk
         N/5vliiP2IawKQxdBbjUgjD6q8pBw22EdKwBwOENPBwlaViougqL45oijabOcDvXEoMG
         NpPEoSvfnJi03RUmEeKYGr2V5HFiOoUvvY8gvMJgXOZmqXqfHHmPEtC6DAl44v0Kv4PF
         AmTI1oIqSBkwAu6XXPZGaz9wmpxyVmuP5E7V011XCIzgurWqMKVSh4Kc2HHKkhQXLTn7
         IKpw==
X-Forwarded-Encrypted: i=1; AL+hErHEFASaNLM2XO6JwWwvlfLi+tX11/qu6G1vE3eliBv1pdk8n7G2mGjcyeFTiB4P/wLfcFaxuDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9KaICCHOHJkr1MkR9Guwp9732VuciMNlDtj/2azJQKqPMkC5N
	BlF3/DQV3JbQBIt94RmjM2gk1RkqLEPjRqrCQxdPp77KnRzq4UfF2L1f
X-Gm-Gg: AZFdTZeOTM/8wqe/Nx0i40IbITxrwQsOhwJmHHcqegoqqGigtef0U+/hkf33CxvzFuz
	Cy2ymNvWL5eKDUdaLchEAZ+A7SiZhcroWIFaV0kaHf4vo3f47Mjlm8MRb8hx1D97mTwibSXpuXi
	PpToFDooiRLj/OAqheM3VRyPGgPu1PqxJPQo2LTOdMObI7sBdRy4iXOi/QSKd8nwAnbRfxgDosy
	9ftDwEzMmWm2uTJdwFJmGZCSUpoVnLylzLVF3w8YV0zFPW/a3qizCjeDNBH9Pou5KjbXd7QX8cl
	wEYktDs6YTP359B1KkmgD79PeBUczkiDFomJyM0ZorxqxzTcE3PLYlqeARyGdBRCOcyLW+KdpzI
	j+cSsgLLb5c36tRCHZo8r2gWso+qzazj8A5G8w0Pzj8/GQNWwVdnffgu44k5v2kxegEHNHKLui9
	sYJl3sZdFT+QUVrwgYY5gxMXY5+oI5TT6k2Z8ZhpD0+lAbdklmeDBU6PYue6jHUiyf+HztIqxuf
	XOVa+hliZfH9UYrlyHwXPHf7thXzzZBrGtZFTnkhNDqS5IlXUOpIQmdCbTrhdiroAtBvECYfW2J
	TddqlEdGuGkms7XdiVx/Rqrxc+hICO/QIBwNBsgJvUhkqrPwTqFvEZGIgP2EtZdhs0QRQbPswwb
	7jEu37y/XKLvpJnIHS7Gkth4C1VLGTvZDDg==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bd9e0b4076mr95540915e9.11.1797593198886;
        Fri, 18 Dec 2026 03:26:38 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm260730465e9.3.2026.12.18.03.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:26:38 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: linux-unionfs@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ovl: reject file handles with len below the header size
Date: Fri, 18 Dec 2026 12:26:37 +0100
Message-ID: <20261218112637.4011064-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Chris Mason <mason@kernel.org>

Decoding an overlay file handle whose len is smaller than its header
can cause out-of-bounds reads in ->fh_to_dentry() of the layer's fs.

fb->len is the size of the header plus the real fid, and it comes from
an exported file handle, an xattr or the name of an index entry.
ovl_decode_real_fh() subtracts the header from it, so it can't be
smaller than the header. But ovl_check_fb_len() only checks len against
the size of the buffer, and btrfs, ceph and nilfs2 compare the negative
fh_len that they get with a size_t:

    ovl_decode_real_fh()
      bytes = fb.len - offsetof(struct ovl_fb, fid)  = 20 - 21 = -1
      exportfs_decode_fh(.., bytes >> 2, ..)         fh_len    = -1
        ceph_fh_to_dentry()
          fh_len < sizeof(*fh) / BYTES_PER_U32       false
          __fh_to_dentry(sb, fh->ino)                past the buffer

The fix used here is to treat a len below the header size as an invalid
file handle.

An index entry now fails the mount if its name, or the origin xattr
that it is verified against, has such a len. It was kept or cleaned up
as stale before. overlayfs never writes such a len.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/namei.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf60254888a0..ea406a47eafd3 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -96,7 +96,8 @@ static int ovl_acceptable(void *ctx, struct dentry *dentry)
  */
 int ovl_check_fb_len(struct ovl_fb *fb, int fb_len)
 {
-	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len)
+	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len ||
+	    fb->len < sizeof(struct ovl_fb))
 		return -EINVAL;
 
 	if (fb->magic != OVL_FH_MAGIC)
-- 
2.56.1

