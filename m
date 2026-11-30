Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073830;
	b=jkZBm5SoYE+87fAyZcadGumzb3jUBEG/B79UMslGn9EaOyL7OgW5ipTqnP6JRjD28HEc
	 f+fZD5t8wi9UkB3GIg4EX9kToeCW/XOmmDoMBi1HX9wu5+YkQgjg2dXxoDTrLtEEMgBdq
	 VxPdLNwT9XQtsiMH6LuYxb0f0VDr9oVhC0lyMfWcdvkttf0vt9ihYq0u3tZgJMI3Vk+HE
	 nxFWPO/SJYBMt7v8vbNHIXcyOpofIsfsNTiBU44m7ZXFsVbS3dv+s7J9/uPYoVVz5YKC5
	 8hFYNdu1pgoEjI6YwBCo5azZtCmKnQ52Vh19O3HNcUoY2UDou2rGrY+Kh7V1xkt3R1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
	b=b5+ozt6g5MFBFk7LjqOQ+8ZDcmWlwDYVdCNrWRiQkHljTLFPwFXzXHYKVHTGQWVLXaAm
	 qRxblWRkp6xxp3QiM0oEbHkIiLgFcDZ1ISi53QJG1220yTlucvC5ExJnvMHHnoY3/xXv3
	 ixF6xElt7/9RKfea/wMeNrW2JfvnQ7rB8Id4ytWtKntkcvbVsr/ssWPNFBU+KeFR509fI
	 oOZT7jQvBlTabsb3mqKL0F8fQDzTU9k64C5MKdH0Q8s+IBh1ORisaxNjhMApdrw+dQl+G
	 HYYabhWsDC+keBY0Ds1vZYlMtO0Zzp1M7T6jxvdEjwNazCxD5YviItcyeo5a3OCSzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DCF60A260E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DCF60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwPrF3812004
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=MeZnCiRUnJJD4nP+NeCgOkubiLl
	p1i3wrrP9IRBn9uyecXr7YJHNd3hLfNV5SL7ufJjud6MLYt8I+qL274c+4fObXoB
	1EWd/gf/j0M0KlHZQWZn3GjKaL3vELHJ+RQxeYpuBfzknZG/QtY6fnt7NMe3j4Nu
	21kr7nfXQGYpFFfWCZVXzcDpg4q84Kf+pvvfKzS7+1jTX9YozDCwolu1pleOf8DO
	Oeq6bEcmR2jSI9TIVBIVMPLUDCa9Zcf3IVq3DLe7wwnTr3sdSMIV89cIKtXiY9vV
	V2pEqOapqJoS8BmDNmB60I6sxwsPRlgZOeVSVjLPXpc5vntlPVlLTUoyJ/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so2631758385a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073828; x=1796678628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=f2Z6BQ4VKQF7bH0pG+X8pfWOmjipKAiuYmZMXGRgkM0f1tUsHmq3B+z4LdrZd30aCk
         rXQcdahmd1/yTxh3floWDyn3yaiqBmG7Ft6nkQVGojEfthh14Htjs4I6ySKnS0p2IYsW
         Ua+TVAbjY1Dr9YH6Bmg0+MdJ46L1VMdKYcONjhIaYz0hTYjUvteUlGZm8IVr4b2gqdaR
         bWSte4pbwpmoWuYwYDfs+fkFMO+rWd8ntlBd3gTnJ+9kI42j92NpB5BPBbQxuqZRTu1P
         KyBlyVr6Oze1wlzouXMfLhCoTa9uGuMa2gDjXFxKPifa98Z1zq0B4iFcW1rbCkH5GFRr
         5dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073828; x=1796678628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=oXaMAvhg3lKd2GTNn3lsSkrKR1eQ4tj0CR9+HP/aJ5miyFjbaAmSJUdYQiKIdzFTn/
         /mJmEWCcsaeCBPQ094Gn/IPrXSRk2Mo4B1jz1rNVmoNBT01gHG+5n+ulh7K6ayspT8ji
         gcCD6vWnJjsodLyjMOp9eQoPCuJQtZSYMZwgLkyOdCbm1+gyTyVGFphjdynJMtxGOOMa
         llBl48VOTG4Bx3WssWHfcEyknOFpQpAbPziOxHLRY7Dw6/nR4s8kthL3mlhLZZcHNwH5
         Zzg4XxD73OtSa40hSLWnGO4qhXhbyuzwNMHdfeKiLLtAI8Zq1EMsB2lZcjIsfLh9Cb9o
         D4SA==
X-Forwarded-Encrypted: i=1; AL+hErG6l0eYzvt6nYQuqLehUB6Awad1MQRKqnjEDkuipmz956LmkXCUT/aE1vuL3ydT8I8337n+R3m7nMPz1QeE@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pk3EWPMNNfdeK+cmcPlaFgcGfwFwJPfme+Dh4AhOSzDgQ8NhW
	YszMrRIAiicLMvN8D/2ax5rlfcTgLh9U8HKt216Ptz1IKWwL140eW/1ft72WtNEJOvXCWYNfRQX
	OX2D748WRjlo0bdXQLVEhAPoAFZUSKl+3cmktoaxNPvQh8WTRl8mSrKlgNkGyXfSXgZHn
X-Gm-Gg: AZFdTZcNZYWbIbywjVDfE683DzPsIMgV1veMmFdjxajbmfaEmsaOFQnWj5YecZHlZnk
	t1Y+Rym+0jeSi4YOw/6FEFCI/zAVmxyLmoU6cShm/g7G2tNFuHUKSm/AvYAeTSOFS5fALAUmmKj
	q+r8q+cHztOFZYY4hDJ/T5MAJx4Mp9vicXwDhYQoSCh1f/saoyoMysT6Fo4bowSzCxNT25QdnBV
	/WlAa9wngVfHcAsQJOh6i6V6z2Hkbpw2fGOY372nws3HAlRPCqPQhH4AFZbCq2YmGEyWRJt6GWH
	Ot5CEL1DUdUPYGT5efeM8Jo0ill06DRvKTCR5s+HYPaUm50iwnkS+k31yitGj8SWHDdZ5VXrM4e
	pPLP5Du7JnbbEVr29rKwcFPrQ+5zmnLxG/hM0lCXnSRh8r2313N4KP0BYAeQKRiQz
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145164885a.45.1796073828116;
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145161685a.45.1796073827685;
        Mon, 30 Nov 2026 13:23:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Mon, 30 Nov 2026 21:22:55 +0000
Message-ID: <20261130212258.7376-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de965 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/y6anajBs943
 yev20OiU0MDmNNkqq7a/GHgAKyPr3+WX657StABa11P9VZjpXeAq/xZ475kBJrGbXuta2uhpyqL
 3gyi7BLZ1YufToNKafgWELf8hYfE6mY=
X-Proofpoint-GUID: rvcX3SKtrYPQm3RFP0f1S4p7pyezK6dH
X-Proofpoint-ORIG-GUID: rvcX3SKtrYPQm3RFP0f1S4p7pyezK6dH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5fFWpKPCrrGf
 BdbG0wCJDr+IJPBkKYLBAB/Ucyg+juhqB6GW9uvxqac/emL/w3WWboFEcYswQK50djJZWi8V67x
 Hqmmw2omUr8AdxGzZJtaauegTEOMG16x8PZrAFY19f6P0Ppsp+GGVCM7dcDwztdHy6G59Lqk0Kc
 L4GKKf6ACqMYBh7IIzMqU7SUqxPgSNuUjuk7Bi3H07c+44uLZwPazhVtXb7e1KHaIUzenMavsWz
 9Y1FeBXtNIe2h33gWLIdfH8MkslVyB2fRgGDq3Th9qoKpwckwlVh54Fk2gK5jdubNfIts956ZKA
 JiQyud9zw0j+zyVL7cc3Zs7fDFtB9fHl5l9WF5fdfil3h72OVS2arMU6yeP3Qhg40WNoD7a6bZ+
 VDz+mLtZWajFd5SWf/NRvcoaATCSTq3M8e9HQWCBZOFJPDOfUgD17N+OwMHjHSxieGd5+iWeHgP
 UPgjISeLvXFDqRQJ7vQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

