Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570678;
	b=Zq00w/QomzFmguT7bzONgQlsgSLEsky90IcVsX5FK3NsHqWJn4qs5bh6bbfT0TB2yUZk
	 KehgKVhzbQbWfYST58WUJU+InIX0v5ZblSJmiK3ogZo2rHJqjxhQXo3f71MYnMWQIOguJ
	 tZbe0eDPmFeK2kaxjHDoWoncdxqGVkBYnvXRMDrW8rzblUph2dtOUvzO7RxzOIKuRampo
	 zXZtW8eX9ufCdAypYz2RNwGuAjV07J6ME1HEAdQWx4vA7GbKiJ7gQOapr5SOidJdLLaOQ
	 yyETXRdRtLEGy9gvK9tz8KRyHCvV3syilF0mLJDwiuSUdA6T0kVgDOfYcoTzbAlvwTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570678;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xTLgsWK+xTSDd9KuYT6hxzhtorYjkXXDSQBf2EXZHpI=;
	b=0TWhvf9tH8wC/Z4GMKEfh2L9pzowF0YvAzBAgqQgfTNXoDTRI8UKaLLry3CxAAjlGfoo
	 oPHPiZEqVELSgsl4Kr3iNFeJsj4m1680XjGYbLXk4zCsmWCUtdhN8L5yTFqzaiXIryCvp
	 OGY31FQqOpNnJgWhG/Ms3Gz/+SUZZ7YFX+5b/CbH6Y5vgO1d0Pit7MKzRaZdcO3j3Q5zU
	 oq00G7GHok6Z4nDxTIu+k+wf53UfVFqipWpitYlhBzpuQCavydnFl0u7+RXDRr0bSE8uG
	 4/qzkSO5PkOjG8OjD6mI7ZmPbAnL3iWfnOc6TgC7iZU88uS1zuAxPsVwaPTR8p+cCGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyugGIfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7CE606A31F;
	Sun,  6 Dec 2026 15:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyugGIfE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796570678;
	b=WZuOVbZxiBACg46Dc0doZsh7mblURyeQ27IyLwDlsz2BlUoU+x+pRqoSA6cIfIP/pYno
	 whpnFgcZDhW/61UaGX5kq3EOMsO8h3smFErf4TN7y9nJ6p3bWfHKTEOdGZKqSZ2Hq8X90
	 RaDdClbTkv41SnoqfouZ3SW1ZPrTNXdgevVqqEVm14pOMsvK/ryEtYZoSmN+7lX4mS/jO
	 dYsVlDAgKk35lWXAMsM28XbSDmth9nZ4M6PYOdgcS+sjMJNn3M6a+nQqbPnIfgYE0c8bZ
	 Blpta+k5gtwK0RUkJ2kwR+lPPE2rKZvYw+0KWT0Z3nlTSblsbTSSo9Va9VrqZvoF2Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xTLgsWK+xTSDd9KuYT6hxzhtorYjkXXDSQBf2EXZHpI=;
	b=Ke4BMQSbiA5Z0GzROympUw2siPcuUCgY7rcBxg10WPyCSfOuPb0LAJdPKZH1alSAq32b
	 3I/lgdkWO793YDzY4Y6lrFIdMyEivXQiDHm/DmpxtKpEo04a+ytGhS+3keFg7DZmv9dnV
	 51EftD8NiSdgwgFsenXZybDfrTGZ/xCcJR/UBkAsWCnBgc33gSLeb5EOC/StNgIGGkyNi
	 ju3PbE9+ShOSqD815AjTKZjW4yO4FCxh38f+Cr+yBuO743aZYoJNMjRqO4uz/CdchYRh2
	 aePmHVBgFnrkibDgulzarI85kOZFL8z5/ZMheQ456/msfVl5QpzaPUPwGOX40N3yd3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8B6A1F0093B;
	Sun,  6 Dec 2026 15:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570678;
	bh=xTLgsWK+xTSDd9KuYT6hxzhtorYjkXXDSQBf2EXZHpI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QyugGIfEjEZ9HXXqD2Qx6a2hajz4y8avA/1nVqSRY6L9T7AIxD4ANgcXYrBAglgU3
	 j4oM2V3AUdD3LEkFVJCQOLlH5l0C6tC2cgqKVQsqXDmTgFAT2yRZJfg8HBCUVQHbqe
	 vpPWbxyLJBOSTcOuSgiJB8cGptFRyxrEdZR6Jgtv6bx25gSpNHkEcUOBfHzuND/mYw
	 e68uGsTSI6aJPZOyNsXi+0E597RpiTMenyWX2hFPIIjwV4TbzXMzDZnvpqiZddcVRv
	 t3Sb17X0bEjXJ33zLOUyEKAP/yPhK1yInss5/q1HFhRLvWwk5I3ZYWjQsIcXIliZrd
	 lMhliLr6ffHtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3701A507CA;
	Sun,  6 Dec 2026 15:24:37 +0000 (UTC)
From: Ruidong Han via B4 Relay <devnull+rdhan.smu.edu.sg@kernel.org>
Date: Sun, 06 Dec 2026 23:24:37 +0800
Subject: [PATCH wireless] wifi: mac80211: fix 32-bit CSA deadline
 calculation
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-mac80211-csa-deadline-v1-1-c355824d8c3a@smu.edu.sg>
X-B4-Tracking: v=1; b=H4sIADR+FWsC/yWMyw7CIBBFf6WZtUQgkbT+inExwNCOaalhfCVN/
 13Q5bmPs4FQYRI4dxsUerHwmiuYQwdhwjyS4lgZrLbOWO3UgqHX1hgVBFUkjDNnUm6gAftTSto
 lqN97ocSfn/cCby40kwhc/408/Y3Co2nb1qOQ8gVzmFq0Fh45HxfkDPv+BZSfLu6hAAAA
X-Change-ID: 20261206-mac80211-csa-deadline-69e9a85ff06f
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, Benjamin Berg <benjamin.berg@intel.com>, 
 Miri Korenblit <miriam.rachel.korenblit@intel.com>, stable@vger.kernel.org, 
 Ruidong Han <rdhan@smu.edu.sg>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796570676; l=1640;
 i=rdhan@smu.edu.sg; s=20261206; h=from:subject:message-id;
 bh=RsDg4+4Uxoq47ac0XD8HGTRPs5Tb/CYDzP/seccBHpU=;
 b=d8z8nVuUknF0Vb29Fsf1gxQpjbW1rcz7min7K58hKbfus7mSa+jU9VcIe9UIYMfkZnZZ5P2p4
 4nzF0fL1cvcCWRhne2L1fm4h/kUnKfAWnbJReAp6Pvb4uA/7+9DzPOF
X-Developer-Key: i=rdhan@smu.edu.sg; a=ed25519;
 pk=fIIMTvwLojwKL077x9p9rc5yWTqMT45WhfJMPkjDiSk=
X-Endpoint-Received: by B4 Relay for rdhan@smu.edu.sg/20261206 with
 auth_id=1766
X-Original-From: Ruidong Han <rdhan@smu.edu.sg>
Reply-To: rdhan@smu.edu.sg
Content-Transfer-Encoding: 7bit

From: Ruidong Han <rdhan@smu.edu.sg>

On 32-bit kernels, ieee80211_tu_to_usec() can wrap in unsigned
long before us_to_ktime() converts the delay to nanoseconds. The
resulting deadline can cause mac80211 to switch channels too
early when it handles the switch in software.

Cast the delay to u64 before multiplying by 1024 to avoid the
32-bit overflow, and calculate the deadline with ktime_add_us().

A standalone arithmetic test checked the new conversion on i386
and x86-64 for every delay from 0 through 16,645,890 TU. Built
mlme.o with GCC and W=1 on i386, x86-64 and ARMv7.

Fixes: fbc1cc697309 ("wifi: mac80211: use wiphy_hrtimer_work for csa.switch_work")
Cc: stable@vger.kernel.org
Signed-off-by: Ruidong Han <rdhan@smu.edu.sg>
---
 net/mac80211/mlme.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index b5efc6ccc..d6389001e 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -3478,7 +3478,7 @@ ieee80211_sta_process_chanswitch(struct ieee80211_link_data *link,
 	/* we may have to handle timeout for deactivated link in software */
 	now = ktime_get_boottime();
 	csa_time_tu = (max_t(int, csa_ie.count, 1) - 1) * link->conf->beacon_int;
-	link->u.mgd.csa.time = now + us_to_ktime(ieee80211_tu_to_usec(csa_time_tu));
+	link->u.mgd.csa.time = ktime_add_us(now, (u64)csa_time_tu * 1024);
 
 	if (ieee80211_vif_link_active(&sdata->vif, link->link_id) &&
 	    local->ops->channel_switch) {

---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
change-id: 20261206-mac80211-csa-deadline-69e9a85ff06f

Best regards,
--  
Ruidong Han <rdhan@smu.edu.sg>


