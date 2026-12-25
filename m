Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.229.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798184374;
	b=EghGHDHeQ9Kekhjj2aLmTPZGUhxy7CJ2X+187N83sWA8SBAhRiUt6hjNHwF0pSDDaI65
	 DHTlMf56jH8Ad4LNpkKTZM4JK+NmU0rJ9LMkD84G9lEBGBvg/YZjsXebIg0PaZcpd4k8O
	 AaMQoHfInwGLneRUA79hnAjU+9sO1eyhvKArET1dsiit4MIcKTAIs3uGZ48ZniTMQcUJS
	 3Kc9Gnk5tLmWn8mqNBjm5zreRBLpf0uryFThEdlgwFmQbSYik9UGggyQ12siSVJ60nIId
	 df5yk6QrikxeTO5O6VtbaggOzHGrPtpDr5qkElBRLEjsP31t1u7Kmgfd/QqKzbbqCEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
	b=kQ4w3h5dzVf6QsXU2JRPslukX9eKPAZQPsFjwGhZ87X5vVWuIwmNUKFfkeBXzmzxaCvm
	 STPS/8GV+4yoPJBF0y9QgeSjbIAp9Jj+AOsRp5k6LNS7Eo81k3fzp4CCvIC6cxNbhnvXQ
	 ss0CmkRHjJ2uHmnH3CYW5qOr67blMPP9ZTnBp8vM12wlbUoJL0CfBN+ARfJEP5cC4g7/O
	 FLoGyC1xkyaCSJXZjvSQdQrrExs2acxUgOLCRHQqY06Om9Vi1fxbnd+XvYuxdRNfN8XEk
	 gcDgmoN4yVXenLOAnztzn6ONp2VEpJz0GmV57XQEOIjNhAUMmd60u8gKh5UNjv+xOZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCVhrUJ;
	arc=fail smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02DF606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 07:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02DF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCVhrUJ
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so1269710eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 23:39:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798184373; cv=none;
        d=google.com; s=arc-20260327;
        b=E/CAz6ipAGf1eQe9x5PQWvbwNnHRe5jTpe6WnDKfrhNSG98xo7yPUe4bPXKuxKiVze
         Pwr+O77ku9P+telgmr5MEYhCnLKfQbYhUgGZ+OEKEe6+xnH088YYOxoB0ZeSut1unWV2
         OGGQ++g0IhABuaFhQiq6c/nA4qp5MRiTbbIY/4tcYb2ATe1vdhFRPuDybJPwuGewscMK
         N3HVwLG338ag335n7av7W+lch5VimsgWrrb0GU91RCCFCNl7KQKjRJGrbPlX2NmlCaws
         ZY9US7M6/JPngH07emZli9j59KcIMDIvoNhhqcwUWZqpQVPS7+dqn1tjqUpCApHxTwX7
         resw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        fh=awgPiv0phBFFPZDc73lf0snIAKcDeWFK15cs9EWqj6M=;
        b=VXqUSTiKPTY0NwGHKxR2/neCLVQ1wQ/Nw2kPCfTUX1q7aYlpanh4dTAfoqyGKHcuTM
         l4xZpYD7CvIHf+6SkegJjZsjXHB175b1C/FP3ro64s+xo0w4S6o8eQe0831wthYKy0E5
         bci0V00uP32d3KcH+9K205McenpOkRJS+RlJAcWUD4ugA99PJpS9MkWw9njdPIvwKO2T
         WnKhXUIgREEWPAiDRHOljxTSQWth5FSqJOjVXdhR0AX4R9xHmlEFqyE2YImtdjmZu1A5
         jnTlykcq1yrKln53Ce8bFCXDVird46pHxjZWjdecAlrPwrrzMB9/F/wdeSSwqpV1ZzvT
         HqEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184373; x=1798789173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=bTCVhrUJFe9KtuUPF/91HDhhrYDJuK+HGUqksS9KWWrJx94enY2X6PWWqCi+hs1yyK
         GZVbYt6+kFW/NP8EObAbaddcZkQSkAVrbxQvyraymfmXnB4C0NrkHo8U1u50BZcv0Hef
         0dTUGpCUg3szIxISYd3Uwn41Wjyw2o9R1z+b/bGoaqOeeHNZpZVV0PYx+uDMb5CUMSJB
         xPO1NM8ifCKVwtNJGJJMFI8zIqK6pM7r1aKkpg4u5BoYkJHoYORsqiScVXd33hUDWB5C
         5SWhEeusCe5Mk2/+AS5FfBjspxjiWH0fFE7yIqy4nC0sUVVcx0Su6cAldvAhIM3oLelm
         GGZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184373; x=1798789173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=qAI6CTOtnKs/rLeq/DJBDOXZqEbZWRp0Noz0A6In+XBsCFb523QNNhPqsAcwPEQCgk
         3g+5w7kgzJ5kVQJC2wMo2J6UxX/eHl3PUOCrAGoOgKa934kjn3KXtNoK8SCGzod+K+mp
         iejVt7JhyevgDHVhP6WcQ09OorknzyxIXrUBCmfiPaTiPiCd3Oft79R3nhk4JRHUAHkY
         YyVyXYWCAt0hQXFUyyuR9L7UmekbBeEkv+NwVEn1supkuSLGb0xzRV2JXL1EQmmnZxOS
         5yKzFEZSuWtlgarmXgaFIoX/dbZ/+K4qayZ+QHvTQyA87esu0mmi6udMK/H567fPZFae
         RNiQ==
X-Forwarded-Encrypted: i=1; AL+hErFm2AngdQhmjsGZf6ovdIFLwJD1dAPUNRovNZZ6eRsmV2zstRUa0hQ1VFNeN4IhQnTbURlBlFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMNEeoSs/gmd/qkNgO6ua3H8lqzVXs7t5PpCzVFDudH6d6TT5M
	429UIj81S6p5LLJRJycQeI4Xxj9W2t/U40xVUFUDRnyFN/iFIbNt9iEjgHVNw4I0wL+4zEZMppp
	uswpHpxKZhIzHXjC0CgIWPms4Dw11ZKc=
X-Gm-Gg: AZFdTZfsNqZuEgo2nwA5hA5LxjRM9knLTVowlPoPeBEW0tviOVH/FXG4Xp57rjtDXMD
	B8rbMqg54hTpgyWY/ELszzl/iKvkWTZrsaUTPmvAoQPQzsWW4R/ajjZTeWuqIf7aRv3xbEOu7Hk
	+LlpDdyw2iy9KsnT2YFj92h5R4Pmc7R39+JBNK8siIwvrldnS+nAQgXddrHbsqEbvuaeXpcRbQX
	AI6RWfWkToFFYnQZtqo9cZv1UemgZWf39wCg1J2EWFKC+oUVywO+m3cIj5APzFZVuTq9TqX4OBu
	YUQfbCAFK3WVmUGS+uFe2TUUzFAuVyNKuMsj/gD/zATgrxgCMeb+BmM9eLSlFUvUZqDHaREDJEX
	fY92+lwyYyDRyEEYBRuSHdSjhYjamxyc5cZ+5x9Gn/b9B7X3ns83M9V40zc9hjzw0VEnxJdqE/F
	u0r11jZNgGjxTDIfT4082JFM89HQiI4WnT5aZDkhImL8rh+w==
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id
 a92af1059eb24-1c9b837494bmr10390377c88.32.1798184372557; Thu, 24 Dec 2026
 23:39:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225023530.75263-1-cnfourt@gmail.com>
In-Reply-To: <20261225023530.75263-1-cnfourt@gmail.com>
From: Mark Anthony Agarro <markanthonyagarro@gmail.com>
Date: Fri, 25 Dec 2026 02:39:20 -0500
X-Gm-Features: Aa3M54qeEsxyTp9ai9d5qGRywpQcIMKjv8br2s0bh0OsoGcDzQrzVDndZ_F-8Ik
Message-ID: <CAD-8RTCb2hCYLNaPGnAedwuFqfE2YFjHEwpEKvVkAaxTXxZBCA@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

I exercised this on MT7921-family hardware (MT7922 / mt7921e) via the
morrownr/mt76 out-of-tree build (same driver code), kernel 7.4.0-rc4.

With the patch applied I triggered an in-place channel switch from the AP.
The station followed it with no deauth and the same BSSID (i.e. a real
channel switch, not a reconnect):

before:
# iw dev wlp7s0 info | grep channel
channel 85 (6375 MHz), width: 160 MHz, center1: 6345 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6375.0
signal: -34 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

after:
# iw dev wlp7s0 info | grep channel
channel 169 (6795 MHz), width: 160 MHz, center1: 6825 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6795.0
signal: -40 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

dmesg was cleared before the switch; across the switch the driver logged
nothing and there was no splat:

# dmesg -C ; <AP channel change> ; dmesg | \
grep -ciE 'WARNING|KASAN|BUG:|call trace|use-after|refcount'
0

AP side (hostapd on the station's VAP) issued the switch:

wifi2ap13: IEEE 802.11 driver had channel switch:
iface->freq=6375, freq=6795, ht=1, ... cf1=6745
wifi2ap13: CTRL-EVENT-CHANNEL-SWITCH freq=6795 ht_enabled=1
ch_offset=1 ch_width=320 MHz cf1=6745 cf2=0 is_dfs0=0 dfs=0

and its station table kept the same entry (association time continuous,
not reset), confirming the client rode the switch rather than
reassociating:

# wlanconfig wifi2ap13 list sta
ADDR AID CHAN ... ASSOCTIME ...
ac:f2:3c:7e:09:bd 1 169 ... 00:06:28 ...

So the added mt7921_add_chanctx()/mt7921_remove_chanctx() mutex did not
deadlock on the connect or channel-switch paths, and mt7921_csa_work()
completed cleanly.

Caveat: this is a single switch on a non-KASAN kernel, so I did not force
the concurrent-teardown window the patch addresses -- it confirms the CSA
path runs cleanly with the fix rather than reproducing the race itself.

Tested-by: Mark Anthony Agarro <markanthonyagarro@gmail.com>

On Thu, Dec 24, 2026 09:35 PM, Gris Ge <cnfourt@gmail.com> wrote:
>
> `mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
> `mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
> without holding that mutex. The worker therefore races with a concurrent
> teardown: mac80211 frees the reserved channel context (calling
> `drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
> worker, so it can use a context that was just cleared and freed.
>
> `mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
> wiphy mutex; the worker is not.
>
> Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
> remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
> Keep a local pointer so the context can neither become NULL nor be freed
> while it is being used.
>
> `mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
> back to the current phy chandef, so this race does not always crash, but
> it can still dereference a freed context and silently program the wrong
> channel.
>
> Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
> Cc: stable@vger.kernel.org # 6.14+
> Signed-off-by: Gris Ge <cnfourt@gmail.com>
> ---
> Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
> Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/
>
>  drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> index 9b13e9c25cf3..6a575a2763f0 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> @@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         dev->new_ctx = ctx;
> +       mutex_unlock(&dev->mt76.mutex);
> +
>         return 0;
>  }
>
> @@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         if (dev->new_ctx == ctx)
>                 dev->new_ctx = NULL;
> +       mutex_unlock(&dev->mt76.mutex);
>  }
>
>  static void
> @@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
>
>  void mt7921_csa_work(struct work_struct *work)
>  {
> +       struct ieee80211_chanctx_conf *ctx;
>         struct mt792x_vif *mvif;
>         struct mt792x_dev *dev;
>         struct ieee80211_vif *vif;
> @@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
>         vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
>
>         mt792x_mutex_acquire(dev);
> +       ctx = dev->new_ctx;
> +       if (!ctx) {
> +               mt792x_mutex_release(dev);
> +               return;
> +       }
> +
>         ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
> -                                           dev->new_ctx);
> +                                           ctx);
>         mt792x_mutex_release(dev);
>
>         ieee80211_chswitch_done(vif, !ret, 0);
> --
> 2.98.0
>
