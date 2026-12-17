Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526817;
	b=VpPKnespc86LkViOKLYf+KajNK+18NHfR0QPnjxvFnmp3ID9cEz9aIA1GGg8Ja0bCpcH
	 uj9kWIgnTkfpGp3XCIbjv85J3Mzve97O9nHmHhHJtcMRfnQko2Z0nYchXwSFSUjPafIsx
	 SjW4izCv8F70QwCcQCPyxfzcLX8ImelJE8dmTs4LnGm0YQP9OPff9WfCn+BHjpla28ZA5
	 54Ml4sUIhYli4+4JoKUuCqA3LWfcUmCuTi2P5JL60xyhrj9B+xVCRrKgv/BOAY1V4RGO0
	 cYQZPOwPuO1TOmWjHayAxAIcenFv0OGD/5LnWtKC4SQ2akSbjC3CJ4uXvlCU4BJ0TKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=2AE8qHVFRM0dMNCQeHTOGgGmM9REYAnBOum/1kTQ+JOvQLGtVabKk8tmRUvLEe1qOkkO
	 80btDa5N1yo1hudS0ol5meg2Emxha0RGEzKET1QpIjitjq/rbiCZuePVX9jSrxt5XO4Ei
	 o/e2T1/pkD/uxgbKI/jDKq7r28+7bERoJ0sSSSZWUiUA6wTLNSiCy/vAVNQWsX3lbtMwS
	 ojzXpwdHAx5pb9nG+mVQdvWd2LJ+p076JDe/8+4RDLIDGMtkpM5ni70Ug94UH2N9zwLuK
	 Jd0d4ocQM7nmV5LIkHta3zilT3ZfSeVG3bYFNDb7sniznvLSEHYZAou8/nJAvgE2PuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E36606CE47
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E36606CE47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTrkq6p6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso747507f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526815; x=1798131615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=YTrkq6p6s+r8YVPyRZFXRchZFXTPoOdNKhWnvtCU+DJRdk3yXiIUTCC8CxT7P9n67f
         Lgstc5WCuO1doDiIXTe25BEzrSNARHd1aLtvHIQ72HNGZlm9y4P53TqpTxGFJip/C3Xy
         X3DLA7gj3ypwZ+VywCnuCR6cHw0Ab65vKkN21XK9jtVrbl+r72e6UDgk8LQjCqRJakkx
         VLIFpq6krIsOmCtXS2NKaA52xW4ORAsLv22tUC48bgh2+BrbyFup5QKtFZaEzIcCGPc1
         G654ur7LC9o4reUxHKDbI6y9raKF3LqClnG/Tke4sZhNUktTq9PFbiva2bgGQnJCcqeG
         ksNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526815; x=1798131615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=dynecF6m6+ic8i4FL7a+yyv4hqpLeyXFRu33VZSho/F4TlLRi2pWl6x1bRcsHfsoSs
         w97iHawu267bvs5aSzS+soTgAlljp/XGrRNzt7rme8BYtuuK2qSqaibl0hCxaARvqsVQ
         VHUrbyTB4paRiPtqg8qPEHZhBd/iJA3Pna2Kd+UblgZ88j7ogEick+8KbAViGhr3Hx6t
         QrXBHi0R8NtgukvZjfwjLmDyg0ktwSezafeVqSZmMm0JTEJHrRFpQC1dd4rkY9xsG+T+
         fWpSm0deXudzHvyuk6+2TZCI/P9v6AyKSUXNOZPNqPh66vVEgrEMOWqk250XoQBPI08R
         oXFw==
X-Forwarded-Encrypted: i=1; AL+hErFGcL4Hb7PHj9sdCxi9dDz2xsgwJDPCbfVWFueGhbxtKklBUsuo9K/y0E63gwEe5tpmMe7lAEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeG6+JlJwPDA28gLyndwo/ykD4SnJXltCbBA96v+mkj3kDwR0m
	ToX1lxBpXtuO8x4rgBtcdNtH17/eEcGEFSlL9M+iXwY5nw34hUXMotp8Ejr8hNNTscQ=
X-Gm-Gg: AZFdTZfMns9X7EfkZdDTfjTNwBEnwAmvf71q1tL4l3bLwvRweULVC+p5/IPqbX5Ajln
	Hsxz2jXG8vKl48cZJ+b/aQfOPTKfmgOuHFJp52SRKmDNDLX5u7m28oebn+A5iUfUC57LNnT5VfA
	RPgz1vrr9IC0G0Bqephj9jWfh6X/a27UcZMUR3PjTYo1/rd5iM/FANjn9biVftZOBk7idteXUGB
	ly9WSMaqMv3BCzZ5wAieikJ+xtQyWTM2jN99JcNqbpDPNJgvcm1GsmsqG1tu0QxswNShE20vOFb
	66Ijh3IHHwe9Bt6XlBbODpPNbwZGQNfEjPzLtsOy2O16XVhtWbOhNuNpQE0uQDfxD4Qp806bVEW
	h537atycy+rSQqwJlHaxyIxNL5k8ImAFYxHDIOELNp9xA2wXKSvDVBDO4saoYQI+Kg6vpXSuCR1
	VfIdWh34O1RhRCbT5qmChWzHMSzn4Ej0ZKdjxzkBDyjCLjmffp1sNnMqxEfn0kzhE9W+GXQRTgp
	jF6Gcepbzv4biqymVxZ8iK9zuMYMg2IaXuT5X18wK9dWes9RcO0moWlJFgjHdk/Iox/X0zjGkeq
	vJs7rMJsacyQ+8zJZVEbMoSvYK7gSlZmAQGMMliZIW1nMkoeH9jC1uX+6c6ZzwOWsFtho8Gmzna
	zYarTnTku/l2NU0DqW6hnvAwHY5xEDtb3s+ry
X-Received: by 2002:a5d:5c89:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4ec1f67a8e6mr3993613f8f.52.1797526814666;
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:14 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 14/43] ceph: don't let session recovery override fencing
Date: Thu, 17 Dec 2026 17:59:26 +0100
Message-ID: <20261217165956.2732454-15-max.kellermann@ionos.com>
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

maybe_recover_session() checks that the client is mounted before
ceph_force_reconnect() sets CEPH_MOUNT_RECOVER, and the latter sets
CEPH_MOUNT_MOUNTED when it is done.  If the client gets fenced in
between, CEPH_MOUNT_FENCE_IO is overwritten: requests and I/O that
should fail go on, and the fencing checks before reconnecting sessions
and exporting caps pass.  The CEPH_MOUNT_SHUTDOWN of a forced unmount
is overwritten the same way.

Change the mount state with cmpxchg(), so that recovery starts only if
the client is mounted and does not override a state that was set
meanwhile.

If the state was changed during recovery, abort the OSD requests again,
as a forced unmount may have done that before recovery cleared the abort
error, and skip the rest of the recovery.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

