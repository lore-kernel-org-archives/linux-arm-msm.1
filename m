Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383897;
	b=3CLCataUyfB6nNWJPk4O2NR/mSeycgocM+vfbRe3BDbQylkzzC2dyH/R53KxzOHEuyW+
	 FcpOPeQOY7UsuIDlyRso9ECDf2vFd5jWFaE4E2qUBNRZ6ypolIX2Ow4QetypwDYfM06yz
	 yNNzJWc/xzZ0gDOtXT/BIp/xuDdVdsImxX61UEtbShmbMhdnI2Rb1escidizCLT6J+Hwc
	 dW45dxUPkuBYJUrD/rVtq0yCk2vKcAjIxOn6B94T45nIwuczRDeIh9dxni2Jzyaxt2dto
	 T4IIMra3DlGqbc0GyzDSApSd3Lh2mv4X3+rAHDN3fVDQvr5MKlIyUvhJ3cbCfV4Ft0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
	b=cJF2sbvOVSUmMqrXhoEJOGOoCBQKU6DW5aDbnRaunStxNJYjA/rTTosTRpIabFFqixb9
	 /0Vmnf4O/1K08+aKs9cm550rtQwed/gQiIi4pXLysuH6gYU3guhlnGt8K+RnQJH/BHze9
	 KDg4NqMDpZspEvHEdXQMDD1U3e4laNvczZWrb0N6MiWkbGeSXqIqz9guUR5EZPy1yFFm+
	 Jj64CSq5us98RDeXq5ANiRAocjYhtjddhyjQlO9Di+mJXvCElEmYy6tY2znFK9Rh2SGs7
	 NIWloj4eZ1xwjUwPVduPDYvIgnIDA8Kmy8fg0y5l56JZuRdNOQAWEoUxxy3020U64Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE52606A6AD
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE52606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIDHW2861534
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qOMPDqhbroL
	MB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=; b=QQC+ZfjgiICwck8iXuolUuRAlE4
	EWlX3TXLLkujSVr/jtGlMpFpVliOkQmGADsYgYBXHNj++o+VJ3NBeFnjNY1fSLRV
	IZwJQS2oxQ+63hh2fxL4U4839Q5NL4K/PaVG88UghbhSPqmhgZq2+5SHMuLWaPKK
	oAJmX1CTIxltXvzRcummemovpL0q2m6zdHZQr5IkDj+x1KsMzqgELtN8DPAzaqSQ
	jWWUuu67e3J/wz7v4Bi4dUWV6ZEF0Z4xAn20Ml7ehSMKORIPpe9iKuvXpdsXG2G+
	mBwGncGAY9U+pgZy25Rlq+IbYLm7ov+pmaN+GyOUQ1gpv2TSd9AysoUvUWQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so82108385a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383895; x=1796988695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=eqld1q55uZJ22TBEX41M4Z7s2WfrTYFjCInip7tw0L88GXNzUMlMB0Plbw4U+d8BEx
         oo/olB4/6dI1yOVG9gw6u6KvbRG0MqmNsDY/N0TtBNxxzLoDt0YnnpIjygL00TOQiD6G
         D2JBEVi/UYeMO07ccmbbty5PmQC6h2t/woULC7ff8B4MooU/b7I++bhkhej2B8XERzrf
         tQ40wSaqzTKcKZTutsa6eqno6cbYqiP8NsApQP86ppmgJi2j3/KPjS0sL6+ERk8H/9Pc
         JQp/IJhVx5kPwgfNWVZTt15Rj0zpEKzC9dq4prvMW52+/VREnKmbMR2KvYyxx6bedVfR
         VEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383895; x=1796988695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=V0hJJ4vr8Waj+KNd6VCHVbnTczoXg8MHBpGOFmLOOOl8ays8dN0jLWhKvoW2rwS/0v
         c2m3xx9m8AOG9ygKpTOtZUF1VUcEA9vWOdznebz0O+1TgAcijq7fbXCnEhvyvusR+Mpc
         zdZ9n/p1Thw2g2Hcv+ZnVpnx0Hk7OLUrpGYF1cFPlxJ1YvPyhPjVHt/YFliqz5dCm5UG
         +x6r7GTAHD5EQVTzXmhO+Hp1IeCr4MPiRe/kz8Yn825ulpWQFn+G7jG+aIzvI2MI78jW
         sKLpk1WxQ2qFET8pYsFWDjktU+6lHy+wAvCU1LIY8UV/ssjCSTx9VhGslVO0Sz0y5VN9
         sK9w==
X-Forwarded-Encrypted: i=1; AL+hErH0wcQIyoklOvusx0xLY0mEyV9lGa67Y9PlXt+flyA5vNMT3LP9lfXQ6G3b4jpU+5VSpyloeebPOAXZG23w@vger.kernel.org
X-Gm-Message-State: APuU4Z+mJLTMY/gGGmNETUqPT9Ivqz8SC/KQSnBVwIgjdCCYIdDNRTxh
	PrG+ei0T9g6oEW3QOd3iMrRcwWJDBBkfvogn68BPSm7E0dK/PHBRXzyPEca5natA0/Hc+zyPYau
	mZGMM0Y49GX+NHE5AZlorH9Gdq5UIL2GLWmByqG1DiN+MVL0iFrJqDmgOfrAoQmMd4f8P
X-Gm-Gg: AZFdTZdejZhNEImEfIrZFcWoRLcY2Ui+9Uyaw180ej7s73OqXACge4yT7S5xW1aKB8Z
	GP2hpy2MW/DZoRKgSdYDBo+X4Up/Pj2N1oaUuRLIfqV1DaJbTwj2hYKdRiKsjeBofbyVKtzfLGp
	fgJaSHuWzjClIH3jm+Gmnmuezg7ej4huFtC0rdsfzb1ZPFJZGQhRtiC3S/rrdO97rGkXNir9vmD
	NkFyWC0MzbPC5oiFatJ1C6i9ZOVDx1yeNaoXdCYqJuxFxbqsFcuEHR73XnZLm60QveslEOPRUcH
	S9WawQDIR5Kx+WSOP1pYSsbsI2AaSVXKaanDVj6IUR96hoh3WDqfTHEZyaMVjOc5Ry0g1QMAcot
	VJmm7lImeEUA1VMzMwuxmVimKqtkKv1oT03HoXel0LwlOeY1HiWat3RT7f2gndVB/
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212512285a.83.1796383894808;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212505985a.83.1796383894289;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v5 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Fri,  4 Dec 2026 11:30:44 +0000
Message-ID: <20261204113101.1141644-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a497 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=tVp_3sND4Aq6qzMKA7wA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzL4zY4ETo2lr
 1Gfq07zEVwtAbNY7ne3bOgQDO6Z1JW6N42MVUD3UUl7jEEkaOzCu6LlN4SEaAmxc1FshCFtuwSK
 xRu+yZpyI3FWxgdTrBApuwnwDlG+vq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4kimXhjrlBof
 nb4oPMwoPNiqTwEDhZekm0FFpP3H5sF1NQTzhOI5vw5fQFOY0TXps3yAu7B5cf1Me/rj2HpfeLy
 i3XClxjnktaLANYSB9RmdkJQ30Mzi9ml9u+ICUUEPL/XFK4MRZgYjkgKmUBJvrrSiaeLdqNPOPs
 jwVFnh5BL3ARucwJBd/YvWEXjOtGi71t0cxE2ecq36gfeFudvERRIMPi728JvrKOQu3Ffreaqt3
 Lb+SOI18xVPMCSGJp/ArgJhdqHX9oClmZp3WxMkVDwuluaInBPhoLzzge0Cn7m/r/8XhnZpEgHf
 uHRxb1G3Hb4hhBL+hlkQnrgqybc6cD8qH+pKd/uUD0nv/HKvsCNBQeuQgGQL5DXbUws2rK8OOQL
 lETLthQTA0K8064pQtc4QcPRB8/XEr2NPfzrtz4uq1oD7rufwvD3+gUw2kwgMclQMj91CKDxuo+
 6SY/5bk0yQpAFbSKKQg==
X-Proofpoint-GUID: fu5b3c1Ty2leeJp6J_F-8lm20ttFF3pE
X-Proofpoint-ORIG-GUID: fu5b3c1Ty2leeJp6J_F-8lm20ttFF3pE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index abf9d88ec7a8..e5813ed139b3 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1779,21 +1780,19 @@ static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
-	unsigned int num_ports = 0;
 
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
 	wsa884x->vi_sconfig.frame_rate = params_rate(params);
 	wsa884x->vi_sconfig.ch_count = 2;
 	wsa884x->vi_sconfig.bps = 1;
 	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
 	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
 
-	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
-		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
-		num_ports = 1;
-	}
-
 	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
-				    &wsa884x->vi_port_config, num_ports,
+				    &wsa884x->vi_port_config, 1,
 				    wsa884x->vi_sruntime);
 }
 
@@ -1934,11 +1933,17 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
+	/* OTP trims read back as zero until the codec is initialised. */
+	if (!wsa884x->hw_init)
+		return -EAGAIN;
+
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2060,6 +2065,38 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static const struct thermal_zone_params wsa884x_tzp = {
+	.no_hwmon = true,
+};
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2196,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   &wsa884x_tzp);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

