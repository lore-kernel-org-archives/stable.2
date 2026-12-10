Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937722;
	b=kvb/abAP3U9ZBFsahA7cUqQhJtamFTj2kF9FfSsdfPDC7uxBvTFMaBAN44p6lYHeGZ46
	 qR4j2+kcmnoGlikDP4aoz8nvc0PFSsDqLALo+onI7E3GOXazjISEwdc3JKC7vSblg+hPs
	 LdlvkCMgmzAVwNOo/VXymvJcNMRcNwSrc1j3206+2ttn3OfsGJ55LNHZX/o3nm/ImFlfh
	 zHGK2xlBHtAU7tn/EmNKOqczGjHyXVEgab4hHdKyUtiww2pNclb5wRSUjqj/HlvIyaoIf
	 bEcv8nC+d1XiXo8RiWadvQ31+BEPa3r7cjeIkheOYEUijY3KLqKdhDx4jhD1px1t88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
	b=5sWipVb+2SYYz/GI+FFlBnawMzDqcpwBwUvQwKureUUr/8ya6tg7Og3QdgkF342oO6KR
	 N14SFHpIwQVa3MW9pvBNfS7tqvQQdxD+NX5SWcMcwIwyF/Uikghn/o6Xj3jNmrRHnJ6oB
	 Pv5JlzpxKmVmOlQs0wwVFrf95dCB73rqJRdV1KXi+9eg6vnkP2Lrhgf/UDNdI6BJnithy
	 8QQkdXwIcXAg2C1mQgN604vlmOJe2CmHony+D9ySJt2vN3M3UZFfnd3A3+9gsOz2OeAGM
	 +GyLit1TOhISFgtoU0QBkuCYqV7Nn+GRmWrI12yR7hvDI6Wb9JuosJLiEcfDmP6bn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mk4rjmyD;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D3A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mk4rjmyD
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso42184b3a.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796937721; x=1797542521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
        b=mk4rjmyD8cMnvHZbBRP0NR481KHRzDFMrhEvqN4H8/ZlbQ4TlUyqx04UImGLsPaxHj
         Yow4w1ivXZj/rSvtmZuQC0rBDJWT/9ScCYLarSY4z4+ionUBw4a23eQkY3i8LJSZO+Ps
         s9OcYix422Fe8aptVi1Wmg2xsXcJHt8lxciiOXhc3omo3QVTqpPoKsVXt1Ep/oQfDyE/
         Kp3s6Hwg7o74VowM4KlV6NG2PekOB/gw3aGG4MrHfQMkS9kqpEwjG0FeMQdNG0PupPT+
         EaVgoXmA24Q/XeGLxlr//ZDL5FFyKMI0F0e/njO+3j6xyQytzHiURkt4RYaDszWV4pF+
         f3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937721; x=1797542521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
        b=2kT9TD/I8Zwf0uaypWNFGMy5swk5SWC8WWaWyVkvVnxjW40CGRvXaQAC0w+sG0pE+d
         imoPfGmaU5vuiGn+fIJJ/eYMp/jTbcxz1XTgkR7kh4d6iUHL2pvrXrlUMxG88qZnwRWm
         9fO3JIDp/s3d+NMhKSosKC+Mcca+iRoAh5HrU0us7fPiN/PPZERH4Iu16RYOgwVKiez9
         zXcExl8phgBobr/cnL4EN4bZZcyrrdnH8ak4nr92gV1UVMo5TbhhOc53IKmMgkG+3hfB
         kAGo+boMGXQd7pCP9g68SFr+Bb6M50anvsEabUFULRlXRzdKyenmT4UJcMmBMhOglXgM
         YH7Q==
X-Forwarded-Encrypted: i=1; AL+hErEXTJCCv5SWoN176STY+CPQBTbVbZh8xVSLwMPgYJX9FKkilzKh+wX8rjsjd8jO3DIe6S5k3iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXsIQxybjUnoMRJDTNhN5wTvxEBg8AUeXwcHEPU5P31S0x2GZB
	MgzCAhskequJ2Dla9p78IyXehTA2szSfmCKeWrsHXU4MHVWmvsuVmYAmjAOf5GtTKePmM6lqd7A
	TNIar1pEDskG9a5IOWFB3vcf5uMZZaxRRNsNnqRiGQZboM2GA670Y
X-Gm-Gg: AZFdTZf/8v0kbqeIUHY0njDTthfAzcTWgTTIsc2zx1YwQt9Z6nOYU6x3SkyXT40CtNw
	MdfiO6VRzBagHLCeo3Gw5B1jdSKSmEERF4XyG8lRCDvVEZxdeU468TnHtaBPiWS3LV/akLhlT7r
	eDwGPCSBsR3whyyBVolhiH5quJzmFf+fYrjunSixtC7PvMpmewjsrj8aEmKXZU0qal8HGZwQ531
	Do2osUh0BsvMSJrUw+B38MMZ1Kr4rhfmg7Nact4Rzet4/+eoz3u6uuUABqbCocFngPXBLk0iz/h
	eKFYIS4STQHA2D939U/5CWrs0K3PF4uR/7KKJYHWAxaLDrrQYFtlgpg4eK4fGVrufi+Bbct7q4a
	WqWNXIFn1Xdhk52ZMSSasY072G1U=
X-Received: by 2002:a17:90b:2e42:b0:3ac:ea3b:f28b with SMTP id 98e67ed59e1d1-3b8ba8041b2mr257856a91.24.1796937721347;
        Thu, 10 Dec 2026 13:22:01 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc437c35sm53564a91.4.2026.12.10.13.22.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:22:01 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: Refund link quota in keyring_gc()
Date: Thu, 10 Dec 2026 13:21:59 -0800
Message-ID: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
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
Content-Transfer-Encoding: 7bit

keyring_gc() drops links to dead keys without giving back the
KEYQUOTA_LINK_BYTES each one is charged, so the keyring's owner can run
out of key quota even on an empty keyring with no links. The charge
stays with the owner also when another user made the links, so a user
allowed to link or write to someone else's keyring impacts that user's
key quota even when no links exist anymore. Recharge the keyring for
the links that assoc_array_gc() leaves.

Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found with a custom-written formal model of the keyring code;
reproduced on unmodified mainline, without kernel changes.
Tested on e844957d87c0 (KASAN, panic_on_warn=1, and lockdep): without
the patch, fewer than 5000 key adds and invalidations, by the keyring's
owner or by a user allowed to link it, use up the owner's entire
default quota of 20000 bytes while the keyring stays empty; with it,
no quota is lost (two boots each; the owner's case also on v7.3.8 and
v6.12.121; reproducer on request).

Affected: every kernel since v3.13 (b2a4df200d57). Shown on mainline,
v7.3.8 and v6.12.121; by reading, the same in 5.10.y, 5.15.y, 6.1.y,
6.6.y and 6.18.y, where the patch applies unchanged.

I take it that the kernel trusts anyone granted access to a keyring to
use its owner's quota responsibly (is that actually expected and
documented?); this is the edge case where quota is lost through no
one's fault.

Workaround: KEYCTL_CLEAR or revoking the keyring gives the bytes back.
Both also drop every link the keyring still holds, so they fit only a
keyring with no live links left in it.

"KEYS: Replace assoc_array with rhashtable" (v13) [1] keeps the same
gap in its keyring_gc(), so this patch will need rebasing on top of it.

The code was explained to a Sasquatch as part of established (newly)
Pacific Northwest pair programming practice. He said "Whoops". /s

[1] https://lore.kernel.org/r/20261114193631.731615-1-jarkko@kernel.org

 security/keys/keyring.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f56360810..79625bb31118 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1766,6 +1766,8 @@ void keyring_gc(struct key *keyring, time64_t limit)
 	down_write(&keyring->sem);
 	assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
 		       keyring_gc_select_iterator, &limit);
+	key_payload_reserve(keyring,
+			    keyring->keys.nr_leaves_on_tree * KEYQUOTA_LINK_BYTES);
 	up_write(&keyring->sem);
 	kleave(" [gc]");
 }

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.53.0

