Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300585;
	b=yPw4D1z++pPmraMVgyJrGnP+nEBYDSlxteMxLZLqnuXhmLUwmI3K/2J0E85nBuJkorMD
	 sap4DjTVQG/vpq3ttyk1tCRFzxTgvkaa1Vjy2xbUO4j3yfMJmcaoQJyASie7eaWoOPJlT
	 PWSfwDTRM+1N/hMlyxxn18d0roCzcdfpXBAy82aLDaO1xg0owz8S1ZSz0vN1wPbChYe3O
	 A+3tDajStykXoVhi6CjL5EaIp30Hzpgc2v3U6EiQBohm24x3cSJnl9PEABNMPBwfx7ui1
	 w3K5pJtNRZ6RAtCbQSL1eNsZVObjUmR86UuKJZCpq9la42P64ipNa+OjX1P/e/sotUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
	b=TQbVOdbweto/B8EbU82as1zbv0HPz5vuETYsMQbykjnY1Nv1ohtSU56vwrZn3yqTwuoE
	 AmPlw7QhRcDtGUA+NnUE3W72TZWXm22Lns2Iqk4SFRFbRh9dvapZIQSBvCX83YMl6KAjD
	 h6jFN124ioHE5HHl+V2HZPYQv8riBW62D4dfhjiwZV1oHL912ObnFO6YVYP7hPR6ilYnh
	 XViu5C02lV3igjF1UJkZLy84arFHfBMeT7QB+I9tMWr+fwnkKwFlCfMykqwo3YdDF4vT7
	 o8k3bTM9LhWAZB+VB7eUTkekpDSXun3RVBoMUyXEri3Ycz7RfSL0URQYAfYtbu7HvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9997A606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9997A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGXeH3073251
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:23:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=; b=Utd9j4wb1fgX3iZu
	LlfXbRbveH3aPx8C2ED1xb360TykZ9aHXngUOhM2efs+Ah6c3voyApTz5V22CodI
	eqputHW2LwxMRROFnz0bPAq4haXnLwbQPDlS6FAEoyISKdSHP5Lbz9ZxgXSJpo9s
	K6agTZvoVElQuzcDYceDBEpLV6ziOQBa1L/m4BC5dnMP+rRFkQPGjhCvjhJAdM1E
	dEn/P0QeitesjuO5+z0b/tQNT3DvcSkn3jRny7HF1PyohR/GHIwJwqY65Kj4ZQVx
	uQ8vxxu60T3AagSK3nX8Eiyz9UF1z2tu2M0VG1F/v+YbIGefOgiiNyRcUq5+xu45
	xLcmag==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41e37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:23:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso6148038a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300583; x=1796905383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=WbwMr3sss9+fGuT/f1SemSQYIDfeCEzIlSlIkgzsgkGE7K6xQwwUJQkGvnwY7jgY4q
         L0+2LchpdMkNyrd2dQlHfw6CmTdR/S54cudR84TN3ylLBpAC36OftvaVM5GUpGDZRUKD
         ipmnhZdwa1Ln3TtwnrquWX5EsUtxRlWkmFzYJKDM16p8kCuzKgM55VWVpLobfJkzOmEF
         lCdLla6h2n/xHZL+2sgIBsodlZZF4QFj/ER8ldE5XIqiHSffbCFIljcFwxbunsp2ZKas
         4AJCDV+ts1EDXj8uDag96uTG1jWJM1+HJX44KAHB/aAIpvk48P4gc9c9XaK2O+8Hi3lW
         gk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300583; x=1796905383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=rRvoxdWsjB1tzk3oy2qVcxjGetkE+RAdjtnViChMow+ONQjjYSpQhrdDN1nYeduKwX
         IGUDyWs+mdMEGTUWXPF9rL/Ov2o217F1qdiWK/us7gXWaFCI9Ugu26FeWxao2wERYTEk
         Gx+QFseuICg/cGo1EuODtjCEk5Gh/QV10biAgJILa8yMUp9+6bxdeYXiC4a8tP/56BSd
         9o8ywtyS1AJCEU/BeNApLmuW92k2W1Ny1thcClELfAZ5Hab2wYCOsd8m+Ua9HIeoOfKE
         ddLGJtA1HDX+RuxIAWj/+bLSpBpHrywltst93DJ3vVdRp97d62LN5lJ6EgrUwTJQ5/1p
         N5zw==
X-Forwarded-Encrypted: i=1; AL+hErG/VJYCvxOwp+z9w+0P6y0x6E2IWpOkb1IZQnJdhrm+RD0JeskHiu8uZqhZQnXsdMzylLNGI9Dsj6hKtiyz@vger.kernel.org
X-Gm-Message-State: APuU4Z9e5txfyBvGZzn4BteJWHVznbDcTIuEOfrUT83CJfclqNOg5lzE
	7+CBDo9jOQCm+7tTVcVtRFvIttyLMBuQhQn3++D5bRwsGMiJvHn3wOhQmPVf8WvCLsMvYs20bmN
	GLLHpzDMklm+2F0qWHMY1Dtrh5mnJoBbjDrgxucpOvai+4hqYzWHT1c8MBH4+qbVRGz4s
X-Gm-Gg: AZFdTZf2/+PiUrWeA619CBy++IWkvdgASY8RFp5BIUhfMYimH5TtmQlPIO8oakznuca
	YAJa8VvskyPefhmgevmUTBKnzkPoiqCLBG1nvvNIKc0LZuHof1Ee29pEhYxXng5KwC+gSfZ+2dK
	69D58KxEvv2x89lmBLlP2NgXWvJNO+12VJGp4u10WIPUTInsq1/oQxhAMf61BENjp9mNXDFm99Z
	kI6vfBhhkrDUnT7JNiWTXMlsn8dfLwr0DbARyBzipwXMHVPrrxum7tD4+nLQ8PVizrRcbdJYVFZ
	mlQwmMcS9iFZSA5lHxsRy4PExAAPEqs/hocrJco3K06pkWz21muE8+Dcbb2Fc0mmhrG9tOSx3tO
	pPxxw5bgVmC3LvCSpIMW4fq8YT1PUf2sYgbgmWW3uXruhlViNbMIBR6wek0aMDi8sSC6MRs3uJe
	96gTzV8w==
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880214a91.45.1796300583045;
        Thu, 03 Dec 2026 04:23:03 -0800 (PST)
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880192a91.45.1796300582623;
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:24 +0530
Subject: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115f27 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX4ZDF0vlOvgxS
 WXi8gyr1dVbxFLPJCOqTSs5+LOZkM0Fer4rc9gvlZJz+FJUoUlqEsT6pIdwt7vjh+rsxxy+kzeN
 poLb6NSXvr7WaYU3iRHeHDuOOy7MObmLFfilomNnB8f5OC2BM8nd8qULTZo0l9D57rVr7cGkY0z
 uxiPWTI6HjG5Gf7AjUxGMWJhleHKyDlUOsDNnNUMbvD2Dj08cl2Y6HtZ2jyf0Uxruqy5ItUS/Wl
 3S5FjqwffEOhdaAO3JiYkHuKcao5f4Mks53YUPNbZzFPz7781+7aLujMzzqjQMam5/V2ZTfbiiK
 N2oHQdK3FawgUoshELO4BLEvGiahddLW2c9O45jK1L41xGsRemIAyF1InciU0r4FfIfszcPcPqw
 MfJiOl5NCa5NeRlNPUl6jF1TTFKEXnEoYHpUTUx3TyFrQnLCQRdv2AX9vbukFQT++TzASLxsSJv
 SY+4U8j/Dxb4HEvsVwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX9EyC/1ufoqqd
 1vPxZvkL9oG/PCdo3b/7Ac3iQhvcHjK1RfMlU7av2XoX5xFNmc0ycAJrepQjkvfPK/M7+XNOaTw
 ujcULRM8MbySLFk2uV/UEteb3e3ck38=
X-Proofpoint-GUID: 6TPtL5_U-_m5LiqAqHZf3QHBvw1z9i2C
X-Proofpoint-ORIG-GUID: 6TPtL5_U-_m5LiqAqHZf3QHBvw1z9i2C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..beeaa6708206 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		qcom_ice_disable_clocks(ice);
+		return err;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

