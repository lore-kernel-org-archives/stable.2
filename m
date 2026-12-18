Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596756;
	b=sUw8x64Ki+Q/MKLZMrX+WkWSS0xAfyP93+ps9bxBz9BZOPuM+T1CbDE1pv2sVzWt+kaQ
	 0mnjrH1opCAs46mOdgofZ1YAIxkwoEOwGmruHX96adM1srJErz+uo/WisBff797neQnen
	 TeJlo93a6OUCn1berQ1Tr4yU0la0JDqWUqsy+3CuMAt0Zy9mRBGSm5sXhj5egDWGf11bC
	 SAYsBRQLpQs9rP6z2JGsVe2JFHENgTkyjm88ymOsFwv4aJhAb9YTv40HpEVwk+ImGGc6G
	 yuYZvBrZfVGxbzDKhZlWKMEHqV6Kge2a/0UMK73NOGb/RpDr3ngftQH88FxeNqWaffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
	b=ctu6KBidyPuyCGXgUWrHPKPbm98rA2Wspci3YCjdicwYrRkInkNTzuFaNUPF3mU3IJUR
	 GD2pe4PmPLf2Yj1pcilpabHnNcCVwiFvSLNbNgKSOk53EdtGrkKHgC6Q4sYwp2wn0Cjtt
	 kaPxMY/Z1SPD7lQ+NryUvdAKq1ZEI8+3IlsyoefzCel6Y11BSl116G5B9z6uILixWdFY1
	 b3aiZQAwuv4r5j8oDgbafKZqXtGvX7xFki/mOwsIf+h1N/OAaYpygUirqO5gbYSRifm+F
	 AuftIERwwUflYWKpVuz4DWN7uh04uJd282ulodMR5XtKxrJxiNcKoEFvYgCjf2wF27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBC5606E1FF
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBC5606E1FF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bteza6+U
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18022385e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596755; x=1798201555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=bteza6+UKYBONaT5Ji17reRh1OGH1526D1j8gTw5IDPlyZ5QcgaKLLkbykeICuqJwS
         hyzVc2G/tPC5Ebvqh6iXGp78IfuhMVT1xEbn3sGMWZqRxmVoWD9IsuDYF4+Cot7wav2n
         KolR9jeCmDZqXMC4/VP4foY8MWWbLVpbr54dSsWQuifPvfaex+r2v+j2xsCYmZ39sUoo
         gbZSSCTkCdhdWUg3ceeKx2la4IrclOACEgQKJQOta+d2OJNfRUEGtnTHEvh7MP4a1okm
         9Ps7/PypeVPS8gSfo02yMNiT7mqpXVwjTQENc+yAhFS1+EZnJhqXW0NOvSsia4Y41mvs
         wQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596755; x=1798201555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEf1dN/48b2iGoKSjsczn5NsZxukE8xzmRLSRR+3N+4=;
        b=ETDExXUYV2CWZy+BuRQQIW6JfhFyxLMc9r4Kr3WiGsh52e8WMdtRYSvVZ4ueb8dcEX
         IjzpXHkOTjLBjCmG4QA4vsWph1MvYboIE3BXF5faU0+7tx+LJNPKaS8+uvTOFqJV1+lU
         KZj49BlPwVkYFB8VRUz05kZ4jdTVsnU8eHOj+chis9dXVopOE4EGrdFkJ2LNDO6AgdVc
         ZHdrKNB1D35A4y8gfycmPXn5j2XGB5+eCgxhiaIJKkBTRVo65ufdYNcwv/CNUBs8iUq6
         +6BQvg5QYk+x0ymGkTmu0fthSsjG0IPVzl9jJkb7HnnrtXkvXgjcAwVPl/OBnFky4+gf
         rPFA==
X-Forwarded-Encrypted: i=1; AL+hErFYpkZqIGBC7zhf4KMQYV5lnUksTdn2SxYPnDO++crn3AmiGDOk7NK+4g+0WFS14FTyEYefVpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr+xOZTJJayMX5a1BnzXp3dUW6wVZdnjOPy2P/thmCot1klf4r
	zGn8NldIZ2P42BmS8PePzYaAklYLFwk87JbzVvC5Cy7t7St3T7XZL5+lmZ8rR8KP/Ho=
X-Gm-Gg: AZFdTZdFZul6h1ZSctvv6Ku6StKg60kWVsm/urYtO0KiOQTXmBTgbExEaXr4x0AF2kw
	+J3gZlz6CsKAxNa53944R10k5cYR/rJfHekPXpRG0dNcebaSDGeJbFaIzpZYG/fPnRTOEbpWHoR
	uhSZnSmEGBk4ftBgA8k6NgU+Nd6efmRWOZDPg67RrFlOrxN4tg31i08i5EbS8fUCgDlZU06tFur
	U2ZNlQmrWxxD9wtKlTw1RHzkbViRfq/ofRvzAkriatP6c0ZNAoIxvw80Gbq8wUM9+xN9CaZO3ja
	WFBrcIYDj+oFJQ7XyorEDS1onU6Fg4uZZclqxXKEp9H8uXGzkWGAM1E/ZwvqoNKmHTOAYjJ/83k
	UyIXuuRx+yDpcrNXKqLZ5caNpye5Ns9YPeUN+Hqjb49Qy6d4NZj5Hstuc0mRRLquQcfPv8YUiX2
	ZTy3jUwuGoK3bGstTzDO72ViHm1PktlK+2ZcM+7EEp6SncIkSHnPjkn6KV+r0CHEgwbHiEA8XGp
	fisaJK4zo3KcVOeBOLX4HQZxrTPjw2jZL0rYCOrPWhhdhwUT3820bu4vBCscH58QyQtNh4CBIae
	i0PuWUA4FzzGAvSi0eTGSYQN9rGsawKrO3wFTDgfPrwoJbkn4/VCiHgCBYfz6/FTaLT882Uo/Sc
	aIJmWHnLBfho+E+OIBuMljrub7+UIY/ziTw2UwNAEqcPHO2Qd3KY=
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr32693595e9.9.1797596755043;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 30/51] ceph: don't move the cap of an async create to a torn-down session
Date: Fri, 18 Dec 2026 13:25:04 +0100
Message-ID: <20261218122526.3429257-31-max.kellermann@ionos.com>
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
index e84709ed8a1d..ecae526ce541 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3792,8 +3792,16 @@ static void move_async_create_auth_cap(struct inode *inode,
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
@@ -3807,13 +3815,13 @@ static void move_async_create_auth_cap(struct inode *inode,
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

