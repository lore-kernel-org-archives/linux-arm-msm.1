Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288644;
	b=qMfCckruiO2D481ek5G/g/11/n+Z57Ac0gQtpWlTPBA9mDpshihN7rDofKPx5mvLGCt4
	 3n3W6sNFyn1VahXcyrpVdJ1Y2d0fYodHjO3rCYS/kPfNyfyBlvwHAY0SCVk+hHv2G8r+q
	 7LIQehsxCsDBuQorhrgbZNTj23CibavT/RGtEfcsRgOCLJ2786LpEJHhlifQfuAgV116n
	 8L9NV9KPKNhhu1v4JfSJpbDLxqdz4IBBH66Rz939SAy8nwgmw1MtnEJx2QxQ6SKvhfiwY
	 kZ0/8u2QK/Ou+Dprw46bPzZK8V1OoUgY2SyVckdHiC9s52wNhTYAhWRPJSt7RdRDlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
	b=QTa5yLKmmacI1y6QmDnOVhVxPd9NjsPM9dBk70D8cSrgabhMzsx9O9uzEF6ppdPgo5ZF
	 DozBitgF38NWnxO4JZoSi1C6R8bUxmgIkGoKB67p/IbvbJrys5mX3x/KH4SnV4j0gW0MF
	 falzAkfWjoTxzJR6SKFLQuibxYfjp6hDiSlK6dMGZWAqfFoQku1vOZ0PQh+Le1THy3nfu
	 V/z7phPxZIaiTzyfpvwh5hJ+6GzlqAJhXfI5pJQo7/ZA6Ut+DgwSODQGxWPQ7RO9zJt2I
	 coZrs58PZrMQJG2ABB/v80u5vMvCCBJsrvVcyePHrMQGxsE9O2cMEBvF3dbnVlZjuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqZkJ1bS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4E3606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqZkJ1bS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jxsD3479050
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=; b=oqv4wONmM4jOcgWw
	fO4rMhHizqGs+bYlMpF1yyXTAotO/OxTFd5Vn/vi3CFgQMoFlCHrBIFomUdY8ZZX
	EEdyDP09A3mLaZKHnCu3SPyQMg30PDHkYBs8M9Y3F2nJFTVKwhtStcoFo18PR/LT
	TbukldBjRkqpwnLKspwx8JHC3jfGbSvd7ysw4mOf3OseGAE6at0Yu8AbiN7yEs+Q
	Hi2/OmldoTjiX/e2miPexRYEfqVfeMsIaOl91coFfIGCitRv8q8mpcSfDitWQKXN
	4Nx3uaukzlBbj5280JPpkD3ppKHHG0oyTe7PAFT2RMTU0AHxgaTjQBcqRmsd3K5e
	UsNftQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395gm1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:04:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3bf3so51496985a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288642; x=1796893442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=PqZkJ1bSzYISXAmUsi7wapjKNYVUlw+YRWFIPD1354j0lSdXMwDu3SeEsqY3AVlil1
         sXnPbRisR4PeR+YK9YV/JfwEa+B4mW+4of9a5vYu97TnCCbsgeslNAhX6dhftiHbPHHh
         jEBTIlZAeGB1w3OmR3b1YvwJr23qcNRc7k6JZlcGHL//zOvqQo8KrWYosaUlk4EkXRge
         UByxd0lPuCXKiWiJm+WUO2VZ7DwmFIHSOmiWeJb3rUsgeub9VKEIdSCFVd79WSsxqSKP
         JpgMVDej1QvOOJhuIdQ9kNpeNyOX308nMjREQH2W/XKxT7lNeyHiaaq+KCCm2uO9DnSi
         9/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288642; x=1796893442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=B82sGtCNNJjrMLl/bqMV+7P4BSyhHDg2sUKwqeh/8yWDcpcxepEX0etnRfzdAanCMw
         lt71U7vmDPMkn07Lm8ykLuv+EcKdNWywzbS2ndNYkTkSvEAI2umYbf5xGHfueQtxcSHW
         46bOOGMwm9qbSFinGBjQ6znTNSQJXoxPFukL2NpC6GD/6uokmzB6uyB8JP5Nsu/eAnSG
         eb8lsj1juzP9/PcMEdpW6xdoftc3HpuTxgn2iGHnAlVow5C6Q4aemIWqPB5EOM7NGDlJ
         fSmpJMmN+TMDn30RtmGWAURjiw0531bXL9mpa4AI3lz67lT80S9xWlTWosbvbn93/nxR
         wacQ==
X-Gm-Message-State: APuU4Z8uaZSmDu/NwvRpEl3BqDaiKJTJDORZ6/644RkEArUkzbguCsfM
	BhSUp3WCybZkp4buy+APq9c0UICyF5FSuvKcoZ280hhLFK2EF3bKNcFsWcDOKmi5DyvhbVNSl1a
	Vi7Kp6OHz/ofRWd33SZCQ7Jy6R5dr4r3af2g7cywj3S2LuOJ9dConlrK8tzKxcf+gFA5t
X-Gm-Gg: AZFdTZcuVFKiciVpMsxHAZ8F9gKItywax4EvYvzx/zAxSRoyijloHlE1lRBAfIieiUA
	e0xB6RK+Q9/6mH3hCz2Ty3zZNDFvy9Z0AgBwSzUQkFbUREASnlqp6cUPRUBXAlfXDM9IW5TqP+3
	Nd8brGXFpQE8qcQi5wQjFXn04QLVoYxPYs40BgV7gv0KEPIIWcggQxiTxra4BNkOom7Mp9go9ko
	GerrRf6rnIYN5HQFQmNyCF3W/qC9Ck0Tl02RT/R61mnvM9QnQDPKIN4YH+SFZmxUrEt+3RLNAUg
	XnAGSir4VGu44QmShcGFS3UFSQG1f+tYZYAz4uwi5zsXW9AhAlu8NuST1puHsptCO0OuzIdrWdD
	btx3uzSuxQu4G01wznZoJwj94reCCqUL5bNVT2FX6iUfiKdYGRINn6sXuRSPut2R0XpgISg5Luc
	rffFJpr+AVjDzqmtDAYIFNSMMbYXd+SoSMwkY6trCf5A==
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430151185a.74.1796288642492;
        Thu, 03 Dec 2026 01:04:02 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430137285a.74.1796288640819;
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:35 +0800
Subject: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1346;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=PXeGCst5RyNMwAFWu/PoUULPiToq/z/oA7sNlMeM31M=;
 b=3tRT/FrtSuN7pw8JkPpMIndIpvN/CNBJ2E8yL4B76RdSUNSWE6cFoD2Dp5n0WxgpJIUJVJOHo
 GVlZlYnG+/YCZLyzhuaT6FAknMvk6umpvbOq/VSKZPaHeVxnV2n4X3M
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b113083 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX7RodyGd6RAHp
 i2Vb39whCIEgJu7a4jGcvT0rFjBPqT+IfbNmxgz3cx5Pj/XwvL6K5ixa+/EhqDXD//y6vuqvw3p
 LQWwz6eQTj1GM3ZVsrHZA4WA8Nemf1VyDPeFgtw0qXKj2l4cqioGmRl1MhYFq+r2i7C6A3VL1+U
 CbLiaaVleGJuSjtul54lmEgu/AQZBMizqrogMU6xFwpuOiPDvTTsfjwBFuIaUrD62Ve0XIlMSsR
 240wKbhXVS3K08cS1O2YTJPAdBTzdFrz9N1i29Bpz7e6Nndf8Z7gGdNE1xaYiGuLUlwj60sxmQz
 VFO1NlY34bNyUCgNXVHNRlTyzkrNpjcLrf9UmdQUmH0hnyNDar6uf/cV2YDw4hvCz/fUBHUimLG
 zdeNov5W+diVOHFjvIXRHCNoRjAdUk1kgCbBGIApPXcWYCkBLfbOGd1iWoA1YWfVyozw3MpRx/Y
 ISJ/sgzToFHZ59KGipQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXyQ2/tClHEgng
 2dqvuLoeVXuEMOrLUcqIZHCTIYvZP3vyXLU9OgRCj4aMhd5K98n10QSPf6qIlRlmXnT6d6sLMxs
 0QCAiQ+iRcuk2aTDF+2VODs1RS2P7xc=
X-Proofpoint-ORIG-GUID: Q9abxEN2dE7obYv0hgQ9R-nzkpyLQSvM
X-Proofpoint-GUID: Q9abxEN2dE7obYv0hgQ9R-nzkpyLQSvM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
without any client vote while TITAN_TOP is still on, MMNOC attempts a
power collapse while camnoc may still be active (QACTIVE high). The
power collapse then gets stuck, and so does the MMNOC BCM, so any later
bandwidth request through it times out in RPMh:

  Error sending AMC RPMH requests (-110)

Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
voted for as long as the GDSC is on.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8750.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8750.c b/drivers/clk/qcom/camcc-sm8750.c
index 4dac298f06b188e78a61121bc9452f7246e59c56..96a2a50a02bbfcc3730bf6737df7bf09d7c09fec 100644
--- a/drivers/clk/qcom/camcc-sm8750.c
+++ b/drivers/clk/qcom/camcc-sm8750.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -2432,6 +2436,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

