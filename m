Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215094;
	b=rNuFBHEVa0OugZEq7Y94Hs0AlwXaZGIVenznRQ07H+2YbCjPHKMFRKvB2yHURIDc0nBj
	 c+2MmEM8WwyLGNtekjlgzORtQY2OeEmrCgVXW2MbfrYEdZHVs7mxWseNjjYjvf1UK6BOD
	 RXJ9DEpw9FgIxoXwdfVzWz0eGyWQ0ATw/xM8I8YNt5wNq9qlrZFs224xAmaAXFsMMwfnp
	 gHne4wIM8mMxtRHuG+Dy07JiyYQKFe2/moVcCiOo2iREZVlH507cPp787C/djbyoEL0sx
	 KLq9SeGseHmJKQRpZD9O/pkojBQEoA2Ct55bLPRnzBgVtzu6i0nh+mSW2GmjRdi2nyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
	b=3/9bVyBt672ihvBWMAFFOzV/fOgt5DMzahlPu1DTZ5FKvyhSEaWYKgTkgDOOhO0zUQoI
	 4/i2qE6kb3RhOaqVbpdwuRznGrvwLJ7SVHThNq8LpZuiyRc3KeNHjC6w2lu4PhxE3A83v
	 fWHD3YUNCFfRnck5co/WDZWRKuCd/KJNTac/bQ9tp9yRK4PwdM6WjWDQ8gli3ZUQ4NUuF
	 m/PFaQnw7DwEcSfCMV4ypl5ytaZn41qz4vpJHk8JnLJOcoowr6UEX1BXJYgY/3WhdzDlZ
	 cfAiWMqdldbBsbRGdHkr5lShKzAZRHBC916l2h+MrEFUAyfT9exA1mdKlEU0UDTQcww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UC3t/CO6";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B46A606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B46A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC3t/CO6
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94965745d92so260468485a.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215093; x=1797819893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
        b=UC3t/CO6UyyMcNa5sKvrC+VY9rVM0c57NmjtKFEzwKi3R7mJbLDGOG+MWePik1UQJ1
         +YO0i8JJ1n+kN5XMhr4eaONGBeBr7Z95DDGhGTO7Cw0ebQzpn3vLdDSAXjgLkqdZSbFU
         J/RqJJVuTJfnhBOloVi4bona7Y0Ef0yVYpgL6UrnNgPkTDFznaaU2C/H2gndQI2yoSnK
         Mt9bzxX0DmmsUOg8lPU1TG9b3m2PWvyHlU0ex/SEiaN0ga5gCb7zXDouhLGprpoE5Yg+
         aM+G6wHxPPTZ2INMANGahyP78QnWx5iekzhVdHj08ACfkZPof5Gbzpfe3xNyiUMTJGDd
         jf9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215093; x=1797819893;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
        b=LDyxg/sIYIQmYpox++aIFA2yADqDqdBK20biB10YXXhR0WjqnL31YU4Xoxsv77Mjo1
         MiJAIUV0h+QnPLlnljlOdDY9eQp52a335LZHhdtVMBweNIDoMySK8yb1ei1rTFLxWUe1
         XNvtMrqV4kk1nHR6/6jiHLQ2rVscqPEE85ZWWO8+v315R7YW2hqGFtuudVXQsEwUAnQ/
         Dv81p6KceUBSDxtcAQNkau+xJCrf1crtSW7XTO4qJDdjZOs4p59HUNn9rjAOaR1dhPTr
         uMrycFXdBtqw8X36XERLZMtGko6+68w2KeXihBLeuBntsBsQVtuaLyuiW4c76mBXsKi7
         tDDg==
X-Forwarded-Encrypted: i=1; AL+hErE9QSL+/ykYmfCztx3lfLEl8YtKUMyj1BnpVNpivMuBAN7NfU2/XtzWUOh39VGVzsxJg/BX9BM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPi4jlk5eg+VoZ29JBFG3wZsVk/DMw+bKassI/93WIwWDetr7T
	fTAwVcRcH9sGhSmn1fZSnF15Hy5kxOsqwBr6Ot6vcq3txCj89x3Xt8Pd
X-Gm-Gg: AZFdTZcumA/wvU5Uv3QfKTKdxPnIfS5UBVcOHNuS4s6N/FQFe885k1DkGXP57zazFH3
	C6+dXu0rl/iOeNsgelQ0Z0RkuYVKVUpJwrr8MpHQfB5vGphsXYmcs05bGJLWd2Z4c94KW+ZjpR1
	kB/dwo/wBbywIshAm+piC1dTrclG2OJtZDFupnSclkvPDxLeFCDDHoJYeRPFnzTqkE694BOYCJa
	8V8l4nkuPDs/QtnzhZ9RcJXCslqbLHqn/RfK+XCkGqFnSzOCkWvLOTKXiis8gwC8pSvLXCr32Ny
	RwH/3hu/H8LQEPqpfJigwCWe/mGPyO2ccXMICy+KBpdjJuBOa+qQfTydoEGVaL3qdGX+xcfBI9G
	yFhfUEdwUfWo7ju3l3jTfv8UD9YrOhu0EPCXeAs1t1KofDYj9+g5YFWs/fNRqx9CevTgYL0Mc6I
	OVsim3AHMnWhaLQe+/fVKtSK6zWymIhppP6eWWP9UF6NZQnu4jTt+ffthhweoTnWF8ygxgOaiyu
	FXnDHoJ2y9uZvlZxua0QuEOOgIhCKce5q769ZeGMGhKPG8CZo7p563xD0mxEX9GyVHgvV04mukC
	OyCesGHd9AbmrwAHj4QVi4qv44ZeoM+WABTahLWbEkSKYV0ugaCKb0OR
X-Received: by 2002:a05:620a:172a:b0:94a:9c0:c337 with SMTP id af79cd13be357-94afdea5501mr1109729185a.46.1797215093413;
        Sun, 13 Dec 2026 18:24:53 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c27323c25sm281866485a.22.2026.12.13.18.24.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 18:24:53 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v3 1/3] smb: client: flush dirty pages on writable handle release
Date: Sun, 13 Dec 2026 20:29:55 -0500
Message-ID: <20261214012955.5b695b3a296140d3@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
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

Dirty MAP_SHARED pages can be silently lost on munmap, process exit or
unmount when the writable file descriptor was closed earlier, because
later writeback finds no writable handle and fails with -EBADF. Start
writeback with filemap_flush() in cifs_close() while the writable handle
is still open and the mapping has dirty pages. Each submitted request
pins a writable handle in cifs_begin_writeback() until completion, so
cifs_close() does not wait for it. Using WB_SYNC_NONE avoids waiting on
writeback already in flight, with the known limit that dirty pages can
still be lost when another writeback holds the inode writeback lock or a
folio is already under writeback.

Found, written, and tested with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.10.x: 1d1981b7910c: smb: client: fail writeback sends and reopens fast when the server is gone
Cc: stable@vger.kernel.org # 6.10.x
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v3: filemap_flush() for all callers; v2 2/3 & 3/3 unchanged, not resent.
Base: cifs-fixes 54313633605a (for 3/3); 1/3 needs 1d1981b7910c (v7.4-rc3).
Tested on 54313633605a (arm64 LOCKDEP, ksmbd): mmap exit, munmap, kthread.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0e96ed880..a185ce062 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2032,6 +2032,14 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	/*
+	 * Start best-effort writeback while a writable handle is still open;
+	 * each submitted request pins its own handle until completion.
+	 */
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+		filemap_flush(inode->i_mapping);
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
