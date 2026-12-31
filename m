Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748997;
	b=xPt/FOcwLO4GhzZ6xpw4HCYeRajbfBoGSZ662xnk+Luz4kvKCemFLZbC8tivT7gghTMF
	 bqbfA2rYhbLz1LtubUOQ03e6So8Q2zV+wJJJEKQs0jt/xL2OSDn1NJyk6heqiYFFQfaqo
	 1BA1YllO4cEcjfWKfhc3eJzJUBx+0/CQw7R4t/1wkEzo8nrZiEggdeg1JJghZHHcvWFJw
	 saStffrfPU8xaWdUf1ukJBZQlxnuI4njmFn2L66zSviZAeSoiBPVJSZCiGYu1j16zdVAb
	 UUT6xAuIPnEvuZ9vaQ7RrMfhME1da+puEP9tHO8kiDOnPcF8eC2p/FzvfpcvgH70FEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
	b=EWPG7rwfQnKsi/FW+zkFM/OTwySfRXp79pZOLj2vPq8xt+T4SZB4G2sEGHL7nQf6XClz
	 1HNnPwFbsY4Gq/iolfiSOka/u8ZAi3JZZ1P+7FF7f3ykf3ZHCZlhtXpQvERv99mRZqvTS
	 uF73rhY7lGAl/dqDmKc0ZqZPhaGkU7Fbzr5mfir4bcC2ndf1W/2B2pqSbNARQ93kx7RrA
	 CyZ9TnnhJyvRzb5yAaBBi/LQavXxpxDgaWFkFouOl3SgOCr4OzYtV7SmGGgekdC/vUe/P
	 LHGjygQo7Oj5fD6RQ16FPUteLGriMXlpcUy9NYuglOS/2yJBw0B72sOptLPSTpTo5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iI/cdQEN";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D0B606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iI/cdQEN
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d6231bbce7so5464727c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748996; x=1799353796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=iI/cdQENuuyShBX+h7fvvPVViyfkErACf4PPgbK0MAB1niETw5yfsQTRG3/ERdK/Ue
         vBADG1FhgjC+/qTeogkUaz2d67YtTYSM6UoZzxTgbR6M8aXSDS0759ZCtPLzJQrgoyH3
         tVOaVF+xy+DejJMPQhsSGj0FIqDaLpFqcwkPJQYEZpkJvU6mSjK3Vwm1KaEcByDd6pjA
         jw+/hom5YPtUaxrvHjn6jNpwGrmlt8WXp2ZxsRYTuCHpZwVjixEH67f1zMKOPIrb5PWe
         czyzVAJt/0CQnPVcr/qnUJZLOHpEd1PjwQdXjJ4E+TkON+CrEFDhrvHPXgQM9A/celpG
         ALUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748996; x=1799353796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHUCkO5V63V7yVIhVj8rbWG0/XHduS0nwlg9NHl37s=;
        b=BQCH9fQ+14Z23tYUGQvT3BMt6aCBzt33gVI4/4p3JzMNH9tjPYlmR3KCUkkleKBCBr
         aJZerLEgASKzn4/Ejcj6onW7yzNeeZL/enRVi1oj4akH1X8mVopfN3Z+codKm7LFYwHz
         uXCy6BEXwsqki9VTf8DCBGhZP6QvQFvOgzGOc9cpsMVcDK4sEkMx0ejMnLquehK1wcjH
         VHuESFuHSgcUJ8FeuzBV6iM6+aCm1UIXC+OWadqC/yjQucU+LukcDiBXDjT8N+oX6i6P
         KXmNouIq1O5ArmwEYJyhffCwlAEYRxNX5xY2oqXB2xQRmhawYTxkx9BW+R9tsD/c52oX
         fvrA==
X-Forwarded-Encrypted: i=1; AL+hErFEfWr9yKozYq3x2s/Gw4FpL0Hq74bQJz2tAuGnqZtUhBdOikYLx9df2orS9C4LjKKsq9JSh5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4VKTJQA4uCAbcSprPVAxtT7wwi0y8gZlLPehOrtuWDfDukqg
	q/GeQhDhpY71uMopLXq22J4JRrCuVSxgvgi+xeHQIgr7rA30Iq65Su11mZuHxVPyNmg=
X-Gm-Gg: AZFdTZfo3cCfroZmDyYmr61yLl4nBoa5xQH937YV3+sJyZYFQgvJXL2e14WHd2wEqxg
	ft1Lp1tSYNm/MIVPtxIUig++Sc1UlM2avs0juDnaW4XuFoelrvDgzwBTmiqIGalqOn0rTvCxc6Z
	ZD52kkOwIpt7EbXCkqh6eDXa2KqZyWd1EFUPyJ8Xs8Lyi30cD6uHL7AHUDzBba2bD6HAEiIPqb+
	aXw8N+tqirW7kU335YidYD3yL6RpmYzMtWoYdD+QYjCRWUsLMltviIDpgOp1lNo6+ALEucMWf7e
	xwIt9JnuBpv0pT3ZS4vHEWO7NAZU9pvadoFrOmwiCrdK+33v0XB6podgKviuLpKTXdhv9ypw5Px
	bnYf+dgI+XK56fcpOMgh9h09ihRZPv81axsZVQAIccHMrb6hOyWnCV9zxkjwCg7RMZLXJOCj9U4
	n30opFDTRAf1BQX55E/BDKYhaq7xlt604viTo7NTO3ZwMwHTEUc0m4EGihz/HkU226nOI+O/MdE
	e9n9uncCaDmoD4Be34c7HbcPXFKgUyYLJK2rL5dPk7w45QL3s0V2qw+i65ZnGeptuG9vBCTBQBE
	3VRwvDd88+YxQFJw826PB5hZj4U91gYuICI=
X-Received: by 2002:a05:7022:ea32:b0:1b6:2693:9d05 with SMTP id a92af1059eb24-1c9b7db2b2fmr40345966c88.16.1798748995681;
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109952354c88.1.2026.12.31.12.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vt: initialize SAK_work once instead of in vc_allocate
Date: Fri,  1 Jan 2027 04:29:51 +0800
Message-ID: <20261231202951.3226637-1-0xbeac@gmail.com>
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

vc_allocate() reinitializes vc_cons[currcons].SAK_work every time a
virtual console is allocated, but vc_deallocate() never cancels the work.
If SAK_work is still queued when the console is deallocated and
reallocated, INIT_WORK() overwrites the active work_struct while it is on
the workqueue list.

Initialize SAK_work for all consoles once during console initialization
and stop reinitializing it in vc_allocate().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/vt/vt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c84..fe1a270 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -1223,7 +1223,6 @@ int vc_allocate(unsigned int currcons)	/* return 0 on success */
 	vc_cons[currcons].d = vc;
 	tty_port_init(&vc->port);
 	vc->port.ops = &vc_port_ops;
-	INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 
 	visual_init(vc, currcons, true);
 
@@ -4114,10 +4113,12 @@ static int __init con_init(void)
 		mod_timer(&console_timer, jiffies + (blankinterval * HZ));
 	}
 
+	for (currcons = 0; currcons < MAX_NR_CONSOLES; currcons++)
+		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
+
 	for (currcons = 0; currcons < MIN_NR_CONSOLES; currcons++) {
 		vc_cons[currcons].d = vc = kzalloc_obj(struct vc_data,
 						       GFP_NOWAIT);
-		INIT_WORK(&vc_cons[currcons].SAK_work, vc_SAK);
 		tty_port_init(&vc->port);
 		visual_init(vc, currcons, true);
 		/* Assuming vc->vc_{cols,rows,screenbuf_size} are sane here. */
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

