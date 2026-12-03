Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300580;
	b=JDvEe8e9CMP6GhQl4zJFXXvgWubfs09T4Aq0dt0Id5ZHzMCSXsC+Lr8NFVGW8sGOoRU2
	 Tt4mHPqttydh3J//jUtd11J8EqGmjaPWS5iFs5qFhqXPInCsy2m799qMnYUyasLsgYHeB
	 ILh9Zf9Dc7U+3awriBZbXoDKV6SX4clnoOf6txszITYv0oOBEv2+FJn/wagrdG1MtEnZK
	 wDEI+R8epVcvEydOpb38gU/o3TFQpLbUw6vaN/KWBf3QXBcqsC6FyeS6PSYQ3NIe3ITBi
	 ZSxvWFCbc1sGaF0nepVBskFaQ+iClt0Dw9cVyzqUtaqLf9g+gilbxhd6gBsxIHf89Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
	b=VJJsUXQPQ/yGyOT3rjnwB+yZpU0jhSiaju7R7VyZAkxgsQ5MlwI5EOQelf8moUpd8SUj
	 YU7DNbzvJlbyotrUe1iwB21LmF0MTK69wBrTMASXY07xI0KG8rr4lFVYgRX5Iyqx6Uij4
	 eB7swD6ir8gu+ilW0WsgAI3A4WXZ4BIs6M2OGZaYJL2nu3g3Z0wNjxT/zLFzoJq9i3EBd
	 fUZFtFcl2t3TSwFEmAdHmXa6d9Byx9O0aBzSVYzjwwS+hyml9WnWxgOe+j1TqOXBuBwPz
	 vemMN0dAR+SWTmJ6apu/LUnSROxaem/VuxD82Tww6agtHeUIkkz7bydOyY29lXSw0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FpX/+Er/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C4D606A338
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C4D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpX/+Er/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHDKf1091149
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=; b=FpX/+Er/wWIPi11A
	3KIYLfErUKZeuvIsULYkfaoL8Xuc3AlB2K7tq/68jbZEC4PMX/yB4ss6G7pPJGTk
	1178CtrPdEciPxVzPwAXApFnl0PfXQNqgoOt+/M2MBgCQXVYdkg9aVQYzM2hOWVC
	89uOjyMHH+gBwdNE3RXcMsUKLhCX7X6tluxtjIRIfRAfTGwqrLyCTKrKhMEj8QDW
	81XkBnVrV3dYEY0D1oMVEXIxvrXm93jZTB7x6PA9YTZoqYY6QZm7UWv585RKirbA
	D7tUh0P20J3QdYT2WF+Z2fPsAfFCyjR8n54jD29kjFPBhT4+SBe84gTv1ORp4xrf
	1SFAxw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtfkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:22:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso12312801a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300577; x=1796905377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=SbQEmrpxfMfS9AjBhJlttwCBPq0R7d4sMx++ZP9mrEqa8VLG6mUKB0/KxX7hxY1sis
         t7Iig2D0gcKAvoCQ9U7zY+PVueaiW5aFyF+fvpJ7E1Md35tTZ68cItgke7fZOs0nIQim
         D3ykeh/4kj4kgOYDgk3yY/BXfsjWmlVpUlea/n4O6J941TdZL3D5yY4Pd/hhNIYJk2Ij
         CrRwcJVsRI7T8FvfJRXvoxB5hO+pUnrW/kbWl5inS4XUd4SS2hG+ZtIcoKsa4hV9BVdW
         8iYxfHgNT7Z1zBAvQW9cIbH3yIKpMoNj/+Sa9Ll8ATQzjt7IOEeLnSxRJMtCU/hwKd2B
         N8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300577; x=1796905377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=MBvkojh890vuSvTMUFH/HGXznGyJXCSVo2zHGSLcgunqVCXsU+6gGXKgDYMJ8F3nb9
         5CkkhQcRuq7BV1VQn7sasMiceiHuDT2heriigZCHbAo3Q9XrqK+EJW0KAPbgFdxuo/f2
         HxagbD+AwAHtqgLmsOBAsgTKPywFrRQ+VYeXBBsgj11opVU0nRNdKKZHcpGymHkAABXQ
         lymqhzSKMkQ3PHHFVVWsIilQTHokLhOOCgyqudqCuVeQ/B9AQJKkZFMHO1axrdPPjLCj
         O32qbsKs0HNDxNqo1EgApc5qm2KdjllL4GRmHVU6RrRquAnjBbh3IBjn9mWTO1r2alzx
         PjOw==
X-Forwarded-Encrypted: i=1; AL+hErFINfYrRRLM9hl00x9slx6yddPcuhmV3UTsAw5OvbVlRZ/vvQ69ZU3Ir3AO30X0T7ru7eYj1Ctv+93hG4TU@vger.kernel.org
X-Gm-Message-State: APuU4Z9i0IqF0l5KReS//MZZ1lzztqmXYgNz/UoB4pc+BAuwjdUfPAT5
	An99I4aW+O6wgp+5U5s+ixnXKKr4Wr9h//e7YehyXWukwDqtV5zhh51XulvnJ3l2Zf5LWD8SEf6
	xIOr3ZOAoa/RkTeSTexwq6DlomqKIzDI8Quih7nzZ7SKQXBLS25NVb3oJ404XB/nC+y0a
X-Gm-Gg: AZFdTZd7utv067yGVg6Y0Lt7IxSwW3DhnnH2Hm2OMGTUNzdgJJ2VlN30oSyhoztMafz
	vpUVWH4z3D78SklHiJbsTZiqOLWo92EJwI/dnbE9hw5fgQlO6r+FXnnQv05KlLGHobG1y6qVghr
	/QXrL2vq4DBjnp2ik6RSkTbTOEmDlP3NzdDRV+0yJL1F1PWMrJDpVScWc5Tt7jRokHEWLruL3l2
	3Ymyo/yEvKGSoYtIhq5byE5+O1I/H0DQZplqojxSO4ew/Qvz/zBPL3mE4C29qTHdH1ulXnsUrLP
	sNWmDP6vrABkEUYQCwkCKEMZcLSPpAmv5Ko+Q6HSK2gz2cFLFUKWgTiNQ5c2q3yqq+ImMNP8R2j
	iZJK8kwxyGVCng7nvf0pGZjDVUbhIR0oS3VnQ3HEORDgHMqfxTqpRGNwjH0IvA0VGXDXusdZWAp
	d20Kh+Aw==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082622a91.17.1796300577089;
        Thu, 03 Dec 2026 04:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082592a91.17.1796300576574;
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:23 +0530
Subject: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ZabkcZl5tXBAGim75DPTX1nTycVs74jn
X-Proofpoint-GUID: ZabkcZl5tXBAGim75DPTX1nTycVs74jn
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115f22 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3LyMhPHCz/qb
 1S2Wjve92+V4/f8LhBOC2+SGhzd+VJIhXMmqcOAF5KnfCRoZmz/IvCMy0K+MgE3zHyuObhD3oCW
 4/wQuLLnm3QAzmGWwrRrsosJcPHugyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3tNEkK5+528o
 ITknSDdZFKtIuvuIhC+4CJJmjaTegTFE7LYqxCdq+3gVTNZH+yUwuOs3b+66fygSr40Er/Coe+G
 bsOsLVTcNUHVlOOmpjXjh+fthNG9PzGQCUBrhXQUPPeias+5o+mzEPYQjpCAg5YK4uDtk4FMagc
 k+69D2PqEy9PJ9yDrVkUIK4VZ0Q+Q7mUG3OYUR6y56OLtuYGmyyL5n7aqyp/cZtU0k7+cfMPFyC
 RwmCtQ5vspF/uEhk/3012qXIdNL+fIev+dFDGUTbftHC0PUILM61x1ErsqYsRbtYbM6kEvufsPh
 4ujgnPGvQLrW8rGyya2IYKx+avMv1rTnmF4ljXeopxXSi8xI/p5USUoHbLf6f5s5g3zdrucisGP
 C6P69f0Oc6bKN0b6n8Vl+55kkV63oHicRMPheiKYslnpjlF6Bg12PaaloaNW/B1af6g8rifoqOR
 FGHLkrqLa2NkBDsGwaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

