Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145843;
	b=bsWOYW6vRwRbc2BBghDWnuAHLgM3ZznS4FS853nW/KNWnVW7QFv3OnPj+VLy2/xx027S
	 Av3LZnXGPKcM/mNtzkMSdKPcIvWb5ICS1M+4C5AfpXqxVUG5EgIJNBHa+Ryz9zxizCtPQ
	 ymLe7nyyj/UCo8EK7EKnaajQW6dHYOmIcukKwvpFL33iaJV5ajJ+9ITpmnKC7A6D5ierH
	 iVSo9pui2DH7DAmr53MEzqXPQdtphz1EFtLca1q/K2Jtrbjpm5gKq6Y+fdFgzMnO0pkKe
	 1XNntDbFJ1Ii3AT1EFgHpkHpTKWQSkvtKJJzNqrYrRZVKr89jPrdT99lPWoef6vKttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
	b=3ck7ODzJYVkm1+WKesnNbv7s1KPMaJ27VB2XqvZ0RFA4D8IoOSYse6fGzG2tAkyBBcMa
	 y9FffMU4VRCsDRXt1Frthke8070AMjwD9wSBW2OdJOm3t94naVqWvMuW7oKZNNOgbdV/G
	 bXOvNaKnkMu64jbWwsxn7bZtZiNgx31z0OUO7sFqKwW4USgzoP1kQVxrAPYMz3WcWb0r2
	 MB9p3b+XZ+ifLvt12vP/qL5IElne5Gr6tnoiPD5D2XLJpF9GEMB5LleU1xiMSbI8pCiuq
	 hQMVNnDPo8rHsW/32rITX4N/V/AonqSyP2ZN6xGxMkSbD0El1bZMICGOn4WZlAA37Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A966606A686
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A966606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RXH2c8o7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6to7sEd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7mZS087744
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:24:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=; b=RXH2c8o7/09o1MCL
	Z6EiHH3DMq7v+P9yOHa3fMWszXGZx6+frC2TMbTzYZAM61zW/8THrPfdaY2zEM4f
	+Wpr+5dEn2BqM18YHFIrycL3uErft/P9sS/ZVZOUildfPhxKcUj/ZugMvm2qz+aJ
	P6thgXYZTEUNs8/JoDD9Axk+eBc9azYKY2vQISGqrwGzBhj7slIrujZAjstuOdEE
	8cJ2qpHNIrnuWI4Car83Mfg/XUL/V9xLHueQ2RbHGZerXBk8v4XaEsdvkur/gBdJ
	KZYZf0F5xgl8KtnhX4i+50OlqCV/aOmZ0i20Qbqc/1rUMRVcCxinjGSVsU1REYnc
	P+RJgA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79nne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:24:01 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9604542eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145840; x=1796750640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=c6to7sEdZHK5G9essWnljgTsqfB4HVK96X9FMhOyriwriUoMi9CbyF2BAu4DysVPYn
         EPaNqGRGimLyl0SNa9tNrwWNtb635CKvFospvuaZz/NjeSHbchyri+H4+vwV5xWGCNzA
         8x3l9TolYJFHaD5aOul4hSqILNRMFWdfpeOnNGuK4VgsreAjpWqSGPJqhVvygzG8WuB6
         5m8JRcnj3qg7G0vSDNM9YiWQqQbZSNNceGRwLgG174kjLYW0cKbTFNx+yQ2awxr8yElK
         dx81LqJVfk7wTNRBf1h2WwCnJBS1pb+Lny/AR1/IpzS0rYFpEoqT9fAnytqWxNrOsWY4
         XqxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145840; x=1796750640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIUU1dG5Sif0JkSbxgvbF+of5pTOsNrFFXh2kiRAz0M=;
        b=1LW0xYm7SIW0Ui0eeSJIaFVUKQuVYc0eMuL7ru+mnRWgDo44IIkd/OhHFfxyihuwpk
         5LYgY4mkrFqy2bC4kmSHQeyOU55r67lzSKiz468kZDWXHZqjyKjr2m7kgaqCdyFr7fqi
         QukedhAkW3nHRPCpt51yAmz8/tpTuueLw+uluZpgkBKVHWHxkYVOPcJOaUwo9Gxz6ohq
         PPwu/z9TTHLfVUgb3XZXPoIc2JkP7qnxy3ZNUkXOZuyLn/fjI5Ga9O8n9dXPJe0khT6/
         +XCxsTcYjWSFk/SFwwdyARHytT9iZeu5OVyOpvo5ey7yy244usanmHpbUlx04j8ghn8R
         TGtQ==
X-Forwarded-Encrypted: i=1; AL+hErFWhz8wZyu0tDYXOkfI0HRtzcS09zNFoKYA43FcIqZN7n8aF/s7bl4DDhKhaOG9xlnhDWTO78MreaM0zC8b@vger.kernel.org
X-Gm-Message-State: APuU4Z+yDBEhY4xLY2FFC6rkT5Sp+57b4ZObT31jQc9eNJJmx7t5cTl2
	Fnjn+Fv1VD678BhLqpbTGkuGy8DwPSSoOg+yMbRZylz4RboV7imogeyGpOIJRIOvDhCPMG3YPLM
	bnJVEbCOpZmiykn6CezyinksbXiqU15j3NXnhdktvDkhwESZFAdlO4H7pGsaLAmHWMjFR
X-Gm-Gg: AZFdTZd2WkEWfO4JhX6PTfWe2ExZeupjd5Y/XD1BIoK/Vs4MrTRG3xMMjicvpBNsjs2
	anIt7Lk2DrMRICLM7hcpApz4UvIyxdzlDRsOqxybdG/uejv0VfdpriDXfRvuWlIaNMgpNbWjK7L
	JWQ0L5OEhc7cqw5QD8E1/AhrukzRy7B/Jf98V6GLjJNLtoS8NgzCwmWj2zbdX61Zxk64bXDm0bS
	IpMTnOOdmKpyXeZWz6hGJrk+A2Wa3cNDvsWgh28THDdsMTbrNHu592FtNxHxyEm/n0PAKEUIpBd
	ZW7qoJe062BAUq88yOsvk5M2ffhwDrBhfnTeurIeWCJqE9o3IQo+DQxn8LCEuZHR/TJg0qLcBWW
	CrLaHfW/Knb6+oW/jqWbrrJQhsS0mbAyqdom+86/3ErxLunbmDjcpuYrjcIK4uqRQwSTSmj/YNQ
	==
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253432eec.29.1796145840011;
        Tue, 01 Dec 2026 09:24:00 -0800 (PST)
X-Received: by 2002:a05:7300:50fa:b0:384:6487:b155 with SMTP id 5a478bee46e88-38570c359d3mr40253419eec.29.1796145839552;
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:59 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:24 +0530
Subject: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX2u9t5NUQy5tN
 BrIMaGb+mlJajopn8lxkUtAKp2ve9+PmYjYsUUr6wWbcU2jl5B+dXF9io27qsIEOPlSoYGSKSCV
 esM3Ylsf6MugkNmucl4xs7BZb9hJ/YnYgpwY6vZDy+zdazfPZPLL7gnFkIvgzL3nWb0j1ID3jp8
 IdL4OnUdCEa+LQFjwxH/WZhlcZ88n3r6gEsffvkkpDcJYOrmBQWmC1Z701pdlXuNXQn3mwDbBbh
 KDkSg5/TaijMc7aa7Wi2q4qYkQQaJ04YNEa/QN4/rnOI31puFt4MarRi1OiPnGnzpPMDdZ+WQui
 8aX1Hyjn6k2UbOirUwhBvPXtPLHuBUR3oCiCVe5Yf1RM8LKwhX1kwqxK4vFQgf0Gf48GH1hAMpK
 kBMCGw3sX4a6rzYAfSe5z95I9rB5LDXVsA/pZCEO9ephXVs+b6pPDUqMEUKDuW4s7fGcArmSdEC
 X9SaY4tQQDYYlynSn7w==
X-Proofpoint-ORIG-GUID: CgSfGX-swtpy_c_uWqN4ZTCz4DRodvdD
X-Proofpoint-GUID: CgSfGX-swtpy_c_uWqN4ZTCz4DRodvdD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX0/esUFPvyvTv
 J+7wFS984FiKbLq+54x5Zo9hXmjqZZowNZ8+rIFWo3gCLIRpRV3RhIAK1rgU1g2C4ClYbey6cLZ
 SeC3TnqlWyH/zhkRkcD+cfYh/Um5nc8=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f02b1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=_c2Bm0XkFOVG2cxwqIAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-hawi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 6856ace6db1b2253da1bd168a0919e72bb131c5b..91a17a1cc198e340a741216fe43528b34aea79c0 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -598,6 +598,7 @@ enum hawi_functions {
 	msm_mux_egpio,
 	msm_mux_gcc_gp,
 	msm_mux_gnss_adc,
+	msm_mux_gp_mn,
 	msm_mux_host_rst,
 	msm_mux_i2chub0_se0,
 	msm_mux_i2chub0_se1,
@@ -836,6 +837,10 @@ static const char *const gnss_adc_groups[] = {
 	"gpio40", "gpio41", "gpio42", "gpio77",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char *const host_rst_groups[] = {
 	"gpio106",
 };
@@ -1214,6 +1219,7 @@ static const struct pinfunction hawi_functions[] = {
 	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(host_rst),
 	MSM_PIN_FUNCTION(i2chub0_se0),
 	MSM_PIN_FUNCTION(i2chub0_se1),
@@ -1361,7 +1367,7 @@ static const struct msm_pingroup hawi_groups[] = {
 	[50] = PINGROUP(50, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[51] = PINGROUP(51, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[52] = PINGROUP(52, qup1_se5, ddr_pxi, _, _, _, _, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, _, ddr_pxi, _, _, _, _, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, gp_mn, ddr_pxi, _, _, _, _, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, uim1, ddr_pxi, _, _, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, uim1, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

