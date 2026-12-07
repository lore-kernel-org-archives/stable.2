Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621523;
	b=NdGec8rqWqYPChmSueZQ4NtJdHwtys3cg19hUoL6Isks68bL3OXRstWxnwQsJRQYSIN3
	 LxduxOCSXLxn8sItosQRKKr+CT0Q8ioGbGgmE8xcmibNifsCFCM+Juo6aeBkhgKOJCnqx
	 L4IRxQVgoGgvtRrzYAFknktFh2nigPZG2wWr7yumf8DVv1IoHN94EHdgH2eRUgjSSeDq4
	 4afNgy4WbckVIP84r+xL8FpxHKHSPFi27SjOg7+37CukssJZ/ebE6w6niiD8ZiV4HaF3L
	 4QFARz9SNtriwi54vJ5WU+uAZVn+psxGAb0WxvITM9s8v08GSbgJlIG50z1EiLY+OrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
	b=A1LDvl3d9TSxMtY54Ie/S+FTxaTHrfFo6PhkS+zed7555C03PJTgHrOZ7TPObcITFiJ9
	 0M2V/Bwr3qH0mxI9aiV/GktTThuxVTQAv4PaD5oogp2+JJCngIPrJAPG7+DGnasA7p+qt
	 nFoaHccyj0kr1uIGzHDdYSFtrDu8vxq+KF6wI1B30JFAabBKiYuhbJ3t3IYe59DhysTYu
	 G3+hwNpepIFYuGa90ZlFpsjrNE0FbhqvPtSrh6gBCLsD/yFzqbpivyXufkq59bruDkxL8
	 q2jv8+zzHhKQ+0w2/YIBW6ejzXG9Y2jP40HXKxpZBKzGy3vvfzOWD/8j4Z700icxZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC3D606A324
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 05:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC3D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPwI29zO
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2e9ae391a05so18858635ad.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 21:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621522; x=1797226322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=cPwI29zOSDMY0wYlnIXmgDgqSQwaBZzHsVRDGNst28WMEFtSYSiChx5m2k9CifS+MM
         veZeLpuX+m+UwvpIW8sgFiOtx83ljy2cTuGtHO2J1RJuOywKA4zonHYomamLNItG/XGG
         XOj/APipoiYcTUgcbU9FOijuwKx26vWCi6GPrfevBZwzJEBUlOmwnLvaB9h9KHasZtZ0
         LQjYacFRgT5+wL61Ixgf0A3ZieB3jVRmXDVKHRr5Q+ed6duRokgxqHOx9T/O2Ym5DJDO
         ICXUBlXTr91QDajLDhDVqEpXKl769iNaqgGXzObpUTWV2QLOBc/4b77IEeZQcH/kzrhg
         hUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621522; x=1797226322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6D9A/4wC5zIcRA/DQMSLAcnn4OgsugUXTsRTGixJ2c=;
        b=jeXvLprpjnR1OE6vJQrJNqpG3JGt1QVnW3gNGTT6zG5jcvA6ZtIniKxZYE+TgkSQ0d
         9jPd9DBkq9NClkbLeZBltBBXhbeS6xjJqpzYSOdhVVR57fq2uFee3YOkxbpZVLOYM19g
         4MJiS8k7t27Ae3RSmzCiCoKY+5M7C3vY/qc81hCvNV3GiServYwTwkB5BMLK4wa3qZ/g
         0J/5HHYGE/NQ1CtRxRfxTik/U5MRaR7+qEI5qwbT8QZM4/PQXL2x6SGXl3V4yWLQSRUJ
         2j48TU6uq/L9PgQGyCrehe3pkyTqlnAt/nj1lVAtmyVdZFYk4NsH6n86uWCkmDi2BGOt
         JYrg==
X-Gm-Message-State: AB4q+uFICskAluXfkVc4mavRs2Gc3oFVxOSo3h4AthbiS2ky3zCYOBnM
	rxO7TDZSNm72tLyYoxFDl9YIeYezIhD+gTZbSp7Rnz5FrfVaAWLsuxFH44tIBFwe
X-Gm-Gg: AZFdTZdbUWobM96M6JHjIaj7ajBlbRQ8OG3lHQlGXIAmmX2J+kG8p7qk9zeWavwcCve
	8Lpw+iIucOsuE90iY1JlrM5t1aEOgXAHwHHjTPBuprx02DPRMfcs4dbB0DmLWXBMkX2l+w8194E
	x39pSVIrgZ/bLXpM1Zyu9GMPD9PJUVmptvMZk+h6FF7yvD8TH7Eem2GZnb+bEICXy0oCe6piGIm
	fvtq97UowHH5SbyGcQH3BVYsHN6lhSQzbEZ7rVlb+zhIZdD8Wh2ktSf+dwqQDmh2LY7CQA4Ekzy
	WwgKh7nsbAXfNQpLXQLwqg+fP/Mgl/L2Ztg0xj0TCCg+jHnDh5FLkbI8iSy/P1495TUuvXG1IbQ
	BkqJT+Jjl7r2vLPrhxMY7VrGwudPGocT2mrtPMnjrrHEwZru0sxtokIcGtfBFCUGWkZ5nl+fKQ2
	BRI3zhKpypjRDnE6ExsjwyL11wDVLweSta+70/LyijfmCNCSuVgVJL063nZA/Mx6FhCem2t65X3
	5u7RgvOFwejdMMqnnAig9UA7C5ngma9Q1y78hJE6TlBrNO/mpNbVJCdZXAvJr8kmU25QViI30xF
	Yn7HsDoIYeKJnNjJ64Wsb5yqGB/vCvkBmlocD8w1vZfThwXfJw1uflu5dX5TnrOm+bNJgA==
X-Received: by 2002:a17:902:ec86:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f197076780mr94883635ad.2.1796621521746;
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm43193975ad.74.2026.12.06.21.31.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:32:01 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.1.y] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 13:31:41 +0800
Message-ID: <20261207053141.53959-1-enderaoelyther@gmail.com>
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

On this branch, readers such as __ieee80211_beacon_get() can acquire a
newly published link and dereference link->conf. Wait for those readers
after restoring the old pointers and before freeing the new links.

This is adapted from upstream because 6.1 lacks the later per-link
rollback cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear
down new links on vif update error path"). Its CSA and OBSS completion
paths also queue work on deflink rather than the newly allocated link.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
This is a 6.1.y adaptation. The branch predates the per-link rollback
cleanup that follows the grace period upstream.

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

