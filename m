Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205660;
	b=uvkd6bwYDacE/PN9xnV8hJtJSPXKFB5sZu2yMTajsLkOsbHH0163Q94zTcX6LN60lw6q
	 FTJq6MZ+C56+KtuV1uEdenwdJWnILUWdL2EhrRM27akUeonEU79iL8Luro0oDTyEKvUTP
	 lcTwkNV9jIH7viPum05mNNUq6OARjpIkNs9j38atwNRQ18Pt4BxCtS8tH2H7Eh1z7ATz+
	 nb/a1Wl7eEtLOKewbBrCtJ0Bt7DdOZeGzf/Ej34Vq8E+kYLdByR7rY/u7dTAveVSFWAFi
	 6ysYUfxvcKNl4g2F9ViSrtP+4WAB9R8JEg32vtZ1XGxqaU/lJe1IYTGWK7MwyY3cG5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
	b=a5EkL9LeBd5WekviWB9KJ83xTwQ4DKPqkmJOlCzGOW5WTTzuBttrBDtuRxsS8EPqXoah
	 /THdLprUvAjfKhkxp0WBg4kOzpZbc7RHa3Yzd1lMuceYuIjdfH6nsJdyvjJgPcWyrOz0I
	 GHbxkUbN9okG6HVLCL55ujRxMHNng3I55L18dzXzaAAesDtFDcLxsWoS4Huvv1EQ3XJMP
	 AMnkZLxX9dLZknrad2EA0axaFrb+RpokhwyAB1/7GIuwcGc2Q8bvAspDMIuIJPI0FA9Lf
	 YTknKEExJG16Scl9i0MpwPMN9yO5ktS15LY3e7aWHgKDacZMYxSARbbKILDGlq11uxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D524606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D524606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9PS018878
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0ax2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so243655561cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205658; x=1796810458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=fXVQaR52FnXqh/jGfQX3jLO1iE01soBx/XuyJtasDZpC8SdWfzruku800gjOpRrgLG
         mKEjdOuAW8UFwrcUGLnjXjN9uuIzJD2hMgd4zyfN36Q69hVXOddA4BQRlf9NdD8WqwVS
         adSn4jjf1lcW1LsO6jttL+/MmsaXGVBoHuy0Cxyg4N3pozgmuPuSIKp1RjeEgfT6URMi
         FeovzHe8kH6jwgtksGfaiyXftOU84dz0VQYKMMWVU6RLzJ0iJ6FjWV/PtUhEyuwL/vUA
         eBj5yel9LElhIyWHpX2aqDY/iOC1/jtZC9Wngj7dHClEBzyhHHn7VB9aoDxhs4Oj5Eyf
         q7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205658; x=1796810458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=hg9cwMjvWTZpujEZ9PJSfYutQwsNnNdS5OIgqtMctVo7BfjpUdYgbz3Qz/SZDHlsL8
         etdx0biEoLRC4didPVU6NIeMX0XcuiEFfAK8TLEMPBCRQV55nMjxTMJjjuUDoATOX71P
         VtL/Gzp18pN/bYQgjEei7JivyPcJnwM21Cfs+k6kqjqhLm7oYuzf7KukqnM6VNFVwIcS
         VIuVlFEKPRYHeW8SpkMmG94htytee0N5FQ0+7tQPgqD7Te9ss/LERW5e7TO5+Zk0bs1E
         jDW5PRwSHAbFPCrHuubrO07zY4eR+gKFgrcGxJPJjcHCarmsB6SOyxpZhtUqTa/iKo1A
         eytg==
X-Forwarded-Encrypted: i=1; AL+hErEl4hUQgLJ3146KCiCFzHz5+uMaRFmP46snY2SPfPU9r+BX2INS3H5P/svq6OrgJb8r1cpkUuM14BF67wQM@vger.kernel.org
X-Gm-Message-State: APuU4Z/m7Fbm8P7hX+A1i0AOnNzXY1zMoySO24IgcITHVUQJ9PUK27CY
	zuIJUyp2Fp143+t2fM9u42FYOcw7d5EVUlMMqgD5AMo0xBQtWDAYBOIV38jkjQgIlm42dF2oqxj
	UbFSrjbSGKpwGSYZd8xSSFm62R/zRuMFvxRth+1gKN+muBOC4EGT7HmAFx3rAbPMZDzza
X-Gm-Gg: AZFdTZfA09rOuIjzyQvC4I0kT6NQaESyAHYRO/2j35I8RWWMLhvHG0ixBI4Ge2q8wko
	7Q7C+I+sZ9uo2Tsnh92b1wQBsH11Cs5of09HOy9ptidDQAj1XQHas1mV1ceo5uMBvUXwWWqeKUo
	ShFKVXh+Lu4IC49RfEqhH+w3esVgYMHEY/IIpp7RcdwphxPdKdSdpPZkmt1NJ1d4FNFmTsuC0bH
	y24cr6PAdD6uGC22NysA24MRSaGvIFcpVg/VydeHu9/JcPLhIwbmACa54k+jDhyUWoHqGjG2HIx
	ycpJ9EgscDnWS3sav6CK0Ndz15dKF9k9tfPPmFajSlxl/Xxo/iuqNK9D3JyKgl9uFlHUzLbY/pb
	PZkB3g0HCy9pMarZ3R/WOQ17ld+DfbiJlsqM7qV7Q3KbSilGFU1dv+5b4w+2n3BB7uKyn7GC6UK
	5x8ggzqAd/t62OCoDIG/M1mJrb91TMpT9EAzbyo6YtIA==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199781cf.76.1796205658236;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4sM7ki+Dt/lv
 BT6rQZP/pfroo4FXmRtLFMEYU63SnXL0liMPK7BOVpybBCyAMfoZVv+acCeFuylK4RmwOhs0Jmn
 FriHUyhmTVy8qDcKQb4V2kFPwy24sz3K6V4MDXuKLX0vTD0xbb11mEQc9uAgt+F99gV3Sb6VHb5
 kxMhElId9zsNCXS/34b2jddhstWGEs5XD4OSXU1b2IiunAk9+VMVbqJTNTIk8hj033J7fD3p5G4
 HWjtkOBoRuuQZxny1N/bI3H1x+On3NjdZUvKdmULEUn0+D+3X+klw9qGkh3LSMN4JXfIMxWXWyY
 gVT9FyE64+IBunilDZx9i+0NnHBBacWYWYPJkcNoylGsJ97C/Iv4eY94bTpDVPzNMU5hL0z40En
 JQsQ1X2ntQJ89cEHsTSh2DSaF/e+WzxzrnyY4IBiQdJ+SFlHbUgCzO4YGOSadObT0f2zImIzdkb
 8hEo1TnbG7ufJ5AnQcw==
X-Proofpoint-GUID: Y1QmWYXCLa37dUBMJlgcOS1SaFVGHrz2
X-Proofpoint-ORIG-GUID: Y1QmWYXCLa37dUBMJlgcOS1SaFVGHrz2
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec5b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXygYyc9iMI/AQ
 z+8X5ivIx58cWwMKl2x8B9quhTP1XCvgdrn0w6kN7CaI/0fkDvYzOsqwMhmBGB2yrYgtPgw6G5L
 cYzsb3LeuSzhlX0C8mKnLltzsreUHnM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1

