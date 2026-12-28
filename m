Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478141;
	b=atHbcUD/8/iYRLWPRLob1uqLvuzi8uHhReOVaWD6ESKnT7i5bJEmlLpuAnyimjCcTg6k
	 YDqSbE24RApcVu6oH7LwaA50QhDhR6GCIUntqWcdFiZw4NUI727DdHuASDvIRiQwwqyFV
	 7d5uIHm33FlOmcFSLJ8T1ZURbAzzmCizFkEcfdPdg5qt/FtxjshUWVMLFuYMzE3HSrAll
	 CjRi2k7LIJGNQu65G4qeTOhMGWR3SeGBbgGnjzDXdDdT/6+l7BpcdycZ+3b6N+Vlk78XH
	 O0fdVUpYw0yq7m5fqdLAfrwKrCAs5nFbrLPwWUv9XIGukbNoQgANeAkL5qfC1sDtslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3bHPkbW7EvKmvoK6bXwr1gfAt7fk1OoV8NhhsYIcMM8=;
	b=MhN6nDoD0biGr1Xz7K78KarokNf80Qyl9jGPrn2kt28LPSZz5GTdf/7NSW6XID1fdn/D
	 i9EHgPWoNDJtTaB0hH+Th7suWo8xkX2er2Hjyaz9EWoVOCR3aN4Cs3ev4mqEvDvAzgJmm
	 oXh35z7cCN/MT8teG6mS1eH25aEVJkXUQj4QUEUYEl70PO2+1AJ7H63iTHCoJsjUTDaS2
	 MSoI7vYMgA68NFSMd9nkqMMs+POZFb0SE0Zn+yBCg0oBRrp5Ehm3qD590M63FMb6urdmA
	 1j+MguNFirwKBjL1rwChDL7IBj1MXUdx+2u41tT+nCSzOiMkzSSIZUI5XhxNOYqTv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvR+pHpy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B20606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvR+pHpy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso35529325e9.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478140; x=1799082940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bHPkbW7EvKmvoK6bXwr1gfAt7fk1OoV8NhhsYIcMM8=;
        b=pvR+pHpyM4SWKeW/6InGu/XzGv4wFyLJGPrHzTqKhAfvxCVCQVzaz0gX9w+zVrI/fH
         DOwV1Rkm5ODDF3LG/Qwb1jCZfk4qL5w9xQfOYp9JMXMbEmBNGjQ/eYO3N8KUlSdWTN8k
         ypqsDVJhQ029P4crCy+pHPqvj4j6LpOfVzQ8Grr+/tNGYoFDuTXzjTc68T4jH6ZeVFIv
         p2jyEXGnuGrtikZoypnkFrChRUKQVLrCcle8gZdjuweLjkmEM/zA5tVw1CJz3Rc0CWas
         o1gC6yVwPPCsxyuDmQH/KwklC/RK1eYW/qRTTLUQvhknvYh/aUROFwEIWQZ2VYwrqIpO
         SxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478140; x=1799082940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bHPkbW7EvKmvoK6bXwr1gfAt7fk1OoV8NhhsYIcMM8=;
        b=JWCo0a7Kpa6McLtyU2Lbl8cRU74GDFS2F5I75/icriDcZvnp2zcotMzMHzeyr/Wby6
         qkTNv2GOUC0aEAIqjO4XV0jThSVP88oNL9tVU9inuGEu5tF74NeYGG4tU0bJ+C8ila9B
         p1anabjNaUPSD9+1k3os37Cmg9BPX6A7QTpWTiLtUzRRe/ULmOgePZOm3/KLx52YkQzn
         bZnC/fC4COQaXxOJTseeG5pdop7bE+zfclqeA1VDxSVnNnSaV2jYLspuNQ//kviyFReo
         /EFSrIPqk/E+zIr1XJ3It8RjgQjrvDpwiE0ZycUqoYeD3rE762GLBy3LJdDVMAbxd1zG
         p6/A==
X-Gm-Message-State: AB4q+uHG82Ji6Tykho7uTcgKCtnG2cNeRGebWFUAejno5nkVpKPbx36M
	HXrBIZIYy2Iyc81sgjPN40e1Sf8YvQHEhupZ87ZpG7j3P+/S7tmA22q17bkwqVcHSlA=
X-Gm-Gg: AZFdTZc3IKme4eC3432zSZNqa7nC8aJKo0f11nBuWalhqwwTDrV0EPU2XS/YTtWW3yp
	CsnLGP+S1YH8HMPMoIz/TUP6tobsYH2SfsqQo1+oJlUfsrud8hrzH6wJo4qoJEQwf06L+h2/0lJ
	UmupgcX+MkVy4JyQYUuAivntl1Kf+UJ/T241LbueSzZyaD50vgJiGR0DK5ifeyR+Ybd1uGflY6+
	zWsUllUzrgY10EdjR+PBsVdkNamkUqNimqFNDjkyV5wY43vpNWV1lYNa9TFq0yCzvxlzsnC7laO
	+vAVVj3MBkVLzyVBiB3ANhWYuYthIlJNhQCR54ndBNffBcAkC3Lnqq/8nVvatoCX+XvU+xh6MnQ
	y3BQGfYLNevo+solYyRDS59c8GFrAoYe4zGbfxPC4/HJE0/8RbEoAt0jqcS/w3sBcPH5JRY97ok
	vmn9xfHS20QrhqDziE56cmzjjpFSmu/5/TCCr/Tz6UNn0EQiY1ekyIF21QoCk/Y9y1+Qh8RrUZu
	7UQNjkg2ZnQONDkU1lA7feIKDLGKtfDOW3WvF1bKcL5dcbdqgQ+Kle978HOHv0eScKXPsDea0Rz
	nuNpXRyN2CcASZAImlFlO0y/EKLyqDcNoOFosPtOVlojzQQYUvTJ28vVbYF2FffCuu3U
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr296636545e9.4.1798478139730;
        Mon, 28 Dec 2026 09:15:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm368106005e9.0.2026.12.28.09.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:38 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] kernfs: check the active count only before a node's first activation
Date: Mon, 28 Dec 2026 18:15:36 +0100
Message-ID: <20261228171536.195324-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121905-shortcut-regulator-a1d9@gregkh>
References: <2026121905-shortcut-regulator-a1d9@gregkh>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 4ac90b9c4e94981da57e50768ebc1fcd2db79a94 ]

Writing 0 and then 1 to cgroup.pressure hides a cgroup's pressure files
and shows them again with kernfs_show(). If a PSI trigger is written to
one of these files at the same time, the show can hit this warning:

  WARNING: fs/kernfs/dir.c:1480 at kernfs_activate_one+0xe6/0xf0
  Call Trace:
   kernfs_show+0xa8/0xe0
   cgroup_pressure_write+0x17c/0x220
   cgroup_file_write+0x17f/0x440
   kernfs_fop_write_iter+0x20c/0x2d0

The trigger writer breaks its active protection in cgroup_kn_lock_live()
and waits for cgroup_mutex. The hide cannot wait for the writer, because
it holds cgroup_mutex. The writer then takes its reference back with
kernfs_unbreak_active_protection(), so the hidden node has one active
reference. If the show runs before the writer drops it,
kernfs_activate_one() warns. The count is still correct: the writer
drops the reference when it finishes.

Nothing can hold an active reference before a node's first activation,
so check the count only then, before the early return, which also
covers a node that is hidden at that point. resctrl can hit the same
warning since commit 2d77f9768850 ("fs/resctrl: Prevent deadlock and
use-after-free in info file handlers"): its info file handlers break
active protection on files it hides and shows. Commit 071d8e4c2a3b
("kernfs: Relax constraint in draining guard") relaxed the same check in
kernfs_should_drain_open_files().

Tested in a VM with commit 8996b7c8174a ("kernfs: recheck of->released
after acquiring the active reference") applied, which fixes a separate
crash in the same test. Six threads write PSI triggers while another
thread writes 0 and 1 to cgroup.pressure for 15 seconds. Without this
change the warning fired in all 8 runs, also when an unprivileged user
does all of it in a delegated cgroup. With it, there was no warning in
11 runs, though a debug counter showed the show still found the extra
reference. The kernfs and cgroup selftests pass.

Fixes: 783bd07d095b ("kernfs: Implement kernfs_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Link: https://patch.msgid.link/20261203113949.1415267-1-shakeel.butt@linux.dev
Acked-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Backport note: 6.6.y names the parent pointer kn->parent rather than kn->__parent,
so the existing WARN_ON_ONCE(kn->parent && RB_EMPTY_NODE(&kn->rb)) check
is kept as is. The moved active count check is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 fs/kernfs/dir.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 188453a79..97485a2ca 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1377,13 +1377,20 @@ static void kernfs_activate_one(struct kernfs_node *kn)
 {
 	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
 
-	kn->flags |= KERNFS_ACTIVATED;
+	/*
+	 * Before the first activation nothing can hold an active reference,
+	 * even on a hidden node.  A node that kernfs_show() shows again can
+	 * still hold one, taken back by kernfs_unbreak_active_protection().
+	 */
+	if (!(kn->flags & KERNFS_ACTIVATED)) {
+		WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
+		kn->flags |= KERNFS_ACTIVATED;
+	}
 
 	if (kernfs_active(kn) || (kn->flags & (KERNFS_HIDDEN | KERNFS_REMOVING)))
 		return;
 
 	WARN_ON_ONCE(kn->parent && RB_EMPTY_NODE(&kn->rb));
-	WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
 
 	atomic_sub(KN_DEACTIVATED_BIAS, &kn->active);
 }
@@ -1582,8 +1589,10 @@ void kernfs_unbreak_active_protection(struct kernfs_node *kn)
 	 * finishes and this temporary bump can't break anything.  If @kn
 	 * is alive, nothing changes.  If @kn is being deactivated, the
 	 * soon-to-follow put will either finish deactivation or restore
-	 * deactivated state.  If @kn is already removed, the temporary
-	 * bump is guaranteed to be gone before @kn is released.
+	 * deactivated state.  If kernfs_show() hides and shows @kn again
+	 * before the put, the put still drops the bump.  If @kn is already
+	 * removed, the temporary bump is guaranteed to be gone before @kn
+	 * is released.
 	 */
 	atomic_inc(&kn->active);
 	if (kernfs_lockdep(kn))
-- 
2.43.0

