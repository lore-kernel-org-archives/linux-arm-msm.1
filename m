Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514560;
	b=wdGKtPVkFwuVdPoxkg5sdXO3mRu2lHy4BJ8aMAKEKQvRjudRbwu8BTxhnInuppf5/Jpm
	 hEPawXL3rlUGnhGYzDYKNaIhcNRq7L8YJyVYi1o5UpydRl6bLsTVSelUKtzDVyklmSSgc
	 gsOOi/gTKJwrQ0jEWO9oEqiXNk4yUYMSpPAovdJxYtsVX9mHgUTn06KiKMT4SraAJDcLk
	 SfurXSGkII5acydTfE6QzcoF/D1xumTxI2OFqb4uTikoaZPLeKgt4f18qUyDCXTu+9N3j
	 +t19tqmDB+WC11ovFFvNRoPzSxLsEs1UK+XwiQ9c+DoA52fNCO1Ig3MNK8Zq2twxQYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
	b=AR4axR8WWRfinbPszwg/+mDJnxJnav/E5wfh9cH5d9RmRvSZ58Jz+PrGSvY1DzwV2EV5
	 vK6abZ2PfZWfragaz7VFAyEa1nqPu7M0dMbF3UexT0nD6SzK7KgFVR2wJ9g50XZ/gq3sl
	 FwVL9L6bLDWVf2dXv84UZXtLF+N5EZiN+yKlQnUj+zJK2Y/QKjrnhj02AEGnJY73EAsBP
	 cPjhIuFEurCUw0YYKd/TYGDEmXPPPB6fhi21q6Gcfo2fFTJ1QMXOIGE+WI5dT9Tq/KLJc
	 Q0qTJnauv8ZJHj3B+fmaX24JPzoPWAyOkHwrS6ybprLs8d08KOeCDzPEYofAW0dBrOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A752C606A33F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A752C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQX853295420
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=; b=EVz6z5Wt29rvLnMC
	d5JQsJAK9RhmyaDiOx8kDe98HUsI3FC3z4DgtUPeDcWCtl+/gJVbOuislz4cxsIf
	s6H+nbDB4j2k+/nU5w42omie4bIfGFOyhvRjMYhdmnVz9piAfRJpYNE7/U0eBbx7
	Ipewt47jKCQaWZYpUCN6lZ0Y+ctFB+s3L1rAF6P354ONSh8lnNy2CeRNBk/Pdw7c
	w+IR9s8B8anvMl9rpTZmuqr1RPCCPGhkLBzxObIqCxOeMDyaQvObOZ7FZxmIA7rh
	P2XRDqJ3IVI6ajc8P8YlCOVOa8M/uxwxkiLbjmJFVC6TXmCH5mv/cd0JbZGELzjy
	bmHdWw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso181375085a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514558; x=1798119358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=Fl6pPxQg9h0y2sF3nkGzn/IHtpnic+/vSxhkIYbOH0Z5l9rAz1ebpANqy/E1+9gRbp
         KtcSRife/uFReorM1a4zFHLbyOvV1GhVD575oQKykMI+1WDsdon2CDrQTSRVnDTEbX/q
         KuVQSi8HudBiTEKQoMiVOwv5LNqZAp6EU95B1/QLYFWZVaazoBFg1081Vw/N9xGJ4vw8
         GKeiY6JkuYyck7mcxFqogYo1i+BdMLHgTVBD7mSxS724kWa/TuvC/wTbgRft2cAaoK5q
         3XDomQANXVoP0CyZG2v7H6tz96lNqp4WyUE65dR7vvQV+IyOt87JYC2s47sZnhFK+Om4
         tNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514558; x=1798119358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=npfNd2xzMCXaIqT7Wje1xQoagIbVFsnNYo0SGD5nJRmp5scGLyc+4jsm0AcUfOil+Q
         4JDV+FCXN0t7v8bFpEQ9HSquga4h71nZNDA0aJiIohEJEZtsEe+mq2Px9ANVwMz0b3lN
         HKgnYvfyj6I04kP2CyE9Do6C5dDtXvp0iZwbu7R2112gQCl4YzGL0+gdQ01v21v+rbJ8
         BbYyFbxSkMTZ3q4r/Xhegy7C7dxb/+6DPbi95ZPSI/kVZmZYzqc9Zo25zpweRDme08Nr
         /DaRLnAHYZU8NKIlOZVzg3/UpeqJDWztjAsjslucFxz7nXjEpvzfuqMzu7AViDaFoZgu
         fx2w==
X-Gm-Message-State: AB4q+uGvrEpei4zV4Q1es47QcH2XYXcU1v88loi/PwFX3apvFPci1NRs
	/87QhMkFW5KMiZmhx6hwojZYijaQdAgTf3jH54PfFMym0N+/8b8gpTJjNUJ+/o4jV4JyYD8lYXS
	cNyL18cwH/eehlM5e4oHQs1z+3jUzrqSfjgajyrFpw7qEf2BIeN37lF7OK1XIKiYWFy3Q
X-Gm-Gg: AZFdTZexc5ro/0oZyBNuQ3NDrbGiTgNVEVIQmnkx6ZGeOEF+yBBJCrp5+VOW1spa7os
	H/Wq76YqPNoIKvNyML0iAMYa8/kqrAvtPZL813JUy5+R57eLJ/fVpeKnOM8t+qj8+wDXg0kv/Is
	1RO462QvgqC2Slg/rvYXylyD4Bd9iF17Q9EnF9sOcgP7J//VghD5yHtIigHgoVrRkXSPBsi/ILp
	6A4lYy9Or20gcdS457Zvvi+uBnlo9ShHFJ3PVjjiOpS70ywFAtDoQdNF8vkn3U/GOHLfyFP0pXW
	FZ9GL5g4zWj33qdpKVOm01facpSfCQcsKVfg7FWSj1q8H3RizfRC20xIyz0e26/xJ/QfDPal8Tl
	hP0SC55Vj1h1YTtw1G6rfVHos4M4SnGgdGXOHSIzimLloLCm7YSfD5yYPyv9oKTL7JhpEdHhXBE
	E0yAhWtfNMTuaN2xGuoMzeitvyGIv08vmGH3LP5GqTaB0D0h27fjBhPI2kVtpGVUZS6iOsGvgq
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251843385a.27.1797514558029;
        Thu, 17 Dec 2026 05:35:58 -0800 (PST)
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251836685a.27.1797514557391;
        Thu, 17 Dec 2026 05:35:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:26 +0200
Subject: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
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
Message-Id: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1011;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1Xl0Q1h97SYjFiedyz58MJTC0Efux6Q0Us3AZcSxH3w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UvW7U8Xom83WjWoEHD4jULRI8zQLGY5kh82
 gKSOFalJryJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1f/PB/9ICOJsfhDG3bJ+OmlMwaxfxzXvBOKyM/jnU/uIA9ijOQsVpAiiClepobpRU296oYVZnqo
 TFaeq+TyA6ldGrdYixLLNklmTYSY2dNisuENI+5nz/jnnumDQJl6fs4JQ5u/WY/YwJbVKQ/krUf
 /qW3gV/Zqeyp1PVzd7nXolK3VAVDobCeqlsChOkZ75L0wLhcL0Wp0bMqDg0g+9Gon0hOyyTzeRi
 krGHiyKLISTTvC31lQSjp4ywvaL9Ys/QdqzJIp8G3YKe7aps+zY994gjDFXaAf17Z9zX/Gn5hAE
 riMH3ChBj1G3WPjesS21EaJ77Ou7R2qLuU9hUGgTMMt4x+jX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e53e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=pIabIXUxIEVk_nG1BQEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: a3WRbfgySBXiCUqknpyxlL9oTMuYFEjg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX0npnCYQmbmQ6
 mKoJq24xEsuuzu7fJA6OJv0BkQYANK2m2ij/MDHoRz4zw9xwpJvnLjdevqer1nvgwyWotTzS5Vh
 WNVe4Q6tCyJayfHyqrzXFtj5k5YnysQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXxHgzP/MQBv2Z
 1HWPc6nhRxEB3+msPAv6EcHLlBuJUSV8l0mC02pqeDb2E8NLxv040tZwGu9ax3KTnzOIgtkYxCC
 WHw0H0gVVLGHxYeI/I97d9STFfvJSDxEZSvgDdE79GL4i6WwG+8iF+imUswIDcsKYPJ/djERhth
 v9ta6Aqc1SusOUA0qkkQxdnbXAhmNxNnEzZhVMW+YswqwnQWifCbSCOaVOPR2jpoHkUPEt5YDkm
 2B98/rYh45umDYsCgB76Jab0ns8ezREvJJleOUrb5urY51gAeBa3jTcLoh7te/ZulfqFwbIs4t8
 SHpyAglDXsu/DQCaTjhxlPA2RXqLlg3Jsfp73UgrFL8H7SthclUmIywZtRcV1U3mV7MVNStEETd
 ZuKMc7HyvGIlMTFplsMDQc93APOIl3O/BxzY6sF/0Ez7kKvvyJ8ZK1Z7kpbJ7YhnvZf5weVSMQU
 6RGj1FS+IIYHvAyxhOA==
X-Proofpoint-ORIG-GUID: a3WRbfgySBXiCUqknpyxlL9oTMuYFEjg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

A performance state the video codec asks for travels up from VENUS_GDSC
through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
controller, but the controller does not use runtime PM, so it never
holds that domain itself and the vote does not reach the CX rail.

Enable runtime PM for it, like the newer Qualcomm clock controllers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..518327123515 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -3602,6 +3602,7 @@ static const struct qcom_cc_desc mmcc_msm8996_desc = {
 	.num_gdscs = ARRAY_SIZE(mmcc_msm8996_gdscs),
 	.clk_hws = mmcc_msm8996_hws,
 	.num_clk_hws = ARRAY_SIZE(mmcc_msm8996_hws),
+	.use_rpm = true,
 };
 
 static const struct of_device_id mmcc_msm8996_match_table[] = {

-- 
2.47.3

