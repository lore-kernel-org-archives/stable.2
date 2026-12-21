Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839577;
	b=c+8x4+LKuTc5FiM1NnY7j3M+byy3fz5LE6e8lNxIhSxOEncLYMwLTMsOHr6XA5zOeHEA
	 3EeaoKSxN7f6/g+qoPCdT9AxWFR0T6OmjcrcrKpCR4QM92yLx1iiAjhGYq7MPhk1yEiBH
	 NLbhKcUYFyjReZfimsQagFAZSGs5Vn7pPjA2rKEK+8+7PFqlPA99U1E6bPJEFaJWi/UnU
	 ZwnLn0ioRJ5o1XTUHsos0pU6yGXdVTEYBYdq+70rWuWs4Qf23O5p35GQHROJGtd0JNxqP
	 bKfkoXqN/4Lr2IepXmCE8Pqc5bVUc8txX47VKQPff3csl9kQ0rmtlfDDgq8txCjaPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
	b=khdj1k2kL+NNfyL61VnhsnnLBqrNnweg5B99CG9Ntz8rQoKNyiqdSkV7BJR5fd5kWNv5
	 9RacHOAkigUnmYwyi2Vn+rLdgFFLZtxTHuXJx/4jpmUbbdVQ3QlBqpBMZmktNq3JpeUvn
	 M3bAssPNW5rEbnchB8wTVDdcyngjbhGG/0WSqlV2kYbJPzpfeUWbTDgPb9Sa7bGuYUke6
	 MzBdguBkmubIPhf6NoApyWq19O/2fxP47ejZ9p0dUkJTY00Tcc3PfayvpuqniYPs3D6P+
	 Z8cwQvi2TS8MnOgvcHLRa7LUoHxVMTjBjX5p5Bxb7bc1yOV1MEK/NeHtnQg8ezlmfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775936071C1E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775936071C1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1479396f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839576; x=1798444376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=F4YxZWY8xjza61IMcmIFXywuAPXDPn5qhUe3paVGSsgWhV7Skbd00kwXnPKlZnymeS
         RX/tGYCPadc1TOT1unWdwCoGC7Zjqtsv3fImvPQsjxINWIgi+GEPgSp3EI54EdhVFs10
         bgBlBwxVk86zHZwSIYEcKndJURpWvUGmWSecwvUQlDGw0VPXTCL9Bqpi0igK23d4BRkK
         QOxAdI42ohi3zlcTM8WdSwqsFQp+N09H1xCuxyl+27QgkbUiDNLZPhQ1LomgZPpaXLik
         /D9bBrEPD6XghReNsp1fs6Q5c5ue5bA/FLDkMiL8xb6Ga88i9T5TCkc19smbhERpWUd3
         TSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839576; x=1798444376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=T6sYt5nSUa/qTt1PyH9bs9xzIlwxrusqcF3BUxCHbK4Zo7UxCUJSll/3lUw05dE36b
         20VLs4fbxcKkpASDN1rkyG1WUY7zrcWc4rs0OzB36T5dGIW66XF9Nd/FTg/bNKYYHgyU
         WNcOeltPEIoLJKoQfxG0wZqttfGluToQx7CGi87Q87XU9FaiXn6H8HZpQnoSzucXoIIN
         i5VRUvY6y5sibXaIOrOMxSzwddeUfarU8YvGUQbvJ4gi9o/6pdcpUedjgBrSwG92A7Q3
         +Z7Bm6J+HkHTtiA1xusKkIUK/6/3KiYmruoSH0JFmuwaax6tiDZ6UgGMOTtIvGdYgUiI
         xQTQ==
X-Forwarded-Encrypted: i=1; AL+hErHnz2cVQLa6XzO+/kJUl0ksuHU19QWdlFJA5CMXmfE63zaNaqbGs3i+MjIzv4zBiyJ7X5gsb0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQT7fXSfKYZh2I6r9udkhV7aVkh24pcleujbx8aEF0acqNSGKy
	badVn1cjuXWKjtncvTXP9MSza3LCRmB6tmsBqzWO5BHze8QayaLOSspSiVpl1DUWHI0=
X-Gm-Gg: AZFdTZezKwrAn4sHLfbvOi/CFp6cmQnIU8c3wL2nSJn0+2wa/3l+nSjb555uGfmVGm8
	fhkj4NMm/6YqMy5nv10vgMZrmnYZ03Znftjs7owJX/22+G1mqp/hm9wTJYhVbPfX+NJqdXsfnQs
	h+Ldjw8qJnzNL0mSwnyMEzFboQPahHRaWhRm7wHYymOkcDB/pvlmJeCatvhsZAtDR8B7yhIZWGo
	n94W5pFt82dpDiCxSO1y8Vgnq8JlxsdI6XMpzzHvZpeVlUPvtVPfci0Ky48bzEWoJhJphkJ1uDM
	wlzdT1q/VsxwSKskuL2UMJWjmKz58TZdHv9wZv6D4eccAg4FegGahLur2Szy7C3C1Bt23zqU2uz
	0a1TlRtH5WFfLj8S5fnFmtF+DDAd0R4+5t0YF1zG9rEWP8EKJgjZqxhKWs3MhnTVblwN+9LhXJ6
	SfgPiCebxIH7Tmjy9rmAf5dgjktak5HVGRNuiW9m9a5gKaJH4trnGnpeMZ0W44fsqeAYJiqxUqW
	5m9u6SJ32b08RH5xNGvjYZK6VW5slPgQGKPGegADmC5f/IGYYz+zqnTDrrGAJuJN9q+e/MBXPhg
	Dis4W3cPxoUUxBoiH2tGXWg/eoqkW+j0i0ahBjkhc9BHcE2OFoXsybLIV0d8Lvs7IhxSxgPM5yc
	beAauWw9MJPYW39Hmu9t1k1nH0BnKNKPycuCiHcmVjA/f2ZAg/A==
X-Received: by 2002:a05:6000:4312:b0:4ee:6f64:b391 with SMTP id ffacd0b85a97d-4eef7b51876mr10170085f8f.53.1797839576133;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 43/64] ceph: fail async creates whose session was torn down
Date: Mon, 21 Dec 2026 08:51:48 +0100
Message-ID: <20261221075220.308494-44-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b8d1b1c4d737..6083f730f397 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

