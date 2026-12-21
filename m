Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839583;
	b=BBjDyIS54MdW1fYiekuyoF1f5skvGay50XgJBy6Dy/TsxDgCdYr0wBErJ4gERV/Ga+qm
	 rpbg/Yz9pJducvdK5rAkF36LHcf+JL8SJLAo3ro4+zExbSbOX4a7Ow/b4vtEAaHtcQQCf
	 kf4lUlqbB395WM7mKs1cRmCrFT7yV4R+UHkBmEx+uzF7q5vEdoUlbbLh6JcD8HDZjjQ2y
	 +JVPPgtleJL/I1/iDG5B9XA0Ijj65sWe5pWn0TfEn0cBlYFcmoiMvyp3jWt5IsSj05KTf
	 zTovd5mzL6ojVEn4QBeq8S6oyAGClXBXY7rmtZT947NCO/1gn1IsI76swf6eDU3C97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
	b=YwKMPCwVzWilUFUOJINd7lUWqXnmZIR9y5LJXLTQfwBJIpGdMLzBaAub1aiQMYee6Du+
	 RJv4VggswfNtRbU2USPWgycGJst/6+jeifc7BL8W7AE6+fGFnV6v/+EWrqDk2TGcm787I
	 +cE6sWRrrXpKZOWPYXWRahLgQU9sPOWH7c+kG7cf5t0aTmNbzW6LacFrthsEW4sUt3VE/
	 bcwDirNxXqJ7TxfbQ9j/5wrVyiWntLQkMnStm/2fYypit6p84jdVhDKlA3PVxcCY1rJIr
	 o8Vb7or9AdMRrjK7RhZw2fJrpB7jJtY/hZkiAfwKj0YuCrpDH3NSFdJ8lkCkSQQ1g4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC0F6073338
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC0F6073338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so417993f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839581; x=1798444381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=SC3soALQt4P2gN77g2u7On9LJS0I2ukv/+YDM5sZwRU1RP/cVwA8jpmhdmzxqz1idy
         5q41ZEf9Ik51TTQHVVoAimnSf57PA+yloQ7aqhYg5amAg/wXv2BMVr0OJxWGv1NBjQM1
         vJt+khQjZHRU3cPKIMm+5QJQguHUolJcAj2WctgbCYXRKThfgIuuzF4W0EVhT40bnhoY
         P5wBeUiuWmB8QBuQ0lTzzpFaEiMyBY38lH8TSU2PRpNBTneaKZMGwSmA6W/DRHBIRe6L
         kMvVFf455wicl542WAa74sgih2Okcc7rYl6sU4EVHEhPpju7+nZ0hwnbN5/VDWBNXRbb
         lpvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839581; x=1798444381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=VJV2aq9b5o5OvLfgEb/uzIaQwC5fXlGmvPNiCaiClbkui88lCADwhU7wbWdXII2H83
         DfFtqGUe+n3NF7X6p/Tg3SlOrNd/+GrEq5PNhSITK1vyYLWU/z5phkKyQRIPBFgwfwOs
         TAkHwa+txOfA2Oi1t0u3TnY5FUaHzMq42ndt6PWta9AHbNkPJdvQO8+VV2aiTWesK5px
         EB0NZLEl872bIjDQAUFNX4hwjMYrUQ+4pz/IjAd3rVQ3ujN3xhNt5JM6rBtWiNscLTEm
         5D6v5TG/mUfFxjKQ4aXm6uMchrQeZA3aO4arMenEPCM+mp9L0x1YVMGTLngWzshwpjs3
         IMEQ==
X-Forwarded-Encrypted: i=1; AL+hErH46tkCUdpN226VFZ2hviGMivmCCcL51pjuis7UuaPQ84Ne/eqZOmyqr0oRXnJv9G7ely1pTyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdQyn3k56sByjajPeyTEnhfcvEffU5PD2HMqmfP4KzDn0vugbe
	3jYy0AMLaz0VCTLQF80atbnDjXsuDHMj9erxI/1KO+h3d/S+lQTZ8utRRZRhBwrkKGo=
X-Gm-Gg: AZFdTZcixOHNxcs2/rxLJKBX3H1erJCqCaC/uO6e9vX062EhCVPZLKWWq1UgXyecJUj
	cSpblCe38IXjNDiuF72YjXHfry1+mlzPU9BF84ABW/nqox8e35PCOPIcfY7rbTYQip/u0XDQoAg
	dsAu7S5siHZiNXDcAnVdsVs7h5CICYSQjEJGh/uIeI/HaNBB3pH5A9kDv22JVd0Y1B0nfk0ZzMc
	9LIKZQN2ABnCtb7hPZNNn5n7fkaPRtETUiU/bdK0EWCaY6k5t4TAoNBnsF2mbg2aombh65Cw/xx
	iCf387+Pz07po34THmqsFtRvUcOUYyDLs/iPcSrlGB43UyICHEKa4alU1dnVodQ0zXNnjtcMf0D
	TDxwzMpuViSXa2i2jF1NXPHvmPEo6Z5RYPMKfXSLp8z48Epeht2Fe/UU8OWRQbJkCNUpftDr93N
	+aa4ez0Kn7JkgFYax6ctgc7bXgQI9u3wzA+flxhv1ZhXg3SCicw02mClbwXObklHyyljEZiJ4fn
	SmLbC16pW7zzHoy/8wexs6hdbacBPrp4s/ZdSBukigMwbvRLcXboKfOrGdian5ZO4ezqJ2EwesP
	8G3DoMpWK2lxBuFdTVCW+HZ6VSMzadbrCMhaFigx1ou/4FwxPE3+LufaImM6UGhR66UtIk3dBzJ
	AR4GU9mbBGLQ0EnmTNPPwfLVOR6N5W3Ji689IarNd0ceuMrwHGg==
X-Received: by 2002:a5d:5d85:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4eef748167emr10248727f8f.36.1797839581112;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 50/64] ceph: reset r_attempts only for the requests of the cleaned up session
Date: Mon, 21 Dec 2026 08:51:55 +0100
Message-ID: <20261221075220.308494-51-max.kellermann@ionos.com>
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

cleanup_session_requests() resets r_attempts of all requests of the
MDS rank, but a replacement session for the same rank may have been
registered meanwhile: handle_session() unregisters the session before
cleaning up its requests.  The requests already sent on the new
session are then sent again by kick_requests().

Reset only the requests of the session that is cleaned up.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 19dc0cb1941a..bc29fb8e62c7 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1995,8 +1995,7 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 	while (p) {
 		req = rb_entry(p, struct ceph_mds_request, r_node);
 		p = rb_next(p);
-		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		if (req->r_session == session)
 			req->r_attempts = 0;
 	}
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

