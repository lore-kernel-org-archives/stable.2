Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526819;
	b=bdRLwUfUse/NWy63RmOJiz/ZUtPjJpIyjSVAt2r1CUe1PRqJcLV/myqgodmn8Fl2PpgU
	 DOqdHNb6cqt3gTrmDTm/kiWMA9GX/SEGILD/ctTHIFOAXyqbeIj3TABaIraqaTiKq8pQy
	 4P0RaAFIcl7CRC+8QPNZutnfgWpxaDT5bxG2vpVCoBPZzxr/TCjB0ZDIccvpq+NsErKdT
	 wuoE9ZV231JmLKVntzH05sU8NgwOwv02BQugoZ8Xg6IbRxT4F/+ep50xuZhO71CDLtKiX
	 C/D1d0kxRplgn+V2cSr2Ld1Zt0N66QYwviP7+0N4NBGKRxQqNpguqoTCGFSlvtBu01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
	b=Qi0z+xLNh0YVXS0AyXlIETYOO7OyubivDTtRJed3BCSD0V2KFq72EbxRi1OmlaJkij8X
	 jmbRNoonIFcQ9D7kgcfIBPm4uA3QDemDHDdsT4PijS+klDX3yOnQcIG82m9vHNyHkt6pQ
	 S/N9RlBw8/83tkSZfa3p363x6TwOFJAv5F1y4hfM0anFcqTvQ0BjepXVi7IwLGSbOPzPd
	 ABzyhVnX1vScDDYNqc//dONCn8sPP1O5VhtpApkGkfmrlEqL3sq8XLAD86fQ7YUU/Bfir
	 h9mNZRIPvEeerbk5h8VkKr1VyA88HWRQ6ag9pecjMl9+CqtT6ayIWiMzLXx8cgZrUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="DoW1/ltH";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8567A606A6A9
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8567A606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DoW1/ltH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso622076f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526818; x=1798131618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=DoW1/ltHFgEwG3RUOJlQ0pHzAu6hTvEg6P9AUD6MAmwotE3LTRjlIdLAqZYv65CQfN
         SMKlapblIqCnSNx2Hp7F2lZsmUeWbfqRy5lOz7gnjZPKi6qd1fdAIaVWKP64qXWx94P/
         KkG0Sv5NUBk9Z7/XdIUJgnIDXog6DgsIhLckpIpGqkW52azSQQL1kh55iVvBYSXNo42k
         O5WlYgISDssAiYSc4zvkyKk6/g79GlqkxobVDMdm7grWZZYVPrqV28qNOOEExyz2j/lV
         O6A1VNmmYO3aMwPzelAQtnkAyCQQD7fJZtd+fLSjzo0+lthEVL9cv8uL2BBFD47UdhI9
         4vcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526818; x=1798131618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=UAtejwpnd9CltgDNfeI/nI/WQ+JCnCkAm1WNJAe0Oug8L+YPFpUys1dRFYeRj01YZv
         Pmz28h3fWojDgg48+MBJwykEsZ7/nB3NcVtJ0fakCXxVriyvWYhRrwYeD6nJ0+r5hONj
         zbJNBmWoY+h/e+tcwuv8G9f4awQ3UtBJyWOp6bvnn33H+MqnBFy7fC+6EAO8XDqxxr6Q
         XUds7FYF4QfUgi4kCyWlpfdNVq988azyA6mf6fj+5ZQ2r8eRv1/s9BNfArVO/DZDegNq
         8L6aQ4MFolfY3U9uRWxou1cHqkxhSSQB44xQx7iXduh6YVmRtUfOYUl2EAW8DscGuNRg
         9iKQ==
X-Forwarded-Encrypted: i=1; AL+hErF0dAKGCLn148AKsPS9isKFBRD01Eyzme2y/3IZj84Rru1h63psbMc/Zbf6fePcOjZBklBdIkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGELhy1v78zGhpJXoDbxdVXhfy2yuurvz/OKKrYlsuBRkN6Abm3
	TrIRU7qfsh09ERxc6Y2wSFmxwBwHORV5NxhAiaC7FimLj26/0q+UcQudXdta8GWhzco=
X-Gm-Gg: AZFdTZcS30Qmg10Jy8xMLNJKnEAUIJh2k39W6njgwvJCQ5/XP/B3SpWl0MBtuXCDvOy
	WjPmP6SjFZkhu8Leaag/hYz9Ae55np/XcXN99/zUDjQXTheaCKmIvPQCrxgAAFXRoMWenxr117D
	PfAnHJp4tZugZh5pcCwUSdqGV5+Alg0kxQC22062MC1Ncutiad5rcF5c9qkjWSoMg+n89k241WR
	r3Z1sgNx4eIufb4oJEaBGcl3AAB/JupglPXOU2BeMfD45c5YZ8p81UQVwPzVTiYfwl+sO4SxmCf
	I0vrmiAuxZ8EjE7797ogKCcZUnrUkl1RXoC87QXRmujKqy9sLnvlaOQjXoxzPRifSnJXFSOrVHE
	JoW772ja214wZXapgd6snTVg5WFnbF3hOB7K0S8P7S5nvztqHP7c5avYw4nlaJgGVyOSNJ0DlQU
	EugWtt1W3CbRuTAVqZ1Q9nwE/uBPa7GrrNNHAoJhEspklzCiKTOw+lV9CpGJvPQRLaMP1LvByBe
	qdBmZu0is3Bp1S3eJQEd+aOIZ9hTDlu5Ofc4TqRDqS/UZIEGKobHgY2qBQqeGhBPnFjmt+/BGKQ
	zVahS6xbqLuexJL7q53jVu+4v17mkA1It4JCaDZcEX2vO6Vr2EnGkZNiLpnD0qur90LaT7M3Bo5
	MRBzj0M3G3bvlRdZm94EG2VvLqY6e0AOccf4Ks7gCLIZwTook/tXF
X-Received: by 2002:a5d:5f49:0:b0:4ec:124c:4800 with SMTP id ffacd0b85a97d-4ec1b21a29dmr5126944f8f.8.1797526817656;
        Thu, 17 Dec 2026 09:00:17 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 17/43] ceph: don't wait for I_NEW inodes when removing session caps
Date: Thu, 17 Dec 2026 17:59:29 +0100
Message-ID: <20261217165956.2732454-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index 7bd1af393a0e..ccc7ee162fab 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2099,6 +2099,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2115,7 +2116,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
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

