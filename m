Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073804;
	b=FFAGEv3x5ISFK1fktHF7solVLXpoMLbLagEi+KvIhCtp2SBwTrYiZFh092r6NovuURb3
	 8teyTrJMN8iQb9L1rLBEqM73dzmr09Pbf85xPN+x1M6zXS8uvHkUSJsKt19pdRjvpkYdK
	 vzNACxcBTBLU25GACqAuPHcfPeReIszvsL41OHmFI5JwPZbgUKwCVYiWLCg4IUjachuI6
	 wrADCqWxt4NkmUenbmJTxnTC7NwKv5pBTJcXbymJ00ZXdVM4Pn3L7Fd5yJzcbRgtIweP7
	 QjyS7H8lRgt3MQDeAMSP2cPdhLxpwYhrPR0EojQGPymAG/YKtjD5Mm48PXTnczzeBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
	b=AmKRbqUOmi30azMNszXk//+dZcH5XC0JEqrdmz/2MMgJ+lLa5JIUstmkZBGx80H+adZS
	 yUjI69VMtpXd/rDMOn4scteYYETAs0pMU2TtB1lQQDu8ru9QTZzv3S5QHhipVTemJHmHA
	 7JtotS4vfL9sqqRb85jUTgLt76N3wbrq41wRK7WzebQw1tGmfnyhihRSWMXb0zOkQNtda
	 dP3Gcd1vq9EWKmLlg3N2USkbhcsN26L0LzLH3BkuGGuZqHcAsl/KO7h2U90BzXhuBYZZD
	 xpDBByMVvFiXOXhd2fK4a4hBZvLCmXoV63/kwnRM5VeTvEkihvJ+qDeTo1mBZhzyJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvRqttqR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5Dmueld;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC53606A690
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC53606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvRqttqR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5Dmueld
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDGq486536
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=fvRqttqR9SEpYN1Zx331pwP2LN/
	7JC/fCYVRMRrOQ56G+cCjZFyq+qq5Eqf6RdLq9gRoEv+tRvUXHYO1yYyWgc6CTuZ
	bO9qfz09fSSPRDSoKuMhOlrSRLv6KsPYNX5oW77g96ynY9ujmjleZsCYvR9fuIBc
	A8Rzop+VFzwXvQ+w1mxafOucw3qakRyqmHQz8F0dnaLweJPeVX6IfmPjG34RtJ1u
	5y14jXkTkCdvcnA2PE2Ji1M1ACH0uixDqENxqNxUQlZuHst9VbTOICUFyTfakFmf
	6qRyjdj6DsNDE4YAbVBTInKImilj9FbBPJpR3E5iIM6/i5uzORQIJzKO4ZA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjf3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a1db3cd3cso527790785a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073802; x=1796678602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=i5DmueldLBjFiejMhisWsJ49tuC4KtJEQ9YlPwNfQqKBeE21fOt1Ae6e2anPSE1eGZ
         OT9ZtJBg7SldQRFXjZBSBO+ivASS9SYZ3ioF6PeIAuyqmhgpZLtI5UFYb7+vIKB2Kt5l
         QcigeGcdbuhIQSm+sdZmwoc0veALHGN4lMI1W87FwicpCh/satSd6OqFvN11/nTBIPWl
         Qr+KElikgHGxsUUdiXmNJM63FJn6UZECF3OmVgHPngL1zeWFIrp6q4fk+Z29h42hrsSO
         3kfxWGBujjxtWdHHIO0kDegDPtGp/XvcUO/pP+OXJHTKmpF6+7aEOU2fOV++3YwzOUCt
         hs6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073802; x=1796678602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=rrwPbR7AeMPqp09DCzaPsXUnVPSlMTh7k2JDt/gIt1Ae3/0ftHG0k9aN2pa88kE7hN
         v1YtkuITjxG46/ykMV50rBa1Sp7xeV+PtRoafTh7C6S21vZK2lwGo3oeWJXTEnaOdyVW
         fpE/jSTOACTWtnUBIUuk5TLx+ZLdbeunppEPYNeXrW83tH5JgnDCclGcOzg7Q4J8zHbj
         /Sj3UN/IyjrmkY1YXSwdDZA0vXWpyiJz8HkOO9fBPeN/BVXrfmdqFqw1MUcqaclBcfd2
         gY5mQkcbeuFBCSzEmqYbaOAAucbx3LpDgM6uODAEzs2LwaGSc9+0ntwwiN3MsazsAeS1
         rEyA==
X-Forwarded-Encrypted: i=1; AL+hErFKAFsb1pTHEtWV7WekciSAl0s2kFEblR7gzG66HsXzo1P0AYBBh/WI3l9b+sZv7KNs84Y6aLZeIp4tSmZN@vger.kernel.org
X-Gm-Message-State: APuU4Z8vKnhVSxspO2os7g5kHKrELI8ymDGwdbaUC2Cu1S8fzfkQ2UmQ
	0PKbx0syBWklYmt1obOejRfoaXelMTWwFRmsYlGQoz4rkD3+8ls3vE0+ZJCtVa1djWkBU21Io1M
	dYcHn88KIZTGOXO/dAl7/O7tRUxFNvmV3tiZ/KtCYz3bJ8HOvx4v5gDs8tew3wX0y7vd2
X-Gm-Gg: AZFdTZcoF8KeX5Wt9Jgt5VlgkV4rwFDuun78YGoBB4FaNxdrH2Fx0yQZvc71FH/Xavw
	2owx5/WIlvu2Q3bPlRCqFzEUXpUTR6XcQYbj57Db+s5eIqDv1rJ4jWdILD6y2B9ciEn7FjCx0t+
	tQ26b7kEAMXsUN4OwhJ3Ej293xOip8soJjSv9s76IxRm1ZMhAK8yNS9OpT3OzSAZNw1Oytxp0fB
	ypaGS630X7WUM4GrKweTEGbOZgjjHrQPetMyDpFGhBGp559b92XQ5ObgjcvI64PkLeSnudyX7Io
	Z5BpOWIQsN019vFM1vgWnsR3tWTWR2OLZyoo80cZhbRsyFB/3bTzlTeWW6tGQhRWUFTvfLMGjuu
	tHVzy/yA+pSh7FI6nrH3dwpkJDbQw2641S4yrnOboabOJpCwZibx1cIIARqdgmD7O
X-Received: by 2002:a05:620a:40c2:b0:949:7069:3f9f with SMTP id af79cd13be357-949ba9b11c5mr6430663385a.41.1796073802019;
        Mon, 30 Nov 2026 13:23:22 -0800 (PST)
X-Received: by 2002:a05:620a:40c2:b0:949:7069:3f9f with SMTP id af79cd13be357-949ba9b11c5mr6430657885a.41.1796073801504;
        Mon, 30 Nov 2026 13:23:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:20 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v3 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Mon, 30 Nov 2026 21:22:41 +0000
Message-ID: <20261130212258.7376-8-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1NL3vMOfDkqJ
 owKhBYf5Lo3akyXStf7r7BITJzJDWeT4UyA+gKZ7AHd1bawoQ7MnIIoOZipQ03kD+l2/5WQJqxk
 tXgjjsFRfRwtv3AVRds7mkG651eeYUWpH0cb6aVNbW/FbV3YyVbTc24WJyd20w1FF4xj5zg+5PQ
 jVX2x+ECyfqV4dXfvu6fphTwCRp1ZwlCE2cVG85nFKsLv9HpY1i8WjXqbj5iyeDv9veHC44N2oi
 kEg/EKpsopA65ShfGkZULKY9El9k2DWHyMNx5hk2H0OV/6JGnIv6zTROFPAKWeKWyDDz25e3t7R
 Gz/3gASIt5BJY+S6M4Q5JyPfv8ixm1sEPMfFcYaHokPmA0BYqeIkGaXuLID+aBL4F6Amqf8DYkI
 k5OjKVTf+YoF0kNFrE4FI9sd0OLD41w5WwHofVqj5FIaHr5+m62YYlDP/HPy2S+6AfefIpE+VWu
 DYhJYv7mePaOPH29q0g==
X-Proofpoint-ORIG-GUID: Nk_9bQUgjmmmbfu4rsbON4hs-QZJUUGp
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0de94b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2xnlYo51Q1TE
 SWl7wOMGX7HPp1tReCkqqB7DNuYEuKfwl4vSMZuSc9c0cf3CaRykQvWsqOb2KkmrD5dolSz89yG
 uPk4j0xajO76+PhVOq6QbEzE0JCKS9k=
X-Proofpoint-GUID: Nk_9bQUgjmmmbfu4rsbON4hs-QZJUUGp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
---
 sound/soc/codecs/wsa883x.c | 77 +++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..6de669288d6a 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,16 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+	return 0;
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1351,25 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1379,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1401,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1414,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1445,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1473,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1699,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

