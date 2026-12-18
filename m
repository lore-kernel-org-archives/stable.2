Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596768;
	b=jE6CXnShYIj5vle1A1t+Dks3OqPI5cISNlNOlm3SzDnG1iSxfry9G95WZTwvBdEGk9jN
	 UWyPDlriwDHnFAtbBorwAOo+pBdSzOLQjdQ4MqeMzJLd6pZEFq6WUfnAAfVDNS3H7/dGA
	 CK7L6ID0cYFTjYz+AS08TU5kZmyTvD1H8Ir5pG9ROiiV0Q6WH1WRN430ONgHkS/0myBCG
	 +rtxUBtu49LdgvIaAHXlOz8vGku3UnPu6wYtYdRchAl2J5Lt05t9S5WYjMMW9kGhUTL9H
	 xK+k+F3SbSdnKGXO72kwBEs8Y2P+qJ8pkIYQzElozTEHGJjnP6ELG/lmqHXrQP+xUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=H0TQaqoe6q7A+diOQ8Tq78WVM6z0EbLweuKmdtnI/EucSwZqeVyip6EIKK3XxCJ4JWNs
	 JcERMxqekd9AxV763rg6OGpOrTAXbq+fU1Zy4xPY9y4VhHoJJk9u9ACYFZ+hYiUxdzwmy
	 dQdcfspXTFZDNG4RnUPRXC8HncoLzHisfL0SwLLq6EWs/iIs08ii87bVpE1tiiv+MpWWY
	 vJOpLkWLMUWoTstvkaxbQdpzOxQJ7w2Uh/WjJVkQBBiWhZIR4O/XRgIsnXNn86myt+we8
	 u3E+ao/xDHVyFtd4xWKFPf7UXJe2BS8hlgEY1CclyCyIw6teH+KWnkV1BRl4ZDm/nxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0115C60727F9
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0115C60727F9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14204835e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596766; x=1798201566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=OcWefN26P5SsDEqjfpnD/iv/RVTHKD+k8Adzs+ZjCO0WsR4wzEGbN2XmGOZhtQTl8Z
         fjK0ACgiimEnh6KW+6+hMZJS7RDieHEWsD8Kvo0eXaJZNbwyKEZfuP3jla42J9XD5mNO
         WnlZ+8oGsLqBJ+8iU1NyXynTqf6SVe3w4BYBx3tPiIVgWrNm2aBJwdi/raLjovEZVbi/
         WSO47Q2DNI5h+edRuSwgyXvBCvAioUoo2W/OfKDV6zZarAqq0Teyij0SALf8CCT7jpSe
         BXC9a0fiVvXHmfWZDfkUZpBRtojzpBGqxzg5KmgFRl/0xHzFYqjYjgcO4gP4YGWt+2k9
         ImmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596766; x=1798201566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=KoCa2bl1k037gWoPguCW8Q7e5xhcUYhtqk38M3iTSeyxWRxk7R3qKu/jBzwbUcA1eP
         EwBRrwuB79eXuNCse8C+sxpIFSygYv/65T++uMxo4s9sYKXWqAFG0am5St3XBd4OYM/x
         oUCjdSapykS9g3Rh6haNi6m7yLsJArniPFY5RxGDMcFw9Md2cwcLvO/Uvo5IKY0P4S2D
         SScbr/6llPrG1jMLIov8798XVRPz0JsD93PnRPdSMECBMroVMkiwkWXOk+Jfd4qwGbaW
         P+5rV8VhE72c2FmK+ALa5xijG572hpZsm0S9yTS8j2I/gHnz1y9qLRpxasa2CVIbSupJ
         uZfQ==
X-Forwarded-Encrypted: i=1; AL+hErEO1IrzqtgQlT+W79Rv/QslrL71RPgAIuSQ0dLHvcmXV28xFiM0nqXOOv3tqoVIC5hco6GUylU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2wAM7u98FGBoMhwa5FsSZJ4noXK9DYdlsK5ndbNw/4dKngjMN
	T9UdMhCXiQbWczuCBxLKkWk/5bu2ZDGfsylv8cVgTAPPYHt9GzUppLwWibnJ825U0Ms=
X-Gm-Gg: AZFdTZeONCUfKGywA/qkswhCSr0vIXC/4rjNPQJBArjKa74sY8/fw04WjiORElUVWGc
	X2wiY3OgT0FG94cac1p6tJHLK7mb6YKpkx6RXnYdU4xREMiO11wkiOkaYxZ+5Q6BsT2qV3VxMXn
	lerMAy32+5RjadvrIufCeprr94TbLm+oJ9DsrhTJ+sLdEJSJ9uWy5zkb+TLqm72+is1BN1o/SHs
	yEc5UroWBZhXad91ecUPtvVSZ8azhxeAOkLzQt9AIdB/0Qd4mqP30b+Uk6Ix4kBfRm6H+rsFoDr
	UXKNXC0d2hpFaHF0mYDRbK+Ah7jPzQE38Q/N1fWiET9feZ4UaP2Qi5kBxhoorcoMzugIWmaqqyK
	bH40WiNug1na9QEQtZHXHhyXwaFYnWjnjtvHfYjg8BtVAUh8TBWVj13fv1a2HMgo43dmC024Hd0
	N9ninLL3Er9h1kmUV+lyyZcM556K8uefj+V/wBnV9mobB9VE9xekGjnCIVDpULEsWjv27jaqKMK
	snOx/CLLf//z/yhUAWMSW7yh2rAk1jIu7YHVklu6Usp/GlC8hh9OL+vepxozjUJ7wmExJj1J6Q6
	3rjH0cmI0nxiAAFg1yi4AXz/tZ+GkQGHepYxQpGYii473vRFQExqxv9M+YvEEfSTRAz9HRdduTN
	Ux1fNl9kfyh0aapGTFmJsJSkC8BUQvmcd0iEEJiR15vJmxoumktPntik/2x7kxm24FVw5CBTsGw
	==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr90941365e9.25.1797596766488;
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 47/51] ceph: fence the client if a snap message is cut short
Date: Fri, 18 Dec 2026 13:25:21 +0100
Message-ID: <20261218122526.3429257-48-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 8f74cecd397b..6cc3806aa401 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1060,7 +1060,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1098,7 +1098,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

