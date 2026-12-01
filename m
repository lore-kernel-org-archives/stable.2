Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130747;
	b=FGs90SfTzaGz3x5cI3yoM9ixDpL42sZe/GRtmdmOaAid5SlugFQedid4SEfjc5Trhb5Q
	 1S/x1pqIDOk3Zuj3VxY9RPPcJj5OH4kYAnkoambq1yWbgGdzD7uJorIPs4PQ+AOG10rB6
	 3jSdhusiecWfeWwFU7l3d/24ULWrdoeAPG81qvLJCPrN02fFSaeZZXjlrLjKVuw7ZLFPa
	 4P6BWLU1CJ8vWmA/lfZCVRtWOZITVefwqQ84Oaydj+/RbyI5X1FLsCFl2qrzCiz8vCy3Z
	 bve388P2bQGZ7jA7aIX6Fc/yaOLNFK66EpygFeogaI/MufOxs28s3F6yJWD9VFhuAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
	b=Tdfb/Cz5ip5lvEnVDcc3bp6BvyF6Y/WepODcDm8EwGPSsh72W5++hH5Bcq1Fl/3gbTXh
	 SAfR/OV9p/tDbjONjtTyX5HPkUrT8a5Y4d/EPlm1WkE4gOSOzjIj5iAiobSZ7nk4rKwkj
	 DrfLBrvmPaQ6RPmu41/og42QZvSJ8HddVewXZfXJrH3Q0gtYC1RuJspPGXJbfpXJlBELy
	 b5eeZR+c+xVLu9XwHb6CmpaxAH2iZn8AOEggD/GZdmC+tAkx8Yg9IdmigQJI5DX4xte/X
	 6yPLUAjjxidV7NWas6pAMwE+4/rWkYQYAF2sV/IEMAV3Meo39N0g+ngAz7RbpvvjGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0597A606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0597A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10723027f8f.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130745; x=1796735545; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=FqoPgt0ZTcDKXp3UMNmApu9O9Sv26NCUCOTBGTkO4eNqGds/7jU37vPp858Nxl0OoB
         mCs682dzhpu1zkJs6uwRFOVAkHBs/Po/5X80L0WzNB+sx3DVYEjo7fR23I8SyiVr4e5P
         ppfjZuOlH3XZTK8QaUM1o9v/u9GB+6lcijmQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130745; x=1796735545;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=wRMCMh1lvK0cim21O7wUbPHkCSGT5veJvjkbN4wJTGDjbRKJ4NIsqQGapxYLpnIZOY
         TdVgkeW5MZnJOT1lXILcSl5+tEW2hYm6XTHhZQTBpt43T60RAHH04XstOlLeQh49XQZ7
         Fq4uFm9a3/sgz6/8RfHGowmY4f6L8uoNNr7WXCCYv4f1MGntEk3NaAAw/Wyvi8a/o67X
         n70y2C8CAzqsdfSKoHqrcRFZGsvpNik3xK5YrYYH6CUJwxRZBnDLuIjdql6eYs1HDhzw
         374cnKXzfA7OFuoTmb+ZD/soE5l8wdemyD/nouMZwXhbJ22Mjo9UKoCDNknMc7pMH6ad
         SpYg==
X-Forwarded-Encrypted: i=1; AL+hErEp3NCdpbdGpji6EYfOwPqQlZ/2v2BgUzdQ/vVmVCKbTn6LbAv8raDSaoJXtmo5+PKJmnZlnqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OE1MYGUSZhXl7SlicoSATa12GX9czxE0Jtj/vMoWDFb1JDZiE
	JpgGjCUqutg1dbyw7uvWHui8sAoUSEQDTXARJy43nyqaeCgcNIIgYxXa4XkYqZK3qF0hGav8+sp
	ecI49WXRjnCyRdpQ1AVc6IWDKgKrGduCC98+GMrBFFg0A+wxJKLw=
X-Gm-Gg: AZFdTZflaZ++lpAz6pUU49Z7BU4EvF9SbdlBnuQaR8dKciW4HpdYHnbOLYl9XxR1qxl
	DkUPaGdPGZ14Nemo2dvWK+DQsyQXxH5VEVrXxex+amw8t/Tbm8Xttuwd1KmwEegw3KfDfjltIjA
	/BF6joZcuu0YRCGoMn6b0J0sTP0sIlxKwJ/ebwTBxgnYEpjg8Sa7zisJbBhemimN+eDbH22VAC3
	OyyuRqWV9LkheAaYOiVSB10P2ojfvSrSF9f9CDpHBMvzfBuqp/IJLw4aeKGs7fp6ww5wB/vsEFu
	X6228T523TM/UA0csfdE50wOOfKGDlWPMF+/gKfbnEh7Dm7BIKukZYHwbbMv4J6EL66Hhse0WhT
	Nnk5IipRAc8wRuRuwCVPz9O4O2X1V4x/HT667QFP5ujtHEqp/pZgmKDi2j8OFA1r/ss1zKO9Rzp
	vt5nGCs5/+1JCmlr4QonmFg3g7xvg7V27zxdL9RGAYmR4GpJ7Oiw5MGdYOQyy7iL4ySDM9EQV40
	Ifw6qQi0B0ZvE6GbpUyVvoL8lIPcP17zNT8HUVWbzweH71moNEEnuZvHqlThUoUn79/rCrnVpBw
	KJ6PXJbrebAY7U0gcFm0hpuctYK9jokjWw7VcafOn0SWwCnUdJZEy3JITIEuqg==
X-Received: by 2002:adf:e014:0:10b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4abb400bb42mr53075997f8f.17.1796130745367;
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/6] ASoC: codecs: pm4125: add compander channels to the RX channel table
Date: Tue,  1 Dec 2026 14:12:05 +0100
Message-ID: <20261201131212.161224-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The HPHL_COMP and HPHR_COMP switches pass PM4125_COMP_L and
PM4125_COMP_R as channel index to pm4125_connect_port(), but
pm4125_sdw_rx_ch_info[] only has entries for PM4125_HPH_L and
PM4125_HPH_R. The lookup reads past the end of the table and the port
number it returns is used, minus one, to index sdw_priv->port_config[].
That writes outside the array, onto the fields around it, including
the sruntime pointer just before it.

On the Arduino UNO Q this crashes in two ways: when alsactl restores
the compander switches at boot,

  Unable to handle kernel write to read-only memory at virtual address ffff0000c7e3a0e0
  pc : pm4125_connect_port.isra.0+0x2c/0x78 [snd_soc_pm4125]
  lr : pm4125_set_compander+0x84/0xa0 [snd_soc_pm4125]

and on the next hw_free after a compander switch changed the stream
pointer:

  Unable to handle kernel paging request at virtual address ffffffffffffffe0
  pc : sdw_slave_port_free+0x48/0x110 [soundwire_bus]
  lr : sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
  Call trace:
   sdw_slave_port_free+0x48/0x110 [soundwire_bus] (P)
   sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
   pm4125_codec_free+0x2c/0x40 [snd_soc_pm4125]
   snd_soc_dai_hw_free+0x54/0x68 [snd_soc_core]

The driver already defines PM4125_COMP_PORT. Add the two compander
channels on it to the RX table, as wcd937x does.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/codecs/pm4125-sdw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/pm4125-sdw.c b/sound/soc/codecs/pm4125-sdw.c
index c279bf0a88b1..06d51b185e6a 100644
--- a/sound/soc/codecs/pm4125-sdw.c
+++ b/sound/soc/codecs/pm4125-sdw.c
@@ -23,6 +23,8 @@
 static struct wcd_sdw_ch_info pm4125_sdw_rx_ch_info[] = {
 	WCD_SDW_CH(PM4125_HPH_L, PM4125_HPH_PORT, BIT(0)),
 	WCD_SDW_CH(PM4125_HPH_R, PM4125_HPH_PORT, BIT(1)),
+	WCD_SDW_CH(PM4125_COMP_L, PM4125_COMP_PORT, BIT(0)),
+	WCD_SDW_CH(PM4125_COMP_R, PM4125_COMP_PORT, BIT(1)),
 };
 
 static struct wcd_sdw_ch_info pm4125_sdw_tx_ch_info[] = {
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
