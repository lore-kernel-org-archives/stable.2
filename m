Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513921;
	b=wELvo1nVNWGEoXfM2gon+MFzcYm420mfXbGrL0autlu9knar4KQ5qB/E2CI3H27sdHPM
	 dSSlkYhMkcphiTgReL60/Ywajj2TOgcIdd25xY5VFbDm0d8x9jAvKVTxi27TwQVBmpkFF
	 fgPpzM+a3hjpB+n6pcEsbnhumh3wZRnBfIJiEfrwJ+mogrvt1mf1i6yMPnr1E+sUhQbOL
	 GL1gjI49O8F238uM9anM37huDGB11AFcg+ATv8DvLYMP3NU/K06V6Aak+k6HTO5K6ioyT
	 Jvw5S+fjQhPgm+GzxN/ISlWE/n5n7pRCYS8zbmAY0RPbHpvaIi/Bq+KTsR0eC9eyCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513921;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HNsOmlHAuSx7gAJB53dvOhGvm4sozyvslreEw8mFiQ=;
	b=Lo589aL3M1anukAK84PsB5r4i1D2c1ucUec2LuhCvxzFdXE7CT5Wv8Ng8WWSSFt+sNQO
	 LXn3J63/a/uScjyn6EVzTlrpy4WUJRiZR3gRnArFQ49dv+lZLNFDg07RHY0e2vtVfbPkG
	 mb57Q2+/zrj3Qd53O/51IuoXEkjK0FrvhavIw4nqX5Sy6GiTBJb4WGpLpGhMLjaJZdf/d
	 4w7sH06AI6sQOo2S/DT8sl9w7Q1f7BAkuRvMB/Y5J2isZrSpw1Xxwi+IuPVOGXpgtS1Lh
	 t2K4k3oIJtzp5rJVF6m/ilH2NY3enk2jxiQoJPlZqTVIGUbAx+7bLghjObciOgL8yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WILNS40I;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D413606A68B;
	Tue, 29 Dec 2026 03:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D413606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WILNS40I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WILNS40IxZFfDzvNo5NbU3jLXNp80kfEvo5h3fR6uN8Loah5bh6JnFe5Flej1U9o8iczSHrjNLMjk
	 wZ3VmNjt/pTV75uIew0k/qLTxhSK64G6bD/9d6XbyLOG4isRMZUBilxoDd5T8WtXihU3scvutuIlL+
	 Q/UdrFfXhg7K/FVk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b3324f7156-7f8a1;
	Tue, 29 Dec 2026 11:11:51 +0800 (CST)
X-RM-TRANSID:2ee76b3324f7156-7f8a1
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3324f2955-96775;
	Tue, 29 Dec 2026 11:11:51 +0800 (CST)
X-RM-TRANSID:2ee76b3324f2955-96775
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v7 0/2] virtio_net: restore the receive filters on resume
Date: Mon, 28 Dec 2026 19:11:45 -0800
Message-ID: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A virtio_net interface can lose traffic after suspend/resume: the reset
restores the default MAC address and empties the VLAN filter table.
Patch 1 restores the MAC address, patch 2 the VLAN table.

The XDP patch of v6 is dropped: it could write past the AF_XDP buffer
array on resume. I will send a reworked version separately.

Tested with KASAN and lockdep, s2idle on arm64 (TCG), S3 and hibernation
on x86 (KVM): MAC, VLAN, 802.1ad, bridge VLAN filtering, legacy devices
and vhost. The virtio_net selftest passes. Only tested with QEMU's
virtio-net.

Patch 1 conflicts with Jiaming Fan's fix [1] in virtnet_restore_up(). If
that goes in first, I will rebase.

The issues were found with the help of an AI coding assistant.

[1] https://lore.kernel.org/netdev/OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com/

v7:
- patch 2: also warn if the control virtqueue breaks (Sashiko).
- Drop the XDP patch.
- Rebased, patch 1 is unchanged.
v6: https://lore.kernel.org/netdev/20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com/
v5: https://lore.kernel.org/netdev/20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com/
v4: https://lore.kernel.org/netdev/20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com/
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (2):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume

 drivers/net/virtio_net.c | 114 ++++++++++++++++++++++++++++++---------
 1 file changed, 88 insertions(+), 26 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.43.0



