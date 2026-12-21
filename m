Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839559;
	b=KnTNLInI+8RnY1LJLz0Rzh9ixzej9qOGA7ZvqbwQ1W/CFlCXQ+GsjeLtwCyKFo2Dh7uQ
	 7VOAykAO9VZcwQUpbepZpc9fNrbxyPhO6oN7H0/i8FEjZ/C9ncbcvZgXEHcktZYAI95N1
	 n+6YcbGimkm/NbEH5rBkjSrY7mtVUH2myZqBun0r8fgWsPAb0yU5NEZgyYhz2QsLnWl3t
	 97TEO64n2F74ZIWCN/OI7oZnFkj8mZcHJSmvjVI0NsPFx+FjVCXm0t7y1l639qN0htutE
	 haMROOPL1y1Ds72A6gJIumdHrcUkxc1H1PxNWwOoodkE1ktxYRQCadrJpNtyXIA/vgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
	b=gEk3EdLSbLKx/qyiHqSK+EaIfIT8aEAsP7EQP1FtWWuZwBbjc/P/x+Qr4oB80xvWgx3x
	 d15CkHWkEWBr/RVJj/rkTxbUFPG7XdGLxIgi+gTUUoBuz3EAbi1NONWWwDNvm+3L5aGeJ
	 vDVzuZRKHEL7LZDfeDIhp/hTj18AEYzx6XY1++/1212VuizG+j6J+P+RX4vNbz3hu+fcD
	 nctHVQ2kg2vcYK/85IKf3PHkGiZ2orrci3BBwCjKLWef9aiFgueJAB7+Ga3rqLZdj22f4
	 +S6ydl8quV4/l2Je3tfiqvrfjW6emEUEIpNJn29lbNWnXlzRr2V9o7mIdw8MvZEkNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V0nyU/Yd";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA575606AA51
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA575606AA51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V0nyU/Yd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so664940f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839557; x=1798444357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=V0nyU/YdCMVHMwoa5cC1SVZf7MakeL9xvhnN9cZbuQ8JnuT49EVtDSd+4z5jSyv1n1
         dzu1pyIU7dKnWGlhJPd8EIJK6cDuxrBJa1vcLxP/zt9i0EiG+5Oxmt1FJJscH9aAqgZY
         5tqn3MpPoN5gV4dgKbGigu7/qfCIKb5f3d2p94cad1w+sVpx0apGZ/Ms0c4QXHa+yBdR
         VBEuGYtrqYeOzeNwjmGg61T/q8y+iW/BiD+tbWC2hGpGOdM6FTmgDHqpcylhHobG49lW
         kmmT91P4gfdDKgWwoa8b38upuqAerodJAwKZExqF16puWYz9Oxb4XfoIU4eRxs8a8bwL
         puYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839557; x=1798444357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=iQAV/5+J97U19CO3hD6oS/kp5SkjEcUfF9G8HG7Oelgk4UMzXep8b817BvEYH2yAnu
         JSmW8VVE/hJQS4mBunh8b38sSLdhxXE0NJF/ZRtghvNhZgPymI8Y1CG9rm0vc8ZsPT/X
         VPuZ1ah9HNHS6zTBMMtVFCC27ClhA9PUP3ot63PMUMmuquvlnV26JNf7KcvPASu/JT/X
         4k0V4FKFHMp1P5+kxhfANsvvLO6aNwOPcb1vnHyrhh8nDUWjct4Nw4TbSiXEVfjTH7tY
         uLYeI3K0L5lwFNarOmzO2ffvGXcK490ney9hrRB5vkMiJ/+ZlZHXo8rQjvzP9ISdDpex
         Sswg==
X-Forwarded-Encrypted: i=1; AL+hErHQ/Hqh0JmDMqfK2crOob7baYlrcCABCPJnZMJqvJSn6kBuxfdBE4Rk90ePlnB+/BJ4UcbtfGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzMbP8Y8daLzZFs84HtL1F36G7z668EsnHmb04xT2/IUQMyjga
	/0KOh+XtSGbJdGLwz5bEc9aQ6XjZ+US44rdDT7r4PUmmRhkG78QXNzBAHE9rF+5bjS8=
X-Gm-Gg: AZFdTZf5jYUKHyyF2D7UDtRrTIVUd0hoCqG+zSlceHsYlNlQKqTaF05jna40cGJy8Ux
	c4gztPM5MVuciLZNwcxmz3QF0aLdhCbqS2lbQ7bmQGwAhlVxynqzadD5UXISH9P7nAuGti+4Gkn
	gwzA1QFMkdTEbwqySND+BEhX4dWUDQaap0huWLoaYuVW5xf0cy8g1poa7xaCxGgc0qDkN7T2HxZ
	igBWIvpK8OyZyhDA4GRqqCAxRf7zwdpRIA0FkuGgP3+5Fk92XR9H1spYgCQx9qBBJ1gWTaQZMHM
	fnZNg3ry8hzdPaL8jInUYxLPOT4bm+toauUT+ADkAdM42ytay5Pi9Bw1p73Qn39wY2Sn4WR3OQ6
	c7LsQScRWv4Lol6qOIBeC2bfP6Sj+DIw2f7LkaMfxLeNn39Ojz+5hfyO/eVTIyJ5t3BqhK6izRp
	Fn61iObTZSn73bn/G1WSYVg/lWUIu+0ijY+4oHIwj2uz0iqVbDtJLdupYnGtCJZNQJoX56wHVsi
	4CcdUQYlyTF+r/cP39KlBoQaJUL7JvtQmXVYls8lnv6dvpbHKVWnm7yPCgOsrKHB35gOLsPFEzM
	dTmKOxLKhx8LJyjbV7tXGuHD1Ax/N0itGMn5C5DzfYERbKAW88l8Bgs9P9Kmlf+zqKq0TOUDsQg
	sahAcUSJSj4Vv70s8rC4Tfjnb4FqLb+lDPI4o/LC/9+wim/nd1g==
X-Received: by 2002:a05:6000:491e:b0:4ef:f2c6:e434 with SMTP id ffacd0b85a97d-4eff2c6e720mr612151f8f.11.1797839557161;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 16/64] ceph: continue a snapshot name lookup with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:21 +0100
Message-ID: <20261221075220.308494-17-max.kellermann@ionos.com>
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

__get_snap_name() continues listing the snapshots of a directory after
the last name of the previous reply.  It takes that name from the
reply entries, which are decrypted in place for an encrypted
directory, and sends it unchanged.  The MDS can't find a decrypted
name, so the listing starts over, and the snapshot may not be found.

Send the last name as the MDS sent it, which the reply parser saves
since the previous patch.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..bc88dcd9bede 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -533,9 +533,10 @@ static int __get_snap_name(struct dentry *parent, char *name,
 			break;
 
 		BUG_ON(rinfo->dir_nr <= 0);
-		rde = rinfo->dir_entries + (rinfo->dir_nr - 1);
 		next_offset += rinfo->dir_nr;
-		last_name = kstrndup(rde->name, rde->name_len, GFP_KERNEL);
+		/* as sent, before it was decrypted in place */
+		last_name = kstrndup(rinfo->dir_last_name,
+				     rinfo->dir_last_name_len, GFP_KERNEL);
 		if (!last_name) {
 			err = -ENOMEM;
 			goto out;
-- 
2.53.0

