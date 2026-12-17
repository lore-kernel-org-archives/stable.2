Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=u+2lMRgTN+hLfu4KJMddodWHsRRKOLNBAP/6MXAeBalmMxWGOvr0vUOtOB/kBViCcc9o
	 T29J41KsaAtxwEv6x8eVuNOHO9qdPbPI0TCGSItIbrXkwoWk/Yf5hqTsVrQTTicHAo9Iq
	 hqQOEqCgTp7/Ta5Z8izs3yf0SPkA3Bdz+0tvxFd4nuwm0P+pIIOkin1o3tE1oJ/WIGPXV
	 DCwv1wVgD55ysDfXDIHxVhfEYK1NDL0OFvt5+6HVAIN27ssnWb07Yp6adJp6YOfS+Hmog
	 gsg7B297EwYSh7DhBxOCrN7FXeKKxHayXEjVyA9Ixc+A9DN80Tzs5RxaZ352z51VyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
	b=Zj/je4aVhosyiGfqeURXKlAPfMJarVkm+G7Ql8RkWEXB1A2OisHyrDb+6ZzbRCwdJZm+
	 aOT6euz/BRSMQChBTyxaT+08LHlD5ddYS51EXgXycRZf6pcrbOOjhYFpaSxWZKxcH8YhH
	 5NA1AlHuC/Bl6ppKyMZ57heYw6Qby/+EzZmS0s/siEv3EWJJvJqUZlaqGHdu+CBRQbXuY
	 A2P5v+S3VhINTc14WCmFt3Vy3/iCIsgh/ro2hShe94S1IiNnzwp0rtOX8qK7dHpZAq+Um
	 NQlAOtfax9vJ+CQNvF/SgaWiM3O/kE86CXIt99IHIYs8lAwDWxxyGAIFAMuj8tVeS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40107606CC4F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40107606CC4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AbVf20hM
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso622171f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526824; x=1798131624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=AbVf20hMxv3Qb4TDDW6ie0EPX1oEz9CGpgsiy0WGE2qyZmDH1dx5W0D4p8Pr5opY8M
         ssEqMHT1aEJcW/C8BDCIwRUqTnvziwgM8tklmxmFcTZlEWwy0kY+9kMHQ+eXIqs7Af7C
         nfAl3ZeiY+6D6agD7lpRO45MwWcQ9ileuWgr+BqB4+Ho7r0cd1bwuSVft6srcwWlezCB
         hYMf/W5aiUM5rRYyw5pvs2RAj5Z+I6+fxgMAsrePzJRyg+aPF4gP7ndNdL+RRLiHXBsm
         QaV18ViVutueINiD0Hrzj80P/m5Qcptk9dmRWMB479fmGrpnU1yZ9Gtifd2s6glKRizL
         +LRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526824; x=1798131624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wM5Fei/3JzSabsHOIpJhe+HaGPtDUO6ePVCc4oHXlVk=;
        b=n/7AnpqpOPnkzb40QGqJj9F4kiYBQHAwyKVvZvKz0RRbpYl73Vf8ZajM3Jx+WTMNNp
         HabLepKeh3FxogFjfJLyBHf2427MqtXGi7FFWNld890QsOsOIpv1aYOzANql00l8ZrTR
         xkPDSyPTW6Z8HqFhgQq79DDTrk1nfT3u2c09Q1rn5w27LwDe1gGD2QGGnK1np2f/Cn2C
         b9KzQIgVIhxNdBjf5f+WxFTZChOjCYcOXNI2kl92XPngjCWx/WOryLtJIsfDZASqN7yf
         dgfPK1TwAboYNu1X12iUuPAvo/phmZWC8bMBHOdcw4nqNmOCATotYUUETBinmr4fkqwv
         5hRw==
X-Forwarded-Encrypted: i=1; AL+hErGAagHMClGXHeRfN4tzBFtlXFlPfjxCyFRv9eaa8L8KCguv19TKONkWehf8pKiJMaycn9HtPfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd7MFi8guSP2UHRRCiKQ0EV4UAqNnIG/IvvbiziURiAQpZpM+a
	y16L1aYi3YTY1ZW+Z/qdLh5eg3q1+D/HupYjtx2r+GDSukR2mWGPZeHUqXkAYDNGk1E=
X-Gm-Gg: AZFdTZcgvrHoxD2e/ty91tTKTl0KkM1WAi0kk2zFsgXlUWgenIV76DE6zt2RBP5X8Ka
	pORjRjyCNyHA5wRvUIHcSRg7oTrk3H593EZj42Qb72lWl/Sv0+4aXLI103zGYN+OYNYDnTaH334
	OS3vc9pgFrS1qsDNPMjKqfGXP9xP9QAZOE/rkTC9no09DnV8s6EIPZL/wS3AN3b/oCeX/PSUS5U
	YvUBUUesuGSV0zLgTGVDOO02VsWj/olb3Wd9vNnDl0YJ/i6vfaSYn+JLu4/3AO+md2mdfdRwRA9
	sHAkbqiLp0mQ8KprvL6f149bck6eGGW4o3wzqO7L+mS3sYNgx1rsVc+F3BETb9qu8MObsWK7TpL
	xiqp5cth4A56wwop1fxR90Meysyz1VUYD13leJdKQm2d96ZLKuL67WINyCaqL7NMDB9p4DELpGd
	S/QvSw+KFtqzLjJdLN+ssw3xJjTj1rbMto4BrEqBjmXzvI+/MaGyPFi4KsJanE5Sp00/KDu0yu4
	f0ZaLkQ6vz/wOw9F+36BFwBbHQwYVxbZMugoUB41LG7F0HXBE1822m0904IvAYqBW3jXSJYNCL4
	BlZwnp0H718bEeQkWl2AqaBnJ3vc0V4m/1vOuBwmME/B7LK+4i0VqRYPlvZ3W7CPnhmYdc8zE+R
	DWCP+7g0yudrwRuv/VnBx4kdkeRu3O9Co+5hBLqDDft4BWKhP6yo=
X-Received: by 2002:a05:6000:1a86:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4ec1e424c50mr4474670f8f.42.1797526823855;
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 24/43] ceph: don't move the cap of an async create to a torn-down session
Date: Thu, 17 Dec 2026 17:59:36 +0100
Message-ID: <20261217165956.2732454-25-max.kellermann@ionos.com>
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

__do_request() checks that the session of a forwarded async create is
open before moving the auth cap of the new inode to it, but a forced
unmount closes and tears down sessions without mdsc->mutex.  If the
cap is moved after remove_session_caps() has iterated over the
session, the cap stays and the BUG_ON() there triggers.

Move the cap with both s_cap_locks held, and only if the caps of the
new session have not been removed.  Only these moves take two
s_cap_locks, and they are serialized by mdsc->mutex.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d6b3cc7ef0fd..c9b368f3e3a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3782,8 +3782,16 @@ static void move_async_create_auth_cap(struct inode *inode,
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
 
-		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
+		spin_lock_nested(&session->s_cap_lock, SINGLE_DEPTH_NESTING);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			spin_unlock(&cap->session->s_cap_lock);
+			goto out;
+		}
+
+		/* Remove the auth cap from old session */
 		cap->session->s_nr_caps--;
 		/* keep the position of an iteration */
 		if (cap->session->s_cap_iterator == cap) {
@@ -3797,13 +3805,13 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Add the auth cap to the new session */
 		cap->mds = mds;
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		session->s_nr_caps++;
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		spin_unlock(&session->s_cap_lock);
 
 		change_auth_cap_ses(ci, session);
 	}
+out:
 	spin_unlock(&ci->i_ceph_lock);
 }
 
-- 
2.53.0

