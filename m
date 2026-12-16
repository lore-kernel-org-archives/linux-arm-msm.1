Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408240;
	b=ZUPSOamcY+5YQt/AbUnAaXjtylQzFKFNJrR1xpCbIpjeMkxtD8agsROp3xXUFfRintH3
	 dxfwUp9AHlhXmVsq3FC5lN64UmX7y/HCVkUyCbAXPnodzb/rn8VMsSliNalHmiXXfDDwC
	 t8DJae2TnNr3RGJqYcY2UZGVzN9MojjFPoNzdwV1LU9ugqEiPctE5Fwb6ULedPjeF6uNh
	 l+mTWMB8ryKa636fqZ254UT0ubAK6Eu1v6hhG/C5W0sQqCB93ozm0Sij+29yQ93I/xwOC
	 mUrZ2fpAa62F477F1UB9e+HnTcevu2/gGQkplA55nru5bBSX33AvLCm7OOImMExMN6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E6lJfnDvpH8f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=;
	b=iqNOGlQmr/Cwp86bQoorUWC0AC3d7y2LLVNkK2Bn8AjCaUdeSjNPFP0Z0b5Kw/h3x28/
	 H7Q3faY0br0jzyFBa9ZeznWSIHOES8E5TpOiqb6UOXdwzV8kSNP2bQeuVWtoIwV2TkcTu
	 ljYoIDKSod/JbVZakpeTqpy+HHvr5mWZqDq5otnAxjWG10KmL2KIqUrmWNKlxEkHi+z0g
	 atWKoURY7K7sgciwZBteQeKc66QQrFubdiXT3zwmgpZPudty9FEge2HEMxYYaQmf7ricm
	 R9mE/j4kW58vvXzZBefT3RGV7JbeDM+6+OPjThOhK3Yn2Nuebij6N1wGPLfvKGVzrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjG74b+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CFejEyW/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EC560A260C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EC560A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjG74b+1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFejEyW/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7U93M088314
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E6lJfnDvpH8
	f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=; b=HjG74b+1DtJmyro8yKUSE8JE8pj
	/wHUIEixfK7DUwIREmAx3WCj66K6kC/d90t+3Or+JbZC0zlDLf56o3+klPqaNcjo
	Ww72S9Bkv3gk4F0z1RW9vKNq1p8lvZCp89UUe4+2/2eyTbnGhl/XbRVcHHD8UN0t
	I7jmlxsLqfZ/d7fQgMwqN18s3LesD9su2UOiQ9Ojb4bTd8pT9uA295oKY5trnCCB
	ix4aqlnIkcU1tADa2zlkUH4Z9rrafqMIwxrmjeTolbBmXigGQTC21Y+Ya6GKpXea
	goaQzUmsmh9nbUiJT+Vss+cAm5GHvk3dRoV9Y04kLn2F3EoVcFsYpSab11A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:57 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99082f450bfso1044773241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408237; x=1798013037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E6lJfnDvpH8f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=;
        b=CFejEyW/ahzCbkA3kt29fhJ1oT7IL1g0HGEu326kQehkKtUzf0gnHMXIYc2ZbOK3lU
         mi0aQV3WE13Ufdr7Xwg4OWrLs+Q5ZpbMSy+bp+aSt/nzy6zTNiKet5y1dwP8uOkm/ytq
         iH5pXTT8h+AOS2GbIt9x8bTyfco1A8pdu8Me2fzyNvGBN4aZ1Kuz5N414raGLbYQagBP
         kt7hCvze6/Pkqqze2ZVF2Mh9IBoCSxQbZEym/Obc1WR/Wv83wxIVMJbL/Mt4HriTHmJD
         vzADyUqUKBA6Gt67u608gXGNJlnmPORRxb/wY/tDVLMWHwQdwiK6hdTBK5gT2pgyKxst
         ediw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408237; x=1798013037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E6lJfnDvpH8f+km+6JYdYCGhnE8IjJQ1VVJMyLJ/OkQ=;
        b=YdVKdPw3IKHnNzxRCtewA7qwfzchcBArnIAh44kZ5VL2+RERyzoj9XEYpRotZNrStr
         LzMcQaoFXHALSkhdJ6O6OWOB6Wuy4EflXa7fe3DsQ7bP2qEnlsCKTHzrWp4/j6UsYMYO
         yRWArJBfhg303G2ggX/NAtrR9twBi+0FaMfTxLHj0nQVuURJshXRL8NpAJrGB6G1gS75
         CAzK9VUpq54Ixt9TCSXeOYhMZucEkRkuYAf6+D1WSDt0hPM32LJjt4hYxgPHqREybbHq
         ciNg7zvy8hZDPJ09SBSJPvEj/iuMGZoKSc3HScvMviJiVeRTP309UEOu2mgXwiBVTqSA
         YFIg==
X-Forwarded-Encrypted: i=1; AL+hErGsMk9u85JDbpyHm+RsJW03MruogmJOGNJrVB7sATgnQnAPbMQT7ooy28BkUDphGHrQG3/xWOYKnCw3zewc@vger.kernel.org
X-Gm-Message-State: AB4q+uHknr3g3Z1nY8Y/jxGPVG52UZ1yhyLYkI1caJcZWQGaYac4Pjx3
	lsO3TUww+SEgIFA1v9VeUN0MYaIml66U8tErdBRJQN/9pWt0FSFEHTuljHqn0QGTFFqOCoWQg7n
	JsqD45gPh2vfXsXW9ec5jrozw2KWdlRqV8c4NwyhK1euzF/+qJteyWMWpq4AlhbDniEeM
X-Gm-Gg: AZFdTZeewlWosMcbhUP82HI5GelfYEMIoa3MOSPJSsGtzzyVlde165KmoNXvYJ7x2Hn
	pn4fOzXt5jpbcQxMbF86jGCwDDar8frnZiA+9qzombpKMLaNTizrpesOSoAUrnZhMTp17EecQOY
	zm0yZWju2yw9cdIv3IhcmmV6Q8kea32QrihEgTaJIhSst0goztvpBwuRoVkZk0u59TY7rhLw98l
	OIrkgwALz3cn7kN67nIj5Ydown8EXlgmasc8clK2qoCs4QLnQ80F9ywNg3tB3NSk5ieGzRo7Z5r
	2gH+GPiu1OhvXp1LbyrbfOKSdZxdI53r2hjh3ycETCfKsqVp6oZLPBsla/QOaASweg4QAh1KCtw
	EgqbodJLm3Iw0plIpGEnio7k0aBdu+wiByPuS56Kw7PgW/WT9VzzYjIaC5uD98mrzHY+4J2+TWY
	s=
X-Received: by 2002:a67:e7c8:0:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dbd021f8dbmr995878137.20.1797408237171;
        Wed, 16 Dec 2026 00:03:57 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dbd021f8dbmr995860137.20.1797408236728;
        Wed, 16 Dec 2026 00:03:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:56 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v6 09/25] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Wed, 16 Dec 2026 08:03:07 +0000
Message-ID: <20261216080323.19893-10-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2jgCnKzLhhKO
 9kJQ1hCuxGQWA3x6RYZmkPSKNrmhhl4HjvLjfOizMIFZbctxvMOjaftwrmzIlZe8RD8Lc7bnNzz
 wJr9fnoGyOqLp3qqS/6P6STdDERQhYY=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2245ed cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: f-4LVLJf48QMngJCXEVse4wsZWjnE7lT
X-Proofpoint-GUID: f-4LVLJf48QMngJCXEVse4wsZWjnE7lT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXyV+700bOkq34
 BPz0Nyclh5T4TaxVfVbni9JmbRIebLo6qBpawXiK2eNYU1QgItgkfOt+zJRG7IyAthxosnqXBZx
 5KwVvj4H6ICVFBbUWZtuhOa6qv1wSxrS6myUkHaamfRcEUmKBT5gD82th9zz7dAIcuhx/CElI+5
 dibRTOT6iL3uXgj2hTtNBnFk15le8j1FNG6PWziLVnmYwX4kI69dzniOdRWvruqcmSHL2uSuhCg
 QwiZv053agxgKq1z3UcidYh4k+rVgRUGbGyzihvb55LLqE2mVXjOHWiUTTtTHC0D4tMDzBfLcRg
 uGaUhbEp9azrepJ080S+v7eLn/Yx1DE/JZLd6PfP4eRQo1k7wXNoLKdbs3ZRTFKaC73B3FWehw1
 A6ujgOwUWuF8WBevE0IuYVSsgRTV8tOsgAf2OoXIKsUZ/M6MwkgkltYic9YgODPExuny32XlRz9
 Z+2t9Hqn3bsbGIADSzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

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
 sound/soc/codecs/wsa884x.c | 73 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 0409e7c5357f..c69d9f992200 100644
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
@@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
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
@@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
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
@@ -2194,6 +2233,38 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		static const struct thermal_zone_params tzp = {
+			.no_hwmon = true,
+		};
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
+							   &tzp);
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

