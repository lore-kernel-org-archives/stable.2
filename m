Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839578;
	b=A2/bEFiGqCLe9T2yVGD/ld7YRdcIaPPl8uP5D1s2TBgWCOIE6Z8i0KMClmKN9vAzb5rA
	 T4tytDlYisNAph0aKzJEC9tJDkcuIq1BoMoE0RBlXEkb2YK8xR3FCfOspkCFU1W+N9Cp+
	 IWXINCAMLV0awBGELWK2GvXxYBJ2ZEvN7GkSZB3CxiuuAPeTboKMWS1N1bk1ioxuu1Nhu
	 HXdUffWQt5WHPY8Fl8V8eFBAFqeMAxz6J+4XuskIk8AGvgm6Vw7euCJPrsg4hmhf4V2yF
	 rAfoN7W+Qx+j3IBl3nT0iHz4EO7ZXKMNpQvyOMC1XNA9d5yDgZPTHc1/TZHr3VukGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
	b=Itd7QaFK+tP56lg9xc/nYykNmXY0UynDLAGOXpnhz5oNlk1ckea5u5A9sXDG1ShaN3OF
	 mRsZNAUKqYO9U0TbExGFha+ZdWlcqGtIH+kLZctRNcMaBCKa5aEaWYL5sdKCaWYtOfCtC
	 NBmSgfYnR8Sm2sV3Wsx3OaIqKk8Km2sgRLEmj7rUu2oaHoIE6jCtaEQ9CnZ2hix/br6VE
	 DCaEgJ4OqIzbjiP5LXwI91E9IycAKBtV42BfhdcdbxxxHrl6e05Eeyuy6GPyoGpAIgscz
	 y2QUABQHeI46i8sxOV0LrJqMPM31qw4ygIpD9dt0Koorucq3pUcV0t/4eFOULalCsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4829A6071C3C
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4829A6071C3C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=E74lY2w7
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efdb556955so272661f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=E74lY2w7RFJo8M+pTys5VUC2Zl/lFMPPNUWs3iBUS7a7gl7M5b3uURjV5P5W/mV2Be
         5c9BUWhJBnWCMlmU9PT7VGDx46vBujQ+UEPLPHEU+6u1rzSZmugzrucMpbF1YgnWbSwg
         r/5cGOG8ZXxMubi5DH+7Wr422ooUtJHZEcl4PpQebookqhoLJIPb5BGaGGkaIVMh47Ei
         3o5lNnmlggGVzSXn7AGzX6fsrbq3/GGh57xP2p9owKbAQv2gR/WV5gD+rdV6RjIYyvDP
         P1vAmEDA4fQB0qp+aUXCmvwdUyYltw1xKzNhgElsdxIDP8xvq7M5bK/KoCelZkx4npFI
         C44Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uz/k5iqaL5BDyQqRPh5KS1PjSkhss+BHnAjkJAdgwE4=;
        b=xCeu6S3o1H18wmZ7fEO+wgdgWlQoR1pfg/VklFUkYeuVwaBhpzFAy0PWBVglmC/PjY
         pf6ENWmk7vyYAw7bjrMGej0NjiiX/9KTR78IaEEzsfl5rhU5xP4s+cwPvNwxHaf0GDcP
         s7eTeICaYzgOMoeBZocHZH+gLFmuBMLl7AZ1zol8fQ4OlNTBgI132+x0gvKS+PdexS3d
         nSrJPlQDwEaMaaBtSnBy/LEz6+S9My0RqZkhB1GF2Tfdjd03H4tL85sq5i8MUAujM1AD
         QLmsTG27zTUU/49tnIMTkA6Hb8JRyiqqmIPisSYlXV7Bk6hNbL/1VugDr161evQ31wmd
         fSnQ==
X-Forwarded-Encrypted: i=1; AL+hErG4ubTMSPIvn7p+2L8TPW2yQLzu89zngYMUeOK588JH2PGSwWpOn6x87cKZNiWqFZ+Gk6JcCy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkgVDAFuHZJu5qpYfBfXZJ7ryrF1JL2GrbdFy9Hz8AAC+eSZQT
	TdWpShhIdPfeZg8zLmc1lQOhF9Dw/Ov/9NYQX8hKTQPE1X4yGj+wlmJlbJO7cMX5nIY=
X-Gm-Gg: AZFdTZdggNI71IuhAI9uMyj6ZnB8WgmOGJ7JydoBcgMQbEuhfUsQk4TbC1DUZTxZBc9
	hMIEi8i8tTq3VcqEEsb0Ohag+lSUPj8mnNecR4Em2ClDw+e/q3J5C4w16w9Kyz9o/s26pcTNbaj
	hw8E79P5j4ErP0MkGGQxwEw2yevWm6dWjB9KbTz3IjRG/17x+MAzBDpiC2Yea0lcMHtGa4dZVYI
	NJPbw+Xk4fWPh01q9mA6/YZJ5mx1cCKPLQ1som3qk/xZKbJU/KKxPWSMeT0N1okxlF5Ygm1zvsI
	G33UIn0e4r8GSR5uVnbPixT5IZNNzB/nwVGGxdyBG+dcuvbOVlrrSZH6BoaTSWF2x+GDGAtxfob
	py5LxVD0qjuBldOupZUD+t1igF9zyx6xuhtKTKqMg8LCxylcVlN1dTm6OLvGK1DQ7wFIpW9RqNA
	CDWtJx4hdlnxuDV75wMpzuf6O/Jfy9deIETr/LFThLcgwTODxHYO4AshAHvPU8IBExmnH972fLA
	cXQ+EAsOgYfIX/MV9YEklyBSG+2kqarhTcg6EI52VgxpmEmQt3Ynimscc5NLKYta8iY8/hjVFGA
	c2C485+5i2JvnajAd90/ZYlv8RNBfRCtuwKy4NrTmyW2+jTcdDeCisRfTai93GiqrlXwkLZk7yS
	ypq4zjKz/KJdDGvDdTNQdC7b8KzpIHesJnijkvToxIaDaXEfD7g==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4ef75642939mr8092619f8f.54.1797839576832;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 44/64] ceph: don't kick cap flushes of a failed async create
Date: Mon, 21 Dec 2026 08:51:49 +0100
Message-ID: <20261221075220.308494-45-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.
ceph_kick_flushing_inode_caps() then dereferences NULL.

The inode was just shut down, which removed its caps and cap flushes,
so there is nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6083f730f397..a1a87129c307 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -649,7 +650,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

