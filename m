Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839571;
	b=vPX5APpRuuNsMMbdjRJKF0BaKAaIYWnUFNIQnQYseX68OHDqKf6D1GLL82qfq0IL28lw
	 E0GghzstFs6QhfjloYU7svD2HQelHwAKCLMlWgecZ1E5aitMm9R4uWOBX6EwPqWPN/1Hh
	 HGPrDSI2grXtT5AsD/zCoHbYg3d/XcZxfvWk1NfpF1yJCRaFZUbZ4oYKyctbxFPzJ0zmQ
	 lHvWWpcoBWO1TeogzUsoMzmIlVDCcoRKGHSj69L6WMqaRpZcCDXRAHX6fWR1gWw8HfcKt
	 Xr2L4wPg/A4973q1vKhxwfu/xRyx10CBHZovs7lWKTEAiCuUso1f6skwvXmmp9B+VaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
	b=F0Eel7Zht5Nzn9DC7d5KAPpBmRCqiGDiXsTo6NrL+QBfybtXRErTBfh0XhLYTC3Y0fjm
	 OUGmkWYceejMV1isZQq4CMQU5yHlQC//HG4pzn0DmtMZ5Tt8QeLNrNIzoajKULHMCIM9O
	 teQl8puT1ogAwSkxKDdLotlAB5IW1bq/1N8E1uEM9pBwTWd+OJw4UKTfIjScjIw5NFGVJ
	 k7Vy5mLq+m409mHGA+AKCbTUK7LnsCXRLNbb7USynLR+ohVYyj4jhIVldoLC5tVBXtQlj
	 ITvy0GJcTrsEavWFiul+9WsdPfRKj78sWE1M6g39DqRCmc+SUbm/VmscfHSVNIq0x/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70900606F893
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70900606F893
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Y7L6fen1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693340f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=Y7L6fen18/yIiiGHceyGQmNZwY9xMcOMc3Lrmb5MRHW43L5OPVzNg2nCYOf3dTi7gk
         nZ7KC7JJLjnrCSj2/xBzh+s5F9UoeV4P/7CFDrTOlfmY2wV5QvTiCH347oij36PF3gDp
         WT3RkAL7tUJLq+0NHiD2dmkmGsp71euOuW0FduB5IC4yCDQc1lCj35o6Gq1kJvyx1ASh
         IKJY5IrnN4eCRspqjdEbHHDeQ8OeuztM85Bd9TNjMZWjNya3m4IREiyXOj2cKvpT9bLP
         b0tv0FCp0YAaj1sPXbvLS/cni63iFYUeDlNsOZ3XeMs6f4bz/4MWgPUJQi6NXADdhcfW
         OIzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnvV8E10C/gPyDFyRbKh1fEK7QpkdZEdoLYGaKw4zFg=;
        b=Zmm2/EQF56qdSHCySVeENtD2lfupbOYONarwTBUfOfSY7G4zstEAswPxver2gH3tBu
         ScIWceRsXjzCPBAEq+i145zemMCrDY8YgD2Qfo3ZDismB4acvOxC2Fr7z+x0/DLcFfyX
         WnPXNcNjOFfRBvO9x7ycsP6X7c/o22JNEHfKMZGqufrHpJvmKoJWXEILz/t4gkF32mbW
         5Ddy3goDBscT5XJKg998BgEBaU2G6GUSojTAt7aRFtsFqHhsOPD3DkJpXM7iVE7Sgos1
         E73JjjWA5hoDM1f0P/L2yOqzmKzKJygxq/WB9E7tHNrTR0nRQDBaGtYPm25SCi67YUog
         q0rQ==
X-Forwarded-Encrypted: i=1; AL+hErETrniMZ4iZKFFFfBtywTACewbcd6UM51wE5yOc8sO7OBnj6/1oct2sFq87L2gv1d37rrytdq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPgqzmwrg+g5SMMZB/Omj8mqlCKZOKpYNFQShAHRKG9UQH8BQq
	08nbRmiIMQ+prRq+/rlh2NPREBya0Fs+LzVWJBXWxobEm5XJnamQhDNZ9Sv80QiffqA=
X-Gm-Gg: AZFdTZeZ5aNVYiXhI2IG2Xe7wq+higBSKzZ+x9m5LEWKYy0gPtkroJS7qLf/394T/tG
	+4MGNFTh8BGkK0IWGRmb/zJwLfwl1iP19BUzrDpKsnRb6ku3JxaqaRpQbAeuIMimfQT2pcLWXxg
	3lzwQIdcF4tE2wM2o8d2ROGfHf8uK401iSHrp6I81ny0Vb+Ay+8EhYCwCzH0oDbnh9G6EGQcoyC
	2+Z5+ImXBJkHgLW4hmxtM5cpHHo8b7+uXep0kSdrDqJqLIguF0qs/nNobK784aAU7800KNqSSvk
	5MW4QKZKZ1qyz8fhMIfbP+oo5Tcu+wPJTtFfys23ZuWQaW31W6cK9VG04eaoXAUSQ4x0Mg7/sOF
	QXO8s5FrVUtekf/rpKIt4uAVkvI2CuEfn2YEHPSaA4RpR+/5K3YbLXNpEguZhVE449RbUQDazX7
	Mexzz7G/tT45oLSVuFIuy7ob5SfVxhn+tYiFYLwJFXeH3pbVRydoqLuvoz7zGciE5deUynl8BLA
	/FrDkKkr9rR34n32qFbPJiKUuDPaOwGqq3JDjKfkxjn+KofzUwojOlUeR4LDduGX6s259oL1Jok
	hDsUT1GvJ/4U51iQ3zWt4bUx1j/TbQRzJZWQzdTrdzHLuXWicIFn8+Lop7ZwvjKPsKMwa+fkLih
	Uu9FUDkFuuvM54TUsPjwJY+wWbhItiFrQga7XyyXl/flzIXq1ujE=
X-Received: by 2002:a05:6000:22c4:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4eee37bf6c0mr9028457f8f.43.1797839569874;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 34/64] ceph: mark a session opening only after allocating its OPEN message
Date: Mon, 21 Dec 2026 08:51:39 +0100
Message-ID: <20261221075220.308494-35-max.kellermann@ionos.com>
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

__open_session() sets the session to OPENING before it allocates the
OPEN message.  If the allocation fails, the session stays OPENING
although no OPEN was sent: the next __open_export_target_session() or
__do_request() for it waits for an OPEN reply that never comes instead
of trying again.

Change the state only once the message is allocated, right before it
is sent.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c1faeb532d14..dedfe575486d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1858,14 +1858,14 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	mstate = ceph_mdsmap_get_state(mdsc->mdsmap, mds);
 	doutc(mdsc->fsc->client, "open_session to mds%d (%s)\n", mds,
 	      ceph_mds_state_name(mstate));
-	session->s_state = CEPH_MDS_SESSION_OPENING;
-	session->s_renew_requested = jiffies;
 
 	/* send connect message */
 	msg = create_session_full_msg(mdsc, CEPH_SESSION_REQUEST_OPEN,
 				      session->s_seq);
 	if (IS_ERR(msg))
 		return PTR_ERR(msg);
+	session->s_state = CEPH_MDS_SESSION_OPENING;
+	session->s_renew_requested = jiffies;
 	ceph_con_send(&session->s_con, msg);
 	return 0;
 }
-- 
2.53.0

