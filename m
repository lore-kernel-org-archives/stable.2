Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748962;
	b=oaZIqfotM8bsOD/fBrXlNcMSD752W07ZSsyaGaKFFS9oJtTbyQ+5JcGyhDz7GS5r7aBL
	 ef6lj2ObecH1SrKtB3b1ZMTajri9aA/10wpXCpivyCiV7xVyAZbGVMAsJXSdaahCRJAO/
	 eUejpOk+5YzQ7yUzJGqGxmM6fbQkP9GKWbgkVtSpDMfsTgRZo9Mm6/g7ssj3NPATBunqN
	 paVBQaBLh9uH4TO3DBLxaM8ZshbtzWcrenCetz5sgK4smpo8M4nmXlX/C17CepWV2h2Px
	 H2rnjPr3SmfiMmmraG7hSmUhaj+YQWooxcTjpDYEESVHvif/KcQ7LzNwYW6SDYVDfTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
	b=VwQ78jQJ3TlKGIcU83gcG0tawKKTAlPAi+yQqbqrm6PZWwAXjmHG8nGUFVWg4ZE40hvl
	 WKVC/dOelFF1djujQKeuO7YBzE1C40RJDol/dI/usW4a2SgUt7EI01uyEx3gcBl30H1sZ
	 2eoWVUnsAl6nBNUrZyoKKI5XnYxLPWPh6dWCEDDIM8OQj/2f5JeNzVoSFHdDMnZf2wxK8
	 bXqDVYcG0lLDYB26L8gHh551HL1p60+tdIWVkL2glOADzk5lmDo6qrv4Yvw/kU6Ne8Cza
	 7qpaTX0WlHqy3dig2if97uE5I27D1BBnQLWmE4kgPxGY59TpYEr519EFf586WGUff2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKfLn5Iz;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C005C606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C005C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pKfLn5Iz
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so4171060c88.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748961; x=1799353761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
        b=pKfLn5IzTDTBO/5MlySAJBOi8+xZx8LrVxlQ1W6OzR96S5b+yHSVsxk/I8MlcL5SgE
         aJaYqA1WRhKQWKe0YSo8wQmBz7nQVgSQzP88LhrWkk5pvN+lD6KjEN0s3MWmAqovuhsQ
         +qa3+HfBAJCE+cQxlxagvBferHQsW2DzACwUk08e56EgB2gUOFD2PgDcyEa2TC/NAMBQ
         2IlCTB2BRYxayZ9Eph3uf8oF8e9R1JPOeDCe8G/kiwwM5daxVaQ79IC9sgXqbGACClke
         VKJ8vvk4TLNJcig8XcbDRibrhn+oE7wdW8S8t/UX6Vd+e/4eAh67ln6Sy9fgd8k562Ny
         FChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748961; x=1799353761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30U8MqiERe7ysaub4qeond02/vUJf/ZBpeCntOzAulo=;
        b=H4/d10k7q/UGjD7XEdMh6YB0eptln5orzxZ5GhEh+i97jBe3LdRaPV1LDy/nsJf54Q
         giZmAX7NeVf2Z9eQWe3tPQwAhWGgzSX9q6MjIQv+7lXhFdOT7xFPD1zGpnPaqKpcGfCe
         UkY8lsA+N/XqodBrUxk16oWCHtO6uyr9AhhAiz2BZTmM1bewsVbm8AQ3b6rFfqcXrexm
         6uaXF9fUMkW7q7YePL16E2mtD8nQ74DfUXOOUxXtMWjHbsGnxDXPSMpGuvDhcoeiN2kk
         79HNqSpPyE4lDyLGmpvMUpXa9ao3L8MLrPMFTnqQsRzcntNHH/U7U9aXYeYfcrx+kB4o
         Q8gA==
X-Forwarded-Encrypted: i=1; AL+hErHVrw4q3u3+l2Tt0LWz2qzkyZrSJ7dFX+9b5trEikQBi5kPnBgdnEuhFmpLprgq8kTRVTs0JbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtKQ8gezhuWiolMJSIY6+bbY2lHXQaNACZdWNUMvMw8ez6Q53S
	5fTW9lYLwi9cXmuNxdf6w19dn2GSvO3Futyscgog1rxiKl2W24LkMBYr
X-Gm-Gg: AZFdTZdq/+0DLNy/tCuQl7YhJHog2kfcHWPb7b/AqhjkFy5iwoUA6DODeJJQPx5c/5f
	Yv+P+yHouTQ1urZwa5V/qxpYofaOZi4Q1Xi23vvEYEiTIp/Hz/DRsm5pCfdP+JiR0ADTKyRxbdc
	tgFvixlFNnEKl824HYyzvE7mUHI87PuW5VAhM00RVL249b3HgydJDtWm63SzYRlLdedX5kXhKSN
	owzb5otp0Fzrtu5HUUbATyMO4OuxB0vaZFyh5XR5q7xnKAf6CzaD3lb3zT8tUwt3/MU5Xjx8yJp
	XEGY5XsxQ4gt3oBjizMUj2IxsiKIpCL+AN8I1cDZKttXVCpwv+AOCE7IUooe45TE+LeCXMQe8Mf
	FNLha9elD3J5qqdNJLUeJc4yVIi8biCzkv6dKX+KwmrzE9AR7+4v26eYcTNP9Ht0A+fKkFAazlr
	lhM8PyXGS1MfHzpAIz332hRCvHvqhCx1NSdFaTfWYDXOQH4hbNGxxaQnFznMvCPWtLpiZzKmMeX
	cu+4qnE5hehO3oVwu1+WTat7VWn3Lqx3sX+zL2URNxJ7P4P6dWjsk1pZkGVNnhxXfCRpM3qZYmZ
	cKu2oypmHbldTgCWnp/NP2cfOMuxrJNmJtg=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr44993649eec.22.1798748960743;
        Thu, 31 Dec 2026 12:29:20 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm86237988eec.28.2026.12.31.12.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: cfg80211: cancel regulatory work before teardown
Date: Fri,  1 Jan 2027 04:29:16 +0800
Message-ID: <20261231202916.3225750-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

cfg80211_exit() and regulatory_exit() tear down the module without
cancelling reg_regdb_work, which is scheduled from reg_schedule_apply(),
or cfg80211_disconnect_work.  If module removal races with either work,
the module memory can be freed while the work item is still pending or
running.

Cancel reg_regdb_work before reg_work in regulatory_exit(), so a running
regdb apply cannot requeue reg_work after its cancellation, and cancel
cfg80211_disconnect_work at the start of cfg80211_exit().

Fixes: 007f6c5e6eb4 ("cfg80211: support loading regulatory database as firmware file")
Fixes: 09d989d179d0 ("cfg80211: add regulatory hint disconnect support")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/wireless/core.c | 1 +
 net/wireless/reg.c  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 96cd601..b101753 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -2333,6 +2333,7 @@ fs_initcall(cfg80211_init);
 
 static void __exit cfg80211_exit(void)
 {
+	cancel_work_sync(&cfg80211_disconnect_work);
 	debugfs_remove(ieee80211_debugfs_dir);
 	nl80211_exit();
 	unregister_netdevice_notifier(&cfg80211_netdev_notifier);
diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 090d217..3d9d653 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -4454,6 +4454,7 @@ void regulatory_exit(void)
 	struct reg_beacon *reg_beacon, *btmp;
 	const struct fwdb_header *db;
 
+	cancel_work_sync(&reg_regdb_work);
 	cancel_work_sync(&reg_work);
 	cancel_crda_timeout_sync();
 	cancel_delayed_work_sync(&reg_check_chans);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

