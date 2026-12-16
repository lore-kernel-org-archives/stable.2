Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=kB6dBZHNPttcI7WIXZupTT0O5PKOd4CTJ6aUS/z8KzofwZkLC/qRb25DfBoZqUj9A4Th
	 UWeFVrCNpBcvv1uZG+RkchuTY1r4KIhPzTBG1StfgvrG1IZSD3eGUCXJvaTZIxfxN11Pl
	 /07Npli4y+xUelI4HofDfP4o5DYfupF7h3DESExuxXCRVrMxe2IKupAkKy4XROSvCVwQI
	 cTaFhSUi1hnMGzrEF2u/H1EcX56FEPsKkituYuA/dovPb+DZbwT1Xl3/4NQm9iIdE/rgT
	 lwsKqQot8l1FbAoGleYfEjGIUNAt39KgD77okQ1NQiiGuUr9w9fUmFHGFxvBpWuAdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
	b=pH6F56teWbb0AL9IXr2Gzd0r4dTotuGRVKpNNbcmHSjl9ICtv49hYAw/zrSL60p9YEUB
	 6z6dyZmTlAG3KDJJIrr0LDZYdoydaRnjDLnlSP01yrwW2OUl/0HIoJW4gQ3zuWls2z9e6
	 hHeKcIqiXT+9qXay11a7osyZxAEOEdaQn1qTOapTcGVkFUyNejpvMfSnnXIoODNIIZ6B5
	 8VwqZbyi6KH3mLTNWPTHldSMs9q3PYLbfCiRgbwaXzhQYd59JYPSAIeOYHyB3aMJMTMfg
	 U1HAPionRR6jjsJwI0e7EffIwkthJntLBRB6UGqlzxxQXJSpxPB8mNe0DKWeyVrAofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5827760A6F75
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5827760A6F75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so22126975e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=bQVUSe8weveCFvDZp1OpBIofgwEvv632xzGaYhr/Xds7H8CyTfr8fPKlaZmoE1cyXx
         A7jJIOq4SkXFyWwXKALsBY+Wfim8sna3akVfVgoqMYKF3O/CqBcHvNhMiK9HfPTGGNKQ
         ODjr2ajWliw5gdPGxFBQatQp3eqUMEnHgwe3RB6MuaEohzN/2i3KAWOQF5W/CIz1swgV
         TPkGsfIXFtQuXc/V+FQ+G09RL9xkqrro5oZcqBuGJSfbRNhAFSzC5Ws310lbStjmdYrY
         BYry3IfIyhWo6Q1nKa4KHTn1UlM1H3LWyDuTdv8xv5dkhREUw+1IO7MNJI8mzLvbxHq4
         9AoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=ucx5yDQ4WJcJKc0xA/CV5FHsAtgeDV+6mg4sI61Vm8RWI+jRa/EVGGkjaEluZEZSvg
         0DTaha+fevhbmEMeVzcxs2GS/ZN3BvBGJ+2oR8Bnwfk2F0ewA6SViVoAHA2R6SWAjfnh
         pbMKMLiWAYzFQ108MQGM47IROPpfivRZz5OfiHOWNdosDCbZtj5pNc/SOGucFg2yNLmH
         msP9k5tAa5KEQ05YdHdkS75vhl9JN3htlSwB27HdhvI3GKuzMQ478ziIN0IDpwh792xZ
         r0kQ1wmVuPF5CT590neqo2JIULPt2oBt3LDhpatTji5ddgCIW8CQr/PUKqSDPSKJIBU9
         eGJA==
X-Forwarded-Encrypted: i=1; AL+hErFEQ1dM37DAracWP05Sjq4Rzq+maef69iMjOaN48OHVXKaqt7m5Jv2gRfIHkmtov3Tho8xwmR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF70hIYulOvHQ8ketfaIlTs0ZdRq1KptZssII8RHKcmU7hsBzVJ
	J8AkxhfgzbZnDT0YtU1jKgy4hSw2+xNBgUR9fnyPW7+jTfyYsLEEyPyGDPTX+NNnonk=
X-Gm-Gg: AZFdTZfHuH8bkXzL+TGIY6S7TLp1VfpbFqiAWjUET0SAS3Usdc7SxVRb/W12ygdIKTy
	KVPfCXacyRBf5LFLgAVnYgKbhZpF62vwFoiC/AWZLBKNErrhO5I4bAy7FKxCIY5lbZk8yQWVHyr
	vredKrCp1i8gQZoF+MpNZ44SWyxxU06V0YABmjzafNGIutfG0BuvVggy7xb8Duj3uuiUmhuZn5p
	yP5phdxdEJsVqS1obswoYZX5nTaeoZqKbCSKvbDAzgxOxEfNFdG6V35XN1r4x4Q2mNrwF6LD8j7
	bJxcd8K3ZyCdcUzGABFjJXTKdMimjOLZL3/s2NvaYXNtFgv2t+9OwoZ9VuhEmVE5I7Ri04sFeQQ
	ISYtY7YIw+ex7R9iuHQprbDSOhiuwyXemGgypw0/wR7n+NQacKZ6Ce8svFQcKXR5x00nRYkYM/B
	x8NlpmGc6Nlaj8LS7BGPfoSYsBBVEs3vAubaHF3Nb2Qvaz1kNLGHxePw5ODMIH1OzDfi4r26Bnu
	gRr4axmosCZ7wO4xCDzc2HhFzCxgKRUHGBWCYmeG3sK8veAar385JUnJQoZlceMqMqAt3ZSnuSE
	NkNLiWsXoPm8e4LydRDYqnSVjP+HpKRPRMKEV2vW4KCDPnoa654GY/y6IJJ5XBTbb4/hB1TG7fo
	fTSXIjJ7hfah5gdEbfINd668ghdRxt8ex4dyzQQHnkVq0xdhbCw==
X-Received: by 2002:a05:600c:c173:b0:4bd:896c:cad3 with SMTP id 5b1f17b1804b1-4bd936b5210mr51387655e9.10.1797441164960;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 14/16] ceph: fence the client if a split realm cannot be created
Date: Wed, 16 Dec 2026 18:12:22 +0100
Message-ID: <20261216171224.1546604-15-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index e71843704536..a3d44b8f38ef 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1105,8 +1105,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

