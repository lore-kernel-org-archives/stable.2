Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934749;
	b=4egQvh2a9sNREPVRXw7LYeWS3/l/zQithzD6cp7VfbICzBEaZTDsqke7nlZBcAL+mtEL
	 REA7XyD9uj7ENRrMaMgzvrGDHsRuUBY6+tOvN/dnhlZZ6vyawzaJrNimJcel/TEFkczZV
	 VsAQ0a3vs9PbXb4XqhiCnyO+jtKvtylMrpzal6u4je+FQthJJesIUUvGU2mu37e9U9U0N
	 WLcFDWpneLi/GyOdO2yeYZfRsq7GdtNBfjP4ZmZJhBGUDU/ZbzLlstt1z0wsuMLLOYIS3
	 txQcxdrvHqTg7mL/jZ5nwOXrMdymX1d2rlLBH1wcSP/ZyVwix0zZy1foo0jPYt9lE6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
	b=l8W3kCG+KMmi9wKUlyFyxKd9Hw+n6sOEO98pJD4erTp2ysvFR4eMoKqKtevfTgBPYkq6
	 LsHn1FsIZpPDPcznCMwtC+UAnoWtAnQS0diF+jIsPreAb9YAuMdTalSu0dDb9BLYjBSgl
	 4c8Sz9GKO1wYpgNnMO51P4fa3gK0pUSDbkCl+91B2SJvjfIFYv6XVp79WBM2lIaE3QER4
	 cpFxI8uaGNh5svgHnoOKHqSHhu9ZsKNEZdSiKpe5hXAvtE7NkO0OnLkOEeaOFZ15zO6dI
	 Vzzu+BiC6MdXRDqtx3f4WJWdzR/YhR9+rBnxc/Mym6GiiMq5y51vKAVQnVlwM9ZP1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFTfI1hH;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279E8606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFTfI1hH
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c526cd606f0so38001766b.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934746; x=1797539546; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
        b=mFTfI1hHbMKiq6/93WxcYz/bzcN/Q0lXxSQSUPfwJhHA8Rk0rKOrW4RzSzrx3I0pjn
         +x62I3mlHgWBQe2QyJ4LT43niygZThir3HetYevfa8z/L8h988pvMZTr+S/S6ZLZk07q
         SfNXnqZrN1hBFOrtY7La3eEvEVIEgziXHDOat/gQGv8qwjYHVjnjq77aWvrciJA2hhUb
         9hw2GPmx4uSBQcO6vhvD9hq5fdvJPurf5dBwZS3W2/N8eFFZMKF2h6H08UETwZ7FfLE3
         hnJGC5BQvrn8EoMsCnmVekQ2/6CBx4DGRCFn+bWZxoHcEh3TLkIz+NrmvAsK61WZV799
         Xt0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934746; x=1797539546;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
        b=VRhV2S0GowrqcKCcwYIdmWeZXREzY5JV2sfOFGDtTMXR262AAikoUK18O6IAQR5gpp
         fbt7k57S+4LtBxeb0F9pBeismsmgFsOFSwvPeHnd9Co2dfHQH6imY6H2f47jrbtMP6hO
         MZaSa2g31bt7FVK34fnXorWVVUxjreF8CVj8a6FK1sMK3zpDrzFWpBfnDZGDSF1WAuGm
         UEbTNl9GcoEknTAk1N7aHScYZNB5wAA4FHB5KbUqR+I5YAGaP/H+UTn04o56YceRzIpx
         N3K5BxBgVXS1ieKc5aIDJDt1pyzUTacC8vElFxqch7E3I8LXxj6wAY9DkBg8tdN6iNLh
         asdA==
X-Forwarded-Encrypted: i=1; AL+hErFyNOkZxcXjVq3tg5i7LEc+9R+tc9FkKNiZmQcRGnxsTsei59fwV5NkeoRCmqLVVteNyfipYKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSrMbdh+WnXdvR72aJfdNVxUcXA3iDWxa3Y3GEQ04xGKMM+x1W
	eHPUUzy1/9Uc1CyqOJCqTF5A0S144WqTVoxLMObY68VjIRlFd2af6pJJ
X-Gm-Gg: AZFdTZcwzqgBU2ZXvC59ALviJnZaMInpnYcM2heMgs90PT255ar8bivbrsbWowQgwML
	3pfPzopnVVOTb+GUXahaWw2DPjMINCg2FkywOQb3uT6eGT0qSH3b24S1r7QfUTjavT2+tZO5LZy
	sGxcn+68gVminuHyNVjZHTplt/8kadEExf+an2lnSibR+LdW6zbviqlETo1IKDBu6ncR/JsRtVA
	yQelbsbtIQcracl/qP1qqllZI6LOtWJZLq5qlCgj4S0AgrfHODi+txumjETC6YGLVFpncBVwZzC
	I2Q6ncqi28g6wHVSaNruwGKBWtpagzF+MKVGQjfEtVJeBQin2x50RT4f+rN14LcikoGqrztJqnk
	gdOUAC5m77SoQ6S1HgycQ2Z0DH6Y4PxH8oAHxM15Af/RBWzQY3hFzO+egInoc4hfkE/G8k3Vn4Q
	H72kf67jHk6Djej+9ev9P6Dee24R7nuBSKctQh0efeCaLY8wW+KdRMU1jyFVzNxyc3cxzwymNRm
	+K3zH00rVg3aAh+wS8W7nUZjXzh9dDJKCqMPwmz7rTh3RuHJVxOb33sATbH2KUvdcfasMdAphLf
	1nxoN89+hW9g9u7iTqIKh9FFQASe4MlguaB3ZQKNZ+BhMuM5A8l/I7+Pwk530rZCIwTdJS8GTC3
	qaPwpcg==
X-Received: by 2002:a17:907:961c:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55d1184a1dmr22183266b.42.1796934746348;
        Thu, 10 Dec 2026 12:32:26 -0800 (PST)
Received: from localhost ([188.146.170.161])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc66desm11156566b.71.2026.12.10.12.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:32:26 -0800 (PST)
Date: Thu, 10 Dec 2026 21:32:22 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, liplianin@me.by
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com
Subject: [PATCH v2] media: dvb-usb: reject short SU3000 control messages
Message-ID: <2le45gf4qacdaroyawu7brot4mp4gid4ivcqniyq3yfkpojklp@25whc6ohmtpb>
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

The I2C character-device path accepts zero-length messages. For those
messages, memdup_user() returns ZERO_SIZE_PTR. su3000_i2c_transfer()
then reads msg[j].buf[0] for SU3000_STREAM_CTRL without checking the
length, which can trigger a general protection fault.

The DW2102_RC_QUERY branch also writes a two-byte response to the
message buffer without checking that it is large enough.

Reject stream-control messages shorter than one byte and RC-query
messages shorter than two bytes before accessing their buffers. Valid
messages keep their existing behavior.

Fixes: d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card")
Reported-by: syzbot <syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=d99f3a288cc7d8ef60fb
Link: https://lore.kernel.org/r/7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes in v2:
- Add stable@vger.kernel.org to the mail Cc and commit trailer.
- Remove the non-standard Assisted-by trailer rejected by Media CI.
- Keep the code unchanged from v1.

v1: https://lore.kernel.org/r/7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org

 drivers/media/usb/dvb-usb/dw2102.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
index 4fecf2f965e9..ad9c0374b4cb 100644
--- a/drivers/media/usb/dvb-usb/dw2102.c
+++ b/drivers/media/usb/dvb-usb/dw2102.c
@@ -737,6 +737,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 	while (j < num) {
 		switch (msg[j].addr) {
 		case SU3000_STREAM_CTRL:
+			if (msg[j].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = msg[j].buf[0] + 0x36;
 			state->data[1] = 3;
 			state->data[2] = 0;
@@ -745,6 +749,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 				err("i2c transfer failed.");
 			break;
 		case DW2102_RC_QUERY:
+			if (msg[j].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = 0x10;
 			if (dvb_usb_generic_rw(d, state->data, 1,
 					       state->data, 2, 0) < 0)

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.43.0

