Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597421;
	b=tMJFiNqXP3MfZvn2QzAEVX8kQePNHujKkj/+/+jDeMk0QQ+2sjj1omUf2IZRStyg/lkG
	 RtkLUjKr+bQDvwffvh4R+siKldM9R8J4FbofvjNHBsmKDWgc51U0P0AYW1cdptOtYf9Us
	 PJbVhylTAshik4I034MkVs5FQaj6UqRgoa0Ym//gfs9m5RLhl2DVTzmwVoHlH7H6fgeZe
	 y++D+agY14+8KPc2PoPEC7s7xpa4vQSpJCdQvKHgH+OjamOV7zu7t6eForEQFi6VYQWKz
	 yc99dLiv6hzhUkxLnqnfEfaRngFZUKwGdxQ/BmKfzWEdlMQBJPbad5TWAEklwelFzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=B6/xgee6+pGS6e/hpg6k8/5+xl8bAbpQfysgRk64WjDzbFRblbaIWyxMhMkUYHWo/0X+
	 ip2tjKHNOUeEj6INK/LdA8LFPGmpH7BMpNxggmtTa5kUyytVjXQOhNt+EBfV8WdkCQqQC
	 avZEZN9D8S7VPqPL7AERr2vFjYot1VHw2am0GzyDFDvqy3q5VBgymD29bNj89UOrlO29a
	 MnD4t2Ia6WTxTBX/xuUyKxusS0m3D4JXsf2BfEfXv7+fXsIHS/MEDwKYaJZI/pRjoxik1
	 YJpfiPF7a6kCR5GQoGWsIG+tiqkJ0x7hUmz34v6cI698QtyuG7lAWYBqGFLMqX9ebZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230A5606A33C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230A5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3xZ2620342
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=CN2LCegwaC3u09UK
	I0Xk/VlA8MRx1HJvmW7nVN50tg6Db6yxIwuCBDunIqXhvHDPWANujNGqeSdsKEaG
	UIIdmQ1hb0CI8oCLOnBE+YPyUvGt9b8qDrcpaa67sPdibz5PmuxjZlpMcMztXaoC
	d4OQ4EaCJct3bJ4EWAPEuXGQVs2dduzrKK35JQJVYuVdjF83qA7ZKVg6l9L7ZTHv
	ZeRqwHNzFHyF6E4kOFKX/uudd1ANOvLEemDw0uSeIowi1rFE4MjDlGN9m7fxwMQr
	d6GPBeyF9j7WC1hTHCqEsU5beLz6MwdsHJ6JSdYC5Ksdc3RvsPlOlbaI+vP2Gh48
	Z6FLlg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abq13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040056fd0so4563605ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597418; x=1798202218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=CEhu+IbUqGf3T7UjMTlObIKGi24C8CQFbRfU7mOTtE1gh20qU65nL0pggHn9ZOvX8J
         HoE398G7t8eeYXpLwfdXjX10D5WeIyRjcCH9IccW6DHp3m6pTEy2l854UmqYW4bVwGdY
         21jKQvCD+FPTQdTo30R2asbwMi8XoM/PkSTvmZo8Mj5CyjIM3EZC+nbUaAwhDN8r4uH9
         e0tXhZ5/FHC65DRIB5G5KgNvupzr11MQXsVwRzv50K2nVOe0jXJ0jXOxOcav22MIDehi
         uR2WO658352SO4n3gKSRiryzHXfijoRtCiRPC9tlWzC7rC/lHGwguXqB9QH4scaO/JFx
         HhZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597418; x=1798202218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=KK1g2AJ5CeK16sQ6yQoGqVdpaUJF5WMoa+w4x3iaWj4030pRnIVwXMoOZXyrSotqm0
         hQHO2Z263Aso8jN6JWyHHR+gNZlhA5ch5UsxKEzKvLDZEAJUEZk9YK+pUTeegbuVFhOM
         G4zdIe1hEajn5ek8DYennui1uC7tp71k3OagObT+9p4r+h92focXhlk/NWuokqZ8i+qk
         pBGKc9QuolL854XiNj8ZYYxItMx4FSJs0Jd00RA+uGb6muPf/e2trhMa3zehC3+X8EtU
         sqK/WcV4oaZCRULpzaFX14lfhBPg2EyIcR1cmijROhgbMsrnBvQBGKVVc2DzhmomxyOn
         rTSg==
X-Forwarded-Encrypted: i=1; AL+hErG3c2szjFqynHkHdM5BC5qQCLZf8kMymuLQ0XKc/HlGMYKnWCYMsYFufNdZRjmrYKKSffk9zTlg+af7Ik8y@vger.kernel.org
X-Gm-Message-State: AB4q+uHwDGO5ucyA/ASUHVeu/tc77L9gy0xDSuouFSIK4dNrL90pWgie
	QmvkaHPvrjhW3Za9kPsC3I6nNQDjCRt3D3v8XAhuKodZh28vmMMX1Ll4wuiBiI0VGwqHGj+NcU8
	Z9J2zkwsUzTdB3FUgNEZkC3nlnfbvPaGs7fOEbrrjXBwS4H/TZ3fC9KWGW0RmsSYxR7o8
X-Gm-Gg: AZFdTZcJ/Wye6C13umIytXrDTyTDuXDfFN15BO7MQW2rwut8wL5ppt2rLc6KX6Lf8nL
	vofN3gtitqTGVb/HRY7X0PkyCE1sYV4qNby7BEWhvvphKIfh8t9ZyP/OyWhfwr7rp6fsfHf+4Ga
	78/CfIoKZZOBKm/CtqA6szpkGnu7A3Nx/3JTaGmbFzSkR3Un8feEK33mRKHc6eYEmwwea9HSFq8
	4sGL3QzID6EnespKE9fy/WCw+Lo76xx0aYE3hNhWiUMf7bJfx+bSLHdxytsZp4wxL20rS/8jEaF
	TCt08Pdh8oHEjz0YA/jCpAuaNlkph3QHj9tolXFArXCP8+EsLvOhpV1XI9+6aWHdDlSw9sm5iOC
	2+SRmHV35Qw4BB/xvaFv5MS73bgr2nUND9javgyMZNdTHM25av7Bu/1A44ZmAYmIpgERrzNkR/z
	K4U1SKl/ZFuRE=
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114484a91.10.1797597417861;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114432a91.10.1797597417313;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:43 +0530
Subject: [PATCH v6 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261218-nord-drv-dt-v6-8-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=fwuoHIGb5QMxKr4P7gMjSUrDENQILoc6oWMLEDwnJBXeHfZAGy+GOzZRiPoNWN54mSCtjffAj
 /FvcVE7nftVCP0F++UMYWoihJ8fT+6adKI2jRiBH2jLReRsBlCz1Gi2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2528eb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXyeByIdF+PRbc
 4vub6FXFHY6pYo0sFeuftr5wjL40sAfPZ/SQwvlShtZRa6asB68v9PiMScxgHcUIP4A0/phLZTL
 5eomN6Oj/5lgdRcpVltyJz9j33aiCcM=
X-Proofpoint-GUID: DW7-g3kd_D09uAXUXJ936d4U_yDP2wuX
X-Proofpoint-ORIG-GUID: DW7-g3kd_D09uAXUXJ936d4U_yDP2wuX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8thzakfX3dAN
 BgNnSMGre0cB7/8Z4lblKTLpLarAwHj662x+H7V0Hg5KoAiqB5+MmbEBh15/q+UWN0IqNHlPUg6
 zcx1W5Qj6OOPf5ltE+gnahZbmGOClPW+lEVfldLKtMQZwl3sgX00BaWiIjD+z8K11L9W2vrGn9D
 KOfTarH2Vl+aBQRjBQ2jSn2BK06DuaaDNI5QCrY7gLkcHChnHfyZeWM1vWnjjfUthnC6XkSn6y1
 ndzY9RMRFavMcLiSmbPECp26lVWK5kRrhJdkH9UkFLPXSvdv+/yMWy2iOOabsPekig/uBjjKvxl
 ojzEPmz6qKsXWDb4gqrZSp13Akm/r5KP0VEH4SbiWcgTxemOgBbXhK4KFw8m+CLfTmY6w2ElJTM
 GzLje/2pgEBGGShBLjpk4gbGVAUruZc7VGVwmESomkLmCv8eSBqABUYgpxVO/FYcfwZlAgk6ELs
 nTFbjqyRDmUSj4mMUKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

