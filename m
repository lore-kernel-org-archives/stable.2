Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843692;
	b=vdwSKDCN741dXbQQuDBxXYBZI4kLHnv0qnz6Wjj4B93Vi03oD8+0MFNVfIwsCiU87a4z
	 x8X2LUKoj3kEMnvLJtAzwl2/BRx2U9+VDXiY3Rao01tkKgqPAVfB4weL3C/bQk0goYDF9
	 g0UtQUaZqIiA6pDynprYqnc/C0sTRw6+Qc5xHEUD21o8PddzMRjxeUfRBddF/MmG7cD+X
	 ijZjCGVW5sBjTy0YNFt+HkOVYdCM+fjF4pnflg12nozw3ceV+EmRIXb1lCgOjuBcb4m69
	 5Zzc95LVTiKo6aR2x5ouFpohkiT3TZFLV0VRowzPcpF4/KXxi6HLbpDCpKcVE8iGWlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
	b=Zo/K14O2PLh0GRSFs9/GSiKvpZy000rKfbMg29cICTBGfYeA1TX0ROJlQQsxUvNVQ40H
	 385JtbbhGpJYkR4aiLFdBRjXpaMAydwte8sSycBwRZ6PMBmfr1k1ewhgmfUZhcxSMT8PU
	 1zmq5I7A00gsxiTQQj05QLXu7VyQEqPlA8K3dPJegEi0jduIk2fBcos0D+p2LmUBFVF1e
	 uUxN2BwFKuwjRQqvhCI8lXMLItzOWrjrPdr0crqDdGzCh9nVs0VF9OERrSFlDZj9HWo0l
	 6kgzWXKgIJ+NML3NXQLEIxMGm88slFLsA++N0v0yqSfBNeGiAdLg58/12EuBShjscZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D23C606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D23C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vG2FyriM
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1806818b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843691; x=1798448491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=vG2FyriM+CryYP/KpdKf/gOS33bJSe18+A3kMwZ6R/p9b73JjIttPFYVvfiRFCLDR/
         nvvCq/PWR+IcPDxiZ71MI3NScijNqZKTMFJ8Sg5wV8Cqn4GiTPj9ZBeirW2Vi+OIyykD
         ofCvbdrohIdlBFvKsuFFo7qVpaov0TLQYP9FFCBHNqOgVC7vQHQ4/2amUPh+yPOz8i8E
         NWW6ua35Aj5Lk60Ss8rHyzQNsoJCQfQhu/2XL4EIV42qXOOj+2V75OCUEOWNRgSA+xJ4
         nIkgdjmq6YG3vO7Gr0OqNMme2j4HMopmYmdzfM5fD6KXg7D6XONPj9f9dB1hcSBeXUUg
         rGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843691; x=1798448491;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+OOU2isGNxD7OKUFxHZg8hhPw/GE6f7ucfTb+gqoNs=;
        b=dzHRfva2K2vLOJVfuwUo7PpOXEaiJcphwJV+MAv86vyMyEkXCQvL5101FRUw9oX9U+
         A5WMwF0Lf3dkKb3R9Tw1sNQQMuRsF/f/CXJF1lLTUGpzDNZGz6G5aFS0EbtYchE9eBUv
         idgGBNp7+fnBO9hCpfxHFgvSJb2hj4NudtSsMtOuIRpv89HbI7NejaqPwJg9nBzLNZsw
         44KTiS+bnIHSmvhOfUuhXjvk7hIj8hGNl7nS7/riJNay+17ZBfiZ6RbeXDc0quxEtRRt
         At7qjbS46guzaXKZLoytFETRAMhKWdliKNfKV1pfkOD3IYfgDzwk1VC5J/33Wsnu5sJE
         UB5Q==
X-Forwarded-Encrypted: i=1; AL+hErHCEoCLYGXXVzP8bsvmrEpPDhB41NvUzZP7THJr1ujglPKUBlWfL4k4T2r7VS/yuuBxLO9RX94=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwLf+gQ1vnnXu/jZuFTUMhPmkaL5o2z1kW6KH5sKN4EoAF5nMq
	A8lBXgT2Zbr8+XaRmbjWRBP8dHmUen7CVdSA5EtycHZHgr1eE4tU9ksS
X-Gm-Gg: AZFdTZeuGiKdvLXsckNBiudLoqOEjjQQ46Pfr/O3twzYhikh454Lx/P/aQLyUFpvDHW
	VbZrtCSKxMoO5i4wtbzLYkNatswA/QSDx+xZms2ryS0Zsp4voIxvb6RF9BArjjT7HKncgMm8P1n
	pp5HBsl6PC4jex0gAwwsrhbyJVZlHqhnFTkXnk08XYhxaexxFdkO8BEJYmG11t/uedeL5jsn4kt
	DqeryJvC23T1vjnivWNSEYqE6EuMiEWyfYJmGVRb8Qxk+vN722aq9kLSicPbPXS67Rw5JYVsYUs
	wFeLUpwcnvI1ATXQnh+iKa/upQe/0I1UQdnBnkeLgWOGpUDZ81Rkv9AAaqVN06Shb1KO50sNXsS
	0WvrOFHpI6pIAe9mzj9Q8+34C6yQNWYHwf0VtsV5AW3w9x/I/lqANP23Od/AABY6DfOM7tpXtLC
	B4NXiYVtOyfb7ZXetnFkLlmLiwMV8DJvmiW3YrXcD7zSfJOB9FjCoyKPSIOEvlzvaRAhFe/CG4A
	x03comRKzFl9r+e2bbdiHgttOxLbsOXKm5xEc4E20Q7OZnj0cjkLPKISM9clO1Ag6oUX4XVzsuY
	Z0LnrPlvLhs6fYnaChwpU7VNBqwncHnFeHK3GzYNO1Nyp4FmCx2o
X-Received: by 2002:a05:6a00:348b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f246d27349mr4487795b3a.13.1797843691314;
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm4878450b3a.40.2026.12.21.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:31 -0800 (PST)
Message-ID: <3d7ab3d4-8ca3-4c9b-9187-9e9c6e368731@gmail.com>
Date: Mon, 21 Dec 2026 18:01:23 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 3/4] vxlan: vnifilter: reject IPv6 group when
 CONFIG_IPV6 is disabled
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When CONFIG_IPV6 is disabled, vxlan_process_vni_filter() accepts
VXLAN_VNIFILTER_ENTRY_GROUP6 without checking CONFIG_IPV6 and writes
only to group.sin6.sin6_addr, leaving group.sin.sin_addr.s_addr
uninitialized on the stack. Downstream helpers such as
vxlan_addr_multicast() and vxlan_nla_put_addr() then read those
uninitialized bytes as an IPv4 address.

Zero-initialize group unconditionally and reject
VXLAN_VNIFILTER_ENTRY_GROUP6 with -EPFNOSUPPORT when CONFIG_IPV6 is
disabled, matching vxlan_nl2conf().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 124ba47758e9..7414947a641d 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -970,16 +970,21 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 		return -EINVAL;
 	}

+	memset(&group, 0, sizeof(group));
 	if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]) {
 		group.sin.sin_addr.s_addr =
 			nla_get_in_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP]);
 		group.sa.sa_family = AF_INET;
 	} else if (vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]) {
+		if (!IS_ENABLED(CONFIG_IPV6)) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 support not enabled in the kernel");
+			return -EPFNOSUPPORT;
+		}
 		group.sin6.sin6_addr =
 			nla_get_in6_addr(vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6]);
 		group.sa.sa_family = AF_INET6;
-	} else {
-		memset(&group, 0, sizeof(group));
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
