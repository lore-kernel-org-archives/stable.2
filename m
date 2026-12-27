Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798385138;
	b=fgJ2bE3eJl5umcrqp0JoabpZ33clkellgamAWCBkwSJy6lhlt1Eom6dSBOv3+4ufEge3
	 UO9zSl/RTekq2Tac8MgH7oR2xPawApmRfc7fbDz0bjAvRNmfJlZqQ4BPC/BeUNP9pGH6X
	 9bxXw8/J/1cnG2BROa64hgYyLTFLHlDr1aSZ8PVNpo7fHm8ffJFcjUlm2zMzWyKbw+zVk
	 drjgXkizVEah9ddiUUuqRZKFG6PPvw4BuX/gqG3z+PJK+MoZntdYqh+4js4R/d1AdcZED
	 bHim7iFyHBLrpVpmMDFRaaBQz/91geXuz1fh++n1VbWsP5FmPvrn98ExB4LvOEyXQnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385138;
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
	bh=K/DI0L17KdaT/Th0fupiM6azeMLKVpVxGMhJjyRvPlo=;
	b=ENPqgaAydi+4jls/leLiKhsGvDNwg8eTay2AtvK9N2hpnHTChoh0c8d+gzj9akVdNxZb
	 HZR+y6PpzSQyWuam0ZTGcQe/nd0VTeVQU/b/qtHhZe4AAwsO38xekfrmLAsTDV6bLIXQI
	 L7OZSU4D6O3p+brESrtfZm561l79KZjwB0xOtjBPt3AjDabYB0gmnokvA3ej3cEgzGUQa
	 xQxlJZyxfYEMi1lg/Hj3JjihCo8y+Dk1MtGvHssY5koSbmpj8A7qUxszDSmPeqNw9s2Fg
	 KZBJne8jQKd4qEqP0G+3GwR2SPfajDE8LEgAnh6DPwNLKW7QY2dFLoO/Lb4s6xMSIVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SV479oXu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF4B606A31A;
	Sun, 27 Dec 2026 15:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SV479oXu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qbhg8ZoYYbZ+kOslEERulLsv8Oo6oTqOYuN20x76KnynGFcioAAcIsBFcptd9CFnowLEmvZsS3tAOL8LhjBrGPWuiOFNVWcjYxvOfT8TYRkbRnIleNpj7meI0k8+i2ZImgbU/r6RgNyztKR5QOBjunuQpp0BatySksIH3OI9cZ3qIaL8Nz02iFy2YFTmG/4/reauYoj5DlO+VLBch55wciho84EfK2CixCi216VyrPqFNdSqi2MtGl+AHWmz5tYQjL3w3pYDBIZcNUJzb8UdOJ/clQw4iCaHACVXWODgXYc0Hk3ipgidYrLUlIarrT3QqL+i9WWVrNkhoXvyVwSRlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K/DI0L17KdaT/Th0fupiM6azeMLKVpVxGMhJjyRvPlo=;
 b=EDTmeDFlWFTBb6e1sIv9FJQTqfdQKdMKsyrgbkA73xBQ6uP0wY8D8JS+xLmyhr0FLCVmnCquebJ1t8bDJgfB6oup4m07YZjgmGYmU0eL/Pb5Vy/IpCcZPv/fEfe4y7gOAQyZH2hMXlmVOV5IBE5xusuxiUyXJf8Sg5S5lLv0/6tmrgPBGeNPFzwhDIcodT98RBHI4RDWzTmmgDR9ZBzCEFN3gc8/wQbvnwbk5xGSVHFs5/LCwd02A+dxcQT/EE/P78ZroUJiLPyMgZwRNQm935PwvwcEGjJDCUF1TnFmnEH+6MNrjtSid1U7xsHH6fKYm30ecK5tTN5qSFl41AaZoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K/DI0L17KdaT/Th0fupiM6azeMLKVpVxGMhJjyRvPlo=;
 b=SV479oXu3yZXpqlwHiDNCjwwI4gDw/y67wog+bmhQTx31J+IAae7Mz82EabLgLXfrXOH+d9TjBrXv0LJR4C+LDwgfGlAeeTl5Xwrp0YdfB1Vj2DiARWH8iGBCqm3VsVtsDc+Kt0TMW0YyMJMFBIhv4ObYerzv4iArEzjvxc+2Yn5KKoIbZfGFabKvjxFMAKmD+LcfEL0XNJcXTBSf/qSsh99R52+N4R+D9sk7iRHV09ffZL+pMSB+xSFz5eUqjATqrnpaEUSKXg0uTJ8UsHAXBpVbNuLqxDPvBmOPnYjwQkVnDWZjUxJ/eRvktLVccEsK/I7NtGPzyvV+Q9/oE6acg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PAXPR04MB9122.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 27 Dec
 2026 15:25:33 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 15:25:33 +0000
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
Subject: [PATCH] ASoC: SOF: pcm: set up the DSP widgets before the codec is powered up
Date: Sun, 27 Dec 2026 17:25:24 +0200
Message-ID: <20261227152524.3678075-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM4PR03CA0024.eurprd03.prod.outlook.com
 (2603:10a6:205:2::22) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PAXPR04MB9122:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0e83df25-2c3c-49a5-85a9-da6227c9fd14
request-id: 8648b563-88c6-4fac-eee5-08df642da5da
X-MS-Office365-Filtering-Correlation-Id: 8648b563-88c6-4fac-eee5-08df642da5da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|261223233116899003|376014|366016|7416014|23010399003|18002099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	E7oyxDyK07PwdzKSJgcW5sS+d1SG23ZE8J397tHCACK9saYrRH8hc+c5J3BPKUmIEF9iRYt59M5BBXiY9LK0HcHVUCfJdm8xkE5Z2SNHbxHz7SbRSOHu1HEWMgmrMNL342iz6flyw1FeImkOzt/DzMZ+dHf7H8RQ/XgS68owIW4+14k23ZxrCOY9vT6tjREHb17+98z7uvdmpgbMztx5Zo+4+SclK6hZMz8JDXGt29OKBjJ202PNKclJ4/OE7jzcguzVTVhkSGtG/JnMwXHMZYKEZUEpO/v1jYrXObZ5WX9aL6NHRo245hd7jtARaJ/c+bXC++El0UCKpSL6rZBHJ89gIxTWh4EHhMfC1vLWjs8csfJqSu9zBNLQxwMCu2B5hMxmcYJ4KKkaHGq+AcaASt9yCS4gQ442unBymPpzABJzTEVIOYSKvwMdD1lPyFPRnEiW9+n2kQhD5Gfu6Fig+ZK3nHNN/67KQEwqiHzUJWl9lHSb4fiMSerqZT0h8M7NaWlozugTenYnzdz8DEWLJMrbvYH8QLpMLAo0B92mVcSIrJF+hIkypPPxUD3tQE7GQMqQL/qbGfJ6SSt+nL2xDDVqrRzsUSmJaMNcsTt7N8B6ymmNwVDQfrj9dq2Mx9QUEuGUX0RUKXSLaJQuT+/ZbZ0MLAWN5uiEJuJXEqUjsaE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(261223233116899003)(376014)(366016)(7416014)(23010399003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OgzP16PLzddpjj07OR+1SI4E1mLJBvnE8IjWh28VitD0VolJIXN+5/WNC6xn?=
 =?us-ascii?Q?OygnEGyMx8gtLQuVKJR22GG5ctREskEnO2UAaMr5xwjGVZSxuq8cqlY0yRci?=
 =?us-ascii?Q?pC8lxUJUyXEtLnO0lTwGXRX/Lrv8dh1AlDOsHBz/pJLs8oH+Mvm3pX2V/Xzx?=
 =?us-ascii?Q?lC4TTOPAqN+QlLrzUftqomRFPBhSk7pvAxORIWIZDyI9gDQ15dT++YTNo8my?=
 =?us-ascii?Q?52o+EyKW3auIOrC6OAOe5WW3dROX+x4PX2CVc/YZbmITmmh0GV5Lxa2dn3f7?=
 =?us-ascii?Q?qUyGdADPgEqaJmt6VWBwKpx1ugkl/gPf3UzavR2O8oZZNMSdOGI05dlQPFUb?=
 =?us-ascii?Q?TW9OhGQnpEmuf0xFIOyjlIGReVOs7Fowm2nxxDjA1L6bx0Oc48zN+HF4cqyW?=
 =?us-ascii?Q?0/tGyOrr/ttMAwfxM6wpIfvrQDZKv8FdcN2nLSodh/ciO/RUIhBd7iwemjUU?=
 =?us-ascii?Q?QryoM3GYYlOCmpJmf0J8ZEKHbqJg0Ns4+jNS3yAnzAGo65J8ByCy+khiT9ND?=
 =?us-ascii?Q?Cb/ozm340oY6cqH708nvYc3Q4s0NX01fHAGGjIg0o881eI5bAqxavvmi24NE?=
 =?us-ascii?Q?dlPC880SfhGCwccEXYBizo/cGblEJH0KpzoZNaF7nPN1OdkeiIDhBOeKJVdw?=
 =?us-ascii?Q?2n3CSuSlwIky9qPSPaHRIGoHjrzV2f1ymB9qThZTYDsiXTJLVqN2uFb70Pjp?=
 =?us-ascii?Q?kmAJY28CgUkmzVBrBkRvfAUizTHgHkNz8FSbSPRD6oOjCOQ/bk6ILQ7yTMtm?=
 =?us-ascii?Q?qwiex0MZBnDlIj6bdin+tjttGQ6euR3VogWBTzc27sedCX7qt4LPPpgW8mbs?=
 =?us-ascii?Q?WKzEV0BdCsDRy9zrop4SSllW0KthN6rl1Bf3e2uJ+Fvkr5q8IPj0KbCl0w/1?=
 =?us-ascii?Q?c2jdRuVshqddj1/PpskvBgXM7jOJDqauihh0sFNJGHLG73orcOScPt3asher?=
 =?us-ascii?Q?cKQJYp+OadJyt5CWlwPyzIgtOkRw8Tld46aj7ya64x2Ll7u+GE9J64nWnx5z?=
 =?us-ascii?Q?y63mUKlTCoOhP8TzQVkzCKtpYDfLGdonE4u7ucbJgiYs8yuAgFeV3Y2q5jzg?=
 =?us-ascii?Q?6O0nV9CTXSVTN6l8AKqbSmzQ41AYaCyD03rb6qmQfPUxdWJ0EDjvgC83ELxo?=
 =?us-ascii?Q?wF+f6H7TSM+q8ed8lLmOzbBi/gQzUQwNIURWOj1ma38mHkZ1XIGFqSmsT7ms?=
 =?us-ascii?Q?2UvZsPR2onI4JcymwZn3g33tO1sUT5gNIwkbsIj7BIQQrhmaFC8KqUkKOI5w?=
 =?us-ascii?Q?LfKwV8G+fMg4enKWcWmCypuZ3cXSTjaGWH4XMtY/y9538JvhsP9LUSlJq2jw?=
 =?us-ascii?Q?FJsZyBNFcyKvctPxkfG757ZhHLLeC6LExOS4cNUUUHxUJQNRe2w7j6QLh2Zo?=
 =?us-ascii?Q?BwaUzpACpFjpzoHv8PA72Izd0xfZAcY5/FCY9+6JyyCvO2Jy2G4xqUMipXZ+?=
 =?us-ascii?Q?cDKFNqDMOyIdNcg0CyEYj0Jb8wGEC/a30FO59SkNNxaN5UO8JqBImnQ+/54l?=
 =?us-ascii?Q?ZEb3UMYGfsIX//Dv0woE4503PfY+v9OoCSQnC9PnMYZsdbvtkNC/EbsaEovX?=
 =?us-ascii?Q?kv0UwLsmaZLfAplvJQmpvfHS+9Zg17xRfqrQxHZCh7ijCT3pSmZQC3u8cZVy?=
 =?us-ascii?Q?GS1upUX6OnjraDuYSjCTXL4kYNJj1WgP95VUOx8zDw/UA6W5nTsjIglkybO1?=
 =?us-ascii?Q?63w22oiKMFar9KVGO6qg81jzq7+S9Lja/2CarkvfUvz269hWeFBdBP48DKKt?=
 =?us-ascii?Q?0wzFtyxJzQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8648b563-88c6-4fac-eee5-08df642da5da
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:25:33.2922
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7p9JrE+KuvsOg9nHOKPHSf7h77hSArdJ3x2+bVrLOntOrNCGHfsVMGsWJ1ch4KeazyPs5pr3XwM5BIeXS1uiJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9122

Since commit f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and
setup"), the DSP widgets are set up in the prepare callback of the FE
instead of hw_params. The BE is prepared before the FE, and this powers
up the codec. So with IPC4 the DSP configures its DAI only after the
codec is powered up.

This is too late if the codec takes its MCLK from that DAI. On the
i.MX95 EVK the WM8962 is the clock provider and gets MCLK from the SAI.
It loses the register writes done without MCLK, its DAC stays off and it
does not output the bit clock. The first playback after power on fails:

  aplay: pcm_write: write error: Input/output error

The next ones work because the SAI is still configured.

Set up the widgets of the connected FEs when the BE is prepared, before
DAPM powers up the codec. The prepare of the FE then has nothing left to
do.

Fixes: f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and setup")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Tested on the i.MX95 19x19 EVK (IPC4, v7.4-rc1 based): the first playback
after power on failed 6 out of 6 times before and 0 out of 4 times with
this patch. Playback and capture at the same time still work. Also tested
on the FRDM-IMX8MP with IPC3 on linux-next.

Not tested on Intel or AMD hardware, nor over system suspend.

 sound/soc/sof/pcm.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/sound/soc/sof/pcm.c b/sound/soc/sof/pcm.c
index b4305dc43d61e..e7b6ced56a873 100644
--- a/sound/soc/sof/pcm.c
+++ b/sound/soc/sof/pcm.c
@@ -313,6 +313,35 @@ static int sof_pcm_hw_free(struct snd_soc_component *component,
 	return ret;
 }
 
+static int sof_pcm_prepare(struct snd_soc_component *component,
+			   struct snd_pcm_substream *substream);
+
+/*
+ * The BE is prepared before its FEs and that powers up the codec, which may
+ * need clocks from the DSP side DAI. The DSP configures the DAI when its widget
+ * is set up, so set up the widgets of the connected FEs now.
+ */
+static int sof_pcm_be_prepare(struct snd_soc_component *component,
+			      struct snd_soc_pcm_runtime *be, int dir)
+{
+	struct snd_soc_dpcm *dpcm;
+	struct snd_sof_pcm *spcm;
+	int ret;
+
+	for_each_dpcm_fe(be, dir, dpcm) {
+		/* skip the FEs without hw_params, they are not being prepared */
+		spcm = snd_sof_find_spcm_dai(component, dpcm->fe);
+		if (!spcm || dpcm->fe->compr || !spcm->stream[dir].list)
+			continue;
+
+		ret = sof_pcm_prepare(component, snd_soc_dpcm_get_substream(dpcm->fe, dir));
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int sof_pcm_prepare(struct snd_soc_component *component,
 			   struct snd_pcm_substream *substream)
 {
@@ -326,9 +355,8 @@ static int sof_pcm_prepare(struct snd_soc_component *component,
 	int dir = substream->stream;
 	int ret;
 
-	/* nothing to do for BE */
 	if (rtd->dai_link->no_pcm)
-		return 0;
+		return sof_pcm_be_prepare(component, rtd, dir);
 
 	spcm = snd_sof_find_spcm_dai(component, rtd);
 	if (!spcm)
-- 
2.53.0

