Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211265;
	b=o5tROwK3d5IAbFPZuO4lSbhyCYqjJrvBLy0quOj46oCi0BbHG+KMXBjlMVuNs/MlAf5e
	 +EotkwPJlrvHQA7bpIhN+p++5GE3kG1KTNKdsq68gVN3j6BQvkP9eQjIHyirM8i/eSkn1
	 8TSftUvPfJDYLBrq8oI1FzMyNwFJaTREJzusQAmPkcdV8SxlAXDNjeo9t7U+y4BbQOiaJ
	 0aLbpM7rlO9N1TdjSo+gNr4RHhI5+8V56+zg1lG6F+c3VZlByJgxWxMQYCqtUoBhyrUOT
	 DASdP39T50IXqJEeoo/Etch/GqEYvuniZxvUQbQ1hnqPVYPgg69+KTUwhNmHsQpo6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211265;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:X-Lms-Return-Path:
	 References:Content-Transfer-Encoding:Date:Message-Id:To:Subject:From:
	 Cc:Mime-Version:In-Reply-To:Content-Type;
	bh=wKUu+MHJK4v4a/y1B4A0M2CR81OWBYmj9rIrtjGoxAs=;
	b=ySv5UKkokUdv1Z+b62VBI50o1Unbv57zjSk1THu/eZjwAR/QgnDrKIj8T4C0Ls8iHDTK
	 aDLYj6AVF53YRprfRhr57lcvQojaEaL86/8D+fnCW+ztvZpEEmRgv3cXQ0A4KvM05kkAk
	 lKAZMJ+LF3vlhCIfOGXnXebn52afPyNLwfCqYm4RRpdglRAcPZL7rXoPov38RFPaadKi6
	 JVPN60WYVW86e2ZhsCe2vHR+PlL/lQ2xilx/Vxku/iD5ipNbzpZHOVsSO+LzsIDQK+o0I
	 svdAaIJcLxcYGPkizf2lRI3pHXk3bmnTZdbpoMJ2RZO0HmgZXslw7DfRD/qNwoO/qhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.52
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com [115.124.28.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D49606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 01:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1307527|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00575004-0.00020627-0.994044;FP=7050264055731124186|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=haoruiqiang@kaihong.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kN28X06_1797211252;
Received: from localhost(mailfrom:haoruiqiang@kaihong.com fp:SMTPD_---.kN28X06_1797211252 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 09:20:53 +0800
X-Lms-Return-Path: <lba+16b1f4473+3f57c2+vger.kernel.org+haoruiqiang@kaihong.com>
References: <20261127015143.2350453-1-haoruiqiang@kaihong.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 09:20:50 +0800
Message-Id: <507d2004aaab0dc41136853d4f3d24965c610868.850a96c9.51cf.4f25.9326.55b9f49622b8@feishu.cn>
To: "Dongsheng Yang" <dongsheng.yang@linux.dev>, 
	"Zheng Gu" <cengku@gmail.com>
Subject: Re: [PATCH] dm-pcache: depend on FS_DAX, not just DEV_DAX
From: "Ruiqiang Hao" <haoruiqiang@kaihong.com>
Cc: <dm-devel@lists.linux.dev>, <stable@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261127015143.2350453-1-haoruiqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8

humble ping...

Thanks,
Ruiqiang
> From: "Ruiqiang Hao"<haoruiqiang@kaihong.com>
> Date:=C2=A0 Fri, Nov 27, 2026, 09:52
> Subject:=C2=A0 [PATCH] dm-pcache: depend on FS_DAX, not just DEV_DAX
> To: "Dongsheng Yang"<dongsheng.yang@linux.dev>, "Zheng Gu"<cengku@gmail.c=
om>
> Cc: <dm-devel@lists.linux.dev>, "Ruiqiang Hao"<haoruiqiang@kaihong.com>, =
<stable@vger.kernel.org>
> DM_PCACHE reaches persistent memory through dm_dev->dax_dev and
> dax_direct_access(). That dax_device is registered by the block driver wi=
th
> dax_add_host(), which stores it in the global dax_hosts xarray keyed by t=
he
> gendisk pointer; fs_dax_get_by_bdev() later looks it up by
> bdev->bd_disk and drivers/md/dm.c:769 assigns the result to
> dm_dev->dax_dev. The whole registry, both dax_add_host() and
> fs_dax_get_by_bdev(), is compiled under CONFIG_BLOCK && CONFIG_FS_DAX
> (drivers/dax/super.c), so with FS_DAX=3Dn neither side exists: pmem and
> virtio-pmem still register a dax_device for their char node, but the look=
up
> can never find one and dm_dev->dax_dev stays NULL. cache_dev_dax_init()
> then fails:
>=C2=A0
> =C2=A0 dm-pcache: cache_dev_dax_init:91 252:0 dax_direct_access failed: -=
95
> =C2=A0 dm-pcache: cache_dev_start:254 252:0 failed to init cache_dev 259:=
0 via
> =C2=A0 dax way: -95.
>=C2=A0
> -EOPNOTSUPP here comes from dax_direct_access() taking a NULL dax_device;
> the message gives no hint that the kernel is simply missing FS_DAX.
> Since the target cannot work at all without it, make the dependency
> explicit so Kconfig does not offer a target that can never start.
>=C2=A0
> Verified by Kconfig alone (defconfig, DAX=3Dy DEV_DAX=3Dy):
> =C2=A0 FS_DAX=3Dn: DM_PCACHE is not selectable
> =C2=A0 FS_DAX=3Dy: DM_PCACHE=3Dm is selectable
> and at runtime in QEMU (virtio-pmem + virtio-blk, KASAN kernel): the same
> dmsetup table that returned -EOPNOTSUPP without FS_DAX is created
> successfully once FS_DAX=3Dy.
>=C2=A0
> Note: DEV_DAX is not what the target uses, so it could arguably be droppe=
d
> instead of kept; this change only adds the dependency that is missing.
>=C2=A0
> Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-ma=
pper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ruiqiang Hao <haoruiqiang@kaihong.com>
> ---
> =C2=A0drivers/md/dm-pcache/Kconfig | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=C2=A0
> diff --git a/drivers/md/dm-pcache/Kconfig b/drivers/md/dm-pcache/Kconfig
> index 0e251eca892e..bf223eb8accd 100644
> --- a/drivers/md/dm-pcache/Kconfig
> +++ b/drivers/md/dm-pcache/Kconfig
> @@ -2,6 +2,7 @@ config DM_PCACHE
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tristate "Persistent cache for Block De=
vice (Experimental)"
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0depends on BLK_DEV_DM
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0depends on DEV_DAX
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0depends on FS_DAX
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0help
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PCACHE provides a mechanism to u=
se persistent memory (e.g., CXL persistent memory,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DAX-enabled devices) as a high-p=
erformance cache layer in front of
> --=C2=A0
> 2.43.0
>=C2=A0
