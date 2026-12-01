Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105660;
	b=irs2osv6aBu8IV3QZqfQ6MYw0ZrTxzC2DEUB1e9prKml4FtOsWJ2QqW61VebClVdoRT2
	 6x4UjWbqVnCnqANqy7qIxd2jCxV5rBIeihtaNkoqdgevEa8ltT3M3A4KLrWYMb2M4yhmK
	 653tzQSXJTCF+YwqnbbXvULOri0sV9oeqUjuIBPD36HRQ7xXGnqz2pW0ouaLMnZdgA3FN
	 K30nAkNNBxSKW1n/yTPbs8Q6kgJ1Rw7z+K7MsCH4HDGhNrKHoo1ZJi/44iJXuileOosnV
	 Q9LGqge+ZVvYgOBwPhiuLLHpoMuf0LQOydJ2EoS7ozj/GKjiMfVxupnhhnqXKRpX9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cQTlsaJKO3VJYnx4vROL7SNfvHC9bMdQDzdytSJyeSk=;
	b=CEB0ZOST+7LUQD0zp+M3WmdiiAdE6BY9mg9yARZzMr5EJU6DqSPwWYxwZYAIZgamQcjc
	 A3BbnhlcOHkdZJXbOmSzim6ADFlb2VGgeUxTAfz/1TKp+bfQETP43cXeyGzNJKXba1v33
	 /nzZampc5n3/78nYkv6WQFrLRi5kGmWZVH5iinsToF0i2J1wIDFOp/QZeNStPSaSwRvBg
	 zrCDK5Qf4jjj2d8F3RXtzv9SzDpdYsiUmPK+rPsidYnomQ6l/IW33j9Gpar5eiwuJ0Vp8
	 UwRgMhym2mAiz/rp9RnS1UqCihqv4g+duZ067BBGd5sf0RH16xuIq+E+HHiLzBwaP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrL50n4m;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A73606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrL50n4m
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso796157c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105659; x=1796710459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cQTlsaJKO3VJYnx4vROL7SNfvHC9bMdQDzdytSJyeSk=;
        b=GrL50n4mRVY8gUYhjl00a8ysDwwEH+fkara9b9iAt4UtrdjhOqFedwwtFI3Qe5+dar
         7AAlm+TZcOPGeINfUg/0eY55HICaBVJ9/8rTdiDxHVinJuv2+UoZJmJmbDRtH3Zpb5iF
         4SF8A0NXKQI3ieT/RDJRByPowpX2CU0a9HwMt0FfhrBEKRAA7ixBkr+n7ORhocveRkrN
         vnIXdNNmZgr52zTWNB4RNZhxz3mwsN4rLcfhMfXgSDqlxi+AmSR8pvI3DPDm9J0SNJa4
         Db5oHsP87PmnsoS5DOc67oc5D9nYoS1NUbbuUTbiwqiBl33TPKtX4UpjOvdB17kGLiDS
         tfjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105659; x=1796710459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cQTlsaJKO3VJYnx4vROL7SNfvHC9bMdQDzdytSJyeSk=;
        b=GNwqcHEaGTj4tZErME2ldbkQtFMpgNn/OANX/bM4ig+3MM0bnhdQpgg1lCVaLQY7SI
         TUxNC96tDJknQ+m5G8zZ0RcV+xV2fr6B7ASp8iz3Q3HBW5a2//zmv2RzQWKhB63vzBt0
         gkZloDvMZXkL+Npuk78TBWi4CG1wb5aW0NGLYqUNKl6yL5J/2Ow3PFtAkFowlceaMbGL
         KGonrPaNbysJ3U85PuAhd/w/R8yyva937xanUjueEUmDBs492nHKLF4ZtBkHfO2gTmMq
         hDIWeroZaWpgPHJp1IgZA1a89VNtlyw23LDADyNEiHUDq5QVxUZA2eK471DkBfX+UA1p
         xVeg==
X-Gm-Message-State: APuU4Z9ZCSnRTun1ZFE1fEIUwCkvSJn66nHJ535v0Ntb5x0zMjhDNDQp
	Zq7Fjp/g2GYTaEQq2aB/fmkBtDLusozccC7xsRRkXU6k+COg5WKHhqSV
X-Gm-Gg: AZFdTZeFu6/K8fMEdDfJlfoMA0JIq+aAKDHVA1TzxR4hQVDuSjCZz1XtcrN3jZOl8gj
	sJWB/WwexglVwSdIEDfljJ9KafwvIUVcnYKnksSXNxVi6dcCDWM183Q2Uq1QVxwy6H+K+L064Lj
	9VSrs6tkCTwcyWtq7PDvEtr7I0FKDEyIRKDqbl7Ibu8oyCnxNEi8P8elV3uaWYj6ZsSeL0GlZQT
	AwYIQpNw7NSUnR6zMTCKXPpbUCaehlpa41bK7t7+yMjHpV5jGH8wXSxv1zt4puK+akmKsU9SQsf
	nJlqnrWeAFZyrzLjdu+mq5Z60bVgC2+vOeuFfjhODh1MqDxl8Gmir1vUSZwzi0D2iAhFopgSpsj
	3WvjwII6oWyozxcwaDOMAUT1zDNJ7TUmGjPwBk3R7c1/WhmU0RVqV6Kfgg4ZIF29IWMYjOJp7qK
	AhwY/Hzl1AIQuk+VHYTGgK3tdfBlvW9pe2xPiRt2er4Xqd0pd9iOsiUphey4B0oiMjFBN49ossW
	X6XikH41Be8f3I4JFrUVTEMGuMalZxwSt9dNeSYq4uGOwnGYj/vDLPa1b6G9rs69dXFxZRoIXBx
	g/pkZgswS9fjqTBa3+mLgk1A8gSRDOqEpxGmScR4zcuaXQ==
X-Received: by 2002:a05:701b:20ce:20b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b5709fd6e6mr26786091c88.31.1796105659437;
        Mon, 30 Nov 2026 22:14:19 -0800 (PST)
Received: from dev-ubuntu ([128.14.159.2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm80082061c88.15.2026.11.30.22.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:14:18 -0800 (PST)
From: faicker.mo@gmail.com
To: faicker.mo@gmail.com
Cc: stable@vger.kernel.org,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Louis Peens <louis.peens@netronome.com>,
	Baowen Zheng <baowen.zheng@corigine.com>,
	netdev@vger.kernel.org
Subject: [PATCH] net/sched: act_police: fix false drops of pps-only policers
Date: Tue,  1 Dec 2026 14:12:23 +0800
Message-ID: <20261201061300.3321513-1-faicker.mo@gmail.com>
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

From: Faicker Mo <faicker.mo@gmail.com>

tcf_police_act() reads the clock before taking tcfp_lock. Meanwhile
another CPU may update tcfp_t_c to a later time, making
now - tcfp_t_c negative.

With a byte rate, toks gets tcfp_toks added and is usually absorbed. A
pps-only policer has no byte rate, so the negative toks fails the
(toks | ptoks | ppstoks) >= 0 check and the packet is dropped even
if the pps bucket is full.

Clamp now to tcfp_t_c after taking the lock.

Fixes: 2ffe0395288a ("net/sched: act_police: add support for packet-per-second policing")
Signed-off-by: Faicker Mo <faicker.mo@gmail.com>
---
 net/sched/act_police.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sched/act_police.c b/net/sched/act_police.c
index 3f8147f37549..0b3163385a69 100644
--- a/net/sched/act_police.c
+++ b/net/sched/act_police.c
@@ -280,6 +280,7 @@ TC_INDIRECT_SCOPE int tcf_police_act(struct sk_buff *skb,
 
 		now = ktime_get_ns();
 		spin_lock_bh(&police->tcfp_lock);
+		now = max_t(s64, now, police->tcfp_t_c);
 		toks = min_t(s64, now - police->tcfp_t_c, p->tcfp_burst);
 		if (p->peak_present) {
 			ptoks = toks + police->tcfp_ptoks;
-- 
2.53.0

