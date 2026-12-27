Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388570;
	b=vPxudQhKHi0sgV8wUHU8KwRyGxZtrqm44eYNsKYeBDL2dcczGcwHfFD/JoZE7XSxu8H6
	 FQpgHN9DUazveIakQ/xP/kraEiDFOhTgolSMF4W5f5WvEzO9/hjInIPVtF2P0jzVAiIXA
	 TxS1zG1Lur5eA9dS0BogfjqPm+iNGKXpABbpZUjVQLb7jniuh2Fj0+9xZrPaGRjod1luw
	 iU7BI9SOOWie0JgyjBeOMYZys31l6XR63x+bfmldRAe6J8NbeG58X3pCENIJYk7HcJoL3
	 b9QFrc16yk29NCMy4K1yTcPZMkwlS91Pxnx3TwXfenYI3HPWceHiB1pr5wMreP5KVEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388570;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pnzbLta7ai7NK+9q9C4p5s60I+o472ZU5irXr8fX4KM=;
	b=TKiF4v0P5FfW1374XBCup19CndwJmtz/jLZdb0ebBkL/01mXfjBVuTX4m0LAFLLo3iWv
	 +VC87rGwEhD1l90wL6xYHZTotUrduJWEOiqNuqIeqV34HzHLqAzqrp/VEkm9IjOZlWWoe
	 76IPLvvN8RbwL9RexN9bI2GlCvHr5ceZ1Dj+xBm6xNInVewURif4OnL/g3eGzMJgyy+Dz
	 3lqiecxQARhN3+5RgpH4y7zO7BSETCylT64YDiBr8B9bu8YHgMED/eqd0gHdlrDJ7cxMq
	 gE43ZljZy4rKo9BoL7O9cTvfTwdKJbt2WllZzEvA05X0iqcB4PNQZPLKJ00Z0MlMXOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ov79HbbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.49
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010049.outbound.protection.outlook.com [52.101.84.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EB0606A31A;
	Sun, 27 Dec 2026 16:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ov79HbbH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AAWJwoiWi3sHlknH4i6nqX6aeEM0SaxVtkrHbegEPHTsqDEY3p1XFjIZtL42Wb8CoWZ9FcOrrzqes8PT4D8JCYpaLdBeVB29DuhLxK+fZ8NtaKUUjqz3M7J4DBxCphGB+SQBJcM7WjLqo3YfGC0UuYH/q5KUKj8ox8n9PXl2iVjqTUjX25AiJSXWWJruYdeaySlJb7E03l6hQu0KMXYGMfD3HjJ106yYcWzqlAUhFHahJ3eX2/rLbgCv/vAh0kUF364fPTcgaYW2VcuGreOT866P55CIQnQ3xT/a5FntJXV5VuhDLOIs8lM7kkbgkwc2LyFakCFGsd0bSYhTnRn0xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pnzbLta7ai7NK+9q9C4p5s60I+o472ZU5irXr8fX4KM=;
 b=NT/5lt4owrRA803TDZZJJZyHz/0p89frS45nnl4TdwxqEvxf8IECNiTAGe10eXwT2iPVGGYZjcK/uQk6pAFFsQqf4bbQQhrgS/lFwE0FO/h+b2uMRDqDwlRA0ZP8uEACGjwFJBSIeF1aDaa8jtP9yX88dGeOQVKZ+6y5YOziqCtZuyFSkyTCW8xoPU+ak82LWrgpF+ByeT8HX9y81pLgARiPBEK64GJR6x3f0yPgSgI8p173MtlIbhMUdzzEZ2H4wb0SMPj14GhLewKVuavqsJdLm0lsAfBj8w5VnONRwJQqk8Osl4Cjj8yH63uwMRXBBocFaaLIz7VjsoRAVRPTAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pnzbLta7ai7NK+9q9C4p5s60I+o472ZU5irXr8fX4KM=;
 b=Ov79HbbHCHS8gYc9RbIhV4QiEzjzRLAa4LDGDa54wW8IVsmNBr1h5wiy5OfyWTFmK+NGxpQic9U+LalJgUiNFBDDuOOrGamB3SQcxTr7Bs8+XYGwk+SC5rIXd0cGxn6UFW/oANbIPSLGsXqeb6orgFzWcpc+3bJsNhJoKdRXbCU602JjwwiwFy65mFK54PoPL0WpVES3Rzi48TU/a0832DCJq1CoYzYFAOeVa/MXq8kWFsqviWl/nC2fXfU2D61dAFaEuQhoe059C1RXAruB0I/yIrzzVup+J/nZFwt2I2WMF0yFNJW4SrsHhggruqJN0Bg2Iase5azqqOKl0PLG5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GV2PR04MB583050.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 27 Dec
 2026 16:22:43 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 16:22:43 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Ranjani Sridharan <ranjani.sridharan@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ASoC: SOF: pcm: set up the DSP widgets in hw_params again
Date: Sun, 27 Dec 2026 18:22:34 +0200
Message-ID: <20261227162234.3708703-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0232.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GV2PR04MB583050:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1cc1cc77-589b-407a-be9e-4773c4c4c0be
request-id: 56a73761-546f-4107-df96-08df6435a232
X-MS-Office365-Filtering-Correlation-Id: 56a73761-546f-4107-df96-08df6435a232
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|7416014|19092799006|23010399003|366016|1800799024|5023799004|11063799006|56012099006|3023799007|18002099003|261021135927099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261026135527099003|261026121527099003|261021130227099003|261021123027099003|261021133027099003|261026140227099003|261026130827099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	r1uuFpetqwQ1NXk30BdmY2WJh6mRcbQYXXpudZAKI+3b/+0sGHa6O7vUB5WKyd195SLCO8vjRhEn0QZsxtU9iqFr/0aArYEyIfFYypxeOA6rAbWf45xxOLdfmHZMB1BC8SmujK3mWXA2OqLKB/xA/m6+aCGRYjTvDQgQUsx1iCWdexUXjKrHpvINIcS7t77+Ou4tWUsFWTTV8yF86XGxpEVL9Qx+vSIq0Cxn/gQMJo2EoRBvjL7Zvke1S4QIIlCoD0ACpjr+uI97jxvOjaXkQoX+7A6D5Sg3ST+oIocfwmUk0cVkpOjPkaymYD5Oj7hKsrtvopiSNTDSWB+yf0kagHW2DVEMng7cOEmn7iC1umubgX9b1cLeBHMKi30/cEQ2TTQJZ5Yel+FgPWNw1nvpeZ55GVqCupPoLSQPlz7azzWZWojsBa/uuITZF7kcVfxFCHryuhlqaw4sM4W8WYSdPWaEYGhbE8iv7ljXeSBX4BJQxv4/CQWfBLvqWGqqYtjiSnmunBACot0uOCS/7SpwcFGp8W/CPq7I0LlhoY3zQIvr3qbZu7uE2ZzTosW0ILK91PUMBxAq7Apq8DFv4MjdmZ2pYs5wn+Bc7Sxles/dVZ4H2jwIfKALeVfqkrw96pbl
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(7416014)(19092799006)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(56012099006)(3023799007)(18002099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026135527099003)(261026121527099003)(261021130227099003)(261021123027099003)(261021133027099003)(261026140227099003)(261026130827099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WthZUiPvogS39AxCaaKB0CAdhscF9iRfX7pCZUYh1jHQtyyNeWE4iU+BLmPz?=
 =?us-ascii?Q?VFebnI2FWbujf4llEaQdkp39Sb4nan/dthAmtWll2QgcT9SmpftmQra3DsCq?=
 =?us-ascii?Q?N80xoUB8m3rLQp5BYqovikEZXtWyvrDlpbPEehAUzoPQudVdzB7bvl5vLVb/?=
 =?us-ascii?Q?fMr9ymr0SdkouTyKYhG766Yt18WqO6DUGm5dGecDLAiv5hRKLJwcHuN/eXPX?=
 =?us-ascii?Q?FATAmBAaNajc5qK08+7VUryNeqrPRyG/8lDkwcsf20EzZGyhby/7MA2sUz3i?=
 =?us-ascii?Q?ZIxs0yUwNw7vy7ZoONNkdOjONnJcSX78W1jfjhsRI/OAwUG8Y75ZHhiFzev9?=
 =?us-ascii?Q?9B+5xeUtB0ei1MoidCGKrqg5WdSC54ClCGvBNrPWaon/hEVWdmHAVRDD5wDE?=
 =?us-ascii?Q?BcCUPNxf1y6R3yMpFVYD/f/nlb40f93pi+rGVBRd7sErVydRj5LXikYg/3tf?=
 =?us-ascii?Q?6vEf5rURwrTjgfUd45vQ/N7O6RubownBXJRjQ3HameYniRJteypmXDEgwF5k?=
 =?us-ascii?Q?rLHFCiB4hozfvuSl90Jhn0HPzPHqFxs9XZvnavAJyzbSkD+oNiIVq4G3sPiR?=
 =?us-ascii?Q?Qu4f/qk4ms+JmvQbLiHofRWCLl8iJUdVwThzEW5i/UPgDsNkHC8IpF0L/DXj?=
 =?us-ascii?Q?FaF/+IjWvczEaG+8+ANQrKtlhkqb/k0t7kz2i+vvtCKqykRweIKKKHxl5UNg?=
 =?us-ascii?Q?11Ic0REjiKJzKTepeZK3F+8kLsUdff/utgcT1YiLP4/zAP2SW1MjP0ZYGzjr?=
 =?us-ascii?Q?Y9mU76IHu3LgvSupIS2LgJfQNYYJlt5a64fs/2+0WY0VJt2voJ01yw05uVJM?=
 =?us-ascii?Q?c9YmkeZK0QerpMxv2SHbODYC9i/m9hA9L/YtRrihgdH782qWYRJDwpoQUamA?=
 =?us-ascii?Q?/Wfj7iCq/wPMYAi4s26V56tXKMIFDMx11GAJXyYNvAtBQIbifTp1UuyVQLlF?=
 =?us-ascii?Q?RHVBjKFW5ykBtJUCzJngxYdIXZ/Lbvk0xPPeh5FKpghUhPELBDktWugLoSPM?=
 =?us-ascii?Q?A0c1lkAkB0qxZgP285la/v9pEDqjv5J0RxagXbkHzNauQcFSs4Pr3V2uoa5d?=
 =?us-ascii?Q?k21YlUt3SrN8Yeum3O+aNGw/dix8jCmrLJfMzpXEJOFKZdYlLNpI3QGjPbUs?=
 =?us-ascii?Q?VLv5LmmHKaRv+qphig1ERq2JUaSYyfpdwvF9iHPz5y87n9AqSymahhz60zi1?=
 =?us-ascii?Q?WBENIEXzzqd6iRC2fu/OGIUElUsM12Cu8lc9F1S5JaynDMSHxWQs8HWAGPPo?=
 =?us-ascii?Q?J2DkRmwLMQklLAzquD9bAe0yXDR+XB33YATc6oTlgx3md5JNGJ3WNRdvDw9N?=
 =?us-ascii?Q?2fXiYOdZufMvJZwfaGrBU1pgTyyVd7WYvJawwk1rPQVIDOFUAaPvUL4bGDmP?=
 =?us-ascii?Q?kwDZy/3rzzOdK+n4oBZrgM6kvv0Juf5QZRqyveu7IlYV5ay1KyExWYq49wqH?=
 =?us-ascii?Q?AehAE+4y6MwWi6v4IzENyc6soEpcQTv1pPb3vUKCJd55X3dnW1AnHOZ+ljqK?=
 =?us-ascii?Q?DISfmC1DyJZzgHZ/ixorqDNIsxpeG1Or9lCNq2vu33goUpyLBt56frPiLt59?=
 =?us-ascii?Q?YMha1NXy1Vu3cY4Zq1NvpKVFyO5DAGXSyo5dmjorIqXCUPkj94rov1GPerkN?=
 =?us-ascii?Q?KAqE2vsU1vrj0c/dpg7FHVpu+jUwgqA2cYsSBZVtylAYP7kCoPv6kkFPABYx?=
 =?us-ascii?Q?eFW1tDYWnlGINECzAk9Ldcd1bQwr6IpE/R35WvAx7WhTESVXZemEWp3c8BFe?=
 =?us-ascii?Q?V4CohuRK9g=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56a73761-546f-4107-df96-08df6435a232
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 16:22:42.9570
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uy6smii9JowO4qRscyIpe5KYUC0PbW5MPGUCMXqaxR+G0pA+I0SD8ps7Fn01MXKUSRngAVWcxgYf6cky0Uebpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB583050

Commit f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and setup")
moved the setup of the DSP widgets from the hw_params to the prepare
callback of the FE. The BE is prepared before the FE, and this powers up
the codec. So with IPC4 the DSP now configures its DAI only after the
codec is powered up.

This is too late if the codec takes its MCLK from that DAI. On the
i.MX95 EVK the WM8962 is the clock provider and gets MCLK from the SAI.
It loses the register writes done without MCLK, its DAC stays off and it
does not output the bit clock. The first playback after power on fails:

  aplay: pcm_write: write error: Input/output error

The next ones work because the SAI is still configured.

Set up the widgets at the end of hw_params, as before that commit. The
FE hw_params runs after the BE one, so the link DMA is already assigned.
The prepare callback still calls sof_pcm_hw_params(), which sets up the
widgets again if they were freed by a suspend or an xrun.

Fixes: f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and setup")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- Set up the widgets in the hw_params of each FE, instead of setting up
  all the FEs of a BE when the BE is prepared. v1 touched other FEs without
  their locks and changed the order on Intel, as reported by Sashiko.
- New subject.

v1: https://lore.kernel.org/all/20261227152524.3678075-1-stefan.ghetu@nxp.com/

Tested on the i.MX95 19x19 EVK (IPC4, v7.4-rc1 based): the first playback
after power on failed 6 out of 6 times before and 0 out of 6 times with
this patch. Playback and capture at the same time, xrun recovery and
playback after s2idle with pm_test=devices work. Also tested on the
FRDM-IMX8MP with IPC3 on linux-next.

Not tested on Intel or AMD hardware. After a suspend the widgets are still
set up in prepare, as before f462697680aa.

 sound/soc/sof/pcm.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/sound/soc/sof/pcm.c b/sound/soc/sof/pcm.c
index b4305dc43d61e..1eac423db9e37 100644
--- a/sound/soc/sof/pcm.c
+++ b/sound/soc/sof/pcm.c
@@ -123,8 +123,10 @@ static int sof_pcm_hw_params(struct snd_soc_component *component,
 	const struct sof_ipc_pcm_ops *pcm_ops = sof_ipc_get_ops(sdev, pcm);
 	struct snd_sof_platform_stream_params *platform_params;
 	struct snd_pcm_runtime *runtime = substream->runtime;
+	struct snd_soc_dapm_widget_list *list;
 	struct snd_sof_widget *host_widget;
 	struct snd_sof_pcm *spcm;
+	int dir = substream->stream;
 	int ret;
 
 	/* nothing to do for BE */
@@ -203,6 +205,20 @@ static int sof_pcm_hw_params(struct snd_soc_component *component,
 	/* save pcm hw_params */
 	memcpy(&spcm->params[substream->stream], params, sizeof(*params));
 
+	/*
+	 * Set up the widgets now and not in prepare: the BE is prepared before
+	 * the FE and that powers up the codec, which may need the clocks that
+	 * the DSP provides once its DAI is configured.
+	 */
+	list = spcm->stream[dir].list;
+	ret = sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
+	if (ret < 0) {
+		spcm_err(spcm, dir, "widget list setup failed\n");
+		spcm->stream[dir].list = NULL;
+		snd_soc_dapm_dai_free_widgets(&list);
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -319,11 +335,7 @@ static int sof_pcm_prepare(struct snd_soc_component *component,
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(component);
 	const struct sof_ipc_pcm_ops *pcm_ops = sof_ipc_get_ops(sdev, pcm);
-	struct snd_sof_platform_stream_params *platform_params;
-	struct snd_soc_dapm_widget_list *list;
-	struct snd_pcm_hw_params *params;
 	struct snd_sof_pcm *spcm;
-	int dir = substream->stream;
 	int ret;
 
 	/* nothing to do for BE */
@@ -356,20 +368,10 @@ static int sof_pcm_prepare(struct snd_soc_component *component,
 		return ret;
 	}
 
-	list = spcm->stream[dir].list;
-	params = &spcm->params[substream->stream];
-	platform_params = &spcm->platform_params[substream->stream];
-	ret = sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
-	if (ret < 0) {
-		dev_err(sdev->dev, "failed widget list set up for pcm %d dir %u\n",
-			le32_to_cpu(spcm->pcm.pcm_id), dir);
-		spcm->stream[dir].list = NULL;
-		snd_soc_dapm_dai_free_widgets(&list);
-		return ret;
-	}
-
 	if (pcm_ops && pcm_ops->hw_params) {
-		ret = pcm_ops->hw_params(component, substream, params, platform_params);
+		ret = pcm_ops->hw_params(component, substream,
+					 &spcm->params[substream->stream],
+					 &spcm->platform_params[substream->stream]);
 		if (ret < 0)
 			return ret;
 	}
-- 
2.53.0

