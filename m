Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441162;
	b=DyIk50kMEAUW6HOPWf0SN4IbdVz9lzdX3rJyvDflxDn7Ukv9ddhGYomPmas1AQqrD+ft
	 95SxHDp0qyXGHP+qef7M70KA5/XPSeHORKqYooLT+VnPeQlUMsGXQ1F+eEZRBRUsCMPPb
	 Jxz2N/TV2MBceeGmPemLmNTU7BEjHJ4cSQWFmp7qOgBEVN0h7M+01aSqzcsWVjfdY3nPv
	 zLf8ybZqDVvYzwfG9ziNzkWaPPZIkKvuwf3oujqB4wKILZBUHGYLJCkFpZUfZMdCRvMaW
	 wQGWCkUW567bQ0JODpGa5d5Ok4hkFR19kOoAe8cKxIW2G4kEEgHnBwegswQ9HxcdFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
	b=IUklU+mPaOioT980czznLoh3uC+zcpOMRtE8sTCNYkHjX/belFnP59Ur67924j4NLX8P
	 jL+7u9+LyDDhd54GTtjqp55vEYprAu6MriLVbXhU/gZI9nWYCGiEX33UBcQcaQXR4CRB0
	 8ue6VWt4GY9c+GJF8AcEnVzJcUfzHiXI380wbBLGxYRYNamdUDKkS+o1g8DjmrmaiP94f
	 8rqXSRnd+sPTdPXKlYt5xmqudA/d22UokA3kKcx8HzVvNKMix0cRMnJcbNjHYKj6TbK0o
	 r73InYH2L5DT8jKdXxyRyfNAWFcLl2US/1Vx7AuvM6QMMk5AxbcvYH9S8pIJ9WuA6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B82606A68C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B82606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16680065e9.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441161; x=1798045961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=hPTfC1wqmGNwCS7LopXb4j7mp7kEG+5enuWSF9ZdruyVgSb3qXpoS4cMnRZb3/Plsu
         QkmxXR2EV1Y2vbRcEx0CcwaDtjd8qo14eh2rWyIdf11R8Cr9TcS67OUbeaKPetOrL4B+
         qG2VQsXYOoXSDYRHGzOlyfvTu9tjN39Map+5CIo5pwalUkbYQm0CbnQR02ZyJhqez7ut
         C0LyI4bE9Ddef3x7vwG8laFCd1clByy1CbRbG7TfqdSqrrRv1AeyOTejU/cCr36Qsraa
         50B0Z17/IrIr5BMW1D0a6pMZXu6x8gqwiEmbxVvodAutzLTqYNBYFu+0qw1reZam1d3m
         w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441161; x=1798045961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=rwWr4fKbK1qnjX4bdy4XL9szIlzexEFrebT27RNeyhBijaQh+Xdh7xg1+hd6Q0qnKw
         uBdiZ4R7rmGcVup7wOAfoalhpwrdN2R8hC8N77HLuUjBUy+Tfb2F4NUEv5GcQKDKF9jT
         pg8SAe4aFi+3NCNwdE36sYIReWZ3HXp5s9i06aTvDQc3j8wckzyZsoJ9kCg7x4LpmgPC
         MxO+t2Nm2zFQLz6LGu6U/TmOWbPUmV1wDzSnp/TFojtzmYzhy+FUyx9COm8a+O0+gbH6
         9WjQRcZ1qDPUzCwf7zf1GIXh3b1MXiUM2LPQUkrmAKlI1wlz3pgOM+LO++SNH7+RTXfS
         STIw==
X-Forwarded-Encrypted: i=1; AL+hErFqznQfuV6gR2V92P0EBGo4G2HP/rY7P2XNAbT5+DUUkoBGZaS/q14xLImrAiU4lD0Nk/XcDP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFedH3oCbtPkDYAiY8lPO4ELNX8mp6pTp6FmzksJ7/TWxITghCr
	vRAK4M7GneIbF6i/iuZ4EEihMJKlg5woYdB5xeCgtE3ueFB6R3sUGvq4uZ/0qmPkXpk=
X-Gm-Gg: AZFdTZd42cPMnuNXxwhGINXvR6bXnR6FDCUM/nrLjkjdZsiBjcOWnd/EOfjyQhsuqaL
	J+QqlPMokZEPnt6cw9UfMcmmXNDsU2CHWDdWqOJmT2vD91m7GZjLqPkptD3gmrvyDhcXP82z3qc
	nWXw3sc4Tj1kSDLJXSjTP6VZvBPUVu4vuwYCU1aZiM8gKeDkLA1RFaWQHpcyNLNZhlVLcqjfj+2
	tUxrkMy6yElOzk7+l5v7VrDG181YWlk8Ip4FJUZrQ7CTa59M574X2sN+KXK14dHBzLUMRzoeba2
	Xzpl3Mgw6lIdQaj5mDJ09l/XOJ0v7xeUa+PSxfDf8hbXSrsjhlTj6iyMnOP82y0iqvvfnYordr4
	7t8taOu+FISZw71hIUxx9AT/vsYm5ta8nPds0P7cbP+w35Tt6spEyQmjbd64iEujONSuwTJSqaG
	Xk5nuF8o2oGRZKrbwG30AS8616oypWxSJEzikCAf6HhQI4fC/9INq3ZDat/hM+cZtcYNAkKU6Ze
	x014oUlPHbP7A8URKhpCQfjvN7o7CxC/4lETSmvYJ/l5d1ohEBlER3pZ5Ije5/+m6b2y2LmcvVd
	4ffd+1h9lF8Ui4jMp6phzpzL0elLAYLTGcgi3xqZKVxmq7xgK8d/5R1nF1noT+7TF8ZOzrPZvOF
	IbnJxqlXYOriZusVfrQf8a+4rgP3UlzHhhc0mY52yjUWpLETG7g==
X-Received: by 2002:a05:600d:2:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bd936d124emr49108135e9.27.1797441160875;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 08/16] ceph: don't wait for closing sessions when the client is fenced
Date: Wed, 16 Dec 2026 18:12:16 +0100
Message-ID: <20261216171224.1546604-9-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 16e30179505d..12f7711b0e9c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6936,11 +6936,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

