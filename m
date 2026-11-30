Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046121;
	b=DqNIQay2aF2auJ8qHjeTLQB1ZRlmoMyiWZ/tqPK6mK4n68LsZ0bRH1yuUD+/KVMSZZen
	 cC4b9PDc2sBfHGZwS273LTmx4DI7X+80jbYnpyaodUvwCPRAC0f9i9V1JdEzDm+J/ga0G
	 B1kznCEJ8hyfICKtTQ+F57TXXN84lnjHxEHfzcDMMZqUFSWG1KqscN3MlOwAflQ+iMaI7
	 yNbXSQtbPbLoB3pTjyK2Z+QumUXj2C8DV5w0WfrjGqBL5rRKkdmtOuYROZqOoH2OzkBfb
	 1wUHtzpfYtdiI2nJ3S7DIGDGvsedQP6k6cPiHTk0zNzFlvSN2celA8oT7R58xEnQeiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
	b=IgJ9owV2wlrNF0dPfxuy6KYRUOSj9QCwYY6LPKJw9j35ujD51LcdQYCYx/RBZIe+1V7k
	 w2tPNr7aJiRrTMP325iUz6PL20tFQvf17ui7yFbZ9nJIRx8vO4kWSBpIl1Di6y4gme/XR
	 6uvIXpZIRaos5xwqSbinfnTv7CLqTioZU0YUYGixU1XAEIp93Z37dp6stsWoIgxsnTj5x
	 JNUpphQNZNq1Cg8wATxLea7ZXYlV5dNqgKCTG+BZTj7x2HklSzO1HGASAFBFJfOySnQww
	 /GeLD+gSSfrk1AfDgoVRtWFElAB0+fs2UJxOZEGN0Ogw+0AK8IYwHzL6E66Qxhp73SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FD6606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FD6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6d68de53053so7959362eaf.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046119; cv=none;
        d=google.com; s=arc-20260327;
        b=ETXIRMj6X5PUyVcrC62M3S5muOBuhj3Lvtjd084oOdarQr9pkq5DEsRvb5yZ5ufBON
         RmPC0C6xREyqG5HfpWzNaZMhAED59oDkzp3jIJ30leD4kdlbl0gHaLREfBUrFgetfwa1
         3xJA3sYf+s8rsSDacryjOlBwK6k/EO61/v6bLkZcVJIxLTq/1ejFPnY8oSAEAIZhFXy1
         3nDz+Nl7U3MjGiFQUJxeVI/i+SGeN3A8Yn2x+otZOgI7ZVC1NwZySz3Q2Dm/gtWgRStB
         U2W9TuSsMNHj37dmOHfJ/Jg5JTD8HY8PjvttSwupI4g1iG1RsLcJ2X0S95JtUXGDmXz3
         jBNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        fh=M1ttzEdFyDaRJXonBEb7gw8iT4ctcRrPOnHloD3oiEQ=;
        b=GFsUnPYTtupSjL9sGZoEa+n+FLfxIqic7ufYD/ecAxMdapkYCne45LLe5cPJ9Q7DJ9
         wPgYNVLBHtfAyz8/e1YNWwyWT0sDuaSsRF0fFZ5oGk4tXstisxDwtyoiocUUgVJDHoLQ
         tJCg8NU27ZifU/w02j1G97qILL3bU9tgQpfLQVa7mMT6Km+me7XyQdd3j+xXfn8Dx0Yk
         cIH5TWI94/BKdHbCSTtKWXbC2Mh0goSxg1OsA/ifgzkBhZ61pXjQ5dHLwLKk5eFL5K88
         rI5fiI6KHrWxUFps3OR8Su2MDWfCiCDYKULBtt+LMMdsz5w0BrJNCuMgGn6XiRXMh761
         c6SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046119; x=1796650919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=DTz8VYOGWeO/QWFHP9+8mwyiZocybRnd8aMLoPrf3HidkA3skNhnfmX+f5uJppfqrw
         4nc4WTLh4bmtvVjjdYVlbBLSHvoa4MQW+DgS362q1ueJnGbdeS7urC1rl1LB+UTPDtiA
         nvpJp5fHxWNTJEGYemB4u6XnxG72zULwuv1i4Cqe5P9mmrhjBQv3lV4RFlBp4lTlEOUV
         /ZBG14hX5NANEx5EJIRqc0Av9CrfTqL2u9joJ842vzylqPENM/5EBobuWabLFl4vxAdu
         +RAsD3cW80aChyK+va5d0joJyxHyU5/dk8cQrgQxxhmulH7vMEsdQx9fhNvEdDPoOwxv
         31vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046119; x=1796650919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=beAJld6LX9qDMGHPu/rM7yc27JH5dYyTRdGY6Gu9OUHcIcyM5ayk6IP/TdKg86ZKgY
         Mn4wnhusBqs/WXHWzj1DJwEQx0AGWJqbSfXwj0UAPVlBgU00s1/9qCG+9s9q0S+w9kE7
         7Eooe+5Q/Q6qlK4/OBfCiycNuIWOD4xlcLjaMBo/btMrQWYkeajaj2wrJ/gM6q6Efz05
         r/7k/YTXUyL6PFtQmgupqig/8sHXzRb9rS+mAHuAzb3+bEOYOAD7LlpEBJtS8gG2Ik6J
         TfcxYSwFhvYekV8lM6ED0yorBLGsHSqyiFnX3rgO4SOFdCm2eFN+v6HpK6RdHh5lAG5s
         IQbA==
X-Forwarded-Encrypted: i=1; AL+hErGS3US6Dw4DSGk+oI0CbD/G3i+IwzxTCz5F6CaCmUVt1X0iB54OrrEIIl1voe1niAA7y24O2qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FcoL5yxcagwOmb7tbwXiGqlWjfY4DxGZ3KnevBuQrjF4dnBPC
	7US72FycHj4wrjou33HcmPy97so8VMQfqjFlDh2wLHwkqD+/1rNwris+nPJabqNKPxCMX9yf0x6
	PtskekXqHyvuVj/33syLLoy3Oj660B6s=
X-Gm-Gg: AZFdTZegduJlEVCbzHRAFyz6WgsDFMdBga2xyeKeQ37RJbtgsVGxEgzoFYWYNw7R9J+
	LDdz9uUVKSkCqIAHT+uz0uVUmEng7kGPndVHOaq/ojOseaNiZBdG0PoucpZAe2AUDh4b8u1oR/l
	qZeey9akSOKlFRuK48thl6q1fKgJ/DPaJZ+TrRu+SxEmE84OayZX+L7fbYFjiFzNvdHopwMthnC
	YLUcVElq2+uPWJScdoGZP2uuo7+Or22I3NBont8ueX7GGvNzkOyGk1IxwcETfdZUIPI7/LoKHYv
	oJALksK6qGAitrR9Hyh173xPHAB1n5J8X4EzF26c0dh2VVh/A7XEd9287hUXe5EojVK0v9YkV7i
	+yHzfxmL6BzWMwZR1ct6DkR6sdNrU7Y0ZaV0v4G3QPuLTjEPkAp4VFqHP0w2MBQf9QQ==
X-Received: by 2002:a05:6820:1628:b0:71b:5db3:f1ce with SMTP id
 006d021491bc7-71b5db3f416mr20191139eaf.67.1796046119351; Mon, 30 Nov 2026
 05:41:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 07:41:58 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Mon, 30 Nov 2026 07:41:58 -0600
X-Gm-Features: Aa3M54qy0O82WvEAo9YXa8CickOmmGjEjqZu_WKFIbAGUwrdVD739xvDd1fJo90
Message-ID: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
Subject: [PATCH v2 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Changes in v2:
- Add Cc: stable@vger.kernel.org to both patches, as requested by
  Heikki Krogerus. No code changes.


On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21)
and USB port updates (0x22) on the same threaded IRQ. The connector
callback currently waits up to two seconds for an event that this IRQ
thread would dispatch. Also, a failed port-register read is handled like
a valid empty mask and can generate a PAN acknowledgment.

Patch 1 validates the EC reply before selecting a port or sending an
acknowledgment. Patch 2 moves the missing-event recheck to per-connector
delayed work. A real USB update retires only the matching recheck. The
existing two-second interval and the first-set-bit policy for a real USB
event are preserved.

The IRQ wait and the mutable port-count bound were also raised in this
earlier review:
https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org

Testing was done against usb-next, building an arm64 Image and modules
at each commit. To exercise the firmware-facing behavior without moving
cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
right-port connector change and let the timeout expire: there should be
one D3 read and no D2 write. Next deliver a real 0x22 with update mask
02 and port data 04 00 09 19: the driver should process the right port
and request an ACK for port index 1. A valid zero mask on a real 0x22
retains the no-port ACK. These cases replay EC outputs on the host and
observe the resulting firmware inputs. They do not emulate the EC's
decision to generate a new interrupt.

The two patches use the existing EC API. The separate EC transport fix
is needed for the parent to report all short I2C transfers reliably.
This series does not add speculative firmware ACKs or change DP training.
The isolated series has been tested in host-side replay. System suspend
and resume on hardware remain unverified.

OpenAI Codex assisted with source inspection, the fixes, regression tests
and drafting this series.

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
 1 file changed, 85 insertions(+), 53 deletions(-)


base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
