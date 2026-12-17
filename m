Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514556;
	b=oApuwSY1uOTaipc1WMweNnuNRUoMRM1VY7QMufkRCn87H53DcFTJk0j6Yc8NiQVqpCW6
	 cHwAMrtn9GLiLP62fUXRi2fansdhqt7jl/m6P1hrQ+oQfzUF83ugIp1zOOWX7tYE9Vjdv
	 9WYFcxm6Bif6xuzHD/rntf7RfzbG3YTZ4FctJ05HTNLKO/GwCb8yh3HzDD0TFhobYWK/d
	 ha8cDvyqqXHiDE+bx9S+diYa9JgtqfMj01pWxoyUvKbslWl4Filj7Z4icNqSuf9Bwd9OV
	 HqG5piKa7PNYCui+7xRpAEUjtuvsMw6e9Ug6ZrxZ+gwpeCY118hOdeYZgzRBv5+UueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
	b=ioMRjYCtOaEM+LUMCozQTcGvOXT+vFQEtTeVerpa4qjDTgJx5598Wdb4t7u/LPwPazok
	 Y6emGendxR6i9kyI7G8xBtV6mSsN9WC3cXfG+WubjdMtuG3viK94M1KrqwLjSU79PkhCB
	 8YqjqbGRVmAhy4jI+BF6zh+/I4d/7hgxnqymQ0Ikzyzr6M8zyd65lXmki1kByV5SkZXPH
	 Obx28/eUWOPShQ5IfrWRgpCj2UycWsmluhAnGi7dBXbqcXsfbF0ooVP/k3A2PMyUuZu92
	 X1aRaeS8V57Aa2xvaYNFvcrdIp+qIVPQQYvRA8FwvAuhHYuDqcnNhiGb5rnzs9Xafsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070FF606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTSu109753
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=; b=PQ8rTjhNxbjWJ2o/
	SQ+An0AOCB5rbQSgJqLNa+bIX4DeCK1CCZXdOm80Yzq02j/5gU2OJV1nofdxO//p
	sLHWF4hL28h3+a7cEU1AZ8H24imYW3XhhSCv0zhRkUMbAaxQQvn6KEVSCj6dV4y8
	BCLsB7esD1UFBMbYwF/07QkurLrihJkQpHTFSMASioOYmc/SAwe6RhTsiTNPZSUJ
	aIQVq+t5f4WALwPmJJFyISKdq8PZ3TBlZJANcXOnkti81WWE+jxID6SqU6biW/Az
	kkgfrzKz9frnCz9WZXhezV38BK9kpDMxnBcqRJ/iwWGPohDkQfsXDjEB3dlvjohT
	4AfJpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0k5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso187803485a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514554; x=1798119354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=RLFb5M1UK1PszE5/LIzau6Wsz38/fCGjc/d2rVR8Sj73b6POnW1vnkKEXtUrMZzcOR
         RitQoedMBh6U1xFJPmnnN0IeMcZtwVP4ycOjrhpm84dro9yWgeT8i+FlhI69cjtxfxSo
         tcNt/gG/OMPbG03DcscrFQBKSgGFofGqGf+cqUfQVWr05+gyLfGHzA0Hw8O3C1+m0d14
         h07Ou34C036CloyytT6y7hXzTBp1NUHxjkzUL6U3uCXctY55vBpgapycti6l3CImFftc
         Nl1angP+G1cvt2Ukv9rgm1K8XK1oFBkZK8kZmRIPTdaLR5qHx5GrwA0aVXDeyHXCYcIp
         A9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514554; x=1798119354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=h+lRHND2dyxfEtXni+tpNLsQgufHhVDwy9Wr9qTiOIO2j4GZgGDK7C6X6zvzwohxpw
         agOZ4/HNqqU2p0HIYnumu+KF3P5GGiUHIX4BRTVN8WGY44tG2oDDpRx7FGHWlaSXpinB
         Yxg3PU5SJ8u4Bj2zfOWSAcanSbi3h/SrGA6LD3wrw1lA4njPZGTk4mquWWy9Cg0L543k
         EcORP1BpUPF3+jQa+ZPA4jjE5hdA1ZHe/PIxzC4uuVQVfHTvjP2VPQhc5T8F+84htj/0
         mkn04ockGtLkRMHaym/91CDSoBggfszL1g6UQduuDVvaKe8NkUoa4GXmljjOuYozRAKE
         3dzA==
X-Gm-Message-State: AB4q+uHUv8kN/DYhpW+CrqJCN+wNh/dmtnp/AODuPtTYtUTjOQQqUA80
	1FyujvB70tTnayICkS8/uHc65zR7nqjNBCiLUPDdHS7DLC7kcP1AsKG3I0oZ7dm9chPaLDtdXen
	3TOtWF9j+e61Jyd/T9fAM4tbmFxOldYMpWQzvy/T0RVec7r0d7WoQQN3MlDsz3aQUj2eh
X-Gm-Gg: AZFdTZdF2XFF5Vi2wQvLlx0MEXhztXe8e2tSpEZiLoOUyl7pnEPzadwhRLmiGGviRcQ
	KU6ZIRMZ2K+kHs98ynZj6pF4I44vRZZNqrBuBnEAnFY1bawnF2E91Llz0LQq+FM1pzbYO1SPsD1
	Ze1lT5kGYLZ/rknC48T3dYu7yygCVW6mmwLQshe4DRRf05mpykX5xy6zQuKwZRc8W/FoOWIHLWB
	TdT922q/XZk3Rw31BD3v8yVFIzExhZ9NCNabEMmcDhlF5TUPs02xFTCSXf14iKnrdjwrptEIsc3
	55bMieN+8gfz5JwP9KuDpC2bIYlX673qSE9eW4/NdBs9CxmgB5r7oOAw0K3SftcoNoucQ40mpIs
	kNrXUtzWqKSqcH3uJncDzaMfcnl65lq++sZXfup1YRVgiEf/yJpffR0C/fsmrcYDqwdd6qmsmlA
	1T+jeX9pDVyDJliikEGTvDZdU+2aFVmEf9foMgzrxz4U1//dJZqLgKFLKrON4hAL5KMDZHmKcc
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315523685a.23.1797514554233;
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315517685a.23.1797514553732;
        Thu, 17 Dec 2026 05:35:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:24 +0200
Subject: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1676;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NZLzug1AtdiWzmA+gc6jcl+TbIlN/C7C/+IYeSVHRtI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uurg+zEFE6Pettwgp8FidImxkmnHaP7iogM
 Tf5ZdcyMU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1S/ZCACqPAJOBhLu6gaGCG4owJKbHdb2bbvFmWFJ4PXsFsjyoH2Hbqb5OZupd/hbVPxCRd9udx7
 jLO3Mx2Af8HrmEei93g/24xDCJQvpYyFpCU6ssh/Hn9tSx97nvRD2eN/6813dhoWdEOWAZtO7a6
 /0v/sOneSPKgYlHMxgy4OK4sNuJT2Ro9w/oW3ORDon2vlZpJxNosPI5M08HP3YDTlHFrQIQB5eZ
 oQ2dwXstttjgcfLaEO75+AtUOZYMOnc7ePW4vIHLHN36EBTd6EIgBmtgtt4DT1e9EmGNA0TaiOa
 Is8BUVxae8NX56QYeurJ4OtYHWUHlS1R9h00NU05ujQ7Cutl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: dIyHVU_GvmYVV809xUAcRupnjvGm07ok
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e53a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: dIyHVU_GvmYVV809xUAcRupnjvGm07ok
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX4juW0tuq+5pp
 VnjPz6wlhXydRFEhhwNk+Wrx8QsgEZBXTYeNj4DiZIQwfqXVRuMTlDUXC7eyLUO5CTiyaJFQlxM
 s2OjzapLIB3RTEKyUxVrU1bfFEAhhzzsqGavQknSiqA9wsQYNFTXZge5MCuihcm1p08uhYpVLKi
 gbIBkOtN2c+BO0shBSAL8OmM6BXJZ6ZIZ8xwQe4bXmyZC+ap0y2sDP+mJgAw/xmp4iXXXQkfEsL
 P7AH7bKN7F0QgrgOLZJqqv1x0Kla0Fc5vPOxB5zh88B2s1QAtW5NACb5dFvwfQ6/aCQer0b4E1p
 f3YgYvldWo+5b3ohVfKvdklZl9IhJLRVpn19Wp2Vksrg0VQMYFyOpc+s5J8XbzjjVN2hRQcNTbD
 AcqHbsuLfePZoMEY9TJa2efYVw0N5fQdcLeOzqM+wftDyJQ61NdMzW3lhuRmyTQHzK/VeN3xGkv
 /Wa1h2B4UmqbM9TuI7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX1nfD5W66IrvX
 LXdhU9zKcBPzsAFxN7R7oyUTUQmjVjFdNQq1rbmZ/RqfELpc33PDoAfeM6O5zxT7DMVPzUFIIb/
 YikKke6U0ocLfP7mrZY6S1NuMOvO+e4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053

MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
devm_pm_opp_set_clkname(), so the OPP table stays empty and
dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
clock is taken up to 520 MHz for 4K without anything asking for the
corner that rate needs, and every genpd in the chain reports a
performance state of 0.

Consume an operating-points-v2 table in core_get_v1() so the OPP core can
translate the requested core clock rate into a performance state.  With
the MMSS clock controller made a consumer of the CX rail in the device
tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
a performance state requested on the venus device propagates
VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
MMSS at all.

-ENODEV is tolerated so that platforms without an OPP table in the device
tree keep working unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..9e1b10063fbb 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -343,6 +343,10 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV)
+		return ret;
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 

-- 
2.47.3

