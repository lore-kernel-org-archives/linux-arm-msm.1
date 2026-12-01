Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129300;
	b=19s1v9lC4yJWCMVej/OpVaMTdzxttivHX6J76GzEbv+UyTWIA9u8ah0yxErnkbdUKNAr
	 +gru8TOaTOMd4PGh7YE6nE/w7WjF/u7YymCZJZiS4k9rP7Q8qDLQSdCr12RXMvt3Kp+zc
	 pOfahOnsXG0cIC18YaKT0FogSiA0rv74lHzqkq8W5pb4Z5wmtrklJfPoeC66xUHCmrUFV
	 JmcIdYEK0HutFm9hohCdzi0KnEt10dohJnGh8ShphB3auy35R+Pe6TyJN7+TOh2k4lsyM
	 qSGWX5ts05+GDV3jE+YtPPuKz0yPltf8yZ5KE4HeCEy4tdSqz5R3WbS3S9297L1VCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
	b=hzhXQeTe9+G7MHK0+KjHSyTX2g21l/5nf/wB7N4AADJ4D6MnimrIuLnanRr8nTrRg3mm
	 dAgcFZMHVszkmzmChOd6gTuZYJmF8Kg6B9iZGU4Bk1BbsD+xscP41YDq6l1YEdFmsqdSN
	 GyzBwY6wXLuXbaXmoJKqQQ6PHHTnSDn5HkhPKTzzU7loHl4FnaO+YxvuiOUA1BolILniV
	 zgzQzgmRyFYo81Wtl8pOp1RISk4HWHBdXa9i87x2kEBcQCt4sl9bnTDnW4nKsKEzhmHuY
	 +//q/N54c5+uz2gHPc+8xtnSZm3E7A257rTfgJVpRxExzFk4k7OY2yBs3sAAA8zUi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF4A60A2634
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF4A60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPM02313359
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=AIQb9XkDL3zsxR41GwT5YNvP7fz
	7osopUy4+Qb8x/YVHPoPyvVLHPwFyeTgWxT/mCQzHhrGoKvJAAvEZxm5S3IcP+Sm
	7EU2fGj0Aif9Tflu2GIYMtACWOuB4mPekzc/HymVliEUkzuGeA5OZxHPGzH+Yv8t
	jUGqQ5gWnXmFlhcRaBV0SNu2km0rh8HU3UNhBJI1DubWHel4i0laut2m+ptMUPrK
	0Jr4s9hlF+zXdY8e4h/qoieG7wl6cKKja4MdBwTTcd5ViOguEvDc1/M/5wttzH83
	jGTHhJ+i18QUlEThGWFBYWqo554zpmbi5srG8kcbwTh3DUE0cxtekSi2H1Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:19 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so219604056d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129298; x=1796734098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=djwr8TossqnI9ltMXfxhBNTuRBliy0OPmpdAYw7viGhYSX5AkBOh26jPrmzMFiwoZr
         gm3lrp5HpE82FtpECQwqEFksOMnyE3Gq1sdn9Tk4bx4h3MBKHjMXEinex45Yt9dzmPPT
         xn08BIUI7hL7FbnMx9bFMKDLMT3OsXWfXQs6LjzpgtW5bzsAFo+dCV97Vb4eDMWBjYS6
         04QjbAtKkr17gFQ+D17IqfZ7+6AehIqmJcv7mfGekBp/MpSEnCBJbrcLqjm6PMo7YHmr
         DwI85zm0IEqxofIP047/+QenF2Ipak7FKPNxk6IU0NBBaF/AMFtORU+y5UtbRF11W8Js
         bExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129298; x=1796734098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=fp3lwXG6XI7hBl8iXjXT1Fz+olylK2l/urC3fvcCbnu4kWvTT4nGeugEROEO8Repib
         n2aXl27Sa1kCQalNKslWi5XOsyZwfJp7IHUOEciouECzSQfR7X/SdHXXMkAibeWBc+jN
         IaIlYv7SskdlsTx9OjBLDffbIkCdkw3wL3htNHE8O/E2OKDrbzBM3ITBmVqQF8zNyiMI
         TOMBK6tl4wxBYPNMmaEXsRemwRtr64cNe/8iqaNDen+coHhD43zjavKJAWRtSJQyrNgI
         nbG2PYXM8ku36xIrsC+2TD7D7MIfc31bDt7TpEZnLTOGaE66sjJk6CVdjZB5EKF6o6Iw
         Lzhg==
X-Forwarded-Encrypted: i=1; AL+hErHWCYUoZJ2aJTTXacP4WNRpatTV3ZqZlcZQ/RUlXRg6opISXZYsIfmXmhOAgY/xbGIcBxahCniPYLEerrwd@vger.kernel.org
X-Gm-Message-State: APuU4Z956KD9mKX3rzjO5AWa5ZKMNbL2vhXlJmVdb7LRQA9A6illOgdg
	9/K/25Jg60J7Lcyg3S/N9Aa0pGZXEZG5t5ABuoXQhNM63Ac9ynS80MfTwrU5UevPC/RMEMtmn35
	nyHNhKDOaU1LzMqDqNg1wrcfMcQRKYHdyJQd0uXg2ppIzrVOaSSHEKfdEzNX0GOykySid
X-Gm-Gg: AZFdTZeC/dBKuagxoANZouYyTHstSFM6TSmafswZahD0duTPRrdDBpGrK/1InVjoWTd
	VQMaWEXZuJzkDvNEOsjwL5zpvGL/altLS5XuG4mh7MrHdO4mI+VGGAOVuEaNq5Xs3DDycz5L34W
	7Dwa3Qjjl4PHu1fL5Wi72s/OU836M4nhoWKEFqQfjyvkssX2yznCeGtP4l6bihEIrK4hE1xJ1ZK
	KZYVvToe9FVu3TzEjMNhP8ktjvyVJ7aYUVcDdyZzMIwQl5KvGcPYV3DxmRbUZQm7bOhDlfFpxAl
	a8e4VRncQqf9aEqfkttF1h2jvjftUP6VxRuG/Tpb6fx9IYHviQXWd7TWRoTqPFZCh5KMyuPA1Bo
	aN/SNRRizAB1rLS7Z+2yl5FpFgwhHZaT8l8rjLD0coiaCG9yihyKCGyH38KyRcaww
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453603385a.44.1796129298177;
        Tue, 01 Dec 2026 04:48:18 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453596285a.44.1796129297597;
        Tue, 01 Dec 2026 04:48:17 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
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
Subject: [PATCH v4 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Tue,  1 Dec 2026 12:47:37 +0000
Message-ID: <20261201124753.196748-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX522r0aP7vM+U
 U+/oggWsSPl8fpFQSIAqL416drCKOAOBKi9YT7RnhPN0gXLSTKcfMly7sgeZ3eYsDke45F3uwhW
 NMxy9gV6C4+y/qf0Zj6h1UrpdaYS+2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2kC5ZUCMXwBu
 suW95d15qqBuvNJ3bAjj3N9z2Bfkk3bxi2Br8NntWDgp0MpPdsfTwzpdQ7ut/ZqZN9+jJbCfQkO
 XNZTBXdJ6HE5LGBeQa5Y2qY0VFkxpiVa+ToXHMPrc3RXZSHgH6nyhCnLH+VltnjUfcrFkskMPgV
 TzxAjAvdariZ6scw/f1DjgRWf/sjk8OqY/+ex8wV9aA8XyHKq4Sqy4IPXVmbl8ANVnzlvQF8oWr
 lCr1T+DwMvTNIl/e614PgiQlyk3jmdBuZf6rJp2pupjyTmMADPWVwBLXqQ+pthBn137h673q5xs
 mNrq7hxTE2cq3quJ5SGb4wKBPGWGY7TEIyS9onWx7oMVeFgY/81QLAOEOO0RZSD3hZ9K47zYGpI
 kxfofdyhX/RBQyzNFQ7Ml00yNbHutcVDtYaYIHIv2xxqTDYTXa5QcVwJ5BerR3+iMb6vLmc9b/W
 Dfzd7ojA1kXWfFKjAXA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec213 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: P9PkV8tmmNJygQKOOSc27azdFHKhH7nc
X-Proofpoint-GUID: P9PkV8tmmNJygQKOOSc27azdFHKhH7nc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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
 sound/soc/codecs/wsa884x.c | 70 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 91aa004d7137..d0a00aced220 100644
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
@@ -2194,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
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
+							   NULL);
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

