Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630840;
	b=YBtW7DPdjrz0a30XcOBNCN9F+129UBxZtEl6yRTiBA4pK4GgEm4WMKt6YuMIBxEWpRGb
	 vzb9HuPCbRkso7ObXHYjOZ+DFaAICluwvbrQJZ6z/GErP5219WZuEbQN9abrBlFOLzyQH
	 Xd5PaAa1N4kupEdxZrKHWIJUrfKZF3QcRPW3EdegnmfmlYJUROANwc73Mkx8WlwfLAgxu
	 ipJSRiKEv6ha2+0Hk9IW2nSMNay2PcU0D++6Q43PI7KHTngUL50K1rIp06Dxmhq+o8ovP
	 JXAPkDp+M2BRfvMqTXcm+G9ziFEkWNI/mQS9F4bn+xp3QvV1iHBiG9DfFJS2tJhyWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
	b=M++rk3nk+GJ974QvqIsytrZ0v/GARNE6avWTeuxTKFucqxY71EmVtXYfVUB6u2gVhmV9
	 Z8MzTLJa3wfxdvPhHKq/S+/KS3sCCb67OBIQGHht1MPnGaUCmKUu90cvjuo+TI4N4qXv9
	 HdEDHySfQP6h5wUE+/LNPTQsrJ5RbmHiCdr9obUa762m5ebnKYZyaJzjCesBHGNaLN+FM
	 vvn8DivBE4iZps07gsXDd97ol4VDAC5LAAoYdE+Do3KjWEfmAG5ZplKt0ajp1rlI+Bv62
	 6P1FHlLAxEFq4mEdQLlKVeaUsHJzK3gSsmOvvsDz7KwAMQHxGWcvVmqvpBZd7E/5v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E3C606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E3C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eq7mBLNK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c526cd606f0so308631966b.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630838; x=1797235638; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=Eq7mBLNKYsjktXkDFj7bao0+4mfsB+7OtArtfyrQwzFGOhRKoS9QnKPf7NOO39CKhR
         KyKyNDsUWtEYpWpyV0hbp4GhcuszgLgAjhgbILFjeG3wiy00NdrpztX6suc5R6B5wM0K
         GtktufAloJPb7o/g728h77kcakKQCkCEVYsF9Rt2JP507LC/Adp6O2KJkrmISFexrRa1
         LtKYQ2nZFO2U2Lc3KAlxOoJNF7hZMue5+davdoBtsHv14O6mNrY6L/1vtzwIpwuaYtMm
         0xVBmL3KVBhV5GruELk8YPenqCh9SFZnbXhe5qScT1B51uAn+K9VL3ijPpFD10guxZ6s
         iRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630838; x=1797235638;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUSzJ5DtgBqEou8xUrF7IBH5W07VtlELvPiLxgt5Ztc=;
        b=NE3hzQ2y/Jszyp+KVWNriBYjDXZiNcQcAPxAD4dBdc1lpkPxZRknOEtOAURP+jfSB5
         zTzDpgc1stS/npGekNha3z2JPR7LNIkcHHjmbCLXLW1D1p3bNRcQx+KZfYdGVSs3PhQ4
         fYt2W4+KOL6bNlAffjl7UPw6AgG4I4eas2vR1cxmf0aCnJrMzL81PDF709kpb7CYWoy6
         FjL2p4b26X24ezgtmjrDxYgbKnTOnZ49ROxSqSYhj9gQVFMhP7aVuLTGVBwxhhUyFx46
         ORhDrqgk917yn7b+Mw61QROcRhB01gojd2p1l/49HlQjFT+UIalnxQ/MkXGNM4R4cVzd
         selw==
X-Forwarded-Encrypted: i=1; AL+hErG9XcqZEjVBIHG0LDL50gStien8wXIGq8y8EUBWprTVWRW0TTKUKyO4GPBHjDWSQ149g9cfDTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ia5KdCxat37nZWUuxwQcC2z4Y50/NlNn7eQwRsyx5cJR6vq/S
	UB51TuYrmviZ1BQ0HKEXgw3xdghdCf9EQ3aThsSyBuev/qN/6jTG4IVG
X-Gm-Gg: AZFdTZfrfAxlN/FIDOO023tZAdZ+F7R+jMb8Fw1CRTEtMqh2qlKkfFn6gwVNg2CNGeQ
	AkNxqw5+1jFB+3ogHpsQrDMdhkx++myy/C6NacP+eDXtKo8BNlM/Trao91pOwiS+YzNkLpIdA6+
	v+z6AkhV2YPCPt0pSwv4cNCqPQXBPG/PmVwTqARBJmC1Ip9wtkHoqWD4W5FxcVqA4KMRawwMngW
	DV6u6FS/hSeqnHq2eRqhBoR+4GUlgbH6CNK8k20IvidHbug8EwLwFO+7q2WdoCMw4LbWVLLWkrQ
	p/Ovdlw1zQp6VMYU/s3V/7vL6XwYQBlc6huGXBW3vAsGOn3jSlxMGbFmjB3YFv5E2GVTKh4L9Df
	nEXpAbZsQzWWY/BspcIqnWUAH5Y4tMHdMLYIvx5wqY06bR18v6rr8lp3z0Z3BWFGCN/ybXxjsHN
	laBriY402+6UoOhStkoIxWl8ApFR1SHyEuYsXmpS+zhNjS8Ys0aBGU/DRaERYij09pGWpSyO640
	xoWD/d9+D+NKec+y6H/eUc7ntGBQepHd7eUDCuEPmc2qGYtlpPoReakoWeYsRTQK/Sz4puDmoBp
	J8WH14F55zkK/ts9SnMe387qpkMzACefHmTVs0j/GDVekywKt7JgQ5gw1A==
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr546683766b.9.1796630837715;
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b433f23sm399492466b.69.2026.12.07.00.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:17 -0800 (PST)
Date: Mon, 7 Dec 2026 09:07:11 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, stoth@kernellabs.com, 
	syzkaller-bugs@googlegroups.com, stable@vger.kernel.org, media-ci@linuxtv.org, 
	patchwork@media-ci.org
Subject: [PATCH v4] media: dvb-usb-v2: initialize mxl111sf device pointer
 earlier
Message-ID: <iirq3owt3lznduvrqfaq7fkogfssb7lpcchkxyjtwpvnsnc6y7@lkmv2rvbgqoi>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Userspace that can access a newly registered MxL111SF I2C adapter can
trigger a NULL pointer dereference while the USB device is probing. The
resulting general protection fault can crash the kernel.

dvb_usbv2_i2c_init() publishes the I2C adapter before frontend
attachment. However, the frontend-attach callbacks are the first places
that initialize mxl111sf_state::d. An I2C transfer in this window reaches
mxl111sf_ctrl_msg() with state->d still NULL, and
dvb_usbv2_generic_write() dereferences it while taking usb_mutex.

Initialize state->d in mxl111sf_probe(), which runs before the adapter is
published. This closes the exposure window without changing the I2C
transfer path or generic DVB USB ordering.

The same probe-time assignment was present in the linked syzbot AI patch
job, which used Gemini:gemini-3.8-flash. Separate validation narrowed the
fix to this assignment.

Fixes: 4c66c9205c07 ("[media] dvb-usb: add ATSC support for the Hauppauge WinTV-Aero-M")
Reported-by: syzbot <syzbot+f9f5333782a854509322@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=f9f5333782a854509322
Link: https://syzkaller.appspot.com/ai_job?id=c5284b5c-3f14-4e95-a4b7-6ee38f0d2e1f
Cc: stable@vger.kernel.org
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes since v3:
- Keep v3's probe-time state->d assignment and narrow the patch to that
  one line.
- Leave fe_lock initialization and the later state->d assignments
  unchanged because neither change is needed for the reported crash.
- Validation used mainline commit 007722b8211f. The target crash occurred
  in 4/4 unpatched test VMs and did not occur in 4/4 patched test VMs
  during 300-second runs. A separate diagnostic run reached the same
  I2C/control path in 4/4 patched test VMs without the target GPF.
- Rebase onto v7.4-rc5; the relevant source files are identical between
  the tested commit and this submission base.

 drivers/media/usb/dvb-usb-v2/mxl111sf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/dvb-usb-v2/mxl111sf.c b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
index 6404eb74db32..7a060361b3f6 100644
--- a/drivers/media/usb/dvb-usb-v2/mxl111sf.c
+++ b/drivers/media/usb/dvb-usb-v2/mxl111sf.c
@@ -1068,6 +1068,7 @@ static int mxl111sf_probe(struct dvb_usb_device *dev)
 {
 	struct mxl111sf_state *state = d_to_priv(dev);
 
+	state->d = dev;
 	mutex_init(&state->msg_lock);
 	return 0;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

