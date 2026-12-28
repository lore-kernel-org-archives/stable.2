Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477275;
	b=fUyZuPVcK1ErsTbkjs5S0wcqPl5rr13Cosy0eE7Azy3GGhCAzhdfncITUqTnBLSIsOS4
	 wkQJUMCYXfDnuH/q0WGA1X2mfyIVDMxEg70bJukBAe1ckd2BIyxx+cippxP5GkwGakTQI
	 EvIozrxYV9h1muRmJTG9TWNupdsz6irdg5UtwelJMWRB5c+bY+mnz0wOhdXl3YlA4mQY/
	 1l6AmR9dqG2puGuQmhzt6PZ1W9JysWW2bWz6ZeL1fRwuHYwVZARl9U+qxC3y05pwVy01q
	 8lDbyBkb8+KqUvnCq9L6IPNAb30FU9N5JFvM3DumNvWIFIeoAiCtOqbc6iJR71ritAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
	b=rZqYU2aOWWZ5LgHFzMnyf+1BHP69YsHgvgl6Mw2eZ25QydkR/v/hFzds/UskhL+uX5/I
	 jkxDAKg8RkC8S1zzdgjXPhLlYDFWZQYJTvv9bj03QadW+yj1hkzyzcV6BiIwMoUae2NKp
	 HmKHD7ftLitesXAK7Ck5z4s19t02Sz2kOsg02F1FwqjhsZ9cgvFtZjyGq+cNwtRxEn8D3
	 HronPVoBZckvvH6JQeUYp+VCRrG0AkB1Rfc1h8zX7RP2A5+DswgZMoY2ODXEME9yXgpuJ
	 JKlVs95JB4b1eKJKK3Xvsw/KRIh/uXr7HmBK7+Z2svIxFABluz3L1qd/U9ruJGfSqQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR8biuIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA338606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA338606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR8biuIg
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-953962ef897so540829285a.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:01:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477274; cv=none;
        d=google.com; s=arc-20260327;
        b=isA5Qd136e1BuRS7vWckfjSjzF/3lyC4O/R76MXP8LE62hA5rUTAGgdzCxqCAMH2dO
         MBDUp7lnFAtiHY3LrNVVemWx/BjKi8f+wN+9kPkeykDTws221whb04+mxWdQSghGEIcQ
         nbQNns/HyHNHMQafjlW/NCLzpbF8zojuF9scOj9qFketKR0zHlpF8+e7BbdWNQnzmhTK
         JCc0fKjvBlmsP3HBy0VwWnX5lU6L1I3AFVACQhV8kt6aoC0+pa8lmmY2jCIfwvSYjMTw
         wc6ztPb3z/ByprY8wEhuv7mNw4S2+0g5S69SqxYKUdhIsVyXhsvxl1rf/hu02zVwoALz
         2JaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        fh=YTjqrpg+l3SNBYpH9RWPBXe5gpmTSTFqoMRtT8Q0tck=;
        b=NwiH0VU7NdZjBcB8UwM43sx901uQ4p0rjoLVZ1ELItUPUKM1iQMKAo1lgYawaH3FiS
         XIQLwf9tC3HoJaOSN4RxdBx7L5oP6VhKANXTkNBhNUjETk7sRioeJon5f4YgdSFzMlcx
         7lSUZLVhLk6k1bHfQVwz+AwOApwRmZGOmVdGfAGRqITaBg5jH42K93j5N0m1vnVCcRJ4
         pgaiVFVwfenq5E6OUh8EYMBwdd2YOobq/mKB7NLFJWzhU71odhARhdNb7jOoVYImW9QD
         jQW1UmE6xKsv4wJPCWZcq//4u9ON+E29tzICTFU8xULSJ6TC57GM8dbAZzVpJMmFilnP
         EUQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477274; x=1799082074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        b=pR8biuIg3Io9pK0EDzsydj90bPsmlceMFe7XiTQq8iVjR7cE89MPD4jFrzUMThaOAb
         bWwegi5tZAlplpFinWhcu0xeyqlmKHOQzXdAcw6ggPTdGyqaprbXE3PyXZsBHoDGpeWY
         0979XVekntpbT5DRV6ZaUEK6Brp48RN0VQfw5BLq6Gx/FlcMUT1pExnO9uRz3LjOSf2X
         AhSl6htE5OHDzDslZvBctDLD5bXzEcID3GPHCs8Mh4EVFVnR8ZC61leb2S+tzHMqgZJm
         NuIcRnXHU68WyYKULoSB6TsmK/PsoZQQkzJ4jpbTODMSnd/lcvtLAqmkeVU0gBtFiqVE
         WX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477274; x=1799082074;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        b=Zuc33YRvlK1zzl2CPYoL6cqIee4w5WS1t+OKszsMo2ju3UdbvJkQ9Pi9et3EO5KS9i
         gb+qk+9wRcBqt/wRr+65ssM1LWNK0KvrWnWr5JnSg0N1o9ubVsQ2IGDvkbYuU7E04ws+
         bo2PH8D17fJ/IZcJJhposbuz0EnMkw7joh6DuRYpVDDy+vQ1y9SxpO7IBLR9yZIJoTC8
         zEJC7CCCz3D9mRRD+i3dxLDwKbgEgqytkfqFUfZjvjR7GrZNMc/26PLMSY3CUO04Esw9
         I/oe4Zw+VABa+FVDelfzU5ZSWkAGFRkpC5S6f6J2O8M5BEuRUodbv3mVIe1Oc7ySxfED
         xwjg==
X-Gm-Message-State: AB4q+uHcf32VpQVpry5p8BeQHZsp1v3HqjBYNAz+tci9sICPQHZ/w+JI
	/+O86aqfSVFYP4vC1PU3Lo+7BwgxgJqhaAFyh6WZv6vLwU8cRFRG3qh+dIpod/m1HkH9zrcv46v
	JEBwWACcyamtQVR0EBMRTczSD44XzEYyC46RX6F4yIQ==
X-Gm-Gg: AZFdTZddi44LXqHjkukGV0e9gMvLym/D3HC82ZOHVn7Dky624p8vJZf+OCoBlxfLy/C
	AxLory3phWcqEb2UYVn2AUeoesE1BYXS1b4QH3W6mPLC6qUd2zXNhjCGoFNq+V1cV/PthzpodDd
	o7GTa+7KlhgZME8+S+C5niVsZsJDXyzP+PSEE0Ij/bT9G5579xRT+33JZWx+8JYxB5sO/yOwA7E
	Jq0YwAklHBub1QQGC594HgoHReSiss1QeZ7OMZMica0S0srpz9aSuLALSqCSep3mZ63IlS02JGh
	KagWyLhLQNPYT8zB/iTDSztIrlb9eOjwdsMoFiHEg6OwhzWwCQJljssI/IleTrnYIkjLGnaBkBw
	uynCeE07AAjwVkv6Vbrl/hkVhE737W9q4otfTWKKrEwjOZFn+QB+lD0O9Qg==
X-Received: by 2002:a05:620a:2802:b0:949:b8b0:1b11 with SMTP id
 af79cd13be357-9562af7f052mr3849194885a.44.1798477273111; Mon, 28 Dec 2026
 09:01:13 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:12 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:05 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:50:19 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Uo3e__zWsIk48eb31CFm77VWNNuKVu2O-CwhzEUTrMTMAZQgrdXg1vMLDlh6Y3ti6xplEzpGVoMM-i7rf0bnfbQwHVRvqPYHdOEUcCXPIue_GkvL3K3ebGOMwivwWSNJdmzBFYIh4aeRHkWdRaJMqOyAab6jDU3rCoK1gFZ63qK1tdxxrhxI264jnMBsihQi7KURvXWpPxOQ9KhIx4XTkAkl65I5gfTAGxEqC8dI1CK-q18KdvhCK-MItDpSPEYkw
Date: Mon, 28 Dec 2026 12:01:12 -0500
X-Gm-Features: Aa3M54owVjI9OU2UQZoAYtfADCgbOyddSkVouM7FUEMB3OQ_xclEAPq19Ru_O10
Message-ID: <nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com>
Subject: [PATCH 6.1.y] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, me@cipherat.com, 
	luka.gejak@linux.dev
Content-Type: text/plain; charset="UTF-8"

From: Salman Alghamdi <me@cipherat.com>

[ Upstream commit 514ab98364595007d4557ecc85d7e5f012c504d3 ]

rtw_update_protection() is called with a pointer offset into the
ies buffer but the full ie_length is passed, causing a potential
buffer over-read.

Fixes: e945c43df60b ("Staging: rtl8723bs: Delete dead code from
update_current_network()")
Fixes: d3fcee1b78a5 ("staging: rtl8723bs: fix camel case in struct
wlan_bssid_ex")
Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-staging/DI2H39EAAFBZ.3KI5NWN02AQ2S@linux.dev
Cc: stable@vger.kernel.org
Signed-off-by: Salman Alghamdi <me@cipherat.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20260508222649.23989-1-me@cipherat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

[ 6.1 backport: update_current_network() still has the old nested block
  removed by e945c43df60b upstream; correct both 6.1 callers in place. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/staging/rtl8723bs/core/rtw_mlme.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c
b/drivers/staging/rtl8723bs/core/rtw_mlme.c
index 8a83d1fedeac..9b7c33ada902 100644
--- a/drivers/staging/rtl8723bs/core/rtw_mlme.c
+++ b/drivers/staging/rtl8723bs/core/rtw_mlme.c
@@ -508,8 +508,11 @@ static void update_current_network(struct adapter
*adapter, struct wlan_bssid_ex
 		/* if (pmlmepriv->cur_network.network.ie_length<= pnetwork->ie_length) */
 		{
 			update_network(&(pmlmepriv->cur_network.network), pnetwork, adapter, true);
+			if (pmlmepriv->cur_network.network.ie_length < sizeof(struct
ndis_802_11_fix_ie))
+				return;
+
 			rtw_update_protection(adapter,
(pmlmepriv->cur_network.network.ies) + sizeof(struct
ndis_802_11_fix_ie),
-									pmlmepriv->cur_network.network.ie_length);
+									pmlmepriv->cur_network.network.ie_length - sizeof(struct
ndis_802_11_fix_ie));
 		}
 	}
 }
@@ -1138,8 +1141,11 @@ static void rtw_joinbss_update_network(struct
adapter *padapter, struct wlan_net
 			break;
 	}

+	if (cur_network->network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+		return;
+
 	rtw_update_protection(padapter, (cur_network->network.ies) +
sizeof(struct ndis_802_11_fix_ie),
-									(cur_network->network.ie_length));
+									(cur_network->network.ie_length - sizeof(struct ndis_802_11_fix_ie)));

 	rtw_update_ht_cap(padapter, cur_network->network.ies,
cur_network->network.ie_length, (u8)
cur_network->network.configuration.ds_config);
 }
-- 
2.34.1
