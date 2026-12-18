Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591117;
	b=Kl9zbYzAFMKCeCf4EkoDWuzijX1dCFAzSN1giq/7JWAsMA7He2eTffdVX5Wafg1JuVOH
	 iZFXqC8Y90B4hleJJw080FxpzZXHwfDDzpViUa58o0lNGzvtj0AKU7BYMrjzvNe38e6Qj
	 vxgOt+PktAhnFFhU7/RwwFBvatiu6QgZChYJ9TsYakZCGpBDnk0YezPhzhFptPgN3y89Z
	 Pz4SUGjWqRNr4fsDriUJt1G5wev0Lh5aoJNKhB95WKSaao7AGu+BVQ+uIvcxPiG4wAUi4
	 ifqmr4v2P4cHDgWn+JrfJBjyEDU+9LVYVjje7NNkyp1GaIuLHPNXKaFJ5fNuWAP9ZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
	b=IWq1x8j+BANNRE5NfKOZTZ9/J4ybWRoD3JRYGyd6YfEfd7S2f58qF4EelQrU4vRwAGxf
	 1K2/3ZNzAzZrILyLIxPnvUphdD0VUJYt/s0vuofJg0oPvS4CbMebPAXfRo5c5raHsth1W
	 uxOEwsYspk7OfLd/+UhpuhNKGhPm7LzKXYGvrLR+34a58TzSFhGfZaBmTpn5YiXmY0Orp
	 CYtniSyTzNFHg55Fp5o4HJ7N48mY+WrVqaMFcuKkiQeKFuYwHrptpJ/C54VoFvQBvKkHx
	 m8mBcP9688FNR4y/VBSjjduMmPIKt8rXzwVVaP0tNOdVOXGw+n0kjvZev8MsySIgW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E64606A33D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E64606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QClf480264
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=; b=Em2w8PJYQUv3Hd2V
	uyoE9cP3Gjz1VQIzxYopH4QPPgSSX3EwdsInZP7XoxHXSy26i/0qgCxv9QUEtHsc
	8mVT1DCkjjEVIqxm81Zpt1vNKZ99SqdhY6vtXBVUoHPK6tI5TVTZHsdKaP27vkSO
	jtp0iXSE69PMRu4eyOHS0ctr59aAyDULQ+AAI14+LPHmkFlpg6Wlz32Cvvxu3RyP
	Jvuvy2m7pH10BHI3HZNznj3LojjegQb0jxiRUKvPW6HQdBGO6nJlIdfnNHH0+6mm
	s8yLGv1EKDzPQIC86iODzQ3qg//fYTsCFWAMv77ZueZx6ToAeC7HMtuBNDPuXwFs
	JncgUA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb9vb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2468506b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591115; x=1798195915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=FkIUO1KAxv8uwNM6o4Fe3avsi/SCBRcpig9q9V3ZYnSCLWy4ulcmN4WQyiV5TdeTRE
         qJowNvIwjb8zk34G9JDLc+27ASr0OpbQW4vvZ1gzOzSl50bborxG/y9aSfboacmlQ8Dt
         gPLCZ5eMTaCkxPzXGVyDf/uOFF7wFTeYJJTIgE+kVEI2QPit1DDB4sihduKAUEDdUNBN
         NDYIDu9abk09EmS7XQb2R6ITYum6YUvZQbGnE2cL+YejRC59VTg+sAFpu8Z6yf5KobnS
         PjWPhSbsDzdfQA/JCFop/UNeIoFraYtG803fLemLk4ybKfAh5MJjZze9VTGGC03MCj1Q
         B1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591115; x=1798195915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=cpQZiCq6TwJNeHteNfti5iqFDFHy2d0YZx5kbUJ+/Sy6atB2IczhZPKe/YgB5q+CMn
         VXLIE2vo4Ev3DGMg/WapK3Ni0lmkIMwrgnZM+lM5EbCS3di3ju2FO+bcLY7XI+4Bi7Ob
         RJaxx9pV7/3mUeRcjvEIBYug0gzsVhSBYcZX0l1WoN/6bx/0/rNKpT4UkXfkQUm1kRt6
         NevpYuErkKZYgXFHgvXfASupyDNBydx1HPEwvlx26hADy2LNf+SQ2R9sRI3SLg24tUEF
         Vuoy8TaBu8pb1hcDDG8ikxDfyoH4IuEpfQRAJad1JVtqMhfZ2B2rTV1bWFO1Znyk+YJ2
         hbtQ==
X-Forwarded-Encrypted: i=1; AL+hErFalHRTtlYu1EqtvgdxXknWm8QXMXbNjlxEXMPjzyOBqdLmmBnOo+GbtxpA9Zo4AnzvsnAAcK4B6xbY4t2V@vger.kernel.org
X-Gm-Message-State: AB4q+uEwzuR5waLw7Iuz57UDfkOB8VvsREwhnGJIkOZOQ8hnqj0OCeJX
	l2TTMnMytlwJgFSMUZv2h0ku5ddeU/kRlFvmEQfksATlrjB9BM/1xG2x/fe1ShOzVOKUSgYVC42
	v2/E+lla8OdqW0/9cbe2LarRZMoWVta+eWGvnnY2t2f4UXemk1Ci+jgWEpUph7qJIt/jI
X-Gm-Gg: AZFdTZco5zV7QNPVhq7L5IPCO/XptI+bx4OSTLlVwoBM6sqHjPkrmrzoK882pGUXGuW
	dAj8S7TIoPVB81ZIFpsJKopcYaYz++gkNxXkBowvuMiwu8jct7VoG+K+0LhQcBKAhQaELaa+D4l
	l41x271SzXVmC5pVxWnsqrCEHlByz3R61IiD+UwVOaQNpZ3bRiKJmMs8ectg3b08yh4N65mvJZg
	WFx6VeTjYHV7igKPF1vSPW4Noiy5UYFn0Oc/cKPc8ZImgswQvq/Q6UP2cHpjXNXYfOVnXoLXyIo
	bxZ/85zpHvPXw6/g1w2LSCBXG1QHvxAQQZcPluWxUqNT7/HItpT/7kFjLRRtE064CCaW6g//JJj
	+0gZsto93ENcQv5qZQWazyinjvfjzRByFfxI782nc86mtkIbvhmQ1Sw4BuRNEgeg8+D8o3AmTch
	mz76y/UTPeCoAbwQ8=
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046948b3a.17.1797591115537;
        Fri, 18 Dec 2026 02:51:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046921b3a.17.1797591114848;
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:16 +0530
Subject: [PATCH 4/8] clk: qcom: camcc-nord: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-4-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX5TG8bcEvNQWC
 sGnKiyjYBUhnWQKH1/pOnhNCXXjKL1/jAKPFmEXgpOg7yCBzLi1NrBhEY8r0Dvb6sTFIoSa1hNK
 CnnMjzqTayV1Y4VdIt+XDpGwA2x7dGbOygO8Vo7Z+ar75k8C/Jexr454GzbxCdYdzn4ufdDQebf
 R2mNx5eNK9705N0LNq4JNZiH0gkBlfBYrfiOxVV3juCuIXDDbqG0oL7wjLxJ7lDsEcfa1Vow9Wy
 0TZFuMQeZOzjQBSYAdWdNYU8GhIVEDYF4LgoCkYLh4UfBTzub+9EmzzVWTdhUUUmtlHkVlqSj85
 RrcasL/E9a6OE2kmnYOo5JRfg9cv5UvdQClF1zVl/lEQ53mC1fe19XbtQ8Bfc8guY6Hk2m4VJQu
 WajPx2Voj0luUYhw56tJdqL9S42heJXg92siJfD8uNnnnYZ08FH8bZs0Sgkyvl+bk2EwGY1kz2A
 uzEBv6QrjH+zpq8ddyA==
X-Proofpoint-ORIG-GUID: -ZLcWBFFnIMQjuW3nURqXlRjzaz7PlX0
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25104c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX3BHGUorG/iBW
 AlDxtaISoCDnrOv5mIpI+eb846to96/7Ehh+HpUAxx32eD8L1C8tbR66MYKayGgPPlQtc51VmoL
 rwcgNWyA9yADh4ogC2rWkXy8r5h6WNY=
X-Proofpoint-GUID: -ZLcWBFFnIMQjuW3nURqXlRjzaz7PlX0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-nord.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-nord.c b/drivers/clk/qcom/camcc-nord.c
index 1c1314340b92f03af442b82a6402e442f1550a2c..abca8199d6c326c76cc2386c674e67caf7a3eab1 100644
--- a/drivers/clk/qcom/camcc-nord.c
+++ b/drivers/clk/qcom/camcc-nord.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2641,6 +2645,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ife_0_gdsc = {

-- 
2.56.1

