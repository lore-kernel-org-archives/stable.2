Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453624;
	b=mjpLddrVBlO1SFXCq9Jm/Va6kWa76VUm6HvCfOH2Cpr5hjV70KYvbcDw5q2ypZ9HaJZO
	 NuCKYAcr0lVVRH301ormZpc+A1ys1KuHbb90akH2BQWhJewfbRzTtVc0UhceDS1GVUCQ0
	 //U7cusvWuilmLb5CQ9ljSuaOCr240hRIgR+pvC6PM+qWL7tUmjNsakJh/9+t//CykZGV
	 XHjyGmID+WJVJwak10N1Cn/45t+OTYPFCaGYhIw0QtiI99igjEd/WH9awQ2cpcCbItxPA
	 ZrjGBgfCN3z0pnE77giBlKYL9J6eUaVfurip8r0CkZtmib5J+397xh8+9PxbEimZ49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
	b=0vMrVfZHA3rJWfYN1ZHtL9agnQURdje8CuEBdW0NxdrvSlGMN+EyNROrZzspxmJaHzpo
	 o9nIC9i5ECDjmMHxmj2mC/LoeneZJTJb0WO7jhYJgeAmCI/qcRuNmlIQWQ0EMH0rWOEZu
	 lMX1IKLy+OKT1kO9iFNWbUqM1qxBYvos1tdnvEq447bpYpaNpwHKe0crMljZZhzcQuKjQ
	 piaxfczmWMmC+Ouu3AURgJdUKo5LGeDbFTFV4eBC3Hi6Gg3NnACwkZOSgKGYgwQMX/uev
	 MgMeh3rLXhdjHeT0wSqUlc2fv/CEo7exyC9TxifnU8XKOx28SgB3T8P61Tdk2BwmNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDSfE/Zn";
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AF7606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDSfE/Zn
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48e94879f02so549041fac.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453622; x=1797058422; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=WDSfE/ZnJ+eAj6JCvP+6ruVNdD/8IAMa5+887oxC2wWcN+MalgYcPBVwUdVlIcWqJm
         dkJpE505JDVx2VzNWPWcyFMFyQuaagHAPs4VsOiHjGlqkTwPBml1OuGrT2JjhpUYAtNm
         pjPijiFY+m2C2W/3i82qCUdhIzY6edznM0bvHKtAe39nn0IOvdPvhYhizqqFVh2M49q7
         CCwYZvPNYlWlNKhOZKDusE5NddipiliVonk/EWqqP2fQ5Y5cMVLQnkDwfuPMQPkTgaqN
         rLAZnpn4sUmdZuQzxv24AE/y+W0FlynZ+F3GJhmGRVbc5dtnOk/EysMGzMl4PlZAmd4k
         D4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453622; x=1797058422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=Ngp4uCVQX39f0IyCu+n2iOVu06qyIGNVVmbRgh/KuX6GZbeMAHHe4oAt5hTShRXnl6
         yyGdjJPFes3WuaZHRMK7HUkDg4Rmj6e2BjlJB6rlEnqRhwDVJTkhasdSBKjy6IuARg/P
         MKaPL6vUo7CEL3uDP8xz8WHbMNDpKHD1c+7gmo1oN2j3ih/i/Az9KX9OHQi3fo+NhkF5
         wcL0XlHIGWPTuuhTdpQK0OIr1IFBn85vhf9+B/a4cnLYH5i+kbxnaJKIkkXE5SrPitXS
         CafBxSL+6Lj7FoX1xnHWZcCJqYJ0Kg5HHpYoaEvwI/Gt4ZI4Prb2NecJTekxyfMCdc4A
         +FZg==
X-Forwarded-Encrypted: i=1; AL+hErF3sRkygcLPDKnxAtfBW3A4wZqcAMiqhAiP7wb0lxeUZrB+dvRAPI1WULDYgnlAh5CsbWqBhcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3hfzHcNOUIQt3TzWvmyx86vQ6H6KSO/6j5RXlkjL53Nb7bXBK
	GVUdw6B8Pftt0rrgKpR1Su65X7C+vfRZLWBtphycq5krjbR/e9Y9EzNv
X-Gm-Gg: AZFdTZcUmTX46oLL/KOrLKV7uBX6bO4bHlz09Kk5gCBq1iQtJaiq8ho1aTChslaRv2y
	r7fwj8dkOXQU1612fBmSQyJayrWBQdVrkb08PXsa5TdSv7no0xtg09YVmfzzUgyA2/u0K8HFhng
	hzDYiZjSqlOixouFUd2mOxvDOxUrCdi91UeEsIV1NIQV628qAplRrEuX2R4D7YfwyBJmPFlX1hy
	pFVmiqMMSIhUwzyF3yi+LkTf/8rB/v+G2fH14L+pU06yvQbhfZfrz8UQvkdVXiZeBDjTyTSCjXe
	SAAL1SVQcZNP4iNxRS6eFjo873xTnW6G9c9wdN9NeZRVwUZm6PvSAW1XwVEOEOodyohKTri9+x0
	Dos3PQ0NtmGZVowkBtIokxkr0Uh9jg1FSRD9sFfn9mDmpsIna9U2JQuX7AX4YeUDK2KACtE5MK8
	Gy/+wZK2JTY/GnyXJ2Sb5TFi4n7Qg+ZAqx4DtXNwPV2XCDJQc/quyFz01wCmg0EkwpiFFMTQR35
	/EDjyjEGJ2/6wfF/bUa2zra93JIiAJx82AHthFhWNhGBCQ+I0c+r/dP9DZfdmHzRel7WtgrM2Cm
	EmcE+hT6RoagzOred2jTir7Jt9CVsq+o0YBeX6wVtkFxLSFNIZkUEt6wVB0AIk4cK4/O4EWBXMI
	9QmurAbLSVqd9NYzqop7RG1FowXJvKV8+lTime/cSt63ZndPI4rU/POlS0nNlEmtew+jApuhzOz
	ygHNl6mKMZ+iO5dBg0jqO17s9kJf53yDy+fD4fC8AXJpSMeC5Fwsv5sO0=
X-Received: by 2002:a05:6871:73a0:b0:48f:e0f6:c45d with SMTP id 586e51a60fabf-4e3d72daca8mr3489427fac.43.1796453622621;
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
Date: Fri, 04 Dec 2026 23:53:32 -0700
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAxEr1J5jUUSIpC4CmKRj0uNVAclaVWp6
 t1JYOHF88y8HQplpgL3YYdMKxdO0kCfBgiTkxchx8ZglLlqoyyWxc9cMQmJk4gpeRx5o4KrRq2
 iv9hbGK0P0AyfTL+sCR7PP7f5m0Ltyt7wrhD67CRM/TXXeO4ntFU4ji8mXPM4ngAAAA==
X-Change-ID: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A spare-only read that ends partway through its last page can copy more
bytes than requested. Separately, OneNAND uses low bits of the main
data address to select spare bytes, so a read or write can start at the
wrong position within the spare area.

Limit the last read to the bytes still requested. Take the spare
offset from the OOB request and have the bad-block marker writer pass
its offset there as well.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (2):
      mtd: onenand: limit the last spare-area read to the remaining bytes
      mtd: onenand: take the spare-area column from the OOB request

 drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------------------
 1 file changed, 40 insertions(+), 90 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

