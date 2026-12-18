Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596769;
	b=XzPA3zByKqWh98OW46xQHOIYC2jU/zSaDNWo1zYtO3rOYCeKP9CKHu8ky5CZ0Sw3jPUq
	 ro19IpVNZRd3iUWf11awbZeRfPaE8dLzmsCvQV7dPEPx6OizN/1dMBPg8Ntt1eKJFcn91
	 81tofQPdnuTeAMNzrVdUgtocv15LcXqvy1kdxjXH/I27eUIuTwfRE91ig9oWmDUKQHgIj
	 pv/ZxpOEHe9O4xPwOv8u1Tb/nf7N3Hxph/u8Ellyo1fgsX+zpHPuE25AO3r9nNUm0DJ6d
	 BAw3DCxKWqBdZ+4Xi649DZ/MBVAwc07nUNbX1uhhDIk1zzuwj7AKkUfmtWUEKtIRaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=fFkPUAtSR5RHAbExJEA5ZHgwtuqIdYNMm/cUnm22ks1U3fYQPymPPTpRysVsN0u5yTNj
	 lHAtXGPSCksjFA8zqskcSD3kmzdlIhnAmVcE7Ep5RK40fEiEGqiVKwcmy61iMUMgKklO8
	 7Y/pNlPwtmfE4dqbp6aOWZhF7RsKHOLibQY7r41QGQlTXjuYAHKjzwjfXLEpPDuhw3LHf
	 NeyxYT865lsdFSX3wz7KNHhCGBxtWB5DqrgsmbhfykiAuTzgQego0wVkL93eDTEtJF85+
	 oy97gv3TLZ3CEKnkHrcdBVwGMdHQIStP5pUgFxZ3xJ8xAc0sAm9NM6gDYofMcV/zP5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="S/ieHKK/";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2C3607335F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2C3607335F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=S/ieHKK/
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso453761f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596768; x=1798201568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=S/ieHKK/1/914I1P8pbUSrqQLk+2sYuhmHAWPgejPKJuEtuuUuCsQD9NApNDBqFU9r
         HLGxwJMYt3zhRzo1ecHg6xEvTEeRan8QR/Rua5Yc5QbJlEA8KALeigwXQZvlGaJciLnO
         sb/lireNrt4CUeFhLC2n2m97fNuJJAEBMrFDE20iF2iW/Sp/gihUhMTSrLQANaTMHeC5
         5teWOilU908wMXYJB0G7UbAts1MYaT43yz8KJ7yewlefi842wnq8aWWHrnEOzsEBEAwN
         2mdJ3w8oxMhm2raO0kR6IB53Uol44rNH7AKv9kvmHbx5JNT7Rs691ZyDJbj6jSVr6QlP
         IeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596768; x=1798201568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=rLXEiOAn/F7WW6ZLs8fUePcivpvSV3GvX/2hjH9RTrrqSgBESwF7V3T4rin3u+8U1I
         db5+uNlV+cBlkQoNxji6X7Q47hc/ZD37+Wp+RlUOkwip1NlvGhIJXDDdbZuCxpVlHzp5
         E4wTx+hvqRmEbQu2I3pFUFP8FE2VmsicTBYqHs44pBHMnnyI2JG5GEMPiK962WjvA3gq
         pafrPFUe11CqU2HSJWbhuRiUBQ9Ki4uAzEZf3nDsKi8ivJuvQF6ATOx3xqFAerJ6vlBy
         o3rsCcF+8cMmkFzXBO6YGURa2EVTvdjhwYlM6nc/RU7OCN9QGMJMmGH0VVKEuw5ZWm3B
         8Q5w==
X-Forwarded-Encrypted: i=1; AL+hErH6NpYjXKF3bW6oD0D3RCpY6x6VN0rJKM1klp4xwwrqk0j2/GwCAd8roqmcxS8A5Tb0tWP4CEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjk96hKC/KGho5qsxYCGb+xi7s6kBzZiysgl5HqhNYiUySt9Ei
	5lQ+8zZbqAc71NTL3vIbbGPKxjWkG5gNbWJh1AbP4nGunbOw/mwjj7aYgvnztCnKHegn4Yeci03
	iuIH6XSA=
X-Gm-Gg: AZFdTZebxGq3Zsqxx7R1gQjqvClx9LSP5Ir8R3R5/i0mFxuHoFiKYaQntttO2lAkYPG
	CYq1T+bfdikuGZjq/l3zRaz8hgsjof/VE0K/VEbsWyYvUMMhVBlgybJ+kWeIuxhr08wrJyLrVFB
	XzYWAbz18CG8dNNLn5eJTMUgNUpczlu3E4W4c8rkFGI5Mo+h7ToJaSrJSlTxQQJL3nq7OvRa/z9
	whvjnMs+Dx8sfdOSfyhbJ0af6OtrLPwk18CahN0iAA8TqEHNI4TODMI96mHfhRaE9afhVrNsMk4
	F9QqVbyP5rs5cMYB/wloHZLamfSu++SzPuG6C7Gdz674ed+T/6OE8ubss5ZYFfCqoc5i1vGPT0v
	cvHbisiGxe4w0J3cafakSjtO323VbtBmK3vG7mw6Xm5GiJGvPpIxnc2NaKFqB+nZ5Obd7W4izw/
	gpER43JOA0x1xEHkVH7sCDxrcljrURmZTwJ7b0RXY37d6j40uaoIxCj2eljMNTxyvm2MKSkldk1
	9jCD98yuXfcef6P4sODUuKhqrh5aN30gOmM8Hm+EVx90B3Tde+57u/iiWPssXwJoWlU7pRKS5co
	Km76bBGwQ8/TyYA2yMrqqNyeNC/nIxTfPNqg6e9CNewASDtACRaOKTy/XSrAbNqVP3vYQHQuqQ8
	8uGm7ob/+Wnu04bPpXnldPNiM9PuE1fFp0orb9U9ErcP+0TI4ehpO
X-Received: by 2002:a05:600c:c4a7:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd9e12a8d4mr80923445e9.16.1797596767853;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 49/51] ceph: fence the client if a split realm cannot be created
Date: Fri, 18 Dec 2026 13:25:23 +0100
Message-ID: <20261218122526.3429257-50-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

