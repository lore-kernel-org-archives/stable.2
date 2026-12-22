Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938756;
	b=c8DxDOE9iJFjhX7Jlg79fwkmNLeqxZLIFFafIr9MUqd1rnWZ6g2eoGk4F/mfTV3VLORo
	 JxnsuvcdOBGTLmow6GnRXnR3CZWZclcNeCtoOzq9Iu9GhEh7CHhoRf0OYaLJW1SD2yms+
	 FRVm/jNmC9iuTaIDsoLvwrEMjcI+3dTfJOHxECV2M2mrAT/xYDiFyXwt07H/6D0yDC5NY
	 +yjsJII7X4lRdQF5zgIVHfisVzE6YbJDRI+hChtsW6ayaU3L8Zhm0yPhyPIsCmqLtpgx0
	 +RD54AqE5615RfkEk/SMO2tTfhJ46qU5xFnq+1VtKgCY13jrDHZQLz1q3hPSeiWDGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
	b=KXcqxQpnkxqtJCrgECi3rT8JhrlLtdQsZHNTyVIe4vf4mDQqwXufyweYevAbt837ssNx
	 huFRzxT53ClWqlZeEHpezypOLh8CQCFhq41bCIlYPDA3HMWfKmMR4HChfdl71VvlceEdI
	 Qw5e3Uu1kALbED9WiWQjugs03/Ciop4FptOld/EZLnMGKShkH6tnlFPAg7Q9HKfBQN6oR
	 JD7ZG8/Ll+U7Yaq4RSSYY5Ak84AlYrW4MNF76Ji3x4XgxLjIO4/+8hqKoewVnFzAwiF3y
	 SuYUyQ2ryZawc5ofxEENPVG7fyAiu1SOZuFNVqaeszUcpmdQnZA776PLmLszMydeyzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4231606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so489474b3a.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938755; x=1798543555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=FvSLZdcUV30salyUgDwIwNuuAIdRTYhP2rI5NvHgKJDtOz3AUEor7enOzDTdA/63Ot
         4hlI1QHFkn775d1xZbc+NQIqeLVvJL8gW+qJUQOV6+VV8NrpL4Y90eKASuARTDiZ5Wrm
         QOgbIem9MjVYnsyjHgb0jdUbRcsGBZFVi3b4GwXXMicuM/P96X0+XBF+Y6C0eIPh3D3u
         YDuCxHZjhrlZCNZjjxWvxf8JrQdD2E7vD7coXbvt2RNmUX5NAM7npTJvMcgp4kFDO4MI
         kfTv/UY5TMLIOF7+B6JCJIqjNazvcd4W41eSeuY9p20wDGZYO3xVpVhISDF5loM8blf4
         EPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938755; x=1798543555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=F87pzKvDXlZgj8jGVHUXpPhK0D6ttQcQGddmLbJWUWEHWVfIPFPfgtHnbwDBzAf2E9
         4S3GayQYvVYsxqcitfd31OvAAplS7EMfXbQEJeCZ9l46Osl1iAP0jA35/sTqJ//5m8cG
         8X2VHMHQGZpaoIuz9nKIq4AixHbvpCYhoMId0evDUvPqqmsnCxwD381nFUaBIwZc0/Xn
         vKtA4fE5WHwVl3v9eMoQvPPdwKAw1KZ1QL7cuVvVMWURO+mPmA/dAuqXhwvk1VsG+DvI
         U8mviTCly7cuyXLdyPO/3QyEH50d0uILak2p7PkoNpSUwhUyCId2HCXMFCnwn9sAxzMU
         81bA==
X-Forwarded-Encrypted: i=1; AL+hErHR8nZOKTWxH/yUkD5z0Q4weU2+o8cerlhiOgJD3WkXLdC8sZ5qcKDmyRZ/0REhxoX2HCDY/e8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPVB0SDivwu0TUn1q+FJ7pzcVzkiXZiooN8IwTTEK72TPwJREF
	ZXzR/dWKciVGJRyTysWA8PylXBX6Hstrj2TdQXYq8EXvInZkhCnb3mA=
X-Gm-Gg: AZFdTZfQXif1dixHSH+P5uXEw1LxL0ru6IcL2FRfXiisiws9JItETVnpS18RtNc0Ikx
	+HyZE8RulWGoXiGk8MAE/XoYdS2JTYEYkqkDr0++EAgvL65nZrMNcqb7u53aKqxZDnY3+nPO4Cj
	omWYYax2GkQc2CiTQu7Sf6UYXYB3AMoYgeGRgbBAGkwFx7D21rGboP5iE0kOcct4t8+KzNpUffp
	1rQyf4RIwCF15PjTSRdKlbiwca4ePiPCuoWdKhqPr+3ic7w2Ec3lVgPNcnbxBHQgEZlhQP3LBS+
	cO8AjCmidDpTz/JFIf3l9ldYVEHFV7S+9ypGIHMvc5evfVogXlQ9/urpUaggnY61jJt53CVzo43
	MWmQ1n17HYSJmvxXXq9iGRPv5HlKXIxefxcJkr9bHj0R5jY3Qsg4wF1nGrAYhXaIeDc8nYJBDK9
	PYGEq3e6igY9UFpPf91d+ZNWPkaquYyGFPYxAjz4QMbO+ZqfY9rqsTvpdiS583fZ5Uh46mRePZa
	SbKyAPNpYd81nGlbNRvsSUNriTDO3Wbv7yQqYrprIM7A7hPK3qktGwSDDpe26gG2KVGtSvGkZSH
	jMZwD3x/0wlFqB3TnFAqc2Ww58FpCMc8caI46fpppR1LqW0GaPQvKBo56872BUX8YH0g4QV4lxb
	vlmQBiPSHUl1Q094lnP9XO1oHKHpg79msD8w=
X-Received: by 2002:a17:90b:48c1:b0:3bb:7f37:afe4 with SMTP id 98e67ed59e1d1-3bbbb9d8712mr1449920a91.57.1797938755161;
        Tue, 22 Dec 2026 03:25:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm770384a91.11.2026.12.22.03.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:25:54 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Liu Haijun <haijun.liu@mediatek.com>,
	Ricardo Martinez <ricardo.martinez@linux.intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: wwan: t7xx: reject a link id that is already in use
Date: Tue, 22 Dec 2026 19:25:48 +0800
Message-ID: <rc-900-20261212-vc-506-5d9325cacaae@gmail.com>
X-Mailer: git-send-email 2.50.1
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

t7xx_ccmni_wwan_newlink() stores the new link in ctlb->ccmni_inst[if_id]
without checking whether another link already owns that slot, and
neither the WWAN core nor rtnetlink rejects a duplicate
IFLA_WWAN_LINK_ID. After a user with CAP_NET_ADMIN adds a link with the
id of an existing one, t7xx_ccmni_wwan_dellink() for the older link hits
its WARN_ON() and returns without unregister_netdevice(), on "ip link
del" and in wwan_unregister_ops() at removal alike. That netdev is never
unregistered, and after PCI remove or unbind its open, stop and xmit
callbacks dereference ctlb, which devres has freed.

Return -EBUSY when the slot is in use and fill the slot only after
register_netdevice() has succeeded, as iosm does. Today a failed
registration leaves the slot pointing into the netdev that rtnetlink
frees right away, where the RX path (and, for ids 0 and 1, the modem
state callbacks) can still reach it, and the new check would then
report that id as busy for good. t7xx_ccmni_wwan_dellink() already
clears the slot, so a deleted id can be reused.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org # needs commit 905fe0845bb2 ("net: wwan: t7xx: Fix napi rx poll issue")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_WWAN=m, CONFIG_MTK_T7XX=m (object only, no new warnings).
Not runtime-tested.
The path needs CAP_NET_ADMIN to add a wwan link whose id is already in use (e.g. linkid 0 while the default link exists); the use-after-free then needs root PCI remove/unbind, rmmod or physical removal of the modem.
Found by our LLM-integrated static analysis tool under development.

 drivers/net/wwan/t7xx/t7xx_netdev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index ddafc11..3da0171 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -297,17 +297,20 @@ static int t7xx_ccmni_wwan_newlink(void *ctxt, struct net_device *dev, u32 if_id
 	if (if_id >= ARRAY_SIZE(ctlb->ccmni_inst))
 		return -EINVAL;
 
+	if (ctlb->ccmni_inst[if_id])
+		return -EBUSY;
+
 	ccmni = wwan_netdev_drvpriv(dev);
 	ccmni->index = if_id;
 	ccmni->ctlb = ctlb;
 	ccmni->dev = dev;
 	atomic_set(&ccmni->usage, 0);
-	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 
 	ret = register_netdevice(dev);
 	if (ret)
 		return ret;
 
+	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 	netif_device_attach(dev);
 	return 0;
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
