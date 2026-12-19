Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678852;
	b=C7zLKxN+uxLaMB1hhD2Xwi2Jz3oFBC/2l3wWN8JvCPdW/9uDpwfoZCm5MQxcYUNwDflI
	 kLDTQuqWK4M4HrJlWSvmnxFh3F1DjyHPkUmK8Hi7Tsj9q/jNa3mIl71wFBm+lRE3EaBuW
	 ft2I8GrjPiuxsEhhZtvxolwXUZebbgFakCUHlj0DXYV0nJ1Ydfzl5KJ35D40wjWQlnHur
	 nP3uOBaBLKijqsbzJwGnYBr+PtEaLFMJUqX7lxWMPWhKtcwBxpIsEDgKynwYTbO5o9Hhk
	 hW+Va4aFvUciPio5yXKO8bh2vttVNVZh5IGSajxTq1O+EM44kZR5wPGdnusSpt20jjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678852;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
	b=BUaeL8ClsT41VCARo8/hc/PEVFMU9VLLz7NSjOmJ7cQe+pBtBObgr39G8dxKtP016DWc
	 qDb4YSJQJaUA0T07S1e+yW86wa39G3j9IJdButhrnc4ux1YsMTQkx1Peq16+EvhFFIay1
	 7rfATyA7rG9BYG5uiPSYiv4xn01a3abC9YoagRYQyoA4OpUg5VZdC/v3RTeAm9QAY4K1f
	 i16mRQnsNS6vmTM9r554Um+FrIOIdzFEHvxdxpgH8m8pnloc9fULGmgofsgJ6YOpTD8nu
	 EfWSeLJNrBXppA2Af0njofvitMGhRpLg/RBZtTpuNIvm+CLs0Dh7YgWRG8yX1Zz6OhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQYf8NuZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bd4sMhrH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3BF606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3BF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQYf8NuZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bd4sMhrH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u8hA2132633
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=; b=MQYf8NuZZb7fX/s7
	WThlIrb5zByK0aoS9kStMw9u36uZEiQ2q+ffzPepnWiu4ITnUh/5Ck6sJ5S6p8ey
	CyTGLi3BGGhalr9/2Q4vhVQGoXMC7Axhepih615BP0I/7xU8utaKe5Mn9PRyK9Kr
	WXIQ1m9AKlXsTqVXzxLIVzekm03qqOTqzfWoHhxJAjVk5aFYCOkuhWq9FhiCElAW
	t8HF1VtfZ+R1saPPBTX9OevMfg0yMNGY5oBvUT33OTac8Q7F0zS8y5Rk9dPbbX3e
	LEVOWBBCjmtY74mMweUefGvZafaNSdT0VGer4SbdbiJlJguJ8aVbjGyE4oZ7Ml4o
	pUV1CQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns63x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so56428585a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678850; x=1798283650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
        b=Bd4sMhrHct4ZB0f/VzSdFJRdNnBto2tBsYYmpus8IOpghtJdtwjGsO9Fdvyre7Eucs
         jSwOoWs2n+GkvEAYBST7pTmO7z5zrsGEFlxEAg0hlX1jEWxmr5eepxvaUegmS578iO8l
         SoW1f7Vk67g3GMYWf/1IGusD/GFfmTU7vHZEVbobMO7eCBtWJAQQb/rVd6GDej/SgsbY
         gHyJzljkBwS1BCL3N2afbMGs3BoSeb7udWS/UgBcWoRV+iaZyYzizYSjPiytdC+xyOIS
         pPAn3oc57soA54gZbrsjWe68XbUGugVG1KtC4pBaekbflkUAQzg5tugzyhGXbZM8Q8vt
         Ut4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678850; x=1798283650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSxwTbRrB8Wu3TuqSHVPIadN4g1cCxb7oOyXiddr/k4=;
        b=xKWy1UKGyJE5WejZyn1ZnNbwWlUJRLWUv8ToJBByfCzFrxZzF+cqlBq25B1PGfOr3N
         nhWrrr57xXysTrhjetD2wSDx8fBY+VutGONY1VqHaQ9Cmgf74WhdMvHzAIp5/wYL7TM4
         w1B3rUwNQMkigXjbNDCHy0sUA0IRZ/r5gU8SCyseHCmJcod/V8j1vPFmd09HouecPcnA
         AQ38w5tTwHcuArrtgceywRxcqwmXFpzTSw1akXxv5yvqwpLq+br2v6HwYdR39pIqhpBQ
         Ugb/wLO3ChcLKnIhkTEPK4WTOf8Mpyc0Iva5WgD8XaalSQxjVZFLgaB7OlGhf4GN167k
         rpng==
X-Gm-Message-State: AB4q+uEaneLMsMweR7bbUmVmC8j0iAriQ2e1fZOjq2bA0k8ew28hRrgP
	qR82iJ/ZM6HRgICwDdu8oEelAVmu1KeKSzkTwqVRL04UN8glUV1mHeZyxiZWkLrcGReA9nTpbHj
	ci5tWz1ot5ET02EdOvqvl9OJAqoQ3sxapZvAB6Nvg8FjXnCfAZ6tD8f+DWL1yKX7Gbx4w
X-Gm-Gg: AZFdTZdubEnMdIeVr5LiW33AY6/wRHffLZwOSPcOCXmkPQhF5C4Aohtm6+Edj2U07Do
	6xOeI8YkYi6SEjZGnMBH6/nQ3lpb0Lli0bBFZTHLuupVVpsHxiJkYCBX2aDqaWaXG8Fmud4brxu
	+FqXTLzA9xRWCUCdhVqnYTF/z0anCa57+awOMhQx4o65YswwFjPTeimN2P5gWBBXhtehb9S/Zst
	i9HBDu/1YcAKPFCXc2FqEwGezL3HKMqPpkdNRfZPw0NisYnsCUhb8J9Huy9q9AYZ7LKwGEAH7dI
	WY5gOiiyWHpIVGA8tGmIyA6spqz5hsrn3Y0l7RLxnOoXMpnLJPrLpXLybCpzcGTPFVQFIzlOIts
	+ee2JqZKZUapE1SVUDqVuy1dMJRkZVvM1JaJuIAEeVYR8mM5JDZ9FfdOfecEGp54YKS7EPi5nDr
	Mw1SqP9F72POSZoPhxcu/diYC8J9rCUkawMcwxIARmEBPU6z4rCd5ffiEGMQII0sh0kZeaXhvk
X-Received: by 2002:a05:620a:4002:b0:93f:dea:3b7e with SMTP id af79cd13be357-9520aaeb457mr142197485a.24.1797678850085;
        Sat, 19 Dec 2026 03:14:10 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:dea:3b7e with SMTP id af79cd13be357-9520aaeb457mr142193985a.24.1797678849599;
        Sat, 19 Dec 2026 03:14:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:57 +0200
Subject: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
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
Message-Id: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BHli3gV2BYg6fuSfAN9ZnQi6/DtLbcjHrZrth73omm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb2EToLQOHBog+LjDF4vUzfUGHXSkogked7G
 WuuTHcjX/qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9gAKCRCLPIo+Aiko
 1df9CACPO4iRFd8xH3sL9qyN06J/Y8B6i8EzeOWdTI3GNv2sVpDDjh6FjoZ+om6WcGKh+P9fuKS
 cUvK/Jfb+2kwcaAF8nHm6A8syxtT96dFZpJhmaPvcs0CU4uDosZH3Xsm4k0q+RaStBegg0Qyhbn
 KbFlhCU+fGMG6RgxjLwtTmnT2Kstq+W1vk1Mng1BPPiR4EbIq4jul1YwKPJQo3CW7SY+KCFPv4O
 1edney7oRjLowdu60gz0RiyfvYkOODP4aLNpnRciJUhLr63q02//vAGSvR1uXqziwomBG4nbUAP
 VilMjSG2gFEoWX+s5dgzAS7QYg8zuULuWIh1oboGJ8I6aIrH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b266702 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SgI9Mf51cyG_VQ7WTz0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 0JiOEJnjyVHjDQkztAW0EEcZ6I40a5hT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXxnt5NnxlhntR
 o+rwdliITF1hwHAtij5TUEONBePWNApfn0rMVLWFoFtnr8D7Vhe5008J33JbHB7O7Y1JHyQ/4pt
 SRx93yIYX/+8W7FIkER5IyoBvDxvDPzUn46mQDkcXcsGq2nBRouVnpe8cgh6NstwwnbtUnHKBwv
 MnexwwscwwXOR1ba76WkuHv19bY/8uQOrGkJvkQA6bBQ+ckd41BsVo5jGnsf7puM6ovDXPOpswM
 jbV0Q1iVQ03mrTOFtG7yIiaNY9XKFjXhym/j64m82Kz0v7KBMHW54oiNmkSmm1LBWAoMBidNMVn
 HwQ8KYzSGHoCjDx9iHZ/B1OCFIau1fnjsfCHUU3mjFEZ57ROZfPuE8atp6oAu8wyemJQcyZAK+C
 pTHSjN2LpgI5qjaodmV86HcT6ZzVJ2UC42TM+ItaLeXYpvjoceTv6k7WnlwdwMr72IUHZhWaDGp
 vYNaH9RFn+mDsW2+5aQ==
X-Proofpoint-ORIG-GUID: 0JiOEJnjyVHjDQkztAW0EEcZ6I40a5hT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwDHB0wgzz8I2
 bFmQeMCUFz4gvCJirqiv6bJb2Ichd1DrNpQlwYd3sG69yTXXunsYFwX9s8b2Fs0PPYrJUhJhIao
 RzfwtsP8kyiUHkiV+S2o3Ha4ZhdEQC0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
That floor is not merely low, it is a regression against the vote the
driver has already made: venus_runtime_resume() requests
kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
called from vdec_start_capture() just before decoding starts - drops the
"video-mem" path back to a twentieth of that, where it stays for the
whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.

Add a decoder bandwidth table.  The values were computed by running the
downstream msm-vidc-ddr dynamic bus governor
(drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
msm-3.18 vendor tree, which is the tree matching this SoC) over the
operating points below.  Two adjustments were made for upstream: the
model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
and the DPB/OPB split was described as the driver actually configures it
- a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
below.  As a cross-check the same harness reproduces the 1920x1088 rows
of the existing sdm845 table to within 2%.  Like downstream, which clamps
every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
above 3388000 are capped at that maximum.

No encoder table is added: the governor's encoder model does not produce
usable numbers at 4K with the VMEM size set to zero, and an absent table
leaves encoding exactly as it behaves today.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..3a7e27597338 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
 	{  108000,  75000000 },	/* 720p @ 30 */
 };
 
+static const struct bw_tbl msm8996_bw_table_dec[] = {
+	{ 2073600, 3388000, 0, 3388000, 0 },	/* 4096x2160@60 */
+	{ 1036800, 2711000, 0, 3388000, 0 },	/* 4096x2160@30 */
+	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
+	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
+};
+
 static const struct reg_val msm8996_reg_preset[] = {
 	{ 0x80010, 0xffffffff },
 	{ 0x80018, 0x00001556 },
@@ -809,6 +816,8 @@ static const struct reg_val msm8996_reg_preset[] = {
 static const struct venus_resources msm8996_res = {
 	.freq_tbl = msm8996_freq_table,
 	.freq_tbl_size = ARRAY_SIZE(msm8996_freq_table),
+	.bw_tbl_dec = msm8996_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(msm8996_bw_table_dec),
 	.reg_tbl = msm8996_reg_preset,
 	.reg_tbl_size = ARRAY_SIZE(msm8996_reg_preset),
 	.clks = {"core", "iface", "bus", "mbus" },

-- 
2.47.3

