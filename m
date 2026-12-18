Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635219;
	b=wGl+PvW3f/zzMmfkL+RROyL++oUtVvrQJNwVyKXRPe+vvGfA0c7N6Yj9jpi8rCqVz4TO
	 OC+Lic3HlSC7lUEujgN4DQrytO0NYo2cyGkkxb6fd84duiAFR0KyF5tcC7iuPAE6u+upd
	 AxzXwhtXMve1EWlwJaz5+wwa0mqjNRY4MvY7E2+NjpT5AmKBmjveB8IRK100UPJyGVUcr
	 +vDOTqcNsakuXEsHHUpqfxoeaYCJKyVMn1L47GGLHU/3Nii5xqB1lE9w0CjXdPtKMMnia
	 2swL8n0QRGwKPj1bKprlLIAun1RVy59vZn2UdZB0ZOxcXFMSCGqT2NSlT+9TVsNFteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
	b=P7deMOwbi+WKBIoGKSQzd3jn6E61ENXO+Iqi5geBallZS5grJXop6rf42l9o01sBOMyf
	 IM7W1vuG/rtI2bkhRHXoPrNDE3RqDPVuNgLnzEQDC6ESCYwmN1hdJxW28mREjZ4aWE0q+
	 e3RDM/96BfegAkyPEwdRs6iG0pEBi9YSWI1q+Y8n0j3JvTlWPWTtMXfsgHQ30Q7+jtEj7
	 PJ9vu4/kg9/oC43eKd7Sc4w8cKfN+S/1xizZcklYOud4L1vdDBOCRvbJC5P6kKnIB7EP1
	 zwCoh6eNYclPo95ifJ+CsRlUHtrStncpvyuzjb2bgbIYAs6c2Y7yJFin4LF+AEtU39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AB4606A68C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AB4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXZd2144160
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
	E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
	jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
	PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
	SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
	1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
	4BojjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1etd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso406726185a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=ahJeFkaYnOSXoYMNJc3h8kzIOOhHVv0rZgK2vds3sMhVbMxqP3SXBLsnteZAt0NymG
         3vQQzhFkQzn517EZdYrakJhqOxnY33oY/aGziN8MJWmKIHAoCe4r4k4kuYbhswD8K7Pc
         bsWkQuDwA/HKDbUQ5temis+lVWxJrIUzYdFSfS/YfiFO9XAeWu1lCIf1PyVi2z7AzGdq
         KxH1aNhzb+Xd0XjA4HEhvxxxIoCsfnpuDPyMUGm9pp66o+p5BxJEWXaDDDf2FD/rheX4
         uv/qCcORjpZBIr59/d9FQcno93dhWqFdVsYZSzfeXvQ1tQ1xB5lieuIxbwi7U5v2h+qD
         s7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635217; x=1798240017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=Q7Mczq3n5nyIhabvI4/LDIstlPqPPQOnwN0LwWxsBBVIyWQDx+hZ8uh7U1hfKJjfWO
         i7R/WAwdSMpvAMgb1eULOK7vpyaoIECvVZih2GUqucmIuy/dvE/mlPbdPIAf0uu9S5jc
         kK4G/ZhpFBrKX6iqFnZ/Rs0/Aqj6l3iLvRJulxGvlAVZ0Q2PtE0nWorxAOYW10hgc0oO
         zZHn/ICKWMKb1ms5BJeNtv2a27ee9lZaxHwTz7KqQ8mJNUbUkWRR8x1ZsSLyOoEy0C2z
         /0jwuJ1rxSc91vju6QwLhxmrRDz9UqpPQNbsuIYThAN0iWEuE7StbKHylUlQ+5ejPKLT
         /4NQ==
X-Gm-Message-State: AB4q+uHKo0F7QnJ6LlX93dy9i3clQKAszDEPRDvX7r0IZcxN9MHM/brT
	dZDOAcnzpDrVMqgiJ8crV9eM6a26YaiSmXGrWF/CzpXyZsu85XQRIGES0Dk7PNOC/8Lx30XR2+i
	VuqPjl4HYI2AXeZC7y7RjABGNZS7KXwGo/vR8kmU3sNbvKrW/Wy2YPLVVLu26AdYTIckQ
X-Gm-Gg: AZFdTZcI5A5x8rfv9ufx5Zl6JU8OKgrKdsBekh+6yEFDO0bziu5pfTKu5MxLN5ANkrO
	zrFBi6p/Hkk7Oz41odbsWlAh7sNR+7L5sOtIVB38DhVJYSfVHqzej7ooYL41pehsORVAS0GvNZM
	3/fudRYZpV0uEE+FoaSRIJUFlYYZu5IqCexshqKAtdKyJwh7D+PRB6jE5zili/j78NCMCQ6E4o5
	+earxLpWEz6BsjyeT8uzBEJ4L6j1Hq0wUKmxR6WsUFmqbs/HNddZ834ssK8NKK9cf0Vkg1p1+3I
	f1EPzruDH9dJNQCcu9ls6xmbaRSVsErqJ9zoJgE9VkiO1pimhJpTjcb3nT+ODVFbQDDxlzY2csu
	tfrBYIZfogeh1PxukFD4VzlD3nn5ZCuOg/kY98dw+nyDJxGBq2l3pyl8cCOve5BAPw5APzTFhvU
	afiWM9Ta6yKc9WrVmyj2BWGZQt40ssiRWwoSUmGL4NhM0i50qsGNBHVUFdLglE/Qy7OTilJP/k
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6786285a.60.1797635216841;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6779485a.60.1797635216305;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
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
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: zfkWXifuugMgYqt84q_5qqASC3z1u_Pv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2+D+URYXPRSV
 j1Ikh6h/HQAEUw+YmMWAWMGYk4w5yjisd1D7ET3WRC4iR/RpGg8AtajZ5BwUATxzzLmljeE6qrj
 N9nMehpnWRNZL7XPLkN/o6i63neHcnII3ZOU4xqSxMc9fwXl1Q61/kkkjlaEJkaXvUkxoi4BtXp
 Fzjo9hIKAb50tCjG8ZxUf8KXBCDCWWVy1AB/3Jgu+7KFf/QEFfxG6AjqMP/aEW85z7ifzQZ0mfx
 Ivqa3JqxtWWllXX2t+cLQzRVKqcGIPX2y2YjY1sgESpAM5scVNYdeUjd9SEtDnnTvwStY3zHVxw
 mgVpvOiDczziwh1jUlg1eajfiNWNOtkYmhgiEvHiPD5+bZA72jAEhJJM4IR+KPuTnm+aSlrvZdk
 CDidIOzVn9Ev39kin0OX1FyTZYnBYNUU1Ls9LkvE+Zm1DQeqRn1zuOU+FKO5TkbBjzGecEK4/86
 uxktdxI1u6rV4L3pyZA==
X-Proofpoint-ORIG-GUID: zfkWXifuugMgYqt84q_5qqASC3z1u_Pv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1bjx5POauUHA
 B62XVr4HN/rMspzj91ruuKWVwI/bWTIXnROrwUYHq5Dt4SFYbNyd7oxgFBZ3cKSK1KuHo7wFQZW
 BSLiMeyGAhmUBLxMoI0jiqTeHhmMcdU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

