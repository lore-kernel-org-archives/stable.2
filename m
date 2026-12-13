Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196304;
	b=mg3lsaeUZaT0X8aF2VRoiU25wcrs3TXpVg9XsxcLuL8EoU56IQYIicSLZAv3K6SXcyDw
	 l+o9nZmbDyhUmZBc2066+3Xn8Fgs70M95Op6joVlnKypSYpBBV5HsddkZKWuyn6/27RWF
	 WY5N65Zm1YvQQRw0WB05YSJQSBwalNNFGf3aaUr7IUkkpbpTfJZc6FkTp40qHZcA+V0Nl
	 5Y3PcEMZiWJQtsKYy3J8IHlVQV1NRQWkgL9u15LZ9LpvJk1Y1npQLn8PPItIqbTQRB5g+
	 caIQPH5asZB39daEGGf29z44gNs3z1b/ZAioJI+lMitba4sq+rodsC5/nTgShl8rgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
	b=SNODjY2KpNseB7ZY9svv97bX8DbcLiE84RSLYtY0+ErHg2QM12ihXLW/hVZTjVXm2EYY
	 uZI5dHPK5rPPeBdTCqQJMIrQX4XnL82Og7sbBQB7M07VT4sa3QppmyHurkU4wGgXqKCpz
	 m50vHahov+aoG4pQOWP+LZ1iifPoDtL+iNFBpAUHx0svavqW7Dy3CqKmaJt6olkT4b0VX
	 6W88FysV4azPC9ZljL1Abk4SrHIvpSf/hsU3MNmsbM5i3nEhSYM76IDFtq+RGmeh14yWs
	 EMDQ2IfkgsYATVnbehRkc5kAxrIkzC88L6zo8oFk1gRrx8pym1NQRJ557V935lXnSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1pQ5o5O;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F51F60A262C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F51F60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1pQ5o5O
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b067cc4bdso130048785a.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196303; x=1797801103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
        b=P1pQ5o5Of72SJnMscQJPIgiRh4/nXsAAx/Pn0rYAlOM6xeQI27g4IN07ma3xEGDOnL
         u9o6+N3wIs2znuqO+bdumqraS25NCqA/wBl5P1l2O+IXQCAlDVXvc85Ib82fuK6iP8H4
         4GPEaLmHZi23rmKn2JB447NqsEs1w6J+C9yeqoSFNUHdBNP9vKCazcolzee4vm5k1Qjb
         qhxs4Cu1627o92b9wuhv8ll1H+SjsxIsU2fyYYoWyke69vbUKPvSc238qV5J7xKiaNVI
         Ab1gnVhcedIMl9e+ieN8kwS6r3k8Za8HbDKZiEza7DVsUAZ2ZQAGDqFZvW4KGnFh1y4z
         Auyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196303; x=1797801103;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDjqwheh3sV/PJEQ38LDwHmWkV40qpLWrVQvHZCpQuI=;
        b=mYX9Znb8ccKt28sLljbsYqxkdejUN8OG2bbN44h9H94l2EHTJo17/84hAeVgFMLGbW
         d2dale2C1ymwy/uv0U6Lyt8xrqQIp/rESQS2CsBTYPEQIA0SmIxnL6nYyutS5BnIS0N1
         4WAYokqTqgPHicl6YB3QNAFMuJAUYYbRo0015wh3R2yp41lgAIGOn8kj/QNqOB+n7yGU
         qRdtOmwdcq7lIxvCmO1QDpV8HB5jwwoCB53RcAdYnHQK1LAdRC+qthO1KkMmcov+Lz7G
         S32Yfkcx81lzbTwzFWNzZgwpY99xkPwLX65eUSsYGhkFiw5amyjug2CtYRA68rpYiAX+
         kE0A==
X-Forwarded-Encrypted: i=1; AL+hErE414hUAvRXiafYTfAH7qsRhs3bXBKnij9WS38BIC4JF4fvy1y23ugAttC/B+pCDxJ/IcoLME8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KqoQ8dv9Z2n8BF3wsrtaXaD2UVBA8t2ZzuryMivTEtoIxkNmj
	F3hJ96NmBH8eXoeNUF4aMrsLhHXD5ufP4jyGQg70HeF7EfIM+0DrN5yg
X-Gm-Gg: AZFdTZdqTpe4/8lL+9IOxDZZIGkvrUeRlsov68mF2qOQQNSj2KNCUYs/WLFgtBODwBL
	NC/3qkJPLApSFrqJB+wf90No3DlPFL+BDqM3px2YJGYqQy+axN3P9QuniloStnq/4+9yQZMnmWb
	wf9uYR5uMaUlt6Riv4Itx7kG905ZXr3bdS4nJjlr3oAfXPqFD3h70jkOYwK/wez64Whfnpgev72
	42K/LCUmzXKct89gxdZ2qda2Y7tmxTQg+DVTLEjLXgtK4m7Q3dr4JWv6dR2GKqbZZmFNPOokUH8
	7ASDeb8D8wKeycjPBfVIGio2xe8KdcvXAqT/w0j2eR2PxVP92kRXxahBa+SmYSExpoffHnq+x0k
	bvTQZNwRLEa4RIJoXUnA43kp7kPhJh8BqBnY9e/SHK0wzNOB5L6SyBttBaz6MVklz8RZd4hVtve
	1hbwRAvOySFaFeCt001fBDatuQpstK4ejxLXwwJTMdYeZP4LlvzoBmAsqD/5twKhWPYRec2P0y1
	AFQwLkl4HWZP/Xx4q+SkkqFIhXkuv4vHolCGP6LnjhuGANiUXdFfFsb9KbKeBjE7Bny6U8f3xk6
	On0VG9qiKsVAAjqONEYWLV5waYN8LtCoZ6o=
X-Received: by 2002:a05:620a:2a09:b0:949:7069:3fa6 with SMTP id af79cd13be357-94afdf4e560mr910229285a.75.1797196303345;
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c8d42sm229510685a.33.2026.12.13.13.11.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 2/3] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.4b5f4a0aebe34148@gmail.com>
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

On SMB2.1+ mounts with forcemandatorylock, smb21_is_read_op() treats
SMB2_OPLOCK_LEVEL_BATCH (0x09) and SMB2_OPLOCK_LEVEL_NOCHANGE (0x99) as
read-only leases, because both have bit 0 set and bit 2 clear.
cifs_new_fileinfo() and cifs_reopen_file() then drop a granted Batch
oplock, or a lease kept across a NOCHANGE reopen, to no oplock, and all
later I/O on the file goes uncached. Return false for NOCHANGE and for
exclusive or batch oplocks, matching smb21_set_oplock_level().

Found, written, and tested with AI assistance.

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 3bd2476407..0bb6676785 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4609,6 +4609,11 @@ smb2_is_read_op(__u32 oplock)
 static bool
 smb21_is_read_op(__u32 oplock)
 {
+	oplock &= 0xFF;
+	if (oplock == SMB2_OPLOCK_LEVEL_NOCHANGE ||
+	    (oplock & SMB2_OPLOCK_LEVEL_EXCLUSIVE))
+		return false;
+
 	return (oplock & SMB2_LEASE_READ_CACHING_HE) &&
 	       !(oplock & SMB2_LEASE_WRITE_CACHING_HE);
 }
-- 
2.53.0
