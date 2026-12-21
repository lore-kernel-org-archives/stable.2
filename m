Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839566;
	b=cIUbhFoELsrNPJK52mBIRsdHpotDyAWH9GaC7XnNg0oX3+YIRBA2IP2xaxkQrhzTyAPA
	 D5qC7nsGOjhc1DcPwrN7L03oCCvRasnI1LfC8/6joShYFlQEbxfaLEQyfUzzdidOxwuXX
	 50NP24fZnhwfZ39eBjg73uhh0cGCXKSbviKweMKEV9FicLPpDRdFdmXjnI7vHzCZHPIlQ
	 DWSjSMabgZ04a6xEOA7+/ifyHNB4vwG0uxq5h6pSe5f4vpvEH9g50BbxrOxUQhyqfTYUY
	 FuTH8UhZte2iqGJUycTqdJHd70xkgJNngJLFLcEYAVYfwaLwQGR/norX6n17sMdnD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
	b=5N1rz91yfkrTiiU/si7Vs7LGK7T2VcRf1GPcZoZLY29i7ayQMzKjynI2aFROzTWzF33x
	 PW0Ym96fshM4Lk+2S4YKOKKaSmGr5xfKrf0cfCScgHu2/s491ICN9hizgbMsli5XDwRl/
	 X9f7e8NUZjG07fYOJR3lHGHy3d5dffzakFV9I7WkszjWtTy2ynVLV0pcEYQCE3OEYk58P
	 79duxBkm/vqLvSiJj4l6+BwPOW+ZGMDKFOEEqnWF1ZwxyXY+gJMm1+Mh9Z4cM/a7j5p+6
	 1MjJvrM3MR8OR/tiXKD9Cfk7UOc2AtfpUbL+nyPdn1xIhSe3e9UCTx4J7JxNVYqNXVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="aEA/JA19";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC5B606D369
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC5B606D369
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aEA/JA19
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so417780f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=aEA/JA19PwlTczb9OQ3Y80ZATd6gJ79TFi8V4aOal4RuQYDZuVaIIAGHTfIQnwbKyQ
         zhbVmmoHyg7eZh9Y5zQiPBy/AdIC93XJip0nJ0iRYWxRIuiTnJBxrlJUKhRMGpz6M/63
         kOfA9gLwfdrybDLnNgvGed2iNIxdgYIfRp99JD7jNuGZX2fnN4E0xYREb8CepTXmH1bg
         LejCq/musGnos1D8TVm+d/7V5vqm+I/WmZ1RVvecF9XZ/PcSCMPzOT6+974o64YWupEu
         vBZ/UHj2C6jv0CB5qZ7rigJUSFk6pBCBXCLe0E7DUdi79fA8Ir+zzsBtJdiFFLrQqvrb
         U6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=uWyrUv2ucdgYGwSeqyu5LdxcZwBwpdKos25vYlIEEXqVz5eSlCmLltbOp0m1gbdSZh
         LRKYNcuwIIl7z925Xry9JQX9/N2SbiIduzrRt1FPwdeUy0uETNXhrf9/Z75thfUQCJJ1
         WFqEIRYu/ODid+5uLZwj0hXZl4yMQsgBSEgyaZpjn/cPhl3Lr3ZyY0fHAmrzkM7Z/F+9
         vBc0NnqpMyW17chX/wTmRuQa8oDF0Rhoq5I0LMsXs+3lI/lFJLS4Sgze0c1lGLa7ScdJ
         b68yaQiPsBGerY4C+swFoUZaI3phrzJt89yWcTHQrkC6JnbFkMYsy3piGNKDTuXHlC6U
         9IEA==
X-Forwarded-Encrypted: i=1; AL+hErFL6Mr7UxySgv+RVslxeLD01o4l5DD28qZGf56cUEAlIKFsxr+iKckbqdwuGGU9HWoJrqYpoW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcNenBPoLA7oSZsJ1biSBnxENatbHXYhwue03+z/WM/BXbtU6a
	RgA4GhLq7OZwNV53g+YhlNS/wBJX2pcNcpddJTWttsLDyeghHhYqZPImivg5xH8qwy5cHZoODvr
	QrSY+wKo=
X-Gm-Gg: AZFdTZc5RgjDSWAElVGz4N818JzZ7A64mhr62u+LGY2i6c+E2cizBeL16T5ooxz4P1d
	y+Qt5DrjvwkI39e8Fm20SwG/FJxoAV7tvRJ/LQqIMtTYwecNhpDACnnSWcQOts3N+7XcUXiygzc
	7ByDIrU7AiOh7slXBZJkfgnGMfZlB7h973JZSdQECdmyyoLfa+VdgjMhRsWLZEWcXLLJ4YAi7m9
	J0OegP/0Dnrw8kulIC4JQZutWe/e1c/eIEAD51l+ZF969vpRX0g3jxUQzZrH24HNW+XQoNOekDp
	1pDA1Zeh40L1x6fVxvwKuASYUCRDegwCV/WCE5sdwQ39h33QPUkeZ1bDWkbLDymbtUp+77wkwPa
	OImByTXpygQ03HLmHwncQMoBBbTpepEqT/JdQbhhd05He5ZyJUWP1pwTjeZ72Us5sWhoCi8GczV
	WBFrA/tgqtFgmVJYSb3ULcb5i/O/UvR7W/emmLowaGnDRrfrB/tUJ5RDRVBFuQBluXhufl6pta3
	sQYh+WSUip+TwA9fMS/WIufKs9jfMm62Fqt+COsHL7mmwbEPN3i1l9V5cFdPSfJuzo4nIOF4MLk
	vQyPsh5YufHriS/ySDOMdoBOUBAgjG/hlRqpadUKoH+z1H+rkjOykCWK7kDWryU+a5kbPslQbqt
	saUiECZQx3C7cQQstjKXVsHvtyu6cGMRqvh6ArNtAwR0KahvjnQ==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10176964f8f.6.1797839564378;
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 26/64] ceph: don't wait for I_NEW inodes when removing session caps
Date: Mon, 21 Dec 2026 08:51:31 +0100
Message-ID: <20261221075220.308494-27-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4f6bdb8935a8..39688c5f22a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2117,6 +2117,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2133,7 +2134,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0

