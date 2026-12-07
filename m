Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662532;
	b=aGZ6fIELrzq3ubnQHnwVNUkoJSB/jRUztd9FwSHzPhMfH71BethA+wSIqK717hs6l5N1
	 onwhxLx3n9hZu81ukNr5YAZfJ4KzxjYqIX6cx/UEUanBFnvKXB/8CnGg+9XnEgUGraE/Q
	 988Sp4ZZ4vZRtZ9yfacDqgoyIOrExdWOgJsoAFrih+7Y4/TMBNoPRJiDVsEWzaAicfeEF
	 7TfJaiLk2NvAm/XgdwK9ZeUHEo29ku6A+655v8xMLYJVuWffNowU6+9PAOJJwCLV1fyas
	 dITW6lvqusHOsjDvGRZkXvD30uK/Z2TPn06zsEfgzazU8hwqJFeA7ZUxUEaHi/CQsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
	b=oHOsXlIH1qmbPTrARwHG6JCozDIFIWyDzl1nvEZGLMQlwfl6HGxKPB4LRqi9+lJjKRV8
	 LkqKE6gI9LIJa0jzqEaWJngeXW5QPAOInY5KlpYJAm39FwqVszhyuPI7x6vlquv2woHxQ
	 lvJcuu0u0EJRlDk80qkjgfmqmbj2sxZQo8FrKi9+SZxLwOQcdTTsOafP0n5C020m3CzRe
	 G06iCGuWvVClcFGNSePjFKChqVvc3t8NITDeljWjOZa/mk4Q/yhUj3PF4562EJspdeqTf
	 ZfCAoByA6JUiuvyPggMIBf1EK9AX72wk+98aSLxjK6mcXVPqdulCvmZQZEuAm08WgiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2ZssAjw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Yz8GWI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82894606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82894606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2ZssAjw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Yz8GWI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVT3a3695168
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 16:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF
	0JZcS+3E=; b=X2ZssAjwXxzZihfYqh4BGaU2igQAPR+akfrmTdNI9pzabqLz4Wv
	cvByc0CxwXvUwavujH9L4HVSI/JJKFpGMd962iHusomRUszgGRXX4pm9QpsiOVYY
	Iucj94Z5CEDFfZR9Z+4d3LaqkIF1Ea5osTKCY3O61EK9vCZ7QQpb13y7heQ1d3wH
	nAVnj5UKTrLnU82qDcamC57maeH3Z+bzf7eo3vEJapmHSMO5HZEIdX7z3XvpAiH0
	fuUtlDC/53rK3kotoaeFad5iqTuGn3fEEDC5TDHUIjxSnaUxy3MUa0/BZOZ+Z1Sr
	w49uqYW/LjDXaRvUa8dKt+6bUKLhrikAAxw==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau9ru2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:55:30 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862ae90bbdfso3999510a34.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662529; x=1797267329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
        b=G1Yz8GWIJmCsADfMK+7Jax4OweeU9owMcXsooLoeBKK7EPfB7Pdhdw0GFbBaiA/tkz
         n9HVdaKghATGjMVPVnhJf5xmeGrlpUlqP551jCG+cH0OUUJCswfTLVCe1Pwve75/SQKN
         tqKXuf334dF3/YMsoT0W63qtV2J2ReTZ5aQA04sgQrBGLqniFT1YWSA/L3K7UebUS85g
         vOSvZ9hgq4dRrGEYPR9W8bSZ18KOCNSdjb85GzzUkDi2OGhaCzd9BgIlYAaqhDeOfyk0
         DmsVg59X9Jv87IBDFTpVVGtILONx95S+WnG88ge+j83B4WidCtIsmNVSphFL1whNLvD2
         9nbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662529; x=1797267329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BlxWPRZ2PxXqOpG8Zfn70Tz6xuiVkcQnYF0JZcS+3E=;
        b=bJ07GT7XCyufVZLBLyiQJhozrdT8JuI7i05kKbWScwVBrRaKs6Z+nVL/QQt31msuLr
         80FGbuMnP9cC6GGepnQcGO4HNTmTZQbY1K/OYNrAwDiCnYcU58bO7F+qIlikxAImeRVC
         tM4/sxd7vr5SJ34n+llXVXFaKqndRpB6L75lmzsyEf1dsot5kBSVPKGUOA0BzbbCm71l
         W7K6NFqA2QRzKVClkPr9LC56x34wmYRwtB7LWJkEHXDBrdLP3tCoZuC2cbaedGiPTIL2
         D0Q/NNDjqQ4/5kK0Bb7OCbJE4/EabMKf5PTQSm19ReWFIDIWUSVDXdFX834c0UchiPOk
         20pg==
X-Forwarded-Encrypted: i=1; AL+hErFa7kImh2Q5OC8WWe1LohMHEpb+mdt2TJ10OMHqWaKM6I0duVjvyFA2VavhsMLAothMJatOh/4E+WqtJx3m@vger.kernel.org
X-Gm-Message-State: APuU4Z/xVM/l5YRRGfj0Zul98i6eDCiz14tL7fjRvKJbZFFSZI+tVSh6
	ZTiVdo9kqOGkBqKxXPdUHk6RN0QBRGhZgcZ8T2U2nJR+Siwe/G7kWfeD1Vq49+dJxJMZbqqWVcJ
	ryh/GBlZ/et9ICIV9o3g7OWwPnasDxTS0Nxm6g0kUWGpZU35kgXgun+mWqwPIXod9SKhH
X-Gm-Gg: AZFdTZdhhLwHkxxkIBr7ykYAL+A+mZwNbXdy8cMwiVWAhrO/+OraheX5y5YzjifG8bM
	AK7FCAHCQkQ6cD1vf9jzWc9MO7TZzyvuq4q3zoPQxd4yA16GPkgoiiueE8UcogjRXisG8ou/ybT
	BQj0NcGylqNT5iOqy1IW5t9YUjnT3xtA5aTRotuPfSMB0/lZY7+67nimFi4XZKbJJcmBmBRxB6X
	dN6SNwBTuLTDSHlIRPbU6PO2G/IBAHQTpBhdGMz1KKNo1ZiraToVjPcGBRnbBHE8Kza12rhTpSv
	GW4g/RuTGGKCb76xH/0sHIJSp2YRSM+jKJla7vSfLC//AcloMKaIwpItPvw+FVpHIXo2uwUdt6V
	eO5VvB0aU8i9fxWpKiLqby9+lB5r2fAs5OtHiG4cQiIbpFxUPNJmc3zgtKDxd17X6ELzuloxmCd
	idBYx2Py4a5vx0OpRzHbktF/KiX5M3S1DwhO9z
X-Received: by 2002:a05:6808:f0b:b0:4cb:f21c:a794 with SMTP id 5614622812f47-57f20609424mr10394349b6e.28.1796662529593;
        Mon, 07 Dec 2026 08:55:29 -0800 (PST)
X-Received: by 2002:a05:6808:f0b:b0:4cb:f21c:a794 with SMTP id 5614622812f47-57f20609424mr10394328b6e.28.1796662529213;
        Mon, 07 Dec 2026 08:55:29 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6f714bsm8206868b6e.11.2026.12.07.08.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:28 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that failed to enable
Date: Mon,  7 Dec 2026 08:55:24 -0800
Message-Id: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX+ERF0bRoPs4M
 qidvY6N0kK+psthSVPdjng4g4d/ErAQfqxLh4wAINCaonwPQHEMHfsQPdjZ3wd+wyucGGiyHNqM
 E89aS0yFQ8p0+c40PZ6bghHau3vFlw0=
X-Proofpoint-ORIG-GUID: I1-fhSP5bRmNQ7i1b0-9P0CwERqLhdse
X-Proofpoint-GUID: I1-fhSP5bRmNQ7i1b0-9P0CwERqLhdse
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16e502 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=_5xdx0ag6yqpGd1UeuoA:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX8T0fIIlMNBFl
 89sUCfG1r8h5Z/7d9WvahojU3A9ArusFmIi+uhbq+e19LaQUmtly8k0IlglCGGg+pQ2fl8kV8El
 ZbHs/f6iUe8jVfdB6LwYB75+1ao5xAR6aIQF8sOQGquzIyGHXZPrXiQT1/d/hTBAlS0enyGK1xi
 xuAiFst+U1eZMw0gwA+viLNeJapbFFTZkpjEUWKMuIVoc2+o80JDdywUtCjNsn9BA5yyM9D2gwG
 wx52Sm2CRsQXGc3LiAioNCsoOJiRUA2OocimfFiNxHNr+y0BgGEJpJ0Jn9pE/9S8s/F7G3QnLkh
 QwxWWSUK3AS+eU5sNTDvB7CSHIQuZrfYrpTAExqd7Z+HGEsOG+YF4w5N3PfGx3bLmBGfUr27zxX
 Ky9IjCl+P6iMKONC7T7JVr/HwhiWJ6jgU10TZ9vWI7Ahq4z3vdq+EdGQHzTi5ymtgqZMoQHX6TQ
 Yd1IBhSeorL55uLOMbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

When q6v5_regulator_enable() fails at index i, the error path starts its
unwind at i and calls regulator_disable() on regs[i], which was never
enabled (the failure happened in set_voltage, set_load or enable
itself). This triggers an unbalanced disable warning and can drop a
reference that another consumer of the supply holds.

Start the unwind at the previous entry so only regulators that were
actually enabled are disabled.

Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_mss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index f6cd6cb688c6..0bb9c26c0460 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -336,7 +336,8 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
 
 	return 0;
 err:
-	for (; i >= 0; i--) {
+	/* regs[i] was not enabled, only unwind the ones before it */
+	for (i--; i >= 0; i--) {
 		if (regs[i].uV > 0)
 			regulator_set_voltage(regs[i].reg, 0, INT_MAX);
 
-- 
2.34.1

