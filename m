Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839571;
	b=j8Ld5ZSx2xi3uZSXIxGbUye8FDHAui/k6lFWRncqzXZCduxqBP8kAsklZbPlpwZOsY4G
	 NhVqtevQMPWRLzJCNgxoM0rd8ohDvzkoAECdpISapKlSI2JYB+m47xMR4TNaaY8LNj7K6
	 UMf/woU/aV9Ha9v3WEItL8GpGhCNAFtoVqSDSVR4KNhSMvkLwarq8C0waH4ilcI0DBbK6
	 iuSGihoNJoPHDgMAVL2uro/BQC9LzqryXLYNz1PVu6b/QbWv+IQGlyNPxKiJpcLLHdzLb
	 Dd1SpdNHzBrneJ7E3qBDLu8Am6bxosurIaOJ8LeACWt+C4xJfKJYM686nLyWWImS5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
	b=N72lmw1ItMOytbYEIYyrAMiZ7z4G4MCoWJ2oV1HrOcfWXDm08CyDZZpLsShw+hcwYCnL
	 C3sQAOeDghqy7xzBv2mlLOxBFrWC8ZJDmOS7W1JYL1eeQzv70fKUdQIB50vIG76lXfezq
	 dIk2glTeES4GHGR/q8aQuEuTw3HlEhlJppzop3bflhJW6pVfi+YMj+gU9G8vSd/B49Sfs
	 zV/TXWEDDxNIdNhfz8uklZUqsXS7BOn1j4ZNC33NZ1XzJk2d+7YU1F+mZPl+pFsK9pYUw
	 qt0wFaTClb2gVElq55fThSInA1QesWGqmtmyVUaIC1LeG5dEk7QH26O00ocI+i4y7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC554606A6A0
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC554606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so677374f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839569; x=1798444369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=CMwVbUzqGq7m4/Ar5fhDkno3LeXuLd219r4jmsoa0Owpy+FF7KEAnIp0kuF7iKwtZo
         Wc4rqxPsaR6VhwPKwEtAPKFFfE6b4jvb3evuxFoywoNml1NfkBYanDhcHIq/eIluT/eg
         MpBTBqlDVQTOtlUvydaXYX5kaoueNKf5j8uaKbUJ0ZcdDQzPHiWeLT6DJv4lPjHEfoWE
         fS+hmYBbD60LJl8mCs+Mh1hs3VbdfXHv4TCHp1Pr/xOGKuerr742yclVHKwrDwljTS88
         e/7HlphC3MTvfhPO3NblyS93QN9fDisK4zZa0XayCpVEzW6c6s60KDzgYVTBPZb8YN8E
         rQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839569; x=1798444369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=JI9rPO8t1RR7IHfux8K1QBro6stf78B5KqBpp/5Iuuz8ChliAeDl0vV3X8Qk6qF/6J
         7jjrJPohuDoWaIB4wN0nj4e2OijCpvptX99XdLa934VsRzSJIx9fDVwvMICEFbW9NvU9
         nNBARFF+Y5eWPUtGLnyEpglOR5LOLbQjEW8sJ0pJu/GBSIyrvAUfjlZKvf88m2DGWIUb
         R5eUXfxQPHEA9Y1QsjxOz5kuIgcIjBOydx9E5gVavi48Bd2fMi+EprRU412ZthYbxiL8
         aGye5C7ZcrzNANjmnNkCw0P9ZxakW64azGOUei214TpB3zdBEHqa+ufnaVUWW1dUdn42
         GhpQ==
X-Forwarded-Encrypted: i=1; AL+hErGdkmn4/y7Gm7P34UwkHIBa2C7lVAkRsG7wHvJYuF6VTgp4AJ6s7lMyaF673W7PuxI39kYByx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBUInDpTPsoMDai0pNaFo89yo1Rpohn6/r+Izfh1oM+RqcaFdR
	s8+eufRTqZMXuDby1lqF/Lyvr8+BapvimBAGMfVZ0ghOoOg/8g2B785r5IzPK4xEgN8=
X-Gm-Gg: AZFdTZffnDrmP9MloJKGEKXU1aUPy05opoH6BPMw3BXBvaF3U+i13y3Ji/l1xWMdzH6
	sWF1FTkX+ESat3sPoGah3D58lVTr8kCCWRdgwuccZ7HyhQwom1veuXN2yaIIlX2H2L/hRJdoZTN
	DuLp+OzGnJ/ozld02RPhHQFdK+ai6CtiVVfTq+2WZizE6UF0Qw9i3fneG9FdABIYohBA/hzIanb
	xi0lIxGiGk/OIf8uuKHtAhmHKJ9u7fIYziyGjqlwt/P0BszlY9Uq6ws+6k1SYGR+jNl5ZIG/YIU
	pClBdAYhtbOuUJ7e6Hwge0cAbMxV9qFoJU9o1DwR++4bmaSU8blQ/WR63D+UHuRn68o2gOZti6Y
	CHIykx7NgSPfnb0EgqryYpzPkdMzYCGOAJzKt63kAw1qMYz60LGJN8TLXpGSSBCKCgNJLKgcykU
	f4B5OR3qnGGe9z8hMaGbwX+HE7mfvcbtvhCD8czzo5mhwzHIaOcQgxpNjeHwJPyeWl4kVJfJKFY
	NnFCv4K/8xeHEURTM61qCAGxo8pi6wAEEgiVYOV645FzUXZeRkHXbyRClqRC++os7D206TGUWfs
	4PgpzGC+fK6gKnUNfMYLma1f579iv9vCTu7doteO6Tv2n8nqKGuzEx/8V+yi6C84HH2hU72Jvk0
	8H6lJ38I+SYWe2feRS/evRgGUgRAVnkUoNxPrs4SNwz/A4E40Sg==
X-Received: by 2002:a05:6000:2005:b0:4ef:a36f:ce5b with SMTP id ffacd0b85a97d-4efa36fd4edmr6696451f8f.15.1797839569169;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 33/64] ceph: add no caps to a shut-down inode
Date: Mon, 21 Dec 2026 08:51:38 +0100
Message-ID: <20261221075220.308494-34-max.kellermann@ionos.com>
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

ceph_inode_shutdown() purges the caps of an inode for good, but a
reply or a cap IMPORT may add a new one afterwards.

Let ceph_add_cap() add no cap to a shut-down inode, as to a session
whose caps were removed.  handle_cap_import() checks for that itself,
also after dropping i_ceph_lock to allocate the cap, and fails the
IMPORT; the caller then queues a cap release, as for an unknown inode.

Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index da1f56e62e5b..c25461042b3e 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -717,8 +717,9 @@ void ceph_add_cap(struct inode *inode,
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		spin_lock(&session->s_cap_lock);
-		/* torn down, see remove_session_caps() */
-		if (session->s_caps_removed) {
+		/* torn down, see remove_session_caps(), or shut down */
+		if (session->s_caps_removed ||
+		    test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
 			spin_unlock(&session->s_cap_lock);
 			return;
 		}
@@ -4712,6 +4713,13 @@ static void handle_cap_import(struct ceph_mds_client *mdsc,
 	doutc(cl, " cap %llx.%llx import from peer %d piseq %u pmseq %u\n",
 	      ceph_vinop(inode), peer, piseq, pmseq);
 retry:
+	/* gets no cap, see ceph_add_cap(); also after dropping the lock */
+	if (test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
+		if (new_cap)
+			ceph_put_cap(mdsc, new_cap);
+		*target_cap = NULL;
+		return;
+	}
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		if (!new_cap) {
@@ -5003,6 +5011,14 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 		spin_lock(&ci->i_ceph_lock);
 		handle_cap_import(mdsc, inode, h, peer, session,
 				  &cap, &extra_info.issued);
+		if (!cap) {
+			spin_unlock(&ci->i_ceph_lock);
+			up_read(&mdsc->snap_rwsem);
+			if (realm)
+				ceph_put_snap_realm(mdsc, realm);
+			do_cap_release = true;
+			goto flush_cap_releases;
+		}
 		handle_cap_grant(inode, session, cap,
 				 h, msg->middle, &extra_info);
 		if (realm)
-- 
2.53.0

