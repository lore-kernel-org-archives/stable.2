Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654167;
	b=Rb5uiya3FitzeitrU1b/PIpodFQ4+lM2JaWBcisj2Bvwo72jLTOY3SqWGYWG04v8FV5n
	 5dRYif3Y5uLaFQEB6exaxd7NKM5KA0MRPsa86mrLfbPFClzQ8L8+bxx8wZAnEqkMsLRvA
	 4hUZcfTUYdcRJSoHc8zUBB5S9dzAIipr0+cF4OGRjYB6BYEHixttOZpvPJe463tfyqPt/
	 BzOnLyES0txXz/npRxdTzJsn6ilbj1v+qKb1943L8XdIcAgywM+xEJapL+CKlRDkfhs8u
	 u7H3sUVd32HB7zDgpHUaCWbJex8zvbIn+IWiD/jguwqyPkkZVfbvTos+QYH/lfcPUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
	b=CJ4vYue4fAx1Svcky5qW4wnCc3GOnw79U9QinuXrtKWS1D3I/hT6gU7+xp914ejmlNLb
	 DfOxaZ8if/+xHWBgOu606rlRhpsXGnFRjxLD0JFIFjo1ObB8vgvV+OE6Ih+jy1CN6Iq/g
	 Ekb4GFxWk6TJhEDIswuk+WbA1gI0js0pLQ1IplpV8ScMFHcSXfm95hOQSIDUG6F9zk5uX
	 M2V/yWs3YRyux7HQGEnY9AFkwD3lNU7IjWWCuBqcwXV2LuONsPSumTYOAZJCi6UFMZmzD
	 E6yN2Aeb39wWVjz0tiQ3s+SE/yCvLe3ZsT3Y9hKaeCmdWb/OCf933n4V62kaTlLIRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC13C606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC13C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso22723235ad.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654166; x=1797258966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=OF75Kyyzzby2yTaNHVaJlQudK3YWLtVNqjf5n1VURRBJ7M+pGcy9pIIWUQQ5AwVKWN
         2yvLjW8QIotpqo0zB9pmOO6hwsbob9bj23a0t3jjrQvzAaxrOPuD6Dn8hMoFgimGzYn4
         ZSHTtU496h/KmDU1UK1mUo+fpjdu8eHTqyrdooxYgn6ydXhNLqpkW/hkcdejn1+rlCe/
         1VYhorJiCSy7vaDA+amuCFbzmvFEqyX0F/0ldunp5UUYYatA3cso0ZtDAXlmOZM3LFyE
         LrKYvyMeGGohoWYY/FfJHH2LV1rTfGxL63u9ylYrXTU0qFNN7/dZv2F7IujigmJT/1L0
         GP+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654166; x=1797258966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=kdD76SmO/tSYjtv3m0V2dLWzwXyIxgqvp0lRRhx4CFXokMK1ZHYQMamjjtL88pdrFN
         6wHNzMK5Aeq5B1CAleT4Slfn6K+wHMlwzmmYC7MM9qeS2j7g9/ADTqOXn0NurSvFV8Qx
         JGtmjkqw5gQuwK7iPKL1aQfmlYT1oVOOmR35tjfDHUwymFo6jGCspiL6AvyJnyfA8qMG
         JZOg3I5AWZXNcyGF4qKsGNWqNtcYAnxQE5bkiOSZ3mrd38PewI8wzj9l+G4540s/pbxF
         8c74YFt5tbTkge1dDJlyWSTT2RtO3+WPfyaW8oEOcFCtEfpz3mZQZ4IbrYxgLuc+oJ4k
         +usg==
X-Gm-Message-State: APuU4Z8o9E43cqWu4GalQY1I8AHI4YeufAhyq/frFjYArXhJRBnVh8Mz
	2B7AEwmBZhB2xR8S6aWfvZ/Nc64FHPQivqYRcY65XZBjcd2PGTYiDr93+wO5Asue
X-Gm-Gg: AZFdTZfrfl3e+zpG8/VKfQ6VtqeBxsEqzKDbbXaAJei6P89SnRFo3lpoybOWVJpBPxv
	pR5ZzMvtG0tnJVYrw87kTUI0LN5iXCZ6AF2FKOp48EJco8R570PQJ09oTREeSsOflLtNfeoIIQ3
	JKwTc2AtYfLTyBHirhupxu9/MySlwO9jL1j4XjzV9zKQC+T1avUly7vnDP0JYginwKg3v/gmD5e
	zTDWH051bpAoWGXQnGULL54aZhoo/6GmbTQOdSMUMLeV04IQ8pv29apNjTEKAMpKS5grGFQOxnT
	1RwU5wjxEDNAJqyjBdnibirq6EFT2ImVX3mjPMag8x4A8JcOCzc4667r4AI2lG5vkbMaERVZWt8
	48Ea/uwjTdJCW2q3U1v2cemLn3n3+LJS4PjCcb1YmRgz1UyFMLNHY7kTQ9LJQ9ny2atoDBxPPif
	1T4/aDTeF8SEpJLhC3Y0363WZ4wx9CeNPcGkxzJBaqKLYObZgPQPfRhGtD9tMky2pLI2+4V4JeL
	3m/E7oT7j2TipwPVdJyNS0rx7lFd08ChVuRypP7cYInztofYHWOB1YKEql6wq0NiQNEMw4qXgr/
	CbN0Q0ARdY6EwFXR32zXM6HBQFKLpSDua6NIUySco7pWSQEzzQ==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr79236835ad.7.1796654165983;
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
Received: from G7XWH7K1F3 ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3ec89f21fsm6450155ad.71.2026.12.07.06.36.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Greg KH <gregkh@linuxfoundation.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1.y v2] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 22:35:44 +0800
Message-ID: <20261207143544.51890-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

During a non-MLO to MLO transition, the published link 0 replaces the
deflink, so existing link 0 users can acquire the new container. Readers
such as ieee80211_csa_finish() and
ieee80211_obss_color_collision_notify() can also queue work embedded in
the link. If they queue after ieee80211_link_stop() cancels that work,
it remains queued when the container is freed.

Wait for RCU readers after restoring the old pointers and before
stopping the new links, so their work is queued before it is cancelled.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261026152654.80697-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[Zhao: Backport to 6.1.y, which lacks the later per-link rollback
cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear down new
links on vif update error path"). Wait after restoring the old pointers
and before freeing the new links. On this branch, the CSA and OBSS
completion paths queue work on deflink.]
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Changes in v2:
- Restore the upstream commit message and complete sign-off chain.
- Record the 6.1.y adaptation in a bracketed backport note.

V1: https://lore.kernel.org/r/20261207053141.53959-1-enderaoelyther@gmail.com
Review: https://lore.kernel.org/r/2026120713-half-relax-e473@gregkh

Validated with W=1, sparse, smatch and instrumented hwsim/KASAN; both
runtime arms used the same test-only beacon-reader hold.

AI assistance was used.

 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index abca9d627cfc..1bac539608c6 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -257,6 +257,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;

base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
-- 
2.56.1

