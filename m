Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922500;
	b=oXSB1AtwDA92PJlYM03zzohGG58zKx3sMJbPBZe+AoCKD8rdlsLwN6o0S+vlP7oSi6/u
	 bXueov9Or7U9gEch28WQrq0a45WlrA1TJNZsbunPA1PUALcMyvzEy3Px3fV/+6GzZtkjh
	 Vom3EDcmEn9a9dXZZaG8h8x3C1U70jVgBfB5RT9IayPd5DAWhj2LEB+B4DvRgVWLhEffS
	 VfhhX5WTadGEF9n9mHZprVrifrwGiZvbBc/pc4su52h9McywZAF3M70UuE9eM1zxD0zKC
	 NsdSyxD74DTtjD6pZ/NjGl11FIBw1LQAQeX4GmfcXFUi5vslVCx/k0OzqE3R6FUenOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
	b=SvQ9zC6TizMwdxj3D/uqfVO8FUkAEsCoD+0G/13IXh/qwcH5CLnMzfnGG4P7XjfZq8Dk
	 1ZEVL+4Md5nzoq2PrGEaFn+ecn7DxhSFSePiX5vYwm5PUKXoGimoymEeA5fY61EQ5JmLY
	 8fkb57gVRPW2n/QnMKB9HJMg1APDFo1/3QaIG/2NQUEyJqGl+f71Z90QLvrSsQySs7UWO
	 MYPkkVCsehAboDeA3pJ+7+/N0lssczJycACvvyWNmR3nx0igJHnaGGVvWNV8gMvhdVGsJ
	 1SLKfRZlh3skf2WmnLhGB2YzbGBijcetPnmMKMePRSup2CYUTFR56FZwQIYOiuVCQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C696606A68B
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C696606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VDLG1519583
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=; b=WaRMinJg56QIlxoj
	1cXiG7lYMHZ/3jRrrQDrtKZei6Sf1kdjO2x31i+N3CaXJfZith1ADFQ20iJ2j0nu
	TUOJ18yVknV4ZvBhFL40xjvlyzakzByeWR4Jt5GDvawclXoIdulvG2tzNzK5Mfo/
	inUuyXqB62NZG6y8UhKsEscjFvRJvDyJQ39SNp8deo8HudDIsaBHLmlxyHgdXFNq
	hcLh8/MiBslBDrl2SeHm6M5w+bIZHJSRwjHiFnbG1l+goSy9SJG2yRw+vrYIwK0v
	ID7fv5jZtSziouS0U56nClfys9BVg3GH4ut7q1GaG3XeZlOgVoL8MV1i7DhDpcgg
	ncj1Xg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasjd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f533b196e9so7486635ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922497; x=1798527297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=ECKQDYA71Ce60bkdKdZ7rBHp9Vgv5D+ZIdAcSXNQNjc8DJ1tRalzqSu7b5f9z464t/
         tDvfY4vqowFPazbY2F8FfH+94rA39dx3kOPPWZDc/XkS3hInw27rOp2lEdMP5KumpGD4
         LDR/Z6T5u6PV3vNCHJqBEbvTOxPC4Z7aR4rk6vR0195qVpCVIxYo8c5mNreOUjxRTIfl
         oUwhwBQxhovmAeLJrtnDdBp0K601CkR1rZO0isEbtLlrnDcyxFU4t2YSUuny8fjRM/52
         W47jaIm9Dxg6DQncaVwv31JG2Yzoaad75XEtZkijaKqpUhjdMzgYF67nEAkFp8PN5iXy
         KB3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922497; x=1798527297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=kfNM9ovMWnHm2JG18Ai0F5JAo7pJ8RzuntPvdKcxO5Z1dHkFJ9bcL9PW0yS1VJoTwZ
         +5PU1bc7auJu0PiWvbLDn7R0FlVGEVJS10YIVkH8B6YjArx6AMZLkxajbk/B3za2Robk
         KPzTsRaglC7HIY1Awj49lMuNMCnnO7+6xoN6oUyWpI5CqTg1VE+0EvaQecJn0hmbt17H
         dNx8DMyAyh2OVL0hE68Ldn6eICkXMrigZd7JiW0N03t+VvsxiLx2oyxZEXbRuVT2KzCr
         zvQ6qSC4BBYpeI+UyWiexj0y6eZOsl1xXKJnbfL4uZHm2KSHPESMsmKINAXDfPtJnjif
         mqpA==
X-Forwarded-Encrypted: i=1; AL+hErGrARuWol8zxDjq0i5VLIsu/4a3lXZFmwCtXtol26ptDN+cGItl5ilqmakc0w8HnqEGzuq4S1cSdML5eiTx@vger.kernel.org
X-Gm-Message-State: AB4q+uGB2MSXkVmADjEPAXB6Y1vxkM5DV8TAcTkj+/Vj+z71mRpMSAES
	yHgYKoc4j7lSbYMTXYxuhDDQWV84KY7eczOp2WyDsV8yLUng0p63XjI9i5lgDecZx4bNvHyxwnI
	XsNS0MsqHRSgSun+naGjBcR1LwjI5/zbHypPuahOz8kjgOaehLBI/6eahiTbAZ4mquIVb
X-Gm-Gg: AZFdTZfcFhpRKp8PbL40vkQqV2ZM4sxi9dUp2aO2q/MgcnXTjxrBZimHFL4UL4dAndj
	S17hGB89yphgFClfmDXioXjxKpee8shFRiTdr4juL+FKx+cj+MWrBK+37C8WsM4i/DcemRW215O
	yMNAEl84+00Lb0bnW8zRcZseg5RcHJYuj6tTZtJvgrqpv3zqsEgF6zQ1/OyV7b8xCXdJW/Yq2oi
	2TosjJY8KFBA2Y6vqCqWC/8HICyHoUPZfDYYnC/9PgZGSTJs5ypu04rEDQQtJ6UU41Znqqs+xqd
	rouWYVBeuF3r3WzR6gCiTUt3Wyhj5zrVdzjUULRFHwzaU7LpfPyEMi/7U+0Vory6sGcysFhKrW9
	RkO2zM0iAgWLX+fSM+zTnsrf8hRneKzQraO//MDGpPXEiKa9VCv1ZE89flogPQnL7O2JmTlYGin
	JQKo91Sqzgo0X3oQQ=
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315285ad.28.1797922497500;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315105ad.28.1797922497068;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:56 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:22 +0530
Subject: [PATCH v2 4/5] media: iris: Return the real error when the m2m
 setup in iris_open fails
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-4-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1609;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pcRrX8IcSidne+UKibZbrA+TMhZGjh5hVpMoZ/YVSsI=;
 b=n6oqyiJuUcXztJoynljxIZHZhF5irLZHCfWd3WTj73qPaLUgfdLA6QcHOXfc+XIURd31uDXQB
 reisD25SrkxDdZ2BFMNy4rel5+mvjqNQFtkF0xU4Q9Oaplm+MM0AVWm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1ec2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2KYyYXUhqf+e
 Bm7jZll/LnTAuNLKxroa5xe3a3gtqk1FOn2wlhbtE4ZQ4I5Kft+ao8kTK6VVz9S61QG36aU4SW+
 l+vR33t+g5CXI6aCfIdOf1zPOCBEMuoQlmcFBrN9hyolYz/PmiCL2lJKQlaZuoYawA91IEWPNwN
 zVNZHr46JVgiNydCVx/4/Az28E7D7Y2dDZLhJOJOCzade/QmOMZbj+E7D6OYjO0O8j8Kz18yioh
 4G8nNQR/EW9HYFC/M8ofSKiX6d6YmGBl2YxnblowUjAgRXVy5egRHRg72triVBQqbQLZLanlU0q
 qt1wZE1c7HvUPv9T5e8N/In66ma8JBWFcI/d7n6N9/aLC2da7fCXvpZCjPUYH6/gzef9oWlEUXT
 iEJAOxjSYax9ZelcQKfzuez6BeU3PC8+hn9cXYvVLL5OAojGSPSSbA2fRJD0W7GI9jtvp13bnR3
 UvxmmvM2MRADbl1dNVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4bHudS6m0iKS
 zjocb0aGpEqqzQkxT7oxK/jjZKrKHNbLsV5qS472jDUhCKqntLlOnG8CdhdPK4NYWvq8E5fjn/H
 IhH/PzVXJyXqwXSYgf1xh/GmrVfCR6o=
X-Proofpoint-GUID: JdWdsGt7UWV2R1ct0jiEocWMb3LW42hy
X-Proofpoint-ORIG-GUID: JdWdsGt7UWV2R1ct0jiEocWMb3LW42hy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index c4a311bb522fa..cf44ed80bf9a1 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -204,14 +204,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1

