Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408260;
	b=jubrCs4hUq0B4Qx5xftbKDj9ZA1XqOH6V9BtHzoVhym8SorgR/tj1dYZVx/T2DXe2pEL
	 Uwnbk5tun1ETmv4AB3XXuDq0OybazrTzNdLCZOjMOZEleSGtTQ+So4uLBcmXc9od6BxNP
	 BA9P0cZMdf3OC8TwAZxPFE3r0MXwD5nKJoizPzCyJVkyj0Ia1fr2iazhK1NLA1HZYA9Tx
	 gKwxpAjPNIfQXMuSiGFC+8SRDFGAWZYMAA6ypFqWmttuKcgMHbjZt5jYcY+08XJMURnxH
	 Nqm67rYRkDQENZBdP9KN/PiZQUAbNuQcwY+rmKBC+J4Ilhvs41g+CqCuMaxyyRw7z+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
	b=fHBngWtCpteNDJM9r9eZImhZnx9l6VEj4m4oL5c5QGGHYGFgtkucB9FQmqfT2JO4BfDO
	 VhFEmIESLmy6vyiofbq0GVE++KCsT8bOikVBhkcGgVYfmPgRES9IKu65HO7IOy2bfjmeL
	 V3LhTyU03MPVWSpOFHx+WVk+6Q6zZzaB5D1os4xbuiyGpZXoYp3GomQF3BqKq28t9XRKu
	 zBa3tSwVcMbawl/KNT0IakTjpj0Uz3+theffo8zP2canCL8MwgUFt8AwFLZAw7NlM+ETX
	 zq5siGsMt2Sl11FqLHhcAfR7NCbeuEFqq8i4as4i7QLbPReqTvcBR5wFT6GJZWfDmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVuyXl09;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D8060A6F70
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D8060A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVuyXl09
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hs2j2027028
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=H4Et3zRFe8t
	0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=; b=CY9VdVoUnWS8hDz/CKrfMbRUI9e
	SXhKhpw0x4gvDpPJXgL71V3mkq+D3wQzf7BTouGamALWdlUFhWxTuFZyVZoGkDhz
	bGgXzNnK5VEu/1h3Zgk2Hm4L82E87pCNu34BvQMSaJdQxKrQg+XGgA5ktlf3Lw/7
	1aBXOKIOTqv12xbGJfEpKUuCxLfk8OHneenEMO5OW7ZGKf4ugsGks02HbcgyUMcH
	WdcK3GEI9HLr6YShCK1I8eWzjVnisSfEBy83Z0ELTiXR5LZcC+/tqFmQWlnW/2sH
	HYP+UK5SvrcjRmc2PZCUC4kbhFXqHh95dENqT7rEb9ifwTzOnJR1Ch/1XJw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d27e34c97dso275868137.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408257; x=1798013057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=LVuyXl09NE0PIJ+c0hE8We56mS+979qjYWjczX3A59X6TE7TYGIJo6qYn/jg1M1e8E
         b3BkJdJoecMxuVmdpsZvhj181utA4Tb+cAKYRh8wYfKC2diNggYwpudTHWI+zT5zWhSM
         RhpN4U6UcmZkvTIw34Mfsrk32ZPLsQsnR2A+M0uBEXbJLjuwC0KVEH9y3U7CHL8G9zyP
         E6cRiyjru+2zJoSiSwz1xGq9K8YSRyDIUDbD248LB//9BCZ+yle3DGXeHBtN9xsP8UFK
         rgdn2c7dXe/xcZbYdhu+tdRptWSwLU/WpVePzsWCM68RDTK1Z9Z1ttbHqoVob52/vT9g
         L29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408257; x=1798013057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=ILXm/319o3cUENa+G1LepB+IR9JZ2pi8w2RQs6r1S90Pg66IHt7ltOsKuYwc/b0TU5
         6BE03OAlC+wFFuOe1mhilmY7ZOHwY4V6vGeRUCvzm7hJ8yPq6fwihPlm5U5e+Q6P0tcX
         4KuexthkbpMOMHgbSzKM3qQUplAF9peSthIQzljPpt8kC/tsyzkt6XV9gtBANuilp7G5
         CHQEwbbH7UndLOVvDeXdZmEfrMoJYu2HUH0JMIGwq04c11hcU6A8nlYqvelfTPoaMER3
         LDBeclORRAJ9fqQez4GhILqAR2QuQP4q1LkGjp41/DtonKEROKyEjG3Ok/ZjX8SG8x/I
         N1HQ==
X-Forwarded-Encrypted: i=1; AL+hErHNZblKqfkM66R15XhYUt2OF+/NXOgaUaHjrz7O/Vq0u8cxqgKSS2H9Oe7XeogEgaFmrWK74XWLwRWAeuhq@vger.kernel.org
X-Gm-Message-State: AB4q+uF0M3v/IERy159jyIqx2878m7oTj0XiYZpuUak8pYrDClEtPn7C
	GV0iOyT7qTcxF1C1tgFlkU6a8+XyJx1m6c70afp97ky//h0KEKeHaZA8QIK1t9RR6vGs+ePXjlp
	UTZdp5izpEgaOWPiMoBO7J+03ZDHf3O3iH3E/1GPuEQid5WKHiE5AxZnBpZGzR4wMCwCu
X-Gm-Gg: AZFdTZdmtYRsoAqtNML8DHdkmCjZ9enoUvOExJ9MX/BGJv4ioLWTASLDx0y7KjIZZHT
	TbgQONffttVlK97ieONyoKp14JWkiFTGFIB/fP7Wru8LqxABxiJr29Em6z4sZOk2oFkOkZvP8Ko
	l+nkXEsJ5dmVPexF3latnZAw++tr6PU+LhrZVxEZQ2NntrG/9xv6C5AFVYL5i3G/pXcHENBoIcF
	LOypZZgai1S+2G339ucXhAT5/7rYLzUM72gIP3K+kZLSU12tjoJFn5p2T6dTY7Aza9O/HVNeKmY
	JDFECCD+V+JrF2NxnieZxi1YfbboxL05uzWjteFhSWcMqGYiASHZd+SribLPHH41KFTKwRMrX3X
	ds5fH78d25+Rl3FwDXOhKPheeHWS3tiVabOgCjwSr7kvoBQIuOu6quR4ysusg9v6DuXb1lWmLcp
	w=
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387499137.37.1797408257335;
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387480137.37.1797408256836;
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 22/25] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Wed, 16 Dec 2026 08:03:20 +0000
Message-ID: <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXyQyEq6BhYoH3
 8ZLTAGJ4+4fu13i+Q0bfChmojMqtSEvjxNZWFy+BlaMzBfHQv/iNH20+PAtB/d/SrxVs2wR5UCY
 wRolt9IReDo9bFTVq0hG3S9hQAh0PTY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9ZykAZGR/AJd
 N7Wx8rIA18xiojeCn4ZrCM3IGrFwUf9LlAKZ5/DBzFGfykMBj5tefdffy1sTddFUi/3+03Dh5W5
 dhbtwu3qatqaf0Z+X6Ip0qQyl3N/NKomg1x5os4yh8CJyrOYBs1Q6bS2tdVmIobsbsRfSc0Ku+K
 +HeKawUmdh2Vq24y6xl2p66x1UbtbSY5A+avt4intJ7bl2fkRegwR/+w0Ljo7O+YsHK/F9BSI7n
 gpW2s0h74YaKqTba9JvZ3XM06JLpNJVmsizSnU++Xu6qnE1EHOxhtkOUVpWcVqnFVJs5uOpD7T+
 mWFTqHQCb2Q9fyE/WV+GReA8fEfaCV+l9g9BzrvPRT7dDWT6U1Xi8NpXTWavNjQ/m25vI5tptR6
 j++2HNGWdck3cG060VIRcjxwGvJDd75V47Yge8B3lVZoAhC3LcYsy/W+cNaXJ5/+wh513luO1TT
 OOrnp8noWIUdjljFGnw==
X-Proofpoint-ORIG-GUID: 4MsorlaD0a1ZhuHnUAXAJa-EEqA-O0jP
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224602 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: 4MsorlaD0a1ZhuHnUAXAJa-EEqA-O0jP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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
index 582136b39fef..18c0265d2fc6 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,6 +164,49 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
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
@@ -172,6 +217,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -220,6 +267,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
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

