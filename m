Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642983;
	b=0fIUrSVKZo7vYzaF02F3PvZcT3MBy9m5sBUqxL7ko9GPGaqAwDR3bu4bzWt2Nf9ofzH0
	 IraFrWJ/TLIdD+U9jUmkmscfLcEgpACMqojk0hZRUaFK1oD2xARscJ8PvhBT0Cv5Ujv1q
	 0UNKUDImFDAu/rxJ3dCXkKmqB8DsbgOradP/F3HRLw+ZEafC2Y+5/YHNf9UziJHbguUVv
	 UtHn3p0+VfRuNd0TYde//Yn+9Ub42ypLb17M6NNe3/fKJrBdzsqjuGst0dITWCm761jCi
	 72KQstDndN2fI9XGyd59lSDuuvUlWJjYchlwUguieIRtIxH/1fRwgdaK/gpgZ1Vzi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642983;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E6mlHf/4Sey6Iam8UuL57z8hAr84Og7HFS5/bMe1Yk8=;
	b=vmHu8L6uCjklweVVjJWDdujdb2GFLHHxzpTsSI8DqNGJCB+SW3yODe6GDR7grYAbxGi1
	 b1R/4g552myqSgxvnXlJ5wjtlmCDip9zS2ZUcN+RrdJ3ZYy6fzzSTiiMHedtSuAlJNcEm
	 LmLTBG39NVsoQZahUVbjsU1yBaOi3AAptuWWu3dXM5kCziKx0RFKDFHn79oq5Tr7nPoAS
	 zsLwfK6+DmGIFMjGN+PBVkSepz8LjrhjTlZHtIrRQw3+lO3IyO+i8219NEoRKjyI3DKbk
	 rkFKb7LCNkkDoTRFFZodbAlIFosOXpFeabn2kBzfpaQ9AF41dAR7oO/Z16x1BgORB9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Awos3Nfj;
	arc=none smtp.remote-ip=37.230.174.42
Received: from forward502a.mail.yandex.net (forward502a.mail.yandex.net [37.230.174.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E38606A31F;
	Mon,  7 Dec 2026 11:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Awos3Nfj
Received: from mail-nwsmtp-smtp-production-main-58 (mail-nwsmtp-smtp-production-main-58.yp-c.yandex.net)
	by forward502a.mail.yandex.net (postfix) with ESMTPS id 1D161812EA;
	Mon, 07 Dec 2026 14:29:34 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-58 with ESMTPSA id VTOqqkuXNW20-3MJuydWK;
	Mon, 07 Dec 2026 14:29:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796642973; bh=E6mlHf/4Sey6Iam8UuL57z8hAr84Og7HFS5/bMe1Yk8=;
	h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
	b=Awos3NfjBegqTSHi4XdibG1BNjlqeWsKFbJrqex+pnpS8yzKeWhiggXaN3feEmxDB
	 Vhp+wa8SyGiY4XguQN9t3eO3Ojpvn6quWgnWPoXFglcUCkd73UWaEXEp3JWG6oygQ9
	 RErBOj6nI0R7vszxtVjP5E9ZJi8BZgAzHw9RQcDA=
Authentication-Results: mail-nwsmtp-smtp-production-main-58; dkim=pass header.i=@yandex.ru
Message-ID: <db330161-a4cc-49a6-8bac-9ffbb2203219@yandex.ru>
Date: Mon, 7 Dec 2026 14:29:31 +0300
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
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
 Kalle Valo <kvalo@kernel.org>, Navid Emamdoost <navid.emamdoost@gmail.com>,
 Qiujun Huang <hqjagain@gmail.com>, linux-wireless@vger.kernel.org,
 lvc-project@linuxtesting.org, stable@vger.kernel.org,
 mehmet.fide@screeningeagle.com
References: <20261207101110.3541448-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Dmitry Antipov <dmantipov@yandex.ru>
In-Reply-To: <20261207101110.3541448-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:11 PM, Mehmet Fide wrote:

> Do you have the reproducer?

Sure. Unfortunately it's syzlang-only, so you have to run the following:

# {Threaded:true Repeat:true RepeatTimes:0 Procs:1 Slowdown:1 Sandbox:none SandboxArg:0 Leak:true NetInjection:true NetDevices:true NetReset:true Cgroups:true BinfmtMisc:true CloseFDs:true KCSAN:false DevlinkPCI:false NicVF:false USB:true VhciInjection:true Wifi:true IEEE802154:true Sysctl:true Swap:true UseTmpDir:true HandleSegv:true Trace:false CallComments:true LegacyOptions:{Collide:false Fault:false FaultCall:0 FaultNth:0}}
r0 = syz_usb_connect_ath9k(0x3, 0x5a, &(0x7f0000009e00)={{0x12, 0x1, 0x200, 0xff, 0xff, 0xff, 0x40, 0xcf3, 0x9271, 0x108, 0x1, 0x2, 0x3, 0x1, [{{0x9, 0x2, 0x48}}]}}, 0x0)
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x10, &(0x7f0000009e80)=@ready={0x0, 0x0, 0x8, "6e83f06c", {0x1, 0x400, 0x3, 0x7, 0x7}})
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x12, &(0x7f0000009ec0)=@conn_svc_rsp={0x0, 0x0, 0xa, "ac8522ea", {0x3, 0x0, 0x0, 0x7, 0xfff7, 0x7, 0x9}}) (async, rerun: 64)
syz_usb_ep_write$ath9k_ep2(r0, 0x83, 0x12, &(0x7f0000009f80)=@conn_svc_rsp={0x0, 0x0, 0xa, "eeab2799", {0x3, 0x0, 0x0, 0xd, 0x400, 0x2d, 0x7}})

with 'syz-execprog -repeat=0 repro.syz' or so.

BTW could you please look at and test the following:

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292e20c5..a40ae8144dce 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -394,6 +394,8 @@ static int hif_usb_send_tx(struct hif_device_usb *hif_dev, struct sk_buff *skb)
         spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);

         tx_ctl = HTC_SKB_CB(skb);
+       if (unlikely(tx_ctl->type == ATH9K_HTC_NONE))
+               return -ENODEV;

         /* Mgmt/Beacon frames don't use the TX buffer pool */
         if ((tx_ctl->type == ATH9K_HTC_MGMT) ||
diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 59e0b3cf7f0f..dddaf9c76a86 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -60,6 +60,7 @@ enum htc_opmode {
         HTC_M_WDS       = 2
  };

+#define ATH9K_HTC_NONE   0
  #define ATH9K_HTC_AMPDU  1
  #define ATH9K_HTC_NORMAL 2
  #define ATH9K_HTC_BEACON 3

No ideas how/whether this may be possible on a real hardware, but this seems fixes this leak for me.

Dmitry
