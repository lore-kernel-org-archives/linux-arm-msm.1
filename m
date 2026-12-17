Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537007;
	b=wx7vN25BzQFtHW9D6ntfuckKTlRkjTIVpM5FhI1cROUNcCUzggoqH5bbZs0qmwdv44lt
	 /FrxWAN3n01CC6MngNdzGuvdR8L88ArZVjTMDnIF81CqLsuoNS/IU1d4H9FzXWXkiFm92
	 ye1ejHEyzHtS9+geFDVLXe9KPIBBZmJn4fQokv46AhYmNnxS3I12LJkQRNOOl7ifBizXq
	 OIvXxz6XIXzEpI9vAWYWLLmdqjmFB0LjmQhSyVYPzZSoL+TG1oQXUNyZy4SY6SSwbLqvl
	 j2HeI7/uaL+QRmnDNFoe42p5hdzACSuYvAALiTWbHE3tVZmMBxieyoAflOwe7v7mLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
	b=W7P7pratwt3sv/8EiTjC3cpIHDpv0aNPj263oWuHZLkipKsJ2Cak5uDZVF9tfSLK2zHh
	 R5AsCxHVtqRPlCpJaoxnoaJBvpe7b9KdAIlcz6JIK2YgaYDMM/8rkg6im49JQ9oHa+aVS
	 NFWjhIrDFlNa9CjILaPCndq4VtXflV7JZbHkRkqEpbD2PmsaLTL9vmoVErYSgli34UbwE
	 ly6M5/nef5YZSr2roO3/MdM5qaX4HcL35qk9yG95O69ET11KeSUJEFKlK13o0K2rZw6To
	 gUmdl857VJIXFH8N5BTeHwsTPA5cZH8t4e1vecJRi427+DxHJM3F81Un0XtZRbfrfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJQntnm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jliKQ+t5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B35606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B35606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJQntnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jliKQ+t5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaVa1218848
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=; b=iNJQntnm1WTj2adb
	l2EaoZjBt/idlXIMyZndojf9PmYM4hvVuhRZD5JrgDSOcVve3Px5Cbu1FoUjOJrI
	6n+Qm00tD22vjf4EMz5P6HHQZFdu23MWYVBnpUBg147B0aW7b+Jg+9jOhK2EaKWX
	7+fgoZonecue4RZbAMXPB8oGZYgXeOroygwjv/f/sU3sRXOkdBKjKfhKGnaL9vpJ
	Qe0ACfSINQsWu/G5JiX+8zUUxUBUS6z44Ilegg/TXlv9Y8YXD2AWPhO2/kg9g0Y/
	HobgVKUDckqkqfCDRcfqLkLZPFs83m+IzapR5U4dG+joYkp7ddOWyCC8inhNnXWP
	ukbKzQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yk3hr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:50:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f2fafeaso167789985a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797537004; x=1798141804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
        b=jliKQ+t5hT6e5dchzhdomrbljqRJ4V9E/7ssnrBBkip2mDdt1miZTSgo4r6lRvRUBn
         Hn4vL2At0dVk+gAgF/dTfN0PKN6534/PlBdHINHEx8mJT6dPmhAQZAhx9RRFq5PDGrt5
         XkQWF6zD0uzNXIk1WsjT2yBceUqJxVcDXT0K3QwkgI8ByIZYBkYY4BV4xiC9rMIyQ4kX
         UE3xINvmSdfpmztNMYmohBflhJ1mi6s6j1RclBFmNx5YT2rJ9G4bCUSvFKmPxuv4VyId
         5Q4EPmkGPKotmk9vdUQc+Kf4ZITIIO8DXk69QxjRbNL7H/Yr6/PvxnDsn02Xao3rfek1
         sFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537004; x=1798141804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWWt9I4wE7tVb/RcyEq99tQO66wz3iasO+taGroEeys=;
        b=kc68B8i15iaGS31u4HXZZ4LYUbdC0baEQ7dKsw+QtJXUkaELAt/Dxt7GNEdrhNNpuZ
         nWVFSP20/hHnPfvvssGqTjvVYVbkd0I+upqBe8lVurTs9RBH3ptgv69ys+R11ZHAcKjf
         SIZ6Qcn5CziLMqCaCksMr8gE1Wb69YLWHv9NQZzjfFxX4b53HErEq1huazzO3HUaX/+j
         Pj6iYgWjAi2Zmgvb9EtGIYRu2L1E/WCYyvufQWTV85RbBpiSBy4x3kzCrUH3U/DR+zbp
         vYbyvFHrSlNDPRo9BXGkk5d+lSPkyEWT9/sAj2J5AaM9WJnWH5Aa5mQeT72Pt9ud6c0w
         gozQ==
X-Forwarded-Encrypted: i=1; AL+hErG1qden7TpYIyF9PdyAXHXSHvvIXQnw7bvBJveXgTQWALd6Vy0bv5E9unGVbxO4fcnWkGDo/jC4wRm8xUoL@vger.kernel.org
X-Gm-Message-State: AB4q+uFgrIhR1flQNUhkthlI0AmEQ6NCbbYLOAhaI9dUFqAwIEkeFQWt
	Wa67lioF2VV3HYCJUeavnh0QCKu3fn56hHWCRAK21X8jvKCV6H63ue+b81zo9fAR6PhcAaR71Cq
	ckKIb9yEVJV01i1vJLpBOhCGzDyuj2J8Ex3baJwg91RdIcm8RnbR3dSkXVq/4k8B/tSeQ
X-Gm-Gg: AZFdTZeSef7dI5eB1D0TMBmDL3fFN0Ey+fj192pheY82f8HBj0HhAKVQE8xzHq+mjJ1
	z3Etqr6T7wdK67MWjCVNtc6+PD5ABBX6Hlt6dzVY4hTIui80hmMd0OTrvQFlf4PYrU5e5IERQAg
	ZRZCVbefNyrELVnryTFsfmvxYA1CuXk+ppwULGy3SPGI9uQJ7OrsRtTwvFEzYxtQOec0wSaqBMD
	l+RQDpiIhpgH2Jd251X2uW3j00tTA1PJ6Ep7B2tzPtaQ8EE/Y5RAt0XSkTtTG0DKJ2JFiOh8fmE
	+mV6N9qwKIGfTVzeLShILopyEcDgsrrOUiw+7KfTnWC/cvJhdnWTL9gbpepjGE7bUMv80iABHmP
	SB9sxgoqsbvhZBLNrbHA3z+UzUgOBBlOl/DVQvp1Ss4AXPYL3XltBo3xUauwGIWkLFGrcuR5SxT
	hZ9/CQe6ixeznxOJsZy536H6IZy+D2+bUXxzD0rAIN6iKK1TunnNwQpCFfuOK1DsZaIC2areCO
X-Received: by 2002:a05:620a:a881:10b0:94c:993a:82d9 with SMTP id af79cd13be357-94f0ed5ddb5mr390747785a.5.1797537004388;
        Thu, 17 Dec 2026 11:50:04 -0800 (PST)
X-Received: by 2002:a05:620a:a881:10b0:94c:993a:82d9 with SMTP id af79cd13be357-94f0ed5ddb5mr390742585a.5.1797537003861;
        Thu, 17 Dec 2026 11:50:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad5a4sm292560e87.19.2026.12.17.11.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:49:53 +0200
Subject: [PATCH 2/2] ASoC: qcom: apq8096: fix 24-bit streams
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-q6asm-fixes-v1-2-ab9729a54e64@oss.qualcomm.com>
References: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
In-Reply-To: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1909;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XP/L4JtUekzUyACWBQ0Tp9MPpFKdXlQcU7h3+77h9u4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDzis98DK9MB9TxKH0JkZ+it7syfmdZnIjCzw
 O4dmItcE7CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ84gAKCRCLPIo+Aiko
 1fprB/oC6IC4Tumals9fd+eyO4NlSwyr9OCX1CjoFddiWGDOAjylh+/PS47eMNoyxC4kGlqoCDE
 O3cYY2ThqRRkcSjpR9nAxGImVP5IJ8n54xcxhOQ/5hEtXKRPMTWCfFK/KjyeyZ77yDnHpUXOTXJ
 x92E6H5AKOQEn/LSW0sOUbBLSYhhJ0d+Mxu3OhhnOzLukZ7dYnpiEnEeSv/YYdvI5vrqqIkcMo5
 KHf3YwAV/DT7RUQwUDet4wX12F2afkRJ7s3oGgPuXqfUnoReg7pZlzOx874bfJmkhOSxMyIOSqP
 moyw7Z+cKeGGznqCYiiUQY8h+ze/cnz6SLn/cRPDuph+9jv8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b243cee cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aZISvJXwmE7g5vEM85UA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXzELPsWvccYoE
 9t89Ag+v9Urecp8fy/odYQ+172DhplfB38qIJBULjxiN8Txdg5kCUD3Cdm3YVbGklz5h9PTvesY
 nj0pSqH0jJ8j9DH5aiArHjhVQtp4lzs=
X-Proofpoint-ORIG-GUID: pEZjE8iEmGX3GAkZwBubQeozEgJUl7AX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1xVhPpbbh7vi
 mZ8rpzgfgO9Npp7R5QaKRC0BPvoTeDt0wrYGweBycDss83Go+ggHJjsK8yn2S2mmaAHXBIUExsX
 s6emaPy6V1r8r5DZahVzBZgL2y8XPrt8l0q4VaYeamXJtNCQnYIwG6HR4/gWhE3J/b0sFUM7pkR
 U/0sxCfu/Ffx/rrO4MrlUPsogslk7hCQJCnBFZlxggijx/c54Edi6fmotlq2kA9gm5fDWxq7kno
 if8+MVABwCnI+ENR0W6gXhlXSY0Ly+sX4DLJdIalXae25nSp11QPlq/8MJHr15MFnUE1pzSwAaY
 /ZodyOa6CrqLcQfyUAlgOn5ZJug3o5d0wJyePRMyic9qw6CubcUfyvUq+ZPMjNVoF7ZGrv0lVVB
 F8H9NVQ3Z76L2/ANXzXGIAMHo0rb55yvmsjHcaugrdgQvJle1Uh6UslxPG7tkIwvIoGeEbdpQpe
 9ZySocuaHry9dXxHVIw==
X-Proofpoint-GUID: pEZjE8iEmGX3GAkZwBubQeozEgJUl7AX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Since q6asm replaced S24_LE with S24_3LE, 24-bit playback over the WCD9335
codec fails with -EINVAL. The machine driver doesn't set the format of the
backend, so it inherits the one of the frontend, which neither the codec
nor the AFE ports support. The HDMI port even ignores it silently and keeps
the sample width of an earlier stream.

Use S24_LE for such playback streams, as before. The codec can capture only
S16_LE, so use that in the other direction and let the ADSP convert it.

Fixes: f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/qcom/apq8096.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/soc/qcom/apq8096.c b/sound/soc/qcom/apq8096.c
index 9a7cdf02f883..b5863f54e0c0 100644
--- a/sound/soc/qcom/apq8096.c
+++ b/sound/soc/qcom/apq8096.c
@@ -6,6 +6,7 @@
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include "common.h"
 
 #define SLIM_MAX_TX_PORTS 16
@@ -19,10 +20,21 @@ static int apq8096_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 					SNDRV_PCM_HW_PARAM_RATE);
 	struct snd_interval *channels = hw_param_interval(params,
 					SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 
 	rate->min = rate->max = 48000;
 	channels->min = channels->max = 2;
 
+	/* Packed samples only exist in the frontend, the codec captures S16_LE */
+	if (params_format(params) == SNDRV_PCM_FORMAT_S24_3LE) {
+		snd_mask_none(fmt);
+		if (cpu_dai->driver->playback.channels_min)
+			snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S24_LE);
+		else
+			snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
+	}
+
 	return 0;
 }
 

-- 
2.47.3

