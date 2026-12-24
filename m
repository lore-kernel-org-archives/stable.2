Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149158;
	b=GscMJ/XHYwBWFq5POf3larpEN+9Gbq7/oMqWWxKgS3HT49tAIWzx6EZlZDQIJjgdJ4xy
	 mged9X884dGBTPszSzZQphkV+OyoA6T1tnNRS784YnsariHLKKoLgr9m16nXJixOhdUks
	 ILHMGOEGTokX8a29rMoO/zNFtYKemstnwbxogy58Q+O7S2BVPfCyb9PhpdDU2+Li6vRrI
	 RX9xBDjhsaqa/PODIkhmoBTOScTgSULsBsAJdYzbRPG8nOmjDY9UC8NvNdT0xGYyrVXh9
	 eW3Demu06G0HQKc7bHReFCnZh9vcfYUYqMzEmKEAAwGgcJMJVHzOx1dBqgaoBEpSFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
	b=NWh3sYYoBm65rY1OodUxz2b2EKDEZPfv7jdEc9DyRlIUz3GiyHG0SnIz33xWSetMSMc6
	 C5zs/d0sMKD0YjJ90R16HU7cGhGTfm7Cjw3e359D4uwiJHG5tc5uXMF08rR+ixHUninQa
	 GOMZrh768LKbiz8yTcrGew1EofJGljK9txMzBleP/uhKe3YrDXxr84i5BsW+S5pDGN+6B
	 hkuT4HLzDNbe/Etsw+PGFgyAoniAoEChNZ5KHZtV4E/MLPUjvlP7jJvVgAzIp2YmOzFQj
	 nQ6hs+xERP6XZVoNaGC7Ud8HzxU5lkpE7gb9I4Mk2oBX1YjN8y+MhG/MSZGav1X/6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roHzp4l2;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AD3606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roHzp4l2
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f154008758so383092f8f.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149156; x=1798753956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
        b=roHzp4l2yi3RXDjC4+yp0SoYxoOFGtt8CmQf+K6dHwUas4RjxYbqt0NLH1bBxlJOKH
         wFOU+VVw+ybDnXP5jLNc3+t5dq3txWhq3+EgafIgA4hsHWtyGJE30o11Shc7Gbu+9XN3
         PNXEkWr0VPksM4ynxx56FFXvWNNI8oF8+VAVre6va350UHLoKdka16UHVAx9YmlnEkRF
         fK4A5btv1ckJsFh5bMLR7Y7BHGJURDprSeKPNTD4GootMeiuPfXOv7irBMMmXFN0KDXy
         h5DoSx7Xn7AO4fqLyxhkKowoEC/uGerTKUbwl+gI6kotOTosgfB08j/4xHK99BMX9TLr
         Dlvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149156; x=1798753956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D21ugxUH3WwhTdkFfGpIDir5MK9nwyOaBzIp0ip09Iw=;
        b=TeKGlTpaEr0+db3n6UosbCnLHzww2Icky7qcXjWWbjc3i0WY/lpOhO3ojaSffpI1R/
         +qR0u2ezR6ZijCsHvlyiiQanhxKlauc/HPOzLoRM/1SH+Sc7w+zRlS2QXzulMA5AmA4I
         79e/LTpvYsOSlqBmOFXE7rDvwZGUODhk1HjUQqxqi7fjKWuJCYxKewGnCC4uCnkXGNP/
         Ne2+Vd6J13OwWYQZcQD4r0F0fLPwbyioMqDDniMAIGZD+oJnZ/E5GMNIpAqj7icQZxRh
         Fuh6RtZyK+haoEU7IAiUKjthVXOZRTCfsbmFc+4l0OmfklhjanhkTzArAjFnEQ8fhapE
         3w4g==
X-Forwarded-Encrypted: i=1; AL+hErGZgw9PLQ26xTiWTEvFZqenBdTFQ4KLBycFlvxtcStWoLeTAOqZXmfy/pCWpNyz5JIfXBhAfzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdGcijKFZdoAUjER3Ht8sxmVhBGHRJBi7L8GeNGUDU22Usg/lH
	BqPKklTPMo89H6qjcdD6EPpD0iCxJ2Dv3OkHheFOqgrcp64+sj4He9AX
X-Gm-Gg: AZFdTZdbK8//QmI4BjOgLyZ+BB90ZSsISyWnLTh6Ubgqr9ZpWFmzUZMrbfzHDiLiLXY
	1JVCUcRKZsDc+re2D6lKe01BckW/SkUp0oTqhwju7BD1Hvgalb/XSDD/hbyiXN3dYaEnL9ve6vm
	+ggNrFWazuIwYJLfkOvphcLDEsSApkiKdzHUa5Xu3yR12dqY0G7PtlA1rj2XZrNc4TW+MEf0dug
	9F9W0Yj3Nz3KGuB79gQURYWzDbE+9w5mLpIAVy8nzqBOkaGeJ7A8xBO3VPNzJkZRg19O58jjgLp
	eG3eEAhQKGn43EM5DSkCwNodNxAyeMXrD/IW4T6UsNC4Z2PZ1MdwdKIJWbDuxotX7kI+j7oKh48
	IBIJa9DLpHLVMjweYegSeLDX1wImN1hKsKFWYkMYYwMIneKwOaUQExzxTNWy9o1gFteeVKA+d82
	ljR9aV59TOWAkomErJf0aXMKIwoFiK8B0J18hw/YYfnuZPffb++8Ca1LMhk9vgea/BhkSQZ9Jvs
	8WjRn6/yU0kWC8ytwsYqwlQbdK//txahNy93QhRmROrz75qCim1w+OSOdji/mYtxOpJhELTqN8V
	1KSZFzXdExzuIRyVmj6w+z+VPvsKWAgnsr/EnAqYQoX4mU6MZsjWLs6XzOfZjlZsgbneVAQDpFI
	c3vUp51XZ/jicWWOeiYyqX/8SX1pKyZuMEBqgNfEQXAQC
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr111798665e9.7.1798149156321;
        Thu, 24 Dec 2026 13:52:36 -0800 (PST)
Received: from blackmesa.station ([93.71.200.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm456882825e9.11.2026.12.24.13.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:52:34 -0800 (PST)
From: Alessandro Ferrara <aleferrara1998@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Alessandro Ferrara <aleferrara1998@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: allow IGTK key indexes on mesh points
Date: Thu, 24 Dec 2026 22:51:52 +0100
Message-ID: <20261224215152.3646039-1-aleferrara1998@gmail.com>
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

Since commit 8ff047b9c7b2 ("wifi: cfg80211: clarify and tighten key
checks"), cfg80211_valid_key_idx() accepts only key indexes 0-3 on a
mesh point. Before it, group key indexes 4 and 5 were valid on any
interface type of a wiphy that supports a BIP cipher, and RX group keys
needed WIPHY_FLAG_IBSS_RSN.

This breaks management frame protection in a secured mesh. With PMF
enabled, wpa_supplicant's mesh RSN installs the station's own IGTK for
TX (key index 4, no MAC address) and, for each peer, the IGTK that the
peer sent in the mesh peering, for RX (key index 4, the peer's
address). NL80211_CMD_NEW_KEY now rejects both with "key setting
validation failed", and the peering completes without them.

mac80211 still implements BIP on mesh points: it marks mesh keys for
RX of management frames, takes a group addressed robust management
frame's key from the transmitter's per-STA keys by the MMIE's key ID,
and protects such frames it sends with the default management key.
Without the keys, it sends them unprotected, and peers, which use MFP,
drop them. One of them is the broadcast Channel Switch Announcement
action frame that a mesh STA sends when it switches channel, after a
radar detection for instance: its peers then learn of the switch only
from its beacons. Seen with mac80211_hwsim and wpa_supplicant 2.12.2
with ieee80211w=2.

Accept key indexes 4 and 5 on a mesh point when the wiphy supports a
BIP cipher, as on AP interfaces, both for the own TX key (no MAC
address) and for the RX keys of the peers (MAC address given). Since
that commit, per-STA group keys on a mesh point do not depend on
WIPHY_FLAG_IBSS_RSN, so the peers' IGTKs do not either. Keep rejecting
BIGTK key indexes: wpa_supplicant distributes no BIGTK in a mesh
peering, and mac80211 does not protect mesh beacons. Leave IBSS as it
is, mac80211 has no MFP there.

Fixes: 8ff047b9c7b2 ("wifi: cfg80211: clarify and tighten key checks")
Cc: stable@vger.kernel.org
Signed-off-by: Alessandro Ferrara <aleferrara1998@gmail.com>
---
Tested on 7.3.9 with mac80211_hwsim and wpa_supplicant 2.12.2, two mesh
points with ieee80211w=2: without this patch, NEW_KEY for the own IGTK
and the peer's (key index 4) fails with "key setting validation failed"
on both; with it, each mesh point holds its own IGTK and its peer's
(BIP-CMAC-128), and after a channel switch the peer has verified the
announcement with its copy of the sender's IGTK (rx IPN advanced).
Built with W=1 on wireless/main.

Merry Christmas!

 net/wireless/util.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/wireless/util.c b/net/wireless/util.c
index 0a0823d1d..1e9891770 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -320,10 +320,13 @@ bool cfg80211_valid_key_idx(struct wireless_dev *wdev,
 	case NL80211_IFTYPE_ADHOC:
 		if (!(wdev->wiphy->flags & WIPHY_FLAG_IBSS_RSN))
 			return false;
-		fallthrough;
-	case NL80211_IFTYPE_MESH_POINT:
 		/* no support for IGTK/BIGTK (yet?) */
 		return key_idx < 4;
+	case NL80211_IFTYPE_MESH_POINT:
+		/* IGTK: own one for TX, per peer for RX; no BIGTK (yet?) */
+		if (cfg80211_igtk_cipher_supported(wdev->wiphy))
+			return key_idx <= 5;
+		return key_idx <= 3;
 	case NL80211_IFTYPE_NAN_DATA:
 		/* these always need to support per-STA GTK */
 		return key_idx < 4;

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
-- 
2.56.1

